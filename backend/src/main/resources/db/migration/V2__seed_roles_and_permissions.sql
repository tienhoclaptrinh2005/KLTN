INSERT INTO roles (code, name, description) VALUES
    ('VIEWER', 'Viewer', 'Authenticated user with personal features'),
    ('RESEARCHER', 'Researcher', 'Owner and analyst of research resources'),
    ('OPERATOR', 'Operator', 'Local operator constrained by geographic assignment'),
    ('ADMIN', 'Administrator', 'Technical and access administrator; not a scientific approver');

INSERT INTO permissions (code, name, category) VALUES
    ('public:read', 'Read published public information', 'PUBLIC'),
    ('profile:manage:self', 'Manage own profile', 'PERSONAL'),
    ('saved-location:manage:self', 'Manage own saved locations', 'PERSONAL'),
    ('search-history:manage:self', 'Manage own search history', 'PERSONAL'),
    ('feedback:create', 'Create data feedback', 'PERSONAL'),
    ('dataset:create', 'Create a research dataset', 'RESEARCH'),
    ('dataset:read', 'Read an owned or shared research dataset', 'RESEARCH'),
    ('dataset:update', 'Update an owned or shared research dataset', 'RESEARCH'),
    ('dataset:delete', 'Delete an eligible owned research dataset', 'RESEARCH'),
    ('analysis:run', 'Run GIS or hydrology analysis', 'RESEARCH'),
    ('model:manage', 'Manage machine-learning model versions', 'RESEARCH'),
    ('model:evaluate', 'Evaluate machine-learning model versions', 'RESEARCH'),
    ('scenario:manage', 'Manage research scenarios', 'RESEARCH'),
    ('simulation:run', 'Run a research simulation', 'RESEARCH'),
    ('experiment:manage', 'Manage reproducible experiments', 'RESEARCH'),
    ('report:export', 'Export a research report', 'RESEARCH'),
    ('publication:submit', 'Submit a resource version for review', 'PUBLICATION'),
    ('publication:review', 'Review an assigned resource from another author', 'PUBLICATION'),
    ('population:manage', 'Manage aggregate population in assigned areas', 'OPERATIONS'),
    ('shelter:manage', 'Manage shelters in assigned areas', 'OPERATIONS'),
    ('road-status:manage', 'Manage road status in assigned areas', 'OPERATIONS'),
    ('evacuation-plan:calculate', 'Calculate a reference evacuation plan', 'OPERATIONS'),
    ('field-report:manage', 'Manage field reports in assigned areas', 'OPERATIONS'),
    ('user:manage', 'Manage users', 'ADMINISTRATION'),
    ('role:manage', 'Manage roles', 'ADMINISTRATION'),
    ('permission:manage', 'Manage permission assignments', 'ADMINISTRATION'),
    ('dataset:governance', 'Govern dataset metadata and lifecycle', 'ADMINISTRATION'),
    ('publication:publish', 'Publish an approved resource version', 'ADMINISTRATION'),
    ('publication:revoke', 'Revoke a published resource with a reason', 'ADMINISTRATION'),
    ('storage:manage', 'Manage storage metadata and retention', 'ADMINISTRATION'),
    ('job:manage', 'Manage background jobs', 'ADMINISTRATION'),
    ('audit:read', 'Read audit records', 'ADMINISTRATION'),
    ('system:monitor', 'Read system health and metrics', 'ADMINISTRATION'),
    ('system:configure', 'Manage system configuration', 'ADMINISTRATION');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.code IN ('VIEWER', 'RESEARCHER', 'OPERATOR', 'ADMIN')
  AND p.code IN ('public:read', 'profile:manage:self');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.code = 'VIEWER'
  AND p.code IN (
      'saved-location:manage:self',
      'search-history:manage:self',
      'feedback:create',
      'evacuation-plan:calculate');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.code = 'RESEARCHER'
  AND (p.category = 'RESEARCH' OR p.code IN (
      'saved-location:manage:self',
      'search-history:manage:self',
      'feedback:create',
      'evacuation-plan:calculate',
      'publication:submit',
      'publication:review'));

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.code = 'OPERATOR'
  AND p.category = 'OPERATIONS';

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
CROSS JOIN permissions p
WHERE r.code = 'ADMIN'
  AND p.category = 'ADMINISTRATION';
