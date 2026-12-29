# Kế hoạch triển khai chi tiết GuardBatXat

**Bản lập:** 29/12/2026 · **Trạng thái:** kế hoạch thực thi, cập nhật theo bằng chứng · **Người phát triển chính:** 1 sinh viên · **Mốc khóa luận:** 28/02/2027 · **Mốc nguyên mẫu V1.0:** 31/03/2027

Tài liệu này triển khai [ROADMAP.md](ROADMAP.md) thành các gói việc có phụ thuộc và tiêu chí nghiệm thu. Trạng thái thật của từng task nằm trong [TASKS.md](TASKS.md), không suy ra từ ngày dự kiến trong tài liệu này. Khi có xung đột, áp dụng thứ tự ưu tiên trong `AGENTS.md`; các quyết định khoa học cần GVHD xác nhận.

## 1. Đích bàn giao và ranh giới

| Tuyến | Đầu ra bắt buộc | Mốc |
| --- | --- | --- |
| P0-A khóa luận | Dữ liệu GIS có nguồn; chỉ số nguy cơ **tương đối**; mạng đường được kiểm tra; phơi nhiễm cạnh; Dijkstra baseline và đa tiêu chí; điểm trú ứng viên; WebGIS so sánh tuyến; thực nghiệm tái lập | 28/02/2027 |
| P0-B nguyên mẫu | Bốn mô-đun `hazard`, `shelter`, `evacuation`, `simulation`; kịch bản và Greedy Allocation có nhãn dữ liệu; tích hợp WebGIS, demo read-only và báo cáo thực nghiệm | 31/03/2027 |
| Nhánh có điều kiện | Logistic Regression/Random Forest chỉ khi `GATE-001` GO; sức chứa thật chỉ khi `GATE-002` đạt | Quyết định 10/01/2027 |
| Mở rộng nghiệp vụ | Workspace ghi cho Researcher/Admin sau auth và kiểm thử; Viewer/Operator sau dữ liệu và kiểm soát phạm vi; không làm chậm P0-A | Theo cổng bảo mật và dữ liệu, không tự gắn nhãn hoàn thành V1.0 |

Hệ thống là nguyên mẫu nghiên cứu, không phát lệnh sơ tán, không bảo đảm an toàn tuyệt đối, không dùng chỉ số nguy cơ tương đối như xác suất sạt lở.

## 2. Điểm xuất phát đã kiểm chứng

- Next.js/Leaflet, Spring Boot modular monolith, PostgreSQL/PostGIS, Python batch skeleton và CI ba workspace đã chạy. Backend hiện chỉ có health/public allow-list, chưa có endpoint nghiệp vụ hoặc JWT.
- Flyway V1–V3 tạo schema nền về catalog, RBAC, audit và publication; chưa có đầy đủ bảng hazard, graph, shelter, route hoặc simulation.
- Gói nguồn `/GIS/BatXat_Shapefile_va_nen_GIS/` ở local và bị Git bỏ qua. `data/raw/boundary/batxat_moi_2/` có 5 tệp shapefile đã đối chiếu SHA-256; shapefile **vẫn chứa 9 polygon**, chưa phải ranh giới xã đã lọc và xác minh.
- `GOV-001`, `DAT-001`, `GIS-001` và các bước GIS tiếp theo chưa hoàn thành. Hạn 23/12 và 27/12 của GIS-001/002 đã trượt; mốc MVP 09/01 có rủi ro.

## 3. Chuỗi phụ thuộc không được đảo

```text
GOV-001 + DAT-001
  → GIS-001 ranh giới/version/nguồn
  → GIS-002 DEM + GIS-003 OSM
  → GIS-004 graph PostGIS
  → HAZ-001/010 chỉ số nguy cơ + phơi nhiễm cạnh
  → ROUTE-001/002/010/011 Dijkstra, chi phí, đường đóng
  → WEB-001/010 WebGIS đối chứng
  → SHEL-010 → ALLOC-010 → SIM-010
  → EXP-001 → QA-001 → RELEASE-001

GATE-001 GO → ML-010 (nhánh độc lập, không chặn routing)
GATE-002 thiếu capacity nguồn → chỉ mô phỏng capacity có nhãn
```

