CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(160) NOT NULL,
    password_hash VARCHAR(255),
    status VARCHAR(24) NOT NULL DEFAULT 'PENDING',
    security_version BIGINT NOT NULL DEFAULT 0,
    version BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ,
    CONSTRAINT ck_users_status CHECK (status IN ('PENDING', 'ACTIVE', 'LOCKED', 'DISABLED')),
    CONSTRAINT ck_users_security_version CHECK (security_version >= 0),
    CONSTRAINT ck_users_version CHECK (version >= 0)
);

CREATE UNIQUE INDEX ux_users_normalized_email ON users (LOWER(email));

CREATE TABLE roles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(48) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    description VARCHAR(500),
    system_role BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(160) NOT NULL,
    category VARCHAR(64) NOT NULL,
    description VARCHAR(500),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
    granted_by UUID REFERENCES users(id) ON DELETE SET NULL,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ,
    PRIMARY KEY (user_id, role_id),
    CONSTRAINT ck_user_roles_expiry CHECK (expires_at IS NULL OR expires_at > granted_at)
);

CREATE INDEX ix_user_roles_role_id ON user_roles (role_id);

CREATE TABLE role_permissions (
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id UUID NOT NULL REFERENCES permissions(id) ON DELETE RESTRICT,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (role_id, permission_id)
);

CREATE INDEX ix_role_permissions_permission_id ON role_permissions (permission_id);

CREATE TABLE refresh_tokens (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    family_id UUID NOT NULL,
    token_hash CHAR(64) NOT NULL UNIQUE,
    issued_security_version BIGINT NOT NULL,
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ NOT NULL,
    rotated_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    revoke_reason VARCHAR(255),
    CONSTRAINT ck_refresh_tokens_expiry CHECK (expires_at > issued_at),
    CONSTRAINT ck_refresh_tokens_security_version CHECK (issued_security_version >= 0)
);

CREATE INDEX ix_refresh_tokens_user_active
    ON refresh_tokens (user_id, expires_at)
    WHERE revoked_at IS NULL;

CREATE TABLE idempotency_keys (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    operation VARCHAR(100) NOT NULL,
    key_hash CHAR(64) NOT NULL,
    request_hash CHAR(64) NOT NULL,
    response_status INTEGER,
    response_reference VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ NOT NULL,
    CONSTRAINT ux_idempotency_scope UNIQUE (user_id, operation, key_hash),
    CONSTRAINT ck_idempotency_expiry CHECK (expires_at > created_at),
    CONSTRAINT ck_idempotency_response_status CHECK (
        response_status IS NULL OR response_status BETWEEN 100 AND 599)
);

CREATE INDEX ix_idempotency_expiry ON idempotency_keys (expires_at);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_user_id UUID REFERENCES users(id) ON DELETE SET NULL,
    actor_label VARCHAR(160),
    action VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id VARCHAR(160),
    outcome VARCHAR(24) NOT NULL,
    reason VARCHAR(1000),
    correlation_id VARCHAR(100),
    source_ip INET,
    details JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_audit_logs_outcome CHECK (outcome IN ('SUCCESS', 'DENIED', 'FAILED'))
);

CREATE INDEX ix_audit_logs_resource ON audit_logs (resource_type, resource_id, occurred_at DESC);
CREATE INDEX ix_audit_logs_actor ON audit_logs (actor_user_id, occurred_at DESC);
CREATE INDEX ix_audit_logs_correlation ON audit_logs (correlation_id) WHERE correlation_id IS NOT NULL;

