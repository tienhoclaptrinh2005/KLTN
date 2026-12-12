Dưới đây là **Master Prompt phát triển dự án GuardBatXat** mà bạn có thể sao chép toàn bộ sang Codex để bắt đầu thực hiện dự án. Tôi đã tổng hợp nội dung từ bản nghiên cứu V3, lộ trình khóa luận, kiến trúc hệ thống đã đề xuất và các công nghệ Backend trong CV CommerceHub của bạn.

Prompt được thiết kế để Codex hiểu toàn bộ dự án, xây dựng đúng kiến trúc ngay từ đầu, triển khai theo từng giai đoạn và tránh tình trạng sinh mã nguồn thiếu kiểm soát, khó bảo trì hoặc sai lệch mục tiêu nghiên cứu.

# **MASTER PROMPT – GUARDBATXAT**

# YÊU CẦU PHÂN TÍCH, THIẾT KẾ VÀ PHÁT TRIỂN DỰ ÁN GUARDBATXAT

## 1. Vai trò và nhiệm vụ

Hãy đóng vai trò là Senior Software Architect, Senior Java Backend Engineer, GIS Engineer, Machine Learning Engineer, Database Architect và DevOps Engineer có kinh nghiệm phát triển các hệ thống hỗ trợ ra quyết định.

Nhiệm vụ của bạn là phân tích, thiết kế và phát triển dự án GuardBatXat từ nền tảng ban đầu đến khi hoàn thiện nguyên mẫu phục vụ khóa luận tốt nghiệp và nghiên cứu khoa học sinh viên.

Yêu cầu hệ thống có kiến trúc rõ ràng, khả năng mở rộng, dễ bảo trì, bảo mật, có khả năng kiểm thử và tái lập kết quả nghiên cứu.

Không xây dựng dự án theo hướng CRUD đơn giản. Cần thể hiện chiều sâu về Java Backend, Software Architecture, Spatial Database Engineering, Algorithm Engineering, Machine Learning Integration và Performance Engineering.

## 2. Thông tin đề tài

- Tên dự án: GuardBatXat.
- Tên tiếng Anh: Landslide Evacuation Decision Support System.
- Tên đề tài: Nghiên cứu tích hợp học máy và thuật toán đồ thị trong xây dựng hệ thống hỗ trợ ra quyết định lựa chọn điểm sơ tán và đường thoát hiểm trước nguy cơ sạt lở tại xã Bát Xát, tỉnh Lào Cai.
- Phạm vi nghiên cứu: Xã Bát Xát, tỉnh Lào Cai, theo địa giới hành chính từ ngày 01/07/2025.
- Lĩnh vực: Công nghệ thông tin, GIS, trí tuệ nhân tạo, khí tượng – thủy văn, quản lý rủi ro thiên tai.
- Loại sản phẩm: Hệ thống WebGIS hỗ trợ ra quyết định (Decision Support System – DSS).
- Chủ đề nghiên cứu: Ứng dụng công nghệ số, AI và mô hình hóa trong nghiên cứu thích ứng với biến đổi khí hậu.
- Mốc dự kiến hoàn thành nguyên mẫu và thực nghiệm: 31/03/2027.
- Đối tượng sử dụng: Nhà nghiên cứu, người quản lý dữ liệu, cán bộ địa phương và người tra cứu thông tin.

Đây là nguyên mẫu nghiên cứu khoa học, không phải hệ thống cảnh báo thiên tai chính thức hoặc hệ thống bảo đảm an toàn tuyệt đối cho người dân.

## 3. Mục tiêu dự án

Xây dựng hệ thống WebGIS tích hợp dữ liệu không gian, dữ liệu khí tượng – thủy văn, học máy và thuật toán đồ thị nhằm:

- Xây dựng bản đồ nhạy cảm sạt lở đất.
- Đánh giá mức nguy cơ tương đối theo các kịch bản mưa.
- Quản lý dữ liệu dân cư và điểm sơ tán tiềm năng.
- Đánh giá sức chứa và khả năng tiếp cận điểm sơ tán.
- Xây dựng đồ thị mạng lưới giao thông.
- Đề xuất điểm sơ tán và tuyến đường có xét đến nguy cơ sạt lở.
- Phân bổ dân cư theo sức chứa điểm trú.
- Mô phỏng các tình huống mưa lớn, đường bị chia cắt và điểm trú không khả dụng.
- So sánh định lượng phương pháp đề xuất với phương pháp định tuyến thông thường.
- Cung cấp giao diện WebGIS trực quan để hỗ trợ phân tích và ra quyết định.

## 4. Bốn mô-đun nghiệp vụ chính

### M01 – Landslide Hazard Assessment

Mô-đun đánh giá nhạy cảm và nguy cơ sạt lở đất.

Chức năng:

- Quản lý dữ liệu địa hình, địa chất, thổ nhưỡng, lớp phủ và kiểm kê sạt lở.
- Xử lý dữ liệu mưa, mưa tích lũy và độ ẩm đất.
- Xây dựng bộ dữ liệu phục vụ học máy.
- Huấn luyện, kiểm định và so sánh các mô hình học máy.
- Xây dựng bản đồ nhạy cảm sạt lở.
- Xây dựng lớp nguy cơ tương đối theo kịch bản mưa.
- Quản lý phiên bản mô hình và bản đồ.
- Tra cứu mức nguy cơ tại vị trí trên bản đồ.
- Hiển thị kết quả và các hạn chế của mô hình.

### M02 – Population & Shelter Management

Mô-đun quản lý dân cư và điểm sơ tán.

Chức năng:

- Quản lý các khu vực dân cư, thôn, bản.
- Quản lý số lượng dân cư cần sơ tán.
- Quản lý điểm sơ tán tiềm năng.
- Quản lý diện tích sử dụng, sức chứa và nguồn xác định sức chứa.
- Quản lý trạng thái xác minh của điểm trú.
- Đánh giá nguy cơ tại điểm trú.
- Đánh giá khả năng tiếp cận mạng giao thông.
- Sàng lọc điểm sơ tán không phù hợp.
- Quản lý trạng thái khả dụng theo từng kịch bản.

### M03 – Evacuation Routing & Allocation

Mô-đun lựa chọn điểm sơ tán, phân bổ dân cư và định tuyến đa tiêu chí.

Chức năng:

- Xây dựng đồ thị giao thông từ OpenStreetMap.
- Quản lý đỉnh và cạnh của đồ thị.
- Xây dựng trọng số cạnh theo thời gian di chuyển và chỉ số phơi nhiễm.
- Xét đến độ dốc, loại đường và điều kiện thông tuyến.
- Triển khai thuật toán Dijkstra.
- Nghiên cứu mở rộng A\*.
- So sánh định tuyến ngắn nhất và định tuyến đa tiêu chí.
- Lựa chọn điểm sơ tán phù hợp.
- Phân bổ dân cư theo sức chứa.
- Đề xuất tuyến đường thay thế khi tồn tại.
- Tính toán lại phương án khi đường hoặc điểm trú không khả dụng.
- Xử lý trường hợp không có phương án sơ tán khả thi.

### M04 – Scenario Simulation & Evaluation

Mô-đun mô phỏng và đánh giá kịch bản.

Chức năng:

- Quản lý kịch bản mưa.
- Quản lý các đoạn đường bị gián đoạn.
- Quản lý trạng thái điểm sơ tán theo kịch bản.
- Chạy mô phỏng phương án sơ tán.
- Theo dõi trạng thái tác vụ mô phỏng.
- So sánh các thuật toán.
- Phân tích độ nhạy của trọng số định tuyến.
- Đánh giá hiệu quả phân bổ dân cư.
- Hiển thị dashboard và biểu đồ.
- Lưu lịch sử thực nghiệm.
- Xuất kết quả phục vụ báo cáo khóa luận.

Không bổ sung mô-đun nghiệp vụ lớn ngoài bốn mô-đun trên nếu chưa có lý do rõ ràng.

## 5. Kiến trúc hệ thống

Sử dụng kiến trúc tổng thể gồm:

- Frontend WebGIS: Next.js + TypeScript.
- Backend chính: Java Spring Boot.
- GIS và Machine Learning Engine: Python.
- Spatial Database: PostgreSQL + PostGIS.
- Caching: Caffeine và Redis khi cần.
- Object Storage: Cloudflare R2.
- Deployment: Docker Compose, Nginx, VPS hoặc AWS EC2.

Backend Java sử dụng:

- Modular Monolith Architecture.
- Spring Modulith.
- Hexagonal Architecture – Ports and Adapters.
- Domain-Driven Design theo hướng áp dụng có chọn lọc.
- Package by Feature.
- Domain Events.
- Event-Driven Design nội bộ.
- CQRS Lite nếu phù hợp với truy vấn dashboard.
- SOLID Principles.
- Dependency Inversion.
- Separation of Concerns.

Không triển khai Microservices, Kafka, Kubernetes hoặc Distributed Transaction trong giai đoạn đầu.

Spring Modulith được sử dụng để kiểm soát ranh giới nghiệp vụ, quan hệ phụ thuộc, kiểm thử từng mô-đun và tránh circular dependency.