Python xử lý GIS/ML theo batch và tạo artifact/manifest; Java điều phối nghiệp vụ, truy vấn PostGIS và định tuyến; Frontend chỉ dùng API đã có hợp đồng. Mô-đun backend giao tiếp qua Module API, Named Interface hoặc event theo [ADR-0001](adr/0001-modular-monolith.md) và [ADR-0002](adr/0002-batch-python-integration.md).

## 4. Lịch thực thi và cổng ra

Ngày trong bảng là mục tiêu điều hành. Khi thiếu dữ liệu được xác minh, ghi blocker và phương án trình GVHD; không chuyển dữ liệu ứng viên thành kết quả khoa học bằng cách đổi tên.

| Cửa sổ | Mục tiêu tích hợp | Cổng ra bắt buộc |
| --- | --- | --- |
| 29–31/12 | Quyết định scope; inventory 5 nhóm dữ liệu ưu tiên | Biên bản GVHD hoặc trạng thái chờ; gap matrix và checksum/metadata |
| 01–04/01 | Ranh giới, DEM/land cover, OSM graph v0 | Ranh giới có nguồn và trạng thái xác minh; báo cáo coverage/NoData/topology |
| 05–09/01 | Graph PostGIS → Dijkstra → API → WebGIS | Tuyến GeoJSON trên bản đồ; đồ thị nhỏ có đáp án biết trước; lỗi vô tuyến rõ |
| 10/01 | Gate dữ liệu ML và shelter | GO/NO-GO có bằng chứng và chữ ký/quyết định GVHD khi cần |
| 11–24/01 | Risk-index v1, edge exposure, shelter; ML nếu GO | Artifact versioned, công thức/giới hạn; spatial CV nếu có ML |
| 25/01–07/02 | Đa tiêu chí, đường đóng, tuyến thay thế, so sánh | Cùng input version, test chi phí và bất biến graph |
| 08–14/02 | Freeze phương pháp và dữ liệu | Manifest/config/seed/commit SHA; thay đổi sau freeze có change record |
| 15–28/02 | Allocation, simulation, bản thảo và thesis RC | Không vượt sức chứa; kết quả tái lập; báo cáo khớp artifact thật |
| 01–15/03 | Tích hợp bốn mô-đun, thí nghiệm và đánh giá | Luồng đầu-cuối, raw metrics, sensitivity và biểu đồ có nguồn |
| 16–24/03 | Regression, demo read-only, HTTPS, vận hành | CI xanh, smoke từ môi trường sạch, backup/rollback, known issues |
| 25–31/03 | Buffer, video, tag V1.0 | Chỉ sửa blocker; release note và artifact truy xuất được |

**Checkpoint sớm:** nếu đến 03/01 chưa có ranh giới chấp nhận được hoặc graph không đạt chất lượng, báo GVHD về nguy cơ trượt mốc 09/01. Có thể demo luồng kỹ thuật bằng fixture/ứng viên được dán nhãn, nhưng không gọi là kết quả nghiên cứu tại xã Bát Xát. Nếu mốc 28/02 bị đe dọa, cắt P1/P2, ML có điều kiện và UI phụ trước; không cắt provenance, test đồ thị hay bản thảo.

## 5. Gói việc chi tiết

### 5.1. Quản trị phạm vi và kiểm kê dữ liệu — `GOV-001`, `DAT-001`

**Phụ thuộc:** gói `/GIS/`, đề cương khóa luận, [ADR-0003](adr/0003-dual-track-hazard-scope.md). **Ưu tiên:** P0, làm trước GIS pipeline.

