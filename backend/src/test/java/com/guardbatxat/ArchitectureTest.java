package com.guardbatxat;

import org.junit.jupiter.api.Test;
import org.springframework.modulith.core.ApplicationModules;

class ArchitectureTest {

    @Test
    void moduleStructureIsValid() {
        ApplicationModules.of(GuardBatXatApplication.class).verify();
    }
}