CREATE TABLE data_sources (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(200) NOT NULL,
    provider VARCHAR(200),
    citation TEXT NOT NULL,
    source_url TEXT,
    license_name VARCHAR(200),
    license_url TEXT,
    collected_at TIMESTAMPTZ,
    accessed_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE study_areas (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(80) NOT NULL,
    name VARCHAR(200) NOT NULL,
    boundary_version VARCHAR(80) NOT NULL,
    source_id UUID NOT NULL REFERENCES data_sources(id) ON DELETE RESTRICT,
    verification_status VARCHAR(24) NOT NULL DEFAULT 'CANDIDATE',
    boundary geometry(MultiPolygon, 4326) NOT NULL,
    limitations TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ux_study_areas_code_version UNIQUE (code, boundary_version),
    CONSTRAINT ck_study_areas_verification CHECK (
        verification_status IN ('CANDIDATE', 'VERIFIED', 'REJECTED')),
    CONSTRAINT ck_study_areas_srid CHECK (ST_SRID(boundary) = 4326),
    CONSTRAINT ck_study_areas_valid CHECK (ST_IsValid(boundary))
);

CREATE INDEX ix_study_areas_boundary ON study_areas USING GIST (boundary);

CREATE TABLE dataset_versions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    dataset_code VARCHAR(100) NOT NULL,
    version VARCHAR(80) NOT NULL,
    title VARCHAR(240) NOT NULL,
    description TEXT,
    study_area_id UUID REFERENCES study_areas(id) ON DELETE RESTRICT,
    owner_user_id UUID REFERENCES users(id) ON DELETE RESTRICT,
    classification VARCHAR(24) NOT NULL,
    visibility VARCHAR(24) NOT NULL DEFAULT 'PRIVATE',
    lifecycle_status VARCHAR(24) NOT NULL DEFAULT 'DRAFT',
    manifest JSONB NOT NULL DEFAULT '{}'::jsonb,
    checksum_sha256 CHAR(64) NOT NULL,
    crs VARCHAR(80),
    spatial_resolution VARCHAR(120),
    temporal_coverage VARCHAR(160),
    confidence_level VARCHAR(80),
    processing_steps TEXT,
    limitations TEXT NOT NULL,
    version_lock BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ux_dataset_versions_code_version UNIQUE (dataset_code, version),
    CONSTRAINT ck_dataset_versions_classification CHECK (
        classification IN ('OBSERVED', 'DERIVED', 'ESTIMATED', 'SIMULATED')),
    CONSTRAINT ck_dataset_versions_visibility CHECK (
        visibility IN ('PRIVATE', 'SHARED', 'PUBLIC')),
    CONSTRAINT ck_dataset_versions_lifecycle CHECK (
        lifecycle_status IN ('DRAFT', 'VALIDATED', 'PUBLISHED', 'RETIRED')),
    CONSTRAINT ck_dataset_versions_lock CHECK (version_lock >= 0)
);

CREATE INDEX ix_dataset_versions_owner_status
    ON dataset_versions (owner_user_id, lifecycle_status, updated_at DESC);
CREATE INDEX ix_dataset_versions_study_area ON dataset_versions (study_area_id);

CREATE TABLE dataset_sources (
    dataset_version_id UUID NOT NULL REFERENCES dataset_versions(id) ON DELETE CASCADE,
    data_source_id UUID NOT NULL REFERENCES data_sources(id) ON DELETE RESTRICT,
    usage_notes TEXT,
    PRIMARY KEY (dataset_version_id, data_source_id)
);

CREATE TABLE dataset_files (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    dataset_version_id UUID NOT NULL REFERENCES dataset_versions(id) ON DELETE CASCADE,
    relative_path TEXT NOT NULL,
    media_type VARCHAR(160) NOT NULL,
    size_bytes BIGINT NOT NULL,
    checksum_sha256 CHAR(64) NOT NULL,
    crs VARCHAR(80),
    resolution_metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ux_dataset_files_path UNIQUE (dataset_version_id, relative_path),
    CONSTRAINT ck_dataset_files_size CHECK (size_bytes >= 0)
);

CREATE INDEX ix_dataset_files_dataset ON dataset_files (dataset_version_id);

CREATE TABLE publication_requests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    dataset_version_id UUID NOT NULL UNIQUE REFERENCES dataset_versions(id) ON DELETE RESTRICT,
    created_by UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    submitted_by UUID REFERENCES users(id) ON DELETE RESTRICT,
    assigned_reviewer_id UUID REFERENCES users(id) ON DELETE RESTRICT,
    status VARCHAR(24) NOT NULL DEFAULT 'DRAFT',
    submission_note TEXT,
    decision_reason TEXT,
    version_lock BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    submitted_at TIMESTAMPTZ,
    decided_at TIMESTAMPTZ,
    published_at TIMESTAMPTZ,
    CONSTRAINT ck_publication_requests_status CHECK (
        status IN ('DRAFT', 'PENDING_REVIEW', 'APPROVED', 'REJECTED', 'PUBLISHED', 'ARCHIVED', 'REVOKED')),
    CONSTRAINT ck_publication_requests_lock CHECK (version_lock >= 0)
);

CREATE INDEX ix_publication_requests_queue
    ON publication_requests (status, assigned_reviewer_id, submitted_at);

CREATE TABLE publication_reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    publication_request_id UUID NOT NULL REFERENCES publication_requests(id) ON DELETE RESTRICT,
    reviewer_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    decision VARCHAR(24) NOT NULL,
    reason TEXT NOT NULL,
    reviewed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ux_publication_reviews_reviewer UNIQUE (publication_request_id, reviewer_id),
    CONSTRAINT ck_publication_reviews_decision CHECK (decision IN ('APPROVED', 'REJECTED'))
);

CREATE TABLE publication_status_history (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    publication_request_id UUID NOT NULL REFERENCES publication_requests(id) ON DELETE RESTRICT,
    from_status VARCHAR(24),
    to_status VARCHAR(24) NOT NULL,
    changed_by UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    reason TEXT NOT NULL,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_publication_history_to_status CHECK (
        to_status IN ('DRAFT', 'PENDING_REVIEW', 'APPROVED', 'REJECTED', 'PUBLISHED', 'ARCHIVED', 'REVOKED'))
);

CREATE INDEX ix_publication_history_request
    ON publication_status_history (publication_request_id, changed_at);