Hexagonal Architecture được ưu tiên áp dụng sâu cho các mô-đun hazard, evacuation và simulation. Những chức năng CRUD đơn giản có thể sử dụng cấu trúc nhẹ hơn để tránh overengineering.

## 6. Technology Stack

### 6.1. Java Backend

- Java 21 LTS.
- Spring Boot.
- Spring Modulith.
- Spring MVC.
- Spring Data JPA.
- Hibernate ORM.
- Hibernate Spatial.
- Spring JDBC.
- Spring Security.
- Spring Validation.
- Spring Transaction Management.
- Spring AOP.
- Spring Cache.
- Spring Events.
- Spring Scheduling.
- Spring Boot Actuator.
- MapStruct.
- Lombok.
- Maven.
- OpenAPI/Swagger.

Ưu tiên sử dụng Spring Boot 3.5.x nếu phiên bản tương thích, còn được hỗ trợ phù hợp và đáp ứng yêu cầu bảo mật. Trước khi lựa chọn dependency, cần kiểm tra compatibility matrix giữa Java, Spring Boot, Spring Modulith, Hibernate Spatial và các thư viện liên quan.

Không tự động nâng cấp lên phiên bản major mới nếu chưa đánh giá ảnh hưởng.

### 6.2. GIS và Algorithm Engineering

- JGraphT.
- JTS – Java Topology Suite.
- Hibernate Spatial.
- PostGIS.
- Spatial SQL.
- Dijkstra.
- Weighted Sum.
- Greedy Allocation.
- A\* nếu đủ thời gian.
- Minimum Cost Flow nếu đủ thời gian.
- GeoTools hoặc Google OR-Tools chỉ bổ sung khi có nhu cầu cụ thể.

### 6.3. Database và Performance

- PostgreSQL.
- PostGIS.
- Flyway.
- GiST Spatial Index.
- HikariCP.
- Caffeine Cache.
- Redis.
- Redis Rate Limiting.
- Redis Pub/Sub nếu triển khai nhiều instance.
- Optimistic Locking.
- Pessimistic Locking khi có nghiệp vụ cấp phát tài nguyên dùng chung.
- Idempotency.
- Batch Insert.
- Query Optimization.
- Native SQL.
- Execution Plan Analysis.

### 6.4. Advanced Backend

- Java Concurrency.
- ExecutorService.
- CompletableFuture.
- Bounded Thread Pool.
- Immutable Objects.
- Background Job Processing.
- Domain Events.
- State Machine ở mức phù hợp.
- Job Retry và Job Recovery.
- WebSocket/STOMP nếu cần theo dõi tiến trình mô phỏng.
- ShedLock nếu có nhiều instance chạy scheduled job.
- Spring Batch nếu phát sinh nhu cầu nhập dữ liệu hàng loạt có checkpoint và restart.

### 6.5. Security

- Spring Security.
- JWT Access Token.
- Refresh Token Rotation nếu triển khai đăng nhập.
- Role-Based Access Control.
- Resource Ownership Validation.
- Rate Limiting.
- Input Validation.
- Global Exception Handling.
- Audit Log.
- CORS Configuration.
- Secure Password Hashing.
- Google Sign-In là chức năng tùy chọn.

### 6.6. Python GIS và Machine Learning

- Python.
- NumPy.
- Pandas.
- GeoPandas.
- Rasterio.
- Shapely.
- PyProj.
- Scikit-learn.
- OSMnx.
- NetworkX.
- Matplotlib.
- Joblib.
- Logistic Regression.
- Random Forest.
- XGBoost nếu dữ liệu và thời gian cho phép.
- Jupyter Notebook phục vụ nghiên cứu.
- FastAPI chỉ bổ sung nếu cần xây dựng dịch vụ học máy trực tuyến.

### 6.7. Frontend

- Next.js App Router.
- TypeScript.
- React.
- Tailwind CSS.
- shadcn/ui.
- Leaflet.
- React Leaflet.
- Recharts.
- TanStack Query nếu phù hợp.
- React Hook Form.
- Zod.
- Zustand nếu cần quản lý trạng thái dùng chung.

### 6.8. Testing

- JUnit 5.
- Mockito.
- AssertJ.
- Spring Boot Test.
- MockMvc.
- Testcontainers với PostgreSQL/PostGIS.
- Spring Modulith Test.
- ArchUnit.
- Pytest.
- JMH Benchmark.
- Playwright nếu cần kiểm thử giao diện.
- k6 hoặc JMeter nếu cần kiểm thử tải.

### 6.9. DevOps và Cloud

- Git.
- GitHub.
- GitHub Actions.
- Docker.
- Docker Compose.
- GitHub Container Registry – GHCR.
- AWS EC2 hoặc VPS Ubuntu.
- Nginx.
- HTTPS.
- Cloudflare R2.
- Vercel.
- Spring Boot Actuator.
- Micrometer.
- Prometheus và Grafana ở giai đoạn nâng cao.

## 7. Cấu trúc Monorepo

Tổ chức dự án theo cấu trúc:

GuardBatXat/

- frontend/: Mã nguồn Next.js.
- backend/: Mã nguồn Java Spring Boot.
- ml-engine/: Mã nguồn Python GIS và Machine Learning.
- data/: Dữ liệu nghiên cứu.
  - raw/
  - interim/
  - processed/
  - external/
  - simulated/
  - metadata/
- artifacts/: Sản phẩm được sinh ra từ mô hình.
  - models/
  - rasters/
  - vector/
  - metrics/
  - map-layers/
- research/: Notebook, thực nghiệm và kết quả nghiên cứu.
  - notebooks/
  - references/
  - experiments/
  - figures/
  - results/
- database/: Script hỗ trợ khởi tạo và nhập dữ liệu.
  - init/
  - seeds/
  - import/
- contracts/: Quy chuẩn trao đổi dữ liệu.
  - api/
  - schemas/
- infrastructure/: Cấu hình triển khai.
  - docker/
  - nginx/
  - monitoring/
- docs/: Tài liệu kỹ thuật và khóa luận.
  - requirements/
  - architecture/
  - database/
  - algorithms/
  - dataset/
  - api/
  - thesis/
  - adr/
- scripts/: Script tự động hóa.
- .github/workflows/
- .env.example
- .gitignore
- AGENTS.md
- docker-compose.yml
- README.md

Không đưa dữ liệu dung lượng lớn, API key, JWT secret, thông tin tài khoản, dữ liệu dân cư nhạy cảm hoặc file môi trường thật lên GitHub.

## 8. Cấu trúc Java Backend

Sử dụng package gốc com.guardbatxat.

Các package chính:

- GuardBatXatApplication.java
- identity/
- hazard/
- shelter/
- evacuation/
- simulation/
- datacatalog/
- storage/
- notification/
- infrastructure/
- shared/

Bốn mô-đun nghiệp vụ chính phải là hazard, shelter, evacuation và simulation.

Trong mỗi mô-đun phức tạp, tổ chức theo cấu trúc:

- ModuleApi.java: API công khai cho các mô-đun khác.
- Domain Events công khai cần thiết.
- internal/
  - domain/
    - model/
    - valueobject/
    - event/
    - policy/
    - algorithm/
  - application/
    - port/in/
    - port/out/
    - usecase/
    - command/
    - query/
  - adapter/
    - in/web/
    - in/event/
    - out/persistence/
    - out/spatial/
    - out/cache/
    - out/external/

Quy tắc:

- Domain không phụ thuộc trực tiếp vào Spring MVC, JPA, Redis hoặc HTTP Client.
- Domain sử dụng Java thuần ở mức có thể.
- Application chịu trách nhiệm điều phối Use Case.
- Adapter chịu trách nhiệm giao tiếp với công nghệ bên ngoài.
- Không cho phép mô-đun truy cập Repository hoặc Entity nội bộ của mô-đun khác.
- Giao tiếp thông qua Module API hoặc Domain Events.
- Hạn chế shared package, chỉ chứa thành phần thực sự dùng chung.
- Không tạo Generic Base Service, Base Repository hoặc abstraction không cần thiết.
- Sử dụng DTO thay vì trả trực tiếp JPA Entity từ Controller.
- Sử dụng MapStruct để ánh xạ dữ liệu.
- Kiểm soát module dependency bằng Spring Modulith và ArchUnit.
- Không cho phép circular dependency.
- Tách domain model và persistence entity ở các nghiệp vụ phức tạp.
- Không bắt buộc tách domain model và persistence entity cho mọi chức năng CRUD đơn giản.
- Cấu hình package-info.java, ApplicationModule và NamedInterface khi cần.

Cần tạo ArchitectureTest để kiểm tra ApplicationModules.of(...).verify().

## 9. Áp dụng Design Patterns

Ưu tiên các Design Pattern có ứng dụng thực tế:

- Strategy Pattern: Thay đổi thuật toán Dijkstra, A\*, Greedy Allocation.
- Adapter Pattern: Kết nối PostGIS, Python và Cloudflare R2.
- Repository Pattern: Trừu tượng hóa lưu trữ.
- Facade Pattern: Cung cấp Module API.
- Specification Pattern: Sàng lọc điểm sơ tán.
- Observer Pattern: Domain Events.
- Factory Pattern: Lựa chọn thuật toán theo cấu hình nếu cần.
- Builder Pattern: Xây dựng đối tượng phương án sơ tán phức tạp.

