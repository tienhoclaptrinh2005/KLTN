# Baseline công nghệ

Baseline này được chốt ngày 12/12/2026 cho tới code freeze 24/03/2027. Chỉ cập nhật patch bảo mật/bugfix sau khi build và test; không nâng major trong chu kỳ khóa luận.

## 1. Phiên bản nền tảng

| Thành phần | Baseline | Trạng thái / lý do |
| --- | --- | --- |
| Java | 21 LTS | Đã có Java 21.0.8 trong máy phát triển |
| Spring Boot | 3.5.16 | Tương thích Java 17–25; giữ dòng 3.5 theo đặc tả |
| Spring Modulith | 1.4.14 | Dòng 1.4 biên dịch với Boot 3.5; 1.4.14 là bản cuối của nhánh 1.x |
| Maven | Wrapper 3.9.11 | Máy không cần Maven toàn cục; wrapper đã được kiểm thử với Java 21 |
| PostgreSQL/PostGIS | PostgreSQL 17.5 + PostGIS 3.5 | `postgis/postgis:17-3.5` đã pin digest trong Compose và Testcontainers |
| Node.js | 24.18.0 | Đã có; cao hơn mức tối thiểu 20.9 của Next.js hiện hành |
| pnpm | 11.25.0 | Đã có; dùng lockfile để tái lập |
| Next.js | 16.5.1, App Router | Pin exact cùng React 19.3.1 và lockfile pnpm |
| Python | 3.11.6 | Đã có; phù hợp hệ sinh thái GIS/ML, pin dependency bằng lockfile |
| Docker | CLI 29.7.2, Compose 5.5.0 | Daemon hoạt động; Compose PostGIS healthcheck đã pass ngày 14/12/2026 |

Nguồn kiểm tra tương thích:

- Spring Boot 3.5: https://docs.spring.io/spring-boot/3.5/system-requirements.html
- Spring Modulith compatibility: https://docs.spring.io/spring-modulith/reference/appendix.html
- Next.js installation requirements: https://nextjs.org/docs/app/getting-started/installation

## 2. Backend P0

Spring MVC, Validation, Spring Data JPA, JDBC, PostgreSQL driver, Flyway, Hibernate Spatial, Actuator, OpenAPI, MapStruct, JGraphT, JTS, JUnit 5, AssertJ, Mockito, Spring Modulith Test, ArchUnit và Testcontainers/PostGIS.

Nguyên tắc phiên bản:

- Dùng dependency management của Spring Boot và BOM của Spring Modulith.
- Chỉ override dependency khi có lý do, test hồi quy và ADR.
- Lombok là tùy chọn; ưu tiên record/constructor rõ ràng cho domain value object.
- Hibernate `ddl-auto=validate`; Flyway sở hữu schema.

## 3. Python GIS/ML P0

NumPy, Pandas, GeoPandas, Rasterio, Shapely, PyProj, OSMnx, NetworkX, scikit-learn, Matplotlib, Joblib và Pytest. XGBoost là P2. Python chạy pipeline batch; FastAPI nằm ngoài đường găng.

## 4. Frontend P0

Foundation đã pin Next.js 16.5.1, React 19.3.1, TypeScript 6.0.3, Tailwind CSS 4.3.5, Leaflet 1.9.4, React Leaflet 5.0.0 và ESLint 9.39.5. TanStack Query, React Hook Form, Zod và Recharts chỉ thêm cùng use case thực tế. Zustand chỉ thêm khi state dùng chung thực sự vượt khả năng URL/server state/local component state.

## 5. Hạ tầng theo mức ưu tiên

| P0 | P1 sau khi lõi chạy | P2 nếu còn thời gian |
| --- | --- | --- |
| Docker Compose, PostGIS, Maven/pnpm/Python lockfile, CI build/test, Nginx cho demo | Caffeine, JWT/RBAC, audit, R2, background jobs, k6/JMH | Redis, WebSocket, XGBoost, Minimum Cost Flow, Prometheus/Grafana, FastAPI |

Caffeine/Redis chỉ được thêm sau benchmark. Demo công khai ban đầu là read-only; chức năng ghi dữ liệu không được mở ra Internet trước khi hoàn thiện xác thực, phân quyền và kiểm tra upload.

## 6. Trạng thái toolchain foundation

- Docker Desktop, Compose PostGIS và Testcontainers đã chạy thành công.
- Maven Wrapper, pnpm lockfile và Python `requirements.lock` đã được tạo.
- Python foundation pin Pytest 9.2.0, Ruff 0.17.7 và MyPy 2.4.1; các thư viện GIS/ML nặng chỉ thêm cùng task sử dụng để tránh binary stack không cần thiết.
- ESLint 9 được giữ vì plugin của `eslint-config-next` 16.5.1 chưa chấp nhận ESLint 10; peer dependency check hiện sạch.
