package com.guardbatxat;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.client.TestRestTemplate;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;
import org.testcontainers.utility.DockerImageName;

@Testcontainers
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class FoundationMigrationIT {

    private static final DockerImageName POSTGIS_IMAGE = DockerImageName
            .parse("postgis/postgis:17-3.5@sha256:01a6a70e41e6c4467c8f55f6063555ed72db2d6662cd0d571040d42eadaeb6f6")
            .asCompatibleSubstituteFor("postgres");

    @Container
    static final PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>(POSTGIS_IMAGE)
            .withDatabaseName("guardbatxat_test")
            .withUsername("guardbatxat")
            .withPassword("guardbatxat_test");

    @DynamicPropertySource
    static void databaseProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.datasource.url", postgres::getJdbcUrl);
        registry.add("spring.datasource.username", postgres::getUsername);
        registry.add("spring.datasource.password", postgres::getPassword);
        registry.add("app.security.cors.allowed-origins", () -> "http://localhost:3000");
    }

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Autowired
    TestRestTemplate restTemplate;

    @LocalServerPort
    int port;

    @Test
    void migrationsEnablePostgisAndCreateSecurityFoundation() {
        String postgisVersion = jdbcTemplate.queryForObject("SELECT PostGIS_Version()", String.class);
        Integer roleCount = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM roles", Integer.class);
        Integer guestRoleCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM roles WHERE code = 'GUEST'", Integer.class);
        Integer adminScientificReviewCount = jdbcTemplate.queryForObject(
                """
                SELECT COUNT(*)
                FROM role_permissions rp
                JOIN roles r ON r.id = rp.role_id
                JOIN permissions p ON p.id = rp.permission_id
                WHERE r.code = 'ADMIN' AND p.code = 'publication:review'
                """,
                Integer.class);
        Integer researcherScientificReviewCount = jdbcTemplate.queryForObject(
                """
                SELECT COUNT(*)
                FROM role_permissions rp
                JOIN roles r ON r.id = rp.role_id
                JOIN permissions p ON p.id = rp.permission_id
                WHERE r.code = 'RESEARCHER' AND p.code = 'publication:review'
                """,
                Integer.class);
        Integer researcherViewerPermissionCount = jdbcTemplate.queryForObject(
                """
                SELECT COUNT(*)
                FROM role_permissions rp
                JOIN roles r ON r.id = rp.role_id
                JOIN permissions p ON p.id = rp.permission_id
                WHERE r.code = 'RESEARCHER'
                  AND p.code IN (
                    'saved-location:manage:self',
                    'search-history:manage:self',
                    'feedback:create',
                    'evacuation-plan:calculate')
                """,
                Integer.class);

        assertThat(postgisVersion).isNotBlank();
        assertThat(roleCount).isEqualTo(4);
        assertThat(guestRoleCount).isZero();
        assertThat(adminScientificReviewCount).isZero();
        assertThat(researcherScientificReviewCount).isEqualTo(1);
        assertThat(researcherViewerPermissionCount).isZero();
    }

    @Test
    void systemHealthTraversesBackendDatabaseAndPostgis() {
        var response = restTemplate.getForEntity(
                "http://localhost:" + port + "/api/v1/system/health", String.class);

        assertThat(response.getStatusCode()).isEqualTo(HttpStatus.OK);
        assertThat(response.getBody())
                .contains("\"status\":\"UP\"")
                .contains("\"database\":\"UP\"")
                .contains("\"postgis\":\"UP\"")
                .contains("\"spatialReferenceId\":4326");
    }

    @Test
    void anonymousUserCannotAccessReservedAdminNamespace() {
        var response = restTemplate.getForEntity(
                "http://localhost:" + port + "/api/v1/admin/users", String.class);

        assertThat(response.getStatusCode()).isEqualTo(HttpStatus.FORBIDDEN);
    }
}