Không áp dụng Design Pattern chỉ để tăng số lượng class. Mỗi pattern phải giải quyết được một vấn đề cụ thể.

## 10. Thiết kế cơ sở dữ liệu PostgreSQL + PostGIS

Thiết kế ERD, migration và data dictionary cho các bảng:

### Nhóm hệ thống

- users
- roles
- user_roles
- refresh_tokens
- audit_logs
- idempotency_keys

### Nhóm dữ liệu nghiên cứu

- study_areas
- data_sources
- dataset_versions
- dataset_files

### Nhóm Hazard

- landslide_events
- rainfall_records
- model_runs
- model_metrics
- hazard_layers

### Nhóm Population và Shelter

- population_areas
- population_groups
- shelters

### Nhóm Evacuation

- road_nodes
- road_edges
- road_edge_hazards
- evacuation_plans
- evacuation_routes
- shelter_allocations

### Nhóm Simulation

- scenarios
- scenario_road_closures
- scenario_shelters
- simulation_runs
- simulation_jobs
- experiment_results

Có thể điều chỉnh hoặc hợp nhất bảng nếu cần. Không tạo tất cả bảng ngay từ đầu khi chưa triển khai nghiệp vụ tương ứng.

Yêu cầu database:

- Sử dụng Flyway làm nguồn quản lý schema chính thức.
- Không sử dụng Hibernate ddl-auto=update trong production.
- Sử dụng Primary Key, Foreign Key, Unique Constraint và Check Constraint phù hợp.
- Thiết kế GiST Index cho dữ liệu geometry.
- Thiết kế composite index theo truy vấn thực tế.
- Sử dụng EXPLAIN ANALYZE để đánh giá truy vấn quan trọng.
- Quản lý created_at, updated_at và version khi phù hợp.
- Lưu thời gian theo UTC, hiển thị Asia/Ho_Chi_Minh.
- Không sử dụng kiểu float cho số lượng dân cư hoặc sức chứa.
- Sử dụng Optimistic Locking cho các bản ghi cần cập nhật đồng thời.
- Sử dụng Pessimistic Locking khi có cấp phát sức chứa thực tế.
- Không để một lần mô phỏng thay đổi sức chứa thật của điểm trú.
- Dữ liệu của mỗi lần mô phỏng phải độc lập và có thể tái lập.

Các kiểu dữ liệu không gian:

- Geometry(Point, 4326).
- Geometry(LineString, 4326).
- Geometry(MultiPolygon, 4326).

Hệ tọa độ:

- EPSG:4326: Trao đổi dữ liệu và lưu geometry theo quy ước chung.
- EPSG:32648: Phân tích khoảng cách, diện tích và dữ liệu địa hình khi phù hợp.
- EPSG:3857: Hiển thị bản đồ web.

Không tính khoảng cách theo mét bằng tọa độ kinh độ/vĩ độ trực tiếp. Sử dụng geography hoặc hệ tọa độ chiếu phù hợp.

Cần nghiên cứu và áp dụng các hàm PostGIS:

ST_Intersects, ST_DWithin, ST_Distance, ST_Contains, ST_Intersection, ST_Transform, ST_Length, ST_Buffer, ST_AsGeoJSON, ST_IsValid và KNN Search.

## 11. Dữ liệu nghiên cứu

Ưu tiên xây dựng bộ dữ liệu riêng cho xã Bát Xát.

Nguồn dữ liệu dự kiến:

- Ranh giới hành chính xã Bát Xát mới.
- SRTM hoặc Copernicus DEM 30 m.
- Độ dốc.
- Hướng dốc.
- Độ cong địa hình.
- Địa chất.
- Thổ nhưỡng.
- Sentinel-2 hoặc ESA WorldCover.
- Mạng lưới sông suối.
- Khoảng cách đến sông.
- Khoảng cách đến đường.
- OpenStreetMap.
- Kiểm kê sạt lở lịch sử.
- Ảnh viễn thám trước và sau sự kiện thiên tai.
- Dữ liệu lượng mưa thực đo nếu tiếp cận được.
- NASA GPM IMERG.
- ERA5-Land hoặc SMAP.
- Google Open Buildings.
- Dữ liệu dân cư theo khu vực.
- Danh sách điểm sơ tán tiềm năng.
- Sức chứa điểm sơ tán có căn cứ.

Mỗi bộ dữ liệu cần có metadata gồm:

- Nguồn.
- URL hoặc tài liệu gốc.
- Ngày thu thập.
- Phạm vi không gian.
- Phạm vi thời gian.
- Độ phân giải gốc.
- Hệ tọa độ.
- Giấy phép sử dụng.
- Phiên bản dữ liệu.
- Phương pháp tiền xử lý.
- Mức độ tin cậy.
- Các hạn chế.

Không sử dụng dữ liệu giả như dữ liệu thực tế.

Tách dữ liệu thực tế, dữ liệu ước tính và dữ liệu mô phỏng.

Google Open Buildings không được coi là nguồn số nhân khẩu trực tiếp.

DEM 30 m không đồng nghĩa dữ liệu mưa và độ ẩm đất có độ phân giải thực tế 30 m sau khi resampling.

Nếu chưa có dataset, xây dựng interface và fixture minh họa có nhãn SIMULATED, đồng thời lập danh sách nguồn cần thu thập. Không tạo ra kết quả học máy giả để báo cáo.

Nếu số lượng mẫu sạt lở trong xã quá ít, ưu tiên bổ sung từ viễn thám, hồ sơ địa phương và khảo sát. Chỉ xem xét mở rộng vùng huấn luyện sau khi có đánh giá tính tương đồng và được người phụ trách nghiên cứu đồng ý.

## 12. Python GIS và Machine Learning Engine

Tổ chức Python theo các nhóm chức năng:

- ingestion/
- preprocessing/
- gis/
- hydrology/
- dataset/
- models/
- training/
- evaluation/
- prediction/
- road_network/
- export/
- pipelines/
- tests/
- configs/

Xây dựng các pipeline:

- prepare_data
- build_dataset
- train_models
- evaluate_models
- generate_susceptibility_map
- generate_rainfall_scenarios
- build_road_graph
- calculate_edge_exposure
- publish_results

Pipeline xử lý gồm:

1. Thu thập dữ liệu.
2. Kiểm tra chất lượng.
3. Chuẩn hóa hệ tọa độ.
4. Cắt theo phạm vi nghiên cứu.
5. Đồng bộ raster grid, extent, resolution và NoData.
6. Xây dựng các lớp yếu tố ảnh hưởng.
7. Làm sạch kiểm kê sạt lở.
8. Xây dựng mẫu nền có căn cứ.
9. Trích xuất đặc trưng.
10. Phân chia tập dữ liệu theo không gian.
11. Huấn luyện mô hình.
12. Kiểm định.
13. So sánh mô hình.
14. Tạo bản đồ.
15. Xuất kết quả.
16. Nhập kết quả vào hệ thống.

Sử dụng Logistic Regression làm mô hình đối chứng và Random Forest làm mô hình ưu tiên nghiên cứu. XGBoost là phương pháp mở rộng.

Không mặc định Random Forest là mô hình tốt nhất trước khi có kết quả thực nghiệm.

Các chỉ số đánh giá:

- ROC-AUC.
- PR-AUC hoặc Average Precision.
- Precision.
- Recall.
- F1-score.
- Confusion Matrix.
- Feature Importance hoặc phương pháp giải thích phù hợp.

Sử dụng Spatial Cross-Validation khi dữ liệu cho phép.

Không chia ngẫu nhiên các pixel thuộc cùng một cụm sạt lở vào cả tập train và test. Không thực hiện oversampling trước khi chia tập dữ liệu. Các bước preprocessing và tuning phải được thực hiện đúng trong quy trình kiểm định để tránh data leakage.

Không cam kết AUC hoặc F1-score đạt một tỷ lệ cụ thể khi chưa có dữ liệu.

## 13. Mô hình đánh giá nhạy cảm và nguy cơ sạt lở

Thiết kế hai lớp đánh giá:

Lớp 1: Landslide Susceptibility.

Sử dụng các yếu tố địa hình, địa chất, thổ nhưỡng, lớp phủ, khoảng cách sông, đường và kiểm kê sạt lở để xây dựng bản đồ nhạy cảm theo không gian.

Lớp 2: Scenario-based Hazard Assessment.

Sử dụng kết quả nhạy cảm kết hợp các đặc trưng khí tượng – thủy văn:

- Lượng mưa 24 giờ.
- Lượng mưa 72 giờ.
- Mưa tích lũy trước sự kiện.
- Độ ẩm đất.
- Các đặc trưng mưa khác nếu có căn cứ.

Xây dựng các kịch bản mưa và lớp nguy cơ tương đối tương ứng.

Nếu không có dữ liệu sự kiện sạt lở có thời gian đầy đủ, không được gọi kết quả là xác suất xảy ra sạt lở theo thời gian đã được kiểm chứng.

