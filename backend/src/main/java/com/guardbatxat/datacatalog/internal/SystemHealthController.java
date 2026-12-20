package com.guardbatxat.datacatalog.internal;

import java.time.Instant;

import org.springframework.dao.DataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/system")
class SystemHealthController {

    private final JdbcClient jdbcClient;

    SystemHealthController(JdbcClient jdbcClient) {
        this.jdbcClient = jdbcClient;
    }

    @GetMapping("/health")
    ResponseEntity<SystemHealthResponse> health() {
        try {
            Integer srid = jdbcClient.sql("SELECT ST_SRID(ST_SetSRID(ST_MakePoint(0, 0), 4326))")
                    .query(Integer.class)
                    .single();
            var response = new SystemHealthResponse("UP", "UP", "UP", srid, Instant.now());
            return ResponseEntity.ok(response);
        } catch (DataAccessException exception) {
            var response = new SystemHealthResponse("DOWN", "DOWN", "UNKNOWN", null, Instant.now());
            return ResponseEntity.status(HttpStatus.SERVICE_UNAVAILABLE).body(response);
        }
    }

    record SystemHealthResponse(
            String status,
            String database,
            String postgis,
            Integer spatialReferenceId,
            Instant checkedAt) {
    }
}