1. Gửi GVHD quyết định P0-A không phụ thuộc ML, điều kiện GO/NO-GO ngày 10/01, và cách diễn giải shelter/capacity khi thiếu nguồn. Ghi quyết định bằng văn bản và cập nhật ADR-0003.
2. Dùng `GIS/.../00_Danh_muc/` làm inventory ban đầu; kiểm tra lại file thật và SHA-256. Ưu tiên ranh giới, Copernicus DEM, Dynamic World, OSM PBF, sạt lở lịch sử và điểm trú. Mưa/trạm/lũ là lớp bổ sung sau khi đường găng chạy.
3. Với mỗi dataset, ghi source/owner, URL hoặc citation, license, thời gian, phạm vi, CRS, resolution, checksum, processing history, `OBSERVED|DERIVED|ESTIMATED|SIMULATED`, confidence và limitation. Trạng thái thiếu nguồn phải là `UNKNOWN`/`NEEDS_VERIFICATION`, không điền suy đoán.
4. Tạo `data/metadata/` chứa inventory/gap matrix nhỏ, đã rà soát thông tin nhạy cảm. Binary/raster và dữ liệu dân cư định danh không commit.

**Đạt khi:** có danh sách dataset dùng được và chưa dùng được; mọi lựa chọn đầu vào GIS-001/002/003 truy về nguồn và checksum; quyết định phạm vi ML được ghi hoặc blocker được báo rõ.

### 5.2. Nền GIS — `GIS-001` đến `GIS-004`

**Phụ thuộc:** `DAT-001`; `GIS-004` cần `GIS-001` và `GIS-003`.

| Task | Python/GIS và dữ liệu | PostGIS/API | Kiểm tra nghiệm thu |
| --- | --- | --- | --- |
| GIS-001 | Lọc duy nhất polygon `Xã Bát Xát` (`osm_id=19571578`) khỏi `BatXat_moi_2`; union 5 đơn vị cũ làm đối chứng; kiểm tra validity, overlap và nguồn địa giới 01/07/2025; version hóa geometry | Lưu `study_areas` qua import có kiểm soát **chỉ sau khi nguồn được xác minh** | Không đưa huyện cũ vào nghiên cứu; diện tích đo trên EPSG:32648; ghi sai khác và trạng thái CANDIDATE/VERIFIED |
| GIS-002 | So sánh DEM/land cover hẹp và rộng theo polygon mới; chọn bộ phủ đủ; kiểm tra CRS, pixel grid, NoData; cắt, warp và tính lại slope từ DEM | Catalog lưu URI/version/checksum của raster; không nhét raster lớn vào Git | Coverage và NoData report; tái chạy pipeline ra checksum/metadata tương ứng; không tính mét trên EPSG:4326 |
| GIS-003 | Chọn PBF có version, trích xuất đường với buffer giáp ranh; kiểm tra direction/access, component, snap distance; GraphML có sẵn chỉ là đối chứng | Định nghĩa hợp đồng node/edge trước import | Báo cáo topology, đường một chiều, thành phần rời và tuyến mẫu hợp lý |
| GIS-004 | Xuất node/edge versioned, checksum, schema ổn định | Flyway tạo `road_nodes/road_edges`, GiST/index phù hợp; import idempotent, không ghi đè graph lịch sử | Node/edge count khớp; FK, geometry/SRID, chiều dài và version; Testcontainers/PostGIS pass |

`data/raw/` giữ đầu vào bất biến; `data/interim/` chứa dữ liệu cắt/warp/làm sạch; `data/processed/` chỉ nhận bộ đã qua kiểm tra; `artifacts/` nhận kết quả thuật toán. Mọi output phải có manifest và cách tái tạo.

### 5.3. Nguy cơ và nhánh học máy — `HAZ-001`, `HAZ-010`, `GATE-001`, `ML-010`

**Phụ thuộc:** GIS-001/002, nguồn covariate và phương pháp được chấp thuận. ML-010 chỉ sau `GATE-001=GO`.