Có thể sử dụng ma trận kết hợp mức nhạy cảm và tác nhân mưa trong phạm vi mô phỏng, nhưng phải công bố rõ giả định, phương pháp và độ bất định.

Nếu đủ dữ liệu không gian – thời gian, mới xem xét mô hình học máy có biến mưa theo sự kiện.

Không cam kết dự báo sạt lở thời gian thực trong phạm vi nguyên mẫu.

## 14. Tích hợp Python với Java

Ưu tiên Batch Processing trong phiên bản đầu tiên.

Python đảm nhiệm:

- Tiền xử lý GIS.
- Xây dựng dataset.
- Huấn luyện và kiểm định học máy.
- Xuất GeoTIFF.
- Xuất bản đồ hiển thị.
- Xây dựng đồ thị OSM.
- Tính chỉ số phơi nhiễm của đoạn đường.
- Xuất metadata và kết quả mô hình.

Java đảm nhiệm:

- Quản lý phiên bản dữ liệu.
- Quản lý bản đồ.
- Truy xuất kết quả PostGIS.
- Điều phối nghiệp vụ.
- Tính toán định tuyến.
- Phân bổ dân cư.
- Mô phỏng.
- Cung cấp API.

Kết quả trao đổi sử dụng:

- GeoTIFF cho raster.
- GeoPackage hoặc GeoJSON cho vector.
- Parquet/CSV cho dataset.
- JSON cho metadata.
- PostgreSQL/PostGIS cho dữ liệu đã nhập.
- JSON Schema cho hợp đồng trao đổi.

Mỗi kết quả công bố phải xác định được dataset_version, model_version, hazard_layer_version, processing_config và thời điểm tạo.

Xây dựng quy trình validate và publish dữ liệu có khả năng tránh nhập trùng.

FastAPI, Spring RestClient và Resilience4j chỉ triển khai nếu phát sinh nhu cầu Java gọi Python trực tiếp.

## 15. Thuật toán đồ thị và định tuyến

Sử dụng OSMnx để thu thập mạng đường và xây dựng đồ thị.

Mô hình đồ thị G = (V, E):

- V là tập đỉnh.
- E là tập cạnh.
- Mỗi cạnh có chiều dài, loại đường, độ dốc, thời gian di chuyển, trạng thái tiếp cận và mức phơi nhiễm.

Yêu cầu:

- Hỗ trợ đồ thị có hướng và cạnh song song nếu mạng đường yêu cầu.
- Kiểm tra tính liên thông.
- Kiểm tra lỗi topology.
- Xử lý hướng đi và quyền tiếp cận đường.
- Kết nối dân cư và điểm trú với đồ thị có kiểm tra khoảng cách và tính khả thi.
- Không mặc định đỉnh gần nhất theo đường chim bay luôn có thể tiếp cận.
- Giữ dữ liệu graph version.
- Không truy vấn database trong từng bước lặp của Dijkstra.
- Tải đồ thị vào bộ nhớ dưới dạng adjacency list hoặc cấu trúc phù hợp.
- Sử dụng PriorityQueue.
- Sử dụng immutable graph snapshot.
- Trọng số theo kịch bản không được làm thay đổi đồ thị dùng chung.

Triển khai:

- Dijkstra theo khoảng cách.
- Dijkstra theo thời gian.
- Dijkstra đa tiêu chí.
- A\* nếu đủ thời gian.

Sử dụng JGraphT làm thư viện triển khai hoặc phương pháp đối chứng cho thuật toán tự viết.

Nếu triển khai A\*, cần đảm bảo heuristic phù hợp với hàm chi phí và không đánh giá vượt quá chi phí tối ưu khi yêu cầu bảo đảm tính tối ưu.

Phương thức di chuyển mặc định: đi bộ, cần có cấu hình và giả định thời gian di chuyển rõ ràng.

## 16. Hàm chi phí đa tiêu chí

Đề xuất hàm chi phí cạnh:

C(e) = alpha × T(e)/T_ref + beta × E(e)/E_ref.

Trong đó:

- T(e): Thời gian đi qua đoạn đường.
- E(e): Chỉ số phơi nhiễm sạt lở tương đối.
- T_ref và E_ref: Giá trị tham chiếu chuẩn hóa dương và được xác định nhất quán.
- alpha và beta: Trọng số.
- alpha + beta = 1.
- alpha và beta không âm.

Chỉ số phơi nhiễm có thể được tính bằng tổng chiều dài đoạn đường nằm trong từng ô raster nhân với điểm nguy cơ tương đối tại ô đó.

Không sử dụng trung bình nguy cơ của cạnh làm chi phí cộng dồn nếu điều đó tạo sai lệch theo cách chia đoạn đường.

Độ dốc và loại đường có thể tham gia ước tính thời gian di chuyển.

Tránh tính trùng cùng một yếu tố nhiều lần trong hàm chi phí.

Đoạn đường bị xác định đóng hoặc không thể đi qua phải được loại khỏi tập cạnh khả dụng.

Dữ liệu nguy cơ bị thiếu không được mặc định là an toàn.

Xây dựng các bộ trọng số để phân tích độ nhạy. AHP chỉ sử dụng nếu có cơ sở tham vấn chuyên gia.

Không khẳng định một bộ trọng số là tốt nhất trước khi thực nghiệm.

## 17. Phân bổ dân cư theo sức chứa

Tách bài toán định tuyến và phân bổ dân cư thành hai thành phần.

Routing Engine:

- Tính chi phí từ khu dân cư tới các điểm trú khả dụng.
- Trả về tuyến đường và các chỉ số liên quan.

Allocation Engine:

- Phân bổ dân cư dựa trên nhu cầu, sức chứa, khả năng tiếp cận và chi phí định tuyến.
- Không phân bổ vượt sức chứa.
- Không phân bổ vào điểm trú không khả dụng.
- Không phân bổ nếu không có tuyến tiếp cận khả thi.
- Báo cáo số người chưa thể bố trí.
- Ưu tiên giảm số người chưa được bố trí, sau đó mới xem xét giảm tổng chi phí.

Triển khai Greedy Allocation trước.

Nếu đủ thời gian, phát triển Minimum Cost Flow và so sánh với Greedy Allocation.

Phân biệt rõ heuristic với thuật toán tối ưu toàn cục.

Không khẳng định Minimum Cost Flow giải quyết tắc nghẽn giao thông hoặc sức chứa đoạn đường nếu mô hình chưa có các ràng buộc này.

## 18. REST API

Sử dụng RESTful API có version:

/api/v1/

Các nhóm API:

- /auth
- /users
- /study-areas
- /data-sources
- /datasets
- /hazards/layers
- /hazards/query
- /models
- /models/{id}/metrics
- /population-areas
- /shelters
- /roads
- /routing/calculate
- /routing/compare
- /evacuation/plans
- /scenarios
- /simulations
- /experiments
- /dashboard

Yêu cầu:

- Request DTO.
- Response DTO.
- Bean Validation.
- Pagination khi cần.
- Filtering và Sorting.
- Bounding Box Query cho dữ liệu không gian.
- Global Exception Handler.
- HTTP Status Code đúng ngữ nghĩa.
- Error Code nhất quán.
- OpenAPI Documentation.
- Không để lộ stack trace hoặc thông tin nội bộ.
- Kiểm soát quyền truy cập theo vai trò và tài nguyên.

Các trạng thái nghiệp vụ cần xử lý:

- NO_FEASIBLE_ROUTE.
- INSUFFICIENT_CAPACITY.
- MISSING_HAZARD_DATA.
- UNVERIFIED_SHELTER.
- INVALID_SCENARIO.
- DATASET_NOT_READY.
- SIMULATION_FAILED.

Tuyến đường được trả về dưới dạng GeoJSON cùng khoảng cách, thời gian ước tính, chỉ số phơi nhiễm, thuật toán sử dụng, kịch bản và phiên bản dữ liệu.

## 19. Redis, Caffeine và Performance Engineering

Sử dụng Caffeine cho:

- Graph snapshot trong JVM.
- Dữ liệu tính toán thường xuyên.
- Metadata đọc nhiều.

Sử dụng Redis khi cần:

- Cache kết quả định tuyến.
- Cache thống kê.
- Rate Limiting.
- Idempotency hỗ trợ nếu phù hợp, nhưng vẫn cần cơ chế lưu trạng thái bền vững cho nghiệp vụ quan trọng.
- Pub/Sub nếu nhiều instance.

Cache key định tuyến phải bao gồm:

- Graph version.
- Hazard layer version.
- Scenario version.
- Origin.
- Destination.
- Algorithm.
- Travel mode.
- Routing weights.
- Các phiên bản cấu hình ảnh hưởng đến kết quả.

Thiết kế TTL, maximum cache size và invalidation.

Không trả kết quả cũ khi dữ liệu nguy cơ hoặc trạng thái đường thay đổi.

Chỉ triển khai cache sau khi có phiên bản chức năng hoạt động và có cơ sở đánh giá hiệu năng.

Đo hiệu năng trước và sau tối ưu.

## 20. Domain Events

Xây dựng các Domain Event phù hợp:

