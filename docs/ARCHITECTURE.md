# Kiến trúc GuardBatXat

## 1. Phong cách kiến trúc

Hệ thống dùng monorepo và modular monolith. Java là backend nghiệp vụ duy nhất; Python là engine xử lý GIS/ML theo batch. Các nghiệp vụ phức tạp áp dụng hexagonal architecture, còn CRUD đơn giản giữ cấu trúc nhẹ để tránh overengineering.

```mermaid
flowchart LR
    U[Nhà nghiên cứu / Người xem] --> FE[Next.js WebGIS]
    FE -->|REST / GeoJSON| BE[Spring Boot Modular Monolith]
    BE -->|SQL / Spatial SQL| DB[(PostgreSQL + PostGIS)]
    PY[Python GIS/ML batch] -->|Import vector + metadata| DB
    PY -->|GeoTIFF / COG / metrics| OBJ[(Local storage; R2 sau)]
    BE -->|Metadata / presigned URL sau| OBJ
    SRC[DEM, OSM, land cover, rainfall, inventory] --> PY
```

## 2. Dòng dữ liệu chuẩn

```mermaid
flowchart TD
    A[Thu thập + metadata] --> B[Kiểm tra chất lượng]
    B --> C[Chuẩn CRS, extent, grid, NoData]
    C --> D[Tạo lớp dẫn xuất / graph / dataset]
    D --> E[Kiểm định và version hóa]
    E --> F[Publish manifest + checksum]
    F --> G[Import PostGIS / object storage]
    G --> H[Java query, routing, allocation]
    H --> I[WebGIS và thực nghiệm]
```

Python không gọi trực tiếp vào domain nội bộ của Java. Giao tiếp qua PostGIS và artifact có hợp đồng: GeoTIFF/COG, GeoPackage/GeoJSON, Parquet/CSV, JSON metadata và JSON Schema.

## 3. Ranh giới mô-đun backend

```mermaid
flowchart LR
    SIM[simulation] --> EVA[evacuation]
    SIM --> SHE[shelter]
    SIM --> HAZ[hazard]
    EVA --> SHE
    EVA --> HAZ
    SHE --> HAZ
    HAZ --> CAT[datacatalog]
    SHE --> CAT
    EVA --> CAT
    SIM --> CAT
    ID[identity] -. authorization .-> SIM
    ID -. authorization .-> EVA
    ID -. authorization .-> SHE
    ID -. authorization .-> HAZ
```

Quy tắc phụ thuộc:

- `hazard` công bố truy vấn lớp nguy cơ và phiên bản; không biết `shelter`, `evacuation` hay `simulation`.
- `shelter` có thể dùng Hazard Module API để đánh giá vị trí; không truy cập bảng/repository hazard trực tiếp.
- `evacuation` dùng API hazard và shelter để tạo snapshot đầu vào, sau đó tính toán trên cấu trúc bất biến trong bộ nhớ.
- `simulation` chỉ điều phối public API của ba mô-đun còn lại và lưu kết quả riêng.
- `datacatalog` sở hữu provenance và version metadata; không chứa logic định tuyến hoặc mô hình nguy cơ.
- `storage` và `notification` là adapter hỗ trợ, không trở thành mô-đun nghiệp vụ thứ năm.
- `shared` chỉ chứa kiểu thật sự ổn định như ID/version/time; cấm đặt service nghiệp vụ dùng chung tại đây.

## 4. Cấu trúc package dự kiến

```text
com.guardbatxat
├── GuardBatXatApplication.java
├── hazard/
│   ├── HazardModuleApi.java
│   └── internal/{domain,application,adapter}/
├── shelter/
│   ├── ShelterModuleApi.java
│   └── internal/{domain,application,adapter}/
├── evacuation/
│   ├── EvacuationModuleApi.java
│   └── internal/{domain,application,adapter}/
├── simulation/
│   ├── SimulationModuleApi.java
│   └── internal/{domain,application,adapter}/
├── datacatalog/
├── identity/
├── storage/
├── notification/
├── infrastructure/
└── shared/
```

Trong mô-đun phức tạp:

```text
internal/
├── domain/{model,valueobject,event,policy,algorithm}
├── application/{port/in,port/out,usecase,command,query}
└── adapter/{in/web,in/event,out/persistence,out/spatial,out/cache,out/external}
```

## 5. Snapshot và tính tái lập

Một lần định tuyến/mô phỏng phải chốt các khóa sau: `dataset_version`, `graph_version`, `hazard_layer_version`, `scenario_version`, `routing_config_version` và code commit. Graph snapshot là bất biến; trạng thái đóng đường và trọng số kịch bản được áp dụng như overlay, không sửa graph gốc.

## 6. Triển khai theo giai đoạn

- Giai đoạn đầu: frontend, backend và PostGIS chạy bằng Docker Compose; Python chạy batch từ môi trường nghiên cứu.
- Demo: Nginx/HTTPS, backend và PostGIS trên VPS/EC2; frontend có thể chạy cùng stack hoặc Vercel.
- Redis, R2, WebSocket và monitoring nâng cao chỉ thêm sau khi có nhu cầu đo được.

## 7. Kiểm soát kiến trúc

`ApplicationModules.of(GuardBatXatApplication.class).verify()` là cổng bắt buộc. ArchUnit bổ sung quy tắc domain không phụ thuộc adapter/framework và cấm truy cập package `internal` giữa các mô-đun.
