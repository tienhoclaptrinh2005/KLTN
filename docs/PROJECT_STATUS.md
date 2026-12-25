# Trạng thái dự án

**Cập nhật:** 21/12/2026, Asia/Ho_Chi_Minh

**Tình trạng chung:** 🟡 Có rủi ro dữ liệu và CI — Phase 1 foundation chạy đầu-cuối ở local. Lần chạy GitHub Actions đầu tiên dừng ở bước thiết lập Python trước khi chạy test; bản sửa workflow đã được xác minh cục bộ và đang chờ push/rerun. Đã có gói GIS tiếp nhận cục bộ và inventory nguồn, nhưng chưa có dataset Bát Xát được xác minh/publish; hạn 31/03/2027 vẫn phụ thuộc việc chốt scope/GVHD và cổng dữ liệu ngày 10/01.

## 1. Tóm tắt theo trụ cột

| Trụ cột | Trạng thái | Bằng chứng hiện tại | Việc kế tiếp |
| --- | --- | --- | --- |
| Phạm vi/nghiên cứu | Vàng | Có đề cương V3, bản khóa luận và Master Specification; tồn tại xung đột ML | GVHD duyệt scope hai tầng và gate |
| Repository/kiến trúc | Xanh | Monorepo, ADR, Spring Modulith boundary và ArchitectureTest đã chạy | Giữ boundary khi thêm vertical slice |
| Dữ liệu GIS | Vàng | `/GIS/` local có 6.810 tệp, 7.916.777.042 byte, catalog/checksum nguồn; chưa có dataset được xác minh/publish | Chuẩn hóa inventory; xác minh ranh giới xã Bát Xát mới, DEM và OSM |
| Backend | Xanh foundation | Boot 3.5.16/Modulith 1.4.14; Flyway, deny-default, health và 4 tests pass | Chỉ thêm use case theo task dữ liệu |
| Frontend | Xanh foundation | Next 16.5.1/Leaflet; lint, type-check, build và health proxy pass | Thêm boundary đã xác minh, không vẽ giả |
| Python GIS/ML | Xanh foundation | Package/CLI/manifest validation; 3 tests, Ruff, MyPy pass | DAT-001 rồi mới thêm GIS dependency/pipeline |
| Thực nghiệm | Đỏ | Chưa có graph/hazard/model/metrics | Chỉ bắt đầu sau versioned inputs |
| Hạ tầng/CI | Vàng | Compose PostGIS healthy; workflow 3 job đã tạo; remote Python job lỗi do khóa bản `3.11.6` không có trên Ubuntu 26.04 | Push bản sửa dùng nhánh `3.11`, rerun và xác minh cả 3 job xanh |

## 2. Đã thực hiện

- Đọc và đối chiếu `Landslide_BatXatV3.docx`, `KLTN_VuManhTien_DH13C8_FINAL.docx` và Master Prompt.
- Xác định khác biệt phạm vi: khóa luận cho phép chỉ số nguy cơ tương đối và không bắt buộc ML; Master Prompt đặt LR/RF trong P0.
- Chọn kế hoạch hai tầng: P0-A khóa luận không phụ thuộc ML, P0-B nghiên cứu chỉ công bố ML khi qua gate dữ liệu.
- Tạo cấu trúc monorepo, quy tắc agent, kiến trúc, baseline công nghệ, thiết kế DB theo wave, roadmap, backlog và risk register.
- Lưu nguyên văn Master Prompt tại `docs/MASTER_SPECIFICATION.md`.
- Thiết kế Use Case, ma trận role-permission, security, API và ADR-0004; `GUEST` là anonymous, bốn role được lưu trong DB.
- Bootstrap Spring Boot modular monolith với sáu boundary, Maven Wrapper và ArchitectureTest.
- Tạo Flyway V1–V3 cho PostGIS, catalog/provenance, RBAC, audit, idempotency và publication workflow; seed 4 role/34 permission.
- Bootstrap Python batch package với manifest validation và pipeline shell không tạo kết quả giả.
- Bootstrap Next.js/Leaflet với basemap, disclaimer, trạng thái dữ liệu và health proxy.
- Tạo CI ba workspace và xác minh lát cắt Frontend → Backend → PostgreSQL/PostGIS.
- Chuyển gói GIS tiếp nhận sang `/GIS/` bị Git bỏ qua, đối chiếu hai bộ ranh giới và xác định ứng viên phạm vi xã Bát Xát mới.