- DatasetImportedEvent.
- HazardLayerPublishedEvent.
- RoadNetworkUpdatedEvent.
- RoadClosureUpdatedEvent.
- ShelterCapacityChangedEvent.
- ScenarioCreatedEvent.
- SimulationCompletedEvent.
- EvacuationPlanGeneratedEvent.

Sử dụng Spring Modulith Events hoặc Spring Application Events phù hợp với yêu cầu giao dịch.

Có thể sử dụng Event Publication Registry cho sự kiện cần theo dõi và xử lý lại.

Các listener phải có khả năng xử lý lặp an toàn.

Không sử dụng event cho mọi thao tác CRUD.

Không sử dụng Redis Pub/Sub làm hàng đợi bền vững cho các tác vụ bắt buộc phải xử lý thành công.

## 21. Background Job Processing và Concurrency

Các tác vụ mô phỏng quy mô lớn được xử lý bất đồng bộ khi cần.

Luồng:

1. Frontend gửi yêu cầu.
2. Backend xác thực và kiểm tra dữ liệu.
3. Tạo Simulation Job.
4. Trả HTTP 202 Accepted cùng Job ID.
5. Worker xử lý trong bounded thread pool.
6. Cập nhật tiến trình.
7. Lưu kết quả vào PostgreSQL.
8. Frontend truy vấn trạng thái hoặc nhận cập nhật qua WebSocket.

Trạng thái Job:

- PENDING.
- RUNNING.
- COMPLETED.
- FAILED.
- CANCELLED.

Yêu cầu:

- Job status persistence.
- Idempotency Key.
- Retry có giới hạn.
- Job Recovery.
- Timeout phù hợp.
- Kiểm soát số tác vụ đồng thời.
- Xử lý lỗi rõ ràng.
- Không mở transaction database trong toàn bộ thời gian tính toán dài.
- Không chia sẻ graph mutable giữa các thread.
- Kiểm tra race condition.

Ưu tiên REST polling trong phiên bản đầu tiên. WebSocket/STOMP chỉ bổ sung khi cần hiển thị tiến trình trực tuyến.

Virtual Threads phù hợp cho tác vụ chờ I/O, không mặc định tăng tốc thuật toán CPU-bound.

## 22. Security và phân quyền

Giai đoạn đầu sử dụng ba vai trò:

- ADMIN.
- RESEARCHER.
- VIEWER.

ADMIN:

- Quản lý tài khoản.
- Quản lý dữ liệu.
- Quản lý cấu hình.
- Quản lý mô hình.
- Quản lý hệ thống.

RESEARCHER:

- Nhập dữ liệu được cấp quyền.
- Tạo kịch bản.
- Chạy mô phỏng.
- Xem và phân tích kết quả.
- Quản lý thực nghiệm.

VIEWER:

- Xem bản đồ công khai.
- Tra cứu dữ liệu được phép công bố.
- Xem kết quả nghiên cứu công khai.

Yêu cầu:

- Spring Security.
- JWT.
- Password Encoding.
- Resource Ownership.
- Authorization ở cấp API và Use Case phù hợp.
- Rate Limiting cho tác vụ tốn tài nguyên.
- Audit Log cho thay đổi dữ liệu quan trọng.
- Không công khai dữ liệu cá nhân của người dân.
- Không đưa secret vào Git.
- Không công khai database, Redis hoặc Python Service trực tiếp ra Internet.
- Giới hạn quyền truy cập Actuator và monitoring endpoint.

## 23. Cloudflare R2 và lưu trữ dữ liệu

Sử dụng Object Storage cho:

- GeoTIFF.
- Ảnh bản đồ.
- Map tiles.
- Dataset.
- Model artifacts.
- Kết quả thực nghiệm.
- Báo cáo nghiên cứu.

Dữ liệu công khai và dữ liệu riêng tư phải được phân tách bằng bucket hoặc access policy.

Sử dụng Presigned URL nếu phù hợp.

Backend lưu metadata, checksum, object key, file size, content type, nguồn và quyền truy cập.

Kiểm tra định dạng, kích thước và tính hợp lệ của file upload.

Không sử dụng file model Joblib hoặc Pickle từ nguồn không đáng tin cậy.

Giai đoạn đầu có thể dùng Local Storage Adapter. Sau đó bổ sung R2 Storage Adapter để tránh phụ thuộc cloud trong quá trình phát triển.

## 24. Frontend WebGIS

Thiết kế giao diện theo phong cách Geospatial Decision Support Dashboard.

Yêu cầu:

- Chuyên nghiệp.
- Hiện đại.
- Dễ sử dụng.
- Ưu tiên bản đồ làm trung tâm.
- Responsive.
- Có loading, empty state và error state.
- Có chú giải bản đồ.
- Có thông tin nguồn dữ liệu và phiên bản.
- Phân biệt rõ dữ liệu thực tế và dữ liệu mô phỏng.

Các màn hình:

- Trang giới thiệu dự án.
- Dashboard.
- Bản đồ nhạy cảm sạt lở.
- Bản đồ nguy cơ theo kịch bản.
- Quản lý dân cư.
- Quản lý điểm sơ tán.
- Định tuyến sơ tán.
- Phân bổ dân cư.
- Mô phỏng kịch bản.
- Kết quả thực nghiệm.
- Quản lý nguồn dữ liệu.
- Quản lý tài khoản.

Các lớp bản đồ:

- Ranh giới hành chính.
- Địa hình.
- Nhạy cảm sạt lở.
- Nguy cơ theo kịch bản.
- Mạng giao thông.
- Sông suối.
- Dân cư.
- Điểm sơ tán.
- Đường bị gián đoạn.
- Tuyến đường đề xuất.
- Tuyến đường đối chứng.
- Tuyến đường thay thế nếu có.

Tổ chức frontend theo app/, features/, components/, services/, hooks/, types/, lib/ và stores/ nếu cần.

Không sử dụng dữ liệu mock mà không ghi rõ trạng thái minh họa.

## 25. Thiết kế kịch bản nghiên cứu

Xây dựng tối thiểu ba kịch bản mưa có cơ sở chuyên môn:

- KB01: Kịch bản mưa ở mức thấp hơn.
- KB02: Kịch bản mưa lớn.
- KB03: Kịch bản mưa cực đoan.

Các tình huống bổ sung:

- Một số đoạn đường bị chia cắt.
- Điểm sơ tán không khả dụng.
- Điểm sơ tán không đủ sức chứa.
- Nhiều khu vực dân cư mất kết nối giao thông.
- Thay đổi trọng số thời gian và phơi nhiễm.

Các giá trị mưa cụ thể phải được xác định từ dữ liệu, giả định có căn cứ hoặc tham vấn chuyên môn.

Không tự đặt ngưỡng mưa rồi coi đó là ngưỡng cảnh báo sạt lở chính thức.

Không đưa mất kết nối Internet vào kịch bản bắt buộc.

## 26. Thực nghiệm khoa học

Tách quá trình thực nghiệm khỏi chức năng demo phần mềm.

Các thực nghiệm:

- E01: So sánh Logistic Regression và Random Forest.
- E02: Kiểm định theo không gian.
- E03: Đánh giá sự thay đổi nguy cơ theo kịch bản mưa.
- E04: So sánh Dijkstra khoảng cách và Dijkstra đa tiêu chí.
- E05: Phân tích độ nhạy trọng số.
- E06: Đánh giá phân bổ dân cư theo sức chứa.
- E07: Đánh giá tác động của đường bị gián đoạn.
- E08: Benchmark thuật toán và API.

Các chỉ số:

- ROC-AUC.
- PR-AUC.
- Precision.
- Recall.
- F1-score.
- Khoảng cách tuyến đường.
- Thời gian tiếp cận ước tính.
- Chỉ số phơi nhiễm tương đối.
- Tỷ lệ dân cư được bố trí.
- Số người chưa được bố trí.
- Tỷ lệ khu dân cư còn tuyến khả thi.
- Thời gian tính toán thuật toán.
- API response time.
- JVM heap usage nếu cần.

So sánh các phương pháp trong cùng điều kiện đầu vào.

Không chỉ lựa chọn trường hợp có kết quả tốt.

Không tạo số liệu thực nghiệm giả.

Lưu random seed, cấu hình, phiên bản dataset, model, graph và code commit để tái lập kết quả.

Xuất kết quả dạng CSV/JSON, bản đồ, biểu đồ và bảng đối chứng phục vụ khóa luận.

## 27. Testing

Xây dựng hệ thống kiểm thử từ đầu, không đợi hoàn thành dự án.

Unit Test:

- Dijkstra.
- Edge Cost Calculator.
- Routing Weights.
- Exposure Score.
- Shelter Capacity.
- Greedy Allocation.
- Minimum Cost Flow nếu có.
- Domain Policy.
- Job State Transition.

Integration Test:

- PostgreSQL/PostGIS.
- Flyway migration.
- Spatial Query.
- REST API.
- Authentication và Authorization.
- Idempotency.
- Optimistic Locking.
- Domain Events.
- Cache Invalidation.
- Data Import.
- Job Recovery.

Architecture Test:

- Module Boundary.
- Circular Dependency.
- Domain Dependency Rules.
- Public Module API.
- Hexagonal Architecture Rules.