1. Chốt biến đầu vào và công thức risk-index với GVHD; kiểm soát tương quan/đếm trùng slope, elevation, land cover và mưa. Lưu trọng số trong config có version, không hardcode ngưỡng khoa học.
2. Python tạo raster nguy cơ tương đối có mask NoData và manifest `DERIVED`; Java `hazard` chỉ công bố lớp có version/source/limitations, truy vấn tại vị trí và metadata. Không diễn giải thành xác suất.
3. Tính phơi nhiễm trên từng cạnh đường theo chiều dài bị ảnh hưởng/tích phân hoặc phép tổng hợp đã mô tả; phân biệt `NO_DATA` với mức nguy cơ thấp. Kiểm tra trên cạnh hình học nhỏ có đáp án biết trước và chống phụ thuộc vào cách chia segment.
4. Tại 10/01, inventory sạt lở phải có tọa độ, license, chất lượng và đủ mẫu cho spatial CV. Nếu GO, làm EDA, khử trùng lặp, split theo không gian, fit preprocessing trong fold, LR/RF baseline, metric theo fold và kiểm tra leakage. Nếu NO-GO, ghi ML `DEFERRED` và tiếp tục risk-index.

**Đạt khi:** hazard/edge exposure truy được phiên bản đầu vào; unit/integration test hợp lý; mọi metric ML (nếu có) kèm split, seed, config, model và code commit.

### 5.4. Định tuyến và WebGIS đầu-cuối — `ROUTE-001/002/010/011`, `WEB-001/010`

**Phụ thuộc:** graph v0; đa tiêu chí cần hazard/edge exposure; UI chỉ gọi API có OpenAPI và test.

| Lớp | Công việc | Kiểm tra nghiệm thu |
| --- | --- | --- |
| Domain Java | Graph snapshot bất biến; Dijkstra baseline distance/time; hàm chi phí normalized weighted sum; trạng thái cạnh đóng dưới dạng overlay | Đồ thị nhỏ: tối ưu, một chiều, cạnh song song, không tới được, cạnh đóng, thiếu hazard; trọng số hợp lệ |
| Persistence/API | Graph loader versioned; snap start/end; endpoint route trả GeoJSON, distance/time/exposure, graph/hazard/config version và Problem Details khi không khả thi | Integration Testcontainers/PostGIS; không sửa dữ liệu graph gốc; kết quả cùng input tái lập |
| Frontend | Leaflet hiển thị ranh giới có nguồn, điểm đầu/cuối, route baseline và đa tiêu chí, lựa chọn kịch bản đóng đường, loading/empty/error và disclaimer | Trình duyệt đi từ chọn điểm tới kết quả; so sánh cùng version; không hiển thị dữ liệu chưa công bố như đã xác minh |

M0 ngày 09/01 chỉ cần baseline distance/time end-to-end. Hazard-aware route, road closure và so sánh đầy đủ đạt M1 ngày 07/02.

### 5.5. Dân cư, điểm trú, phân bổ và mô phỏng — `GATE-002`, `SHEL-010`, `ALLOC-010`, `SIM-010`

**Phụ thuộc:** graph/route hoạt động; điểm trú và dân cư có nguồn hoặc mang nhãn mô phỏng.

1. Shelter giữ `VERIFIED` hoặc `CANDIDATE`, tọa độ, nguồn, thời điểm xác minh, khả năng tiếp cận graph và sức chứa có căn cứ. Không suy ra công trình/POI là nơi an toàn. Dân cư dùng mức tổng hợp không định danh.
2. Greedy Allocation nhận population group, shelter, route cost và capacity snapshot; phân bổ không vượt sức chứa, báo `UNALLOCATED` cùng lý do. Nếu sức chứa thiếu nguồn, chỉ chạy trong scenario `SIMULATED`.
3. Simulation lưu version ranh giới/dataset/graph/hazard/config, seed và commit SHA. Đóng đường hoặc thay đổi availability/capacity là overlay theo kịch bản; không sửa dữ liệu gốc.
4. Đầu tiên dùng REST polling cho run dài. Chỉ thêm job queue/WebSocket khi benchmark cho thấy cần.

**Đạt khi:** test thiếu sức chứa, không có tuyến, đường đóng và chạy lặp cho cùng input; kết quả xuất JSON/CSV cùng manifest, không phát lệnh sơ tán.

### 5.6. Xác thực, role và công bố — thực hiện sau luồng Guest/route lõi