## 3. Kiểm kê môi trường

| Công cụ | Kết quả 12/12/2026 |
| --- | --- |
| Git | 2.46.0; repository đã được khởi tạo nhánh `main` tại `D:\KLTN` (chưa commit) |
| Java | 21.0.8 LTS |
| Maven | Wrapper 3.9.11; không cần Maven trên PATH |
| Node.js / npm / pnpm | 24.18.0 / 11.16.0 / 11.25.0 |
| Python | 3.11.6 |
| Docker / Compose | 29.7.2 / 5.5.0; daemon chạy, PostGIS Compose healthy |

## 4. Blocker và quyết định cần người dùng/GVHD

1. **Phạm vi ML:** xác nhận gate ngày 10/01 và cho phép phát hành khóa luận bằng chỉ số nguy cơ tương đối nếu inventory không đủ.
2. **Ranh giới xã mới:** `BatXat_moi_2` có một polygon OSM `Xã Bát Xát` phù hợp tên/phạm vi hiện hành; union năm đơn vị cũ trong `BatXat(moi)1` là lớp đối chứng. Cả hai vẫn là ứng viên cho tới khi geometry được đối chiếu nguồn chính thức theo địa giới 01/07/2025.
3. **Sạt lở lịch sử:** chưa biết số lượng, chất lượng tọa độ, license và khả năng spatial CV.
4. **Điểm trú/sức chứa:** chưa có danh sách xác minh; allocation có thể chỉ là mô phỏng.
5. **CI remote:** lần chạy đầu tiên thất bại tại `actions/setup-python` vì Python `3.11.6` không có cho Ubuntu 26.04. Workflow cục bộ đã chuyển sang nhánh tương thích `3.11` và các action dùng Node 24; cần commit/push rồi rerun để có bằng chứng remote.

## 5. Việc ưu tiên tiếp theo

1. FND-CI-001: push bản sửa workflow và chỉ đóng task sau khi cả ba job remote đều xanh.
2. GOV-001: xin GVHD xác nhận scope hai tầng/gate ML; ADR-0003 vẫn `Proposed`.
3. DAT-001: lập inventory/gap matrix có nguồn, license, CRS, resolution và trạng thái truy cập.
4. GIS-001: chỉ import ranh giới xã mới sau khi nguồn và địa giới 01/07/2025 được xác minh.
5. GIS-002/GIS-003: DEM/slope và graph OSM theo metadata/version/checksum.
6. Không mở endpoint ghi/JWT hoặc tính hazard/route trước dữ liệu đầu vào tương ứng.

## 6. Build và test đã xác minh

| Cổng | Kết quả thực tế |
| --- | --- |
| Backend `mvnw.cmd verify` | PASS local 21/12 — ArchitectureTest 1/1; Testcontainers/Flyway/security health 3/3 |
| PostgreSQL/PostGIS | PASS local 21/12 — PostgreSQL 17.5, PostGIS 3.5, migration v3; SRID probe 4326 đã pass trước đó |
| Python | PASS local 21/12 — pytest 3/3; Ruff; MyPy strict trên Python 3.11.6 |
| Frontend | PASS local 21/12 — frozen install, peer check, ESLint, TypeScript, Next production build |
| E2E local | PASS — direct/proxy health `UP`; trang 200; anonymous admin 403 |
| GitHub Actions | FAIL lần chạy đầu — dừng trước test tại bước cài Python; bản sửa local chưa được phép coi là remote green trước khi push/rerun |