Các trường hợp biên bắt buộc:

- Không tồn tại đường đi.
- Đồ thị không liên thông.
- Trọng số không hợp lệ.
- Điểm trú đã đầy.
- Không đủ tổng sức chứa.
- Đường bị gián đoạn.
- Dữ liệu nguy cơ bị thiếu.
- Điểm trú chưa được xác minh.
- Request trùng lặp.
- Hai tác vụ mô phỏng chạy đồng thời.
- Dataset hoặc graph thay đổi phiên bản.
- Tác vụ bị gián đoạn giữa chừng.

Test bằng dữ liệu giả lập phải được ghi rõ là fixture.

Không đặt số lượng test làm mục tiêu hình thức. Ưu tiên chất lượng kiểm thử các nghiệp vụ quan trọng.

## 28. Observability

Tích hợp:

- SLF4J.
- Logback.
- Structured Logging nếu phù hợp.
- Correlation ID.
- Spring Boot Actuator.
- Micrometer.

Theo dõi:

- Health.
- HTTP response time.
- JVM memory.
- Thread Pool.
- Database Connection Pool.
- Cache Hit/Miss.
- Thời gian tính toán định tuyến.
- Thời gian mô phỏng.
- Số Job lỗi.

Prometheus và Grafana là phần mở rộng khi cần.

Không ghi thông tin nhạy cảm, JWT, mật khẩu, API key hoặc dữ liệu cá nhân vào log.

## 29. DevOps và Deployment

Môi trường development:

- Spring Boot.
- PostgreSQL/PostGIS.
- Redis nếu đã được sử dụng.
- Next.js.
- Python virtual environment.
- Docker Compose.

Môi trường production dự kiến:

- Java Backend trên AWS EC2 hoặc VPS Ubuntu.
- PostgreSQL/PostGIS trong mạng nội bộ.
- Redis trong mạng nội bộ nếu cần.
- Nginx Reverse Proxy.
- HTTPS.
- Frontend trên Vercel hoặc Docker.
- Cloudflare R2 cho object storage.
- Python GIS/ML chạy trên môi trường nghiên cứu hoặc worker riêng.

CI/CD:

- GitHub Actions.
- Maven Build.
- Java Tests.
- Python Tests.
- Frontend Type Check và Build.
- Docker Build.
- GHCR.
- Deployment theo môi trường.
- Secret Management.

Cần có quy trình backup và restore PostgreSQL, phiên bản dữ liệu, migration và model artifacts.

Sử dụng health check và hướng dẫn rollback phù hợp.

Không triển khai công khai nếu chưa có cấu hình bảo mật, phân quyền và quản lý secret cơ bản.

## 30. Tài liệu dự án

Tạo và duy trì các tài liệu:

- README.md.
- AGENTS.md.
- docs/PROJECT_OVERVIEW\.md.
- docs/REQUIREMENTS.md.
- docs/ARCHITECTURE.md.
- docs/TECH_STACK.md.
- docs/DATABASE_DESIGN.md.
- docs/DATASET_SPECIFICATION.md.
- docs/ML_PIPELINE.md.
- docs/ROUTING_ALGORITHM.md.
- docs/ALLOCATION_ALGORITHM.md.
- docs/API_SPECIFICATION.md.
- docs/TESTING_STRATEGY.md.
- docs/DEPLOYMENT.md.
- docs/ROADMAP.md.
- docs/TASKS.md.
- docs/PROJECT_STATUS.md.
- docs/RESEARCH_LIMITATIONS.md.
- docs/adr/.

ADR – Architecture Decision Record cần ghi lại các quyết định quan trọng:

- Vì sao sử dụng Modular Monolith.
- Vì sao lựa chọn Spring Modulith.
- Vì sao áp dụng Hexagonal Architecture.
- Vì sao sử dụng PostgreSQL/PostGIS.
- Vì sao Java xử lý thuật toán đồ thị.
- Vì sao Python xử lý GIS và học máy.
- Vì sao sử dụng Batch Processing trước FastAPI.
- Vì sao dùng Caffeine trước khi mở rộng Redis.
- Vì sao giới hạn nguyên mẫu ở mô phỏng.
- Vì sao chưa triển khai offline và dự báo thời gian thực.

Tài liệu phải cập nhật theo trạng thái thực tế của dự án, không mô tả chức năng chưa tồn tại như đã hoàn thành.

## 31. Lộ trình triển khai dự án

### Phase 0 – Research & Planning

- Đọc tài liệu đề tài.
- Kiểm tra repository hiện tại.
- Xác định phạm vi và yêu cầu.
- Phân tích rủi ro dữ liệu.
- Thiết kế kiến trúc.
- Thiết kế module boundaries.
- Thiết kế database sơ bộ.
- Tạo ROADMAP.md.
- Tạo TASKS.md.
- Tạo PROJECT_STATUS.md.
- Xác định tiêu chí nghiệm thu.

### Phase 1 – Project Foundation

- Khởi tạo Monorepo.
- Khởi tạo Spring Boot.
- Cấu hình Spring Modulith.
- Thiết lập Hexagonal Architecture.
- Khởi tạo Next.js.
- Khởi tạo Python Environment.
- Cấu hình PostgreSQL/PostGIS.
- Cấu hình Flyway.
- Cấu hình Docker Compose.
- Tạo health endpoint.
- Tạo architecture test.
- Kết nối Frontend với Backend.
- Kiểm tra build toàn bộ hệ thống.

### Phase 2 – GIS Data Foundation

- Xây dựng module quản lý dữ liệu.
- Thiết kế metadata.
- Nhập ranh giới hành chính.
- Nhập dữ liệu DEM.
- Xây dựng pipeline xử lý GIS.
- Nhập mạng đường OSM.
- Xây dựng đồ thị.
- Hiển thị lớp dữ liệu đầu tiên trên WebGIS.

### Phase 3 – Machine Learning & Hazard Module

- Làm sạch kiểm kê sạt lở.
- Xây dựng dataset.
- Phân tích EDA.
- Phân tích mưa.
- Kiểm định dữ liệu.
- Huấn luyện Logistic Regression.
- Huấn luyện Random Forest.
- Đánh giá mô hình.
- Xây dựng bản đồ nhạy cảm.
- Xây dựng các lớp nguy cơ theo kịch bản.
- Tích hợp kết quả Python vào Java.

Nếu dữ liệu chưa đủ, báo cáo rõ blocker và triển khai phần mềm bằng lớp dữ liệu mô phỏng có nhãn. Không tuyên bố hoàn thành mục tiêu học máy khi chưa có kiểm định thật.

### Phase 4 – Population & Shelter Module

- Thiết kế database.
- Xây dựng API dân cư.
- Xây dựng API điểm sơ tán.
- Quản lý sức chứa.
- Quản lý trạng thái xác minh.
- Spatial Query.
- Kết nối với đồ thị.
- Sàng lọc điểm trú.
- Hiển thị trên WebGIS.
- Viết test.

### Phase 5 – Routing Engine

- Xây dựng graph domain.
- Xây dựng graph loader.
- Triển khai Dijkstra.
- Xây dựng Edge Cost Calculator.
- Xây dựng Weighted Sum.
- Tích hợp dữ liệu nguy cơ.
- Xử lý đường bị gián đoạn.
- Xây dựng Routing API.
- So sánh định tuyến.
- Viết Unit Test và Benchmark ban đầu.

### Phase 6 – Allocation Engine

- Xây dựng ma trận chi phí tiếp cận.
- Xây dựng ràng buộc sức chứa.
- Triển khai Greedy Allocation.
- Xử lý dân cư chưa được bố trí.
- Tạo Evacuation Plan.
- Viết Allocation API.
- Kiểm thử các trường hợp thiếu sức chứa.
- Mở rộng Minimum Cost Flow nếu khả thi.

### Phase 7 – Scenario Simulation

- Xây dựng Scenario Module.
- Quản lý road closure.
- Quản lý trạng thái điểm trú theo kịch bản.
- Tích hợp Hazard, Shelter và Evacuation.
- Xây dựng Simulation Job nếu cần.
- Xây dựng trạng thái tiến trình.
- Lưu kết quả.
- Thực hiện các bài toán mô phỏng.
- Xây dựng dashboard thực nghiệm.

### Phase 8 – Security & Advanced Backend

- Spring Security và JWT.
- RBAC.
- Resource Ownership.
- Idempotency.
- Transaction Management.
- Optimistic Locking.
- Audit Log.
- Domain Events.
- Caffeine Cache.
- Redis và Rate Limiting nếu cần.
- Bounded Thread Pool.
- Job Recovery.
- WebSocket/STOMP nếu có nhu cầu.

Các yêu cầu bảo mật và tính nhất quán cần được áp dụng ngay khi phát triển chức năng tương ứng, không chờ toàn bộ đến Phase 8.

### Phase 9 – WebGIS Integration