Thiết kế đã có tại [SECURITY_DESIGN.md](SECURITY_DESIGN.md) và [ROLE_PERMISSION_MATRIX.md](ROLE_PERMISSION_MATRIX.md); schema nền **không có nghĩa chức năng đăng nhập đã hoạt động**. Chỉ mở endpoint ghi khi auth, policy và integration test tương ứng xong. Các ID dưới đây phải được thêm vào backlog trước khi code.

| Gói task đề xuất | Phụ thuộc | Chức năng theo thứ tự | Cổng mở tính năng |
| --- | --- | --- | --- |
| SEC-AUTH-001 (P1) | Core API/public read ổn định | JWT access ngắn hạn, refresh xoay vòng dạng hash, password encoder, security version khi đổi role, method permission | Anonymous/thiếu quyền/role đổi/token cũ và refresh rotation có integration test |
| SEC-RES-001 (P1) | SEC-AUTH-001 | Researcher dataset sở hữu/được chia sẻ, scenario/experiment riêng tư; Admin chỉ quản trị kỹ thuật | Owner/shared/stranger/Admin không có nội dung được kiểm thử tại query và service |
| SEC-PUB-001 (P1) | SEC-RES-001 | Submit → reviewer khác tác giả → approved/rejected → Admin publish/revoke; audit/version/idempotency | Không tự duyệt, không publish trước APPROVED, lịch sử thực nghiệm không đổi |
| VIEW-001 (P2) | SEC-AUTH-001, core WebGIS | Viewer hồ sơ, vị trí lưu, lịch sử và phản ánh | Chỉ dữ liệu của chính mình; không có quyền sửa hazard/dataset |
| OPS-001 (P2) | SEC-AUTH-001, dữ liệu địa phương/area assignment | Operator cập nhật dân cư tổng hợp, điểm trú, road status, field report theo vùng | In-scope/out-of-scope integration test; không sửa model/tham số khoa học |

`GUEST` là anonymous, tra cứu bản đồ/tuyến công khai read-only. Ưu tiên `GUEST` → `RESEARCHER` → `ADMIN`; `VIEWER` và `OPERATOR` mở sau các mô-đun nghiên cứu chính. Nếu P0-A hoặc chất lượng dữ liệu đang đỏ, không chuyển WIP sang workspace mở rộng. Demo công khai vẫn read-only cho đến khi toàn bộ cổng bảo mật đạt.

### 5.7. Thực nghiệm, khóa luận và phát hành — `EXP-001`, `THESIS-010`, `RELEASE-THESIS`, `QA-001`, `DEPLOY-001`, `RELEASE-001`

1. Thiết kế thực nghiệm trước khi chạy: cùng dataset/graph/hazard/config cho baseline và phương án đề xuất; gồm tuyến khả thi, thời gian, phơi nhiễm, đóng đường, độ nhạy trọng số và trường hợp không tìm được tuyến. Thêm đánh giá ML/allocation khi các gate tương ứng đạt.
2. Lưu raw CSV/JSON, code tạo bảng/figure, seed, commit SHA và manifest. Không chọn một run thuận lợi rồi bỏ các run khác. Viết chương phương pháp/kết quả song song với artifact; bản thảo chính trước 18/02, thesis RC trước 28/02.
3. Kiểm tra Maven `verify` (architecture, unit, PostGIS integration), Python pytest/Ruff/MyPy, Frontend lint/typecheck/build, smoke E2E. Mỗi migration mới phải dựng được DB sạch qua Flyway.
4. Demo read-only qua HTTPS, DB không public, secret ngoài repo, backup/rollback thử được. Release note ghi giới hạn dữ liệu, tính năng có điều kiện và known issues; gắn tag V1.0 sau cổng QA.

## 6. Cách điều hành mỗi task

1. Chọn đúng một task lớn hoặc tối đa hai task nhỏ từ [TASKS.md](TASKS.md). Ghi mục tiêu, phạm vi, phụ thuộc, input version và tiêu chí nghiệm thu trước khi code.
2. Chốt hợp đồng dữ liệu/OpenAPI và migration theo use case. Viết test cùng chức năng, chạy cổng liên quan trong môi trường hiện tại. Không ghi PASS nếu chưa chạy.
3. Với dữ liệu mới, cập nhật manifest, checksum, classification và giới hạn; với thay đổi kiến trúc có ADR; với kết quả mới, lưu seed/config/commit và artifact thô.
4. Sau mỗi task, cập nhật `TASKS.md` và `PROJECT_STATUS.md`, ghi blocker và ngày quyết định. Cuối tuần review đường găng và bản thảo với GVHD.

