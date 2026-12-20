# Thiết kế cơ sở dữ liệu định hướng

Tài liệu này định nghĩa quyền sở hữu và thứ tự triển khai bảng; migration thực tế phải được tạo theo từng vertical slice. Không tạo toàn bộ schema trước khi có use case và truy vấn nghiệm thu.

## 1. Nguyên tắc

- Một PostgreSQL/PostGIS database cho modular monolith; mỗi bảng có đúng một mô-đun sở hữu.
- Flyway là nguồn chân lý schema; production dùng `ddl-auto=validate`.
- Thời gian lưu UTC, hiển thị `Asia/Ho_Chi_Minh`.
- Geometry trao đổi/lưu chuẩn ở EPSG:4326; đo khoảng cách/diện tích bằng geography hoặc `ST_Transform(..., 32648)`.
- Geometry phải có SRID, validity check phù hợp và GiST index.
- Kết quả nghiên cứu luôn tham chiếu phiên bản dataset, graph, hazard và config.
- Không dùng kiểu dấu phẩy động cho dân số/sức chứa; dùng integer với check constraint không âm.
- Một simulation run không thay đổi sức chứa thật hoặc trạng thái gốc của điểm trú.

## 2. Quyền sở hữu dữ liệu

| Mô-đun | Bảng dự kiến sở hữu |
| --- | --- |
| identity | `users`, `roles`, `permissions`, `user_roles`, `role_permissions`, `refresh_tokens`, `audit_logs`, `idempotency_keys` |
| datacatalog | `study_areas`, `data_sources`, `dataset_versions`, `dataset_sources`, `dataset_files`, `publication_requests`, `publication_reviews`, `publication_status_history` |
| hazard | `landslide_events`, `rainfall_records`, `model_runs`, `model_metrics`, `hazard_layers` |
| shelter | `population_areas`, `population_groups`, `shelters` |
| evacuation | `road_nodes`, `road_edges`, `road_edge_hazards`, `evacuation_plans`, `evacuation_routes`, `shelter_allocations` |
| simulation | `scenarios`, `scenario_road_closures`, `scenario_shelters`, `simulation_runs`, `simulation_jobs`, `experiment_results` |

Mô-đun khác không được dùng repository/entity nội bộ. Truy vấn đọc tổng hợp dùng application query/API hoặc read model rõ ràng; không lách ranh giới bằng join tùy tiện trong service của mô-đun khác.

## 3. Các đợt migration

### Wave 1 — Foundation

- Bật extension `postgis` và `pgcrypto`.
- Nền RBAC: `users`, `roles`, `permissions`, hai bảng liên kết và refresh token dạng hash.
- Audit/idempotency: không lưu token/payload bí mật; khóa theo principal + operation + request hash.
- `study_areas`: tên, phiên bản địa giới, `MultiPolygon(4326)`, nguồn, trạng thái xác minh.
- `data_sources`: nguồn, URL/citation, license, đơn vị cung cấp.
- `dataset_versions`: loại dữ liệu, version, checksum/manifest, trạng thái `DRAFT|VALIDATED|PUBLISHED|RETIRED`.
- `dataset_files`: object key/local path, media type, size, checksum, CRS/resolution metadata.
- Publication workflow: request, review và lịch sử trạng thái; Admin không có `publication:review` mặc định.

Wave này tạo schema để giữ hợp đồng dữ liệu và phân quyền nhất quán, nhưng endpoint ghi vẫn bị deny cho tới khi JWT, ownership policy và integration test tương ứng hoàn thành.

### Wave 2 — Hazard và graph vertical slice

- `hazard_layers`: method (`RELATIVE_INDEX|ML_SUSCEPTIBILITY|SCENARIO_HAZARD`), raster URI, version, config, limitation, publication state.
- `road_nodes`: graph version, external OSM id, `Point(4326)`.
- `road_edges`: graph version, source/target, `LineString(4326)`, length, road class, access, direction, base travel time.
- `road_edge_hazards`: edge + hazard layer, exposed length, cumulative exposure, missing-data flag.

### Wave 3 — Population, shelter và routing

- `population_areas`: geometry, population count, source/quality/classification.
- `shelters`: location, verification state, capacity, capacity source, access node/distance.
- `evacuation_plans`, `evacuation_routes`: frozen input versions, algorithm/config, metrics, GeoJSON/reference.
- `shelter_allocations`: plan, population area, shelter, allocated count, cost, unallocated reason.

### Wave 4 — Scenario và experiment

- `scenarios`: immutable scenario version, rainfall/hazard reference, status.
- `scenario_road_closures`: scenario + edge + reason/source.
- `scenario_shelters`: scenario + shelter + availability/capacity override.
- `simulation_runs` và `experiment_results`: input versions, config hash, commit SHA, timestamps, metrics/artifact URI.
- `simulation_jobs` chỉ tạo khi thời gian chạy thực tế cần xử lý bất đồng bộ.

### Wave 5 — Kích hoạt auth/operations

- JWT access/refresh rotation, method security và security-version invalidation.
- Quan hệ research group/resource grant chỉ tạo cùng use case chia sẻ tài nguyên.
- Quan hệ Operator → study area/geometry chỉ tạo cùng use case vận hành địa phương.
- Demo read-only không bị trì hoãn bởi auth, nhưng không mở endpoint ghi trước khi test permission, ownership, geographic scope và idempotency hoàn thành.

## 4. Constraint và index bắt buộc

- Unique theo `(study_area_id, version)` cho dataset/graph/hazard phù hợp.
- Check cho `capacity >= 0`, `population_count >= 0`, trọng số trong `[0,1]` và tổng trọng số được validate ở application/domain.
- Foreign key không cascade delete dữ liệu thực nghiệm đã công bố.
- GiST cho geometry; B-tree/composite cho version, status, created_at và các khóa join thực tế.
- KNN/GiST cho snap điểm lên mạng đường sau khi xác minh truy vấn.
- `version` optimistic lock cho bản ghi cấu hình/trạng thái cập nhật đồng thời.

Mỗi index mới phải gắn với truy vấn và được kiểm tra bằng `EXPLAIN (ANALYZE, BUFFERS)` trên kích thước dữ liệu đại diện.

## 5. Provenance và tái lập

Mỗi artifact/run lưu tối thiểu: `dataset_version_id`, `graph_version`, `hazard_layer_id`, `scenario_version`, `processing_config_hash`, `code_commit`, `created_at`, `classification` và `limitations`. `classification` phân biệt `OBSERVED`, `DERIVED`, `ESTIMATED`, `SIMULATED`.

## 6. Câu hỏi còn mở trước migration nghiệp vụ

- Ranh giới xã mới và giấy phép dữ liệu nào được chấp nhận?
- Graph dùng MultiDiGraph đầy đủ hay được đơn giản hóa đến mức nào?
- Hazard raster lưu ở object storage hay PostGIS raster; mặc định đề xuất object storage + metadata/vector summary trong DB.
- Điểm trú/sức chứa nào đã được xác minh và có được phép công bố?
- Dữ liệu dân cư ở mức tổng hợp nào tránh rủi ro riêng tư?