- Hoàn thiện giao diện.
- Tích hợp bốn mô-đun.
- Hiển thị bản đồ nguy cơ.
- Hiển thị dân cư và điểm sơ tán.
- Hiển thị phương án định tuyến.
- Hiển thị kết quả phân bổ.
- Hiển thị kịch bản.
- Hiển thị biểu đồ đối chứng.
- Hoàn thiện loading/error state.
- Kiểm thử luồng nghiệp vụ hoàn chỉnh.

### Phase 10 – Research Evaluation & Optimization

- Chạy thực nghiệm khoa học.
- So sánh mô hình học máy.
- So sánh thuật toán định tuyến.
- Đánh giá phương pháp phân bổ.
- Phân tích độ nhạy.
- Benchmark.
- Tối ưu truy vấn PostGIS.
- Tối ưu graph loading.
- Đánh giá cache.
- Ghi nhận các hạn chế.

### Phase 11 – Deployment & Thesis Release

- Hoàn thành Unit Test.
- Hoàn thành Integration Test.
- Architecture Test.
- Build Docker Image.
- Thiết lập CI/CD.
- Triển khai demo.
- Hoàn thiện tài liệu.
- Xuất bản đồ và báo cáo thực nghiệm.
- Chuẩn bị video demo.
- Đóng phiên bản V1.0 phục vụ khóa luận.

## 32. Mốc tiến độ dự kiến

- Tháng 12/2026: Chốt kiến trúc, yêu cầu, dữ liệu và khởi tạo dự án.
- Trước 10/01/2027: Đánh giá tính khả thi của dữ liệu sạt lở.
- Trước 24/01/2027: Hoàn thiện dataset ban đầu nếu dữ liệu đáp ứng.
- Trước 14/02/2027: Hoàn thành mô hình học máy và bản đồ nhạy cảm nếu đủ điều kiện kiểm định.
- Trước 28/02/2027: Hoàn thiện thuật toán định tuyến và phân bổ.
- Trước 07/03/2027: Tích hợp bốn mô-đun WebGIS.
- Trước 15/03/2027: Hoàn thành thực nghiệm chính.
- Trước 31/03/2027: Hoàn thiện nguyên mẫu, kiểm thử và triển khai demo.
- Tháng 04/2027: Hoàn thiện báo cáo khóa luận, slide và chuẩn bị bảo vệ.

Backend, Frontend và Python có thể được phát triển song song khi các hợp đồng dữ liệu đã được xác định.

Nếu có vấn đề dữ liệu ảnh hưởng đến tiến độ, báo cáo ngay trong PROJECT_STATUS.md và đề xuất phương án điều chỉnh.

## 33. Phân loại mức độ ưu tiên

P0 – Bắt buộc:

- PostgreSQL/PostGIS.
- Spring Boot.
- Spring Modulith và kiểm thử kiến trúc.
- GIS Data Pipeline.
- Dataset nghiên cứu.
- Logistic Regression và Random Forest nếu dữ liệu đáp ứng.
- Bản đồ nhạy cảm sạt lở.
- Kịch bản mưa.
- Quản lý dân cư và điểm trú.
- Dijkstra đa tiêu chí.
- Phân bổ dân cư theo sức chứa.
- WebGIS bốn mô-đun.
- Kiểm thử.
- Thực nghiệm và báo cáo.

P1 – Nâng cao:

- Hexagonal Architecture chuyên sâu ở nghiệp vụ cốt lõi.
- Domain Events.
- Caffeine Cache.
- Redis Rate Limiting.
- Idempotency.
- Optimistic Locking.
- Background Jobs.
- Cloudflare R2.
- Testcontainers.
- Actuator và Micrometer.
- CI/CD.
- Benchmark.

P2 – Mở rộng khi đủ thời gian:

- A\*.
- XGBoost.
- Minimum Cost Flow.
- WebSocket/STOMP.
- Redis Pub/Sub.
- ShedLock.
- Spring Batch.
- FastAPI.
- Resilience4j.
- Prometheus/Grafana.
- Google Sign-In.
- CQRS nâng cao.

Ngoài phạm vi bắt buộc:

- Microservices.
- Kafka.
- Kubernetes.
- Event Sourcing.
- Dự báo thiên tai thời gian thực.
- Hoạt động ngoại tuyến.
- Ứng dụng mobile độc lập.
- IoT quan trắc.
- Deep Learning chuyên sâu.
- Điều phối sơ tán thực tế quy mô lớn.

Không để các chức năng P2 làm chậm P0.

## 34. Quy tắc làm việc dành cho Codex

Đây là yêu cầu bắt buộc trong quá trình phát triển:

1. Đọc toàn bộ tài liệu, AGENTS.md và mã nguồn liên quan trước khi sửa code.
2. Kiểm tra repository hiện tại trước khi tạo thư mục hoặc khởi tạo project.
3. Không ghi đè, xóa hoặc refactor hàng loạt mã nguồn hiện có khi chưa đánh giá ảnh hưởng.
4. Không tự ý thay đổi kiến trúc, ngôn ngữ, database hoặc thuật toán đã thống nhất.
5. Nếu phát hiện phương án kỹ thuật chưa phù hợp, giải thích vấn đề và đề xuất phương án thay thế.
6. Không tạo toàn bộ dự án trong một lần sinh mã nguồn.
7. Phát triển theo từng Phase, từng module và từng task có thể kiểm thử.
8. Mỗi task phải xác định mục tiêu, phạm vi, file thay đổi và tiêu chí nghiệm thu.
9. Ưu tiên chất lượng mã nguồn, tính đơn giản và khả năng bảo trì.
10. Không tạo class quá lớn, God Object, circular dependency hoặc service xử lý quá nhiều trách nhiệm.
11. Không hardcode secret, URL môi trường, tọa độ, ngưỡng mưa hoặc dữ liệu nghiên cứu.
12. Không tạo abstraction, framework nội bộ hoặc design pattern không cần thiết.
13. Không bổ sung dependency chỉ vì công nghệ đó phổ biến.
14. Kiểm tra dependency compatibility và license.
15. Không sử dụng API, package hoặc version không tồn tại.
16. Viết test cùng với chức năng.
17. Sau mỗi task, chạy build, lint, type check và test phù hợp.
18. Không tuyên bố test thành công nếu chưa thực sự chạy test.
19. Nếu môi trường không cho phép chạy test, ghi rõ lý do.
20. Không bỏ qua lỗi build hoặc vô hiệu hóa test để đạt trạng thái thành công.
21. Không thực hiện destructive database migration trên dữ liệu hiện có khi chưa có phương án backup.
22. Không đưa dữ liệu cá nhân và secret vào repository.
23. Mọi giả định khoa học phải được ghi trong tài liệu nghiên cứu.
24. Mọi kết quả mô phỏng phải được phân biệt với dữ liệu thực tế.
25. Không tạo nhãn sạt lở giả hoặc số liệu học máy giả.
26. Không tuyên bố hệ thống có khả năng dự báo hoặc bảo đảm an toàn khi chưa được kiểm chứng.
27. Cập nhật TASKS.md và PROJECT_STATUS.md sau mỗi task.
28. Ghi lại các quyết định kiến trúc quan trọng bằng ADR.
29. Báo cáo rõ những công việc đã thực hiện, những việc chưa thực hiện và các lỗi tồn tại.
30. Chỉ chuyển sang giai đoạn tiếp theo khi các tiêu chí nghiệm thu cần thiết đã được đáp ứng.

## 35. Definition of Done

Một task được coi là hoàn thành khi:

- Đáp ứng yêu cầu nghiệp vụ.
- Mã nguồn đúng kiến trúc.
- Không phát sinh dependency vòng tròn.
- Build thành công.
- Các test liên quan thành công hoặc có báo cáo blocker rõ ràng.
- API có validation và error handling phù hợp.
- Database migration được cập nhật nếu cần.
- Tài liệu được cập nhật.
- Không có secret hardcode.
- Không làm hỏng chức năng đang hoạt động.
- Có kết quả kiểm chứng thực tế trong môi trường phát triển.
- Các hạn chế được ghi nhận.

## 36. Yêu cầu thực hiện ngay

Trước tiên, hãy thực hiện Phase 0 và Phase 1 theo thứ tự.

Bước 1: Kiểm tra toàn bộ repository và môi trường hiện tại.

Bước 2: Phân tích yêu cầu, xác định những thành phần đã có và chưa có.

Bước 3: Lập danh sách vấn đề cần xử lý, rủi ro dữ liệu và các quyết định kỹ thuật.

Bước 4: Tạo hoặc cập nhật tài liệu PROJECT_OVERVIEW\.md, ARCHITECTURE.md, TECH_STACK.md, DATABASE_DESIGN.md, ROADMAP.md, TASKS.md và PROJECT_STATUS.md.

Bước 5: Thiết kế module boundaries, dependency direction và sơ đồ kiến trúc bằng Mermaid.

Bước 6: Tạo AGENTS.md chứa quy tắc phát triển, kiểm thử và quản lý dữ liệu.

Bước 7: Khởi tạo cấu trúc Monorepo nếu repository chưa có.

Bước 8: Khởi tạo Java Spring Boot với Java 21, Maven, Spring Modulith, Spring MVC, Validation, Spring Data JPA, PostgreSQL, Flyway, Hibernate Spatial và Actuator.