## 7. Việc cụ thể ngay sau tài liệu này

1. Hoàn thành `DAT-001` từ `GIS/.../00_Danh_muc/`, ưu tiên 5 nhóm đầu vào đường găng; hỏi GVHD về nguồn địa giới và scope P0-A/P0-B (`GOV-001`).
2. Thực hiện `GIS-001`: lọc polygon `Xã Bát Xát` từ bản sao raw, đối chiếu 5 đơn vị cũ và nguồn chính thức; chỉ khi đạt mới đưa vào `data/processed/` và PostGIS.
3. Quyết định DEM/land cover phủ đủ xã mới trước khi copy thêm; kiểm tra OSM PBF và graph; sau đó bắt đầu lát cắt Dijkstra → API → WebGIS.

## 8. Lộ trình hoàn thiện đầy đủ sau nguyên mẫu V1.0

Đây là **backlog dự kiến**, không phải cam kết của mốc khóa luận hoặc V1.0. Chỉ định ngày và chuyển thành task trong `TASKS.md` sau khi có kết quả gate dữ liệu, khối lượng thực tế và ý kiến GVHD. Với một người phát triển, làm tuần tự theo các đợt sau; không mở đồng thời mọi workspace.

| Đợt dự kiến | Phụ thuộc | Đầu ra chức năng | Cổng hoàn thành |
| --- | --- | --- | --- |
| Sau bảo vệ, 05/2027 | V1.0 ổn định; catalog dữ liệu | Đăng nhập/refresh, permission, owner/share, audit; Research Workspace v1: quản lý dataset/metadata, phiên bản và quyền chia sẻ | Integration test anonymous, owner, shared, stranger, đổi role; dữ liệu nghiên cứu riêng tư mặc định |
| 06/2027 | Auth và dataset catalog | Research Workspace v2: GIS/hydrology batch jobs, model registry/evaluation, routing/allocation lab, scenario/simulation, experiment và report export | Mỗi run có input/seed/commit/metric; job idempotent; ML chỉ hiện khi đã qua gate khoa học |
| 07/2027 | Research v2 và reviewer độc lập | Publication Workflow và Admin Console: review chuyên môn, approve/reject, publish/archive/revoke; user/role/permission, storage/job/audit/monitoring/config | Không tự duyệt; Admin không mặc định xác nhận khoa học; domain event làm mới bản công khai/cache mà không sửa kết quả lịch sử |
| 08/2027 | Auth, public API và dữ liệu địa phương có quyền sử dụng | Viewer: hồ sơ/vị trí/lịch sử/so sánh/phản ánh. Operator: dashboard vùng, dân cư tổng hợp, điểm trú, đường, phương án tham khảo, báo cáo thực địa | Viewer chỉ thấy dữ liệu của mình; Operator bị giới hạn địa lý; dữ liệu cá nhân không xuất ở API công khai |
| Sau các đợt trên | Bằng chứng tải và nhu cầu vận hành | Tối ưu truy vấn, job queue hoặc WebSocket có kiểm soát, runbook, giám sát, backup/restore, kiểm thử bảo mật và tải | Chỉ thêm hạ tầng khi đo được bottleneck; kiểm tra quyền WebSocket và rate limit trước khi mở |

Mỗi workspace có màn hình danh sách/chi tiết/tạo hoặc sửa theo quyền, trạng thái chờ/lỗi/rỗng, API contract và test truy cập. Mô-đun nghiên cứu chỉ dùng artifact batch có provenance. Không đưa SOS, phát lệnh sơ tán hoặc điều hành khẩn cấp thật vào các đợt này nếu chưa có phạm vi, dữ liệu và cơ chế trách nhiệm được phê duyệt riêng.
