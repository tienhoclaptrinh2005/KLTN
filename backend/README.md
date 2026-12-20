# GuardBatXat Backend

Java 21 + Spring Boot 3.5 + Spring Modulith modular monolith. Flyway sở hữu schema; PostgreSQL/PostGIS là database runtime.

Tạo `../.env` từ `../.env.example` trước khi chạy local; production phải truyền biến môi trường và không dùng giá trị mẫu.

```powershell
./mvnw.cmd test
./mvnw.cmd verify
./mvnw.cmd spring-boot:run
```

`verify` chạy integration test Testcontainers và cần Docker. Bốn mô-đun nghiệp vụ là `hazard`, `shelter`, `evacuation`, `simulation`; `datacatalog` và `identity` là mô-đun hỗ trợ.