Bước 9: Khởi tạo PostgreSQL/PostGIS và Docker Compose.

Bước 10: Tạo các migration nền tảng cần thiết cho giai đoạn đầu.

Bước 11: Tạo ArchitectureTest kiểm tra Spring Modulith.

Bước 12: Khởi tạo Python GIS/ML Engine cùng môi trường ảo và cấu trúc pipeline cơ bản.

Bước 13: Khởi tạo Next.js + TypeScript + Tailwind CSS.

Bước 14: Tích hợp Leaflet và hiển thị bản đồ nền với khu vực nghiên cứu ở mức ban đầu, không tự tạo ranh giới hành chính.

Bước 15: Tạo health endpoint và kiểm tra kết nối Frontend – Backend – Database.

Bước 16: Chạy build và test phù hợp.

Bước 17: Cập nhật tài liệu và báo cáo kết quả thực hiện.

Kết thúc giai đoạn đầu, báo cáo:

- Cấu trúc dự án đã tạo.
- Kiến trúc đã triển khai.
- Danh sách dependency và version.
- Danh sách file đã tạo hoặc thay đổi.
- Các lệnh đã thực hiện.
- Kết quả build.
- Kết quả test.
- Những vấn đề chưa hoàn thành.
- Các blocker.
- Quyết định kỹ thuật đã chủ động đưa ra.
- Công việc tiếp theo theo thứ tự ưu tiên.

Không triển khai toàn bộ hệ thống ngay trong lần thực hiện đầu tiên. Hãy xây dựng nền tảng chạy được, kiểm thử được và mở rộng được trước khi chuyển sang các mô-đun nghiên cứu.

Mục tiêu cuối cùng là hoàn thành GuardBatXat với chất lượng của một dự án Java Backend chuyên nghiệp, có giá trị nghiên cứu khoa học, kiến trúc rõ ràng và đủ khả năng sử dụng để bảo vệ khóa luận tốt nghiệp.

# **2. Cách sử dụng Prompt này với Codex hiệu quả nhất**

Tôi khuyến nghị bạn không chỉ dán nội dung trên vào một cuộc hội thoại rồi yêu cầu Codex xây dựng toàn bộ dự án. Nên lưu nội dung thành tài liệu trong repository để Codex có thể tham chiếu lại khi thực hiện các task tiếp theo.

**GuardBatXat/**

**AGENTS.md**

Quy tắc dành cho AI Agent

**README.md**

**docs/**

MASTER_SPECIFICATION.md

PROJECT_OVERVIEW\.md

ARCHITECTURE.md

TECH_STACK.md

DATABASE_DESIGN.md

ROADMAP.md

TASKS.md

PROJECT_STATUS.md

**backend/**

**frontend/**

**ml-engine/**

**data/**

**research/**

**infrastructure/**

Sau khi lưu Master Prompt vào `docs/MASTER_SPECIFICATION.md`, những lần tiếp theo bạn chỉ cần gửi các prompt ngắn hơn.

## **Prompt 1 – Khởi tạo dự án**

Hãy đọc toàn bộ docs/MASTER_SPECIFICATION.md và AGENTS.md nếu đã tồn tại. Phân tích repository hiện tại, sau đó thực hiện Phase 0 – Research & Planning và Phase 1 – Project Foundation. Không triển khai các module nghiệp vụ nâng cao khi nền tảng chưa hoàn thành. Hãy trực tiếp tạo mã nguồn, cấu hình, tài liệu, chạy build và test. Cập nhật TASKS.md, PROJECT_STATUS.md và báo cáo rõ kết quả, blocker cùng các công việc tiếp theo.

## **Prompt 2 – Tiếp tục phát triển dự án**

Hãy đọc AGENTS.md, MASTER_SPECIFICATION.md, ROADMAP.md, TASKS.md và PROJECT_STATUS.md. Kiểm tra trạng thái thực tế của repository, xác định task tiếp theo có mức độ ưu tiên cao nhất và thực hiện hoàn chỉnh task đó. Không làm lại những chức năng đã hoàn thành, không thay đổi kiến trúc ngoài phạm vi yêu cầu. Sau khi thực hiện, hãy chạy test, cập nhật tài liệu và báo cáo kết quả.

## **Prompt 3 – Review mã nguồn chuyên sâu**

Hãy đóng vai trò Senior Java Backend Engineer và Software Architect để review toàn bộ phần Backend GuardBatXat hiện tại. Kiểm tra Spring Modulith, Hexagonal Architecture, DDD, SOLID, module dependency, security, transaction management, concurrency, PostGIS, graph algorithms, caching, database indexes, API design, error handling, test coverage và performance.

Phân loại các vấn đề theo Critical, High, Medium và Low. Chỉ ra chính xác file, vị trí, nguyên nhân, ảnh hưởng và phương án sửa. Không refactor hàng loạt nếu chưa xác định được lợi ích. Sau khi phân tích, ưu tiên khắc phục các vấn đề Critical và High có căn cứ, chạy test và cập nhật PROJECT_STATUS.md.

## **Prompt 4 – Kiểm tra tiến độ khóa luận**

Hãy đối chiếu toàn bộ mã nguồn, dữ liệu nghiên cứu và chức năng thực tế của GuardBatXat với MASTER_SPECIFICATION.md, ROADMAP.md và mục tiêu khóa luận tốt nghiệp.

Đánh giá mức độ hoàn thành của từng mô-đun, xác định chức năng còn thiếu, kết quả học máy chưa được kiểm chứng, thuật toán chưa hoàn thiện, dữ liệu chưa đầy đủ và những vấn đề ảnh hưởng đến tiến độ.

Lập danh sách công việc theo P0, P1 và P2. Đề xuất điều chỉnh phạm vi nếu cần để đảm bảo hoàn thành nguyên mẫu trước ngày 31/03/2027. Không đánh giá tiến độ chỉ dựa trên số lượng file hoặc số dòng code. Căn cứ vào chức năng thực tế, kết quả test và tiêu chí nghiệm thu.

# **3. Thứ tự phát triển mà Codex cần tuân thủ**

**01. Project Foundation**

Monorepo · Spring Modulith · PostGIS · Next.js · Python

**02. GIS Data Engineering**

Thu thập và chuẩn hóa dữ liệu Bát Xát

**03. Machine Learning**

Dataset · Logistic Regression · Random Forest

**04. Spatial Backend**

PostGIS · JTS · Hibernate Spatial

**05. Routing & Allocation**

Dijkstra · Weighted Sum · Greedy Allocation

**06. Scenario Simulation**

Kịch bản mưa · Gián đoạn đường · Thực nghiệm

**07. Advanced Backend**

Cache · Concurrency · Events · Security

**08. Testing & Deployment**

Testcontainers · Benchmark · CI/CD

**09. Thesis Release V1.0**

WebGIS · Báo cáo · Kết quả nghiên cứu

# **4. Những điều quan trọng nhất cần kiểm soát**

| Vấn đề                  | Yêu cầu đối với Codex                                    |
| ----------------------- | -------------------------------------------------------- |
| Overengineering         | Không triển khai quá nhiều công nghệ khi chưa cần        |
| Code quá dài            | Tách đúng trách nhiệm nghiệp vụ                          |
| Sai kiến trúc           | Sử dụng Spring Modulith và Architecture Test             |
| Dữ liệu giả             | Không được sử dụng như dữ liệu nghiên cứu thực tế        |
| Sai phương pháp học máy | Kiểm định không gian, hạn chế data leakage               |
| Sai thuật toán          | Kiểm thử bằng đồ thị có đáp án biết trước                |
| Cache lỗi thời          | Quản lý phiên bản dữ liệu và invalidation                |
| Race Condition          | Sử dụng graph snapshot bất biến và kiểm soát concurrency |
| Chậm tiến độ            | Hoàn thành P0 trước P1 và P2                             |
| Mất ngữ cảnh            | Luôn cập nhật AGENTS.md, TASKS.md và PROJECT_STATUS.md   |
| Code do AI tạo          | Phải build, test và review trước khi coi là hoàn thành   |

**Lưu ý về những quyết định tôi đã chủ động đưa vào Master Prompt:** Tôi lựa chọn Monorepo, Spring Modulith, Hexagonal Architecture, Python Batch Processing, sơ tán đi bộ, Dijkstra đa tiêu chí và Greedy Allocation làm nền tảng ban đầu. Những công nghệ nâng cao như Minimum Cost Flow, FastAPI, WebSocket, ShedLock và Grafana được phân loại theo mức độ ưu tiên để không ảnh hưởng tiến độ khóa luận.

Bộ dữ liệu Bát Xát thực tế vẫn chưa được xác minh đầy đủ, vì vậy Codex phải xử lý đây là một rủi ro nghiên cứu, không được tự tạo dữ liệu hoặc kết quả để thay thế.

**Với dự án này, tôi muốn bạn sử dụng Codex như một đội ngũ phát triển phần mềm có quy trình, chứ không phải chỉ là công cụ sinh code.** Master Prompt sẽ đóng vai trò là tài liệu đặc tả tổng thể xuyên suốt quá trình phát triển GuardBatXat từ lúc khởi tạo đến khi bảo vệ khóa luận.

