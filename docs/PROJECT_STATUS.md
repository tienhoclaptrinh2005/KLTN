# Trạng thái dự án

**Cập nhật:** 29/12/2026, Asia/Ho_Chi_Minh

**Tình trạng chung:** 🟡 Có rủi ro dữ liệu — Phase 1 foundation chạy đầu-cuối ở local và GitHub Actions ba job đã xanh trên commit `761d1b1`. Đã có gói GIS tiếp nhận cục bộ và inventory nguồn, nhưng chưa có dataset Bát Xát được xác minh/publish; hạn 31/03/2027 vẫn phụ thuộc việc chốt scope/GVHD và cổng dữ liệu ngày 10/01.

## 1. Tóm tắt theo trụ cột

| Trụ cột | Trạng thái | Bằng chứng hiện tại | Việc kế tiếp |
| --- | --- | --- | --- |
| Phạm vi/nghiên cứu | Vàng | Có đề cương V3, bản khóa luận và Master Specification; tồn tại xung đột ML | GVHD duyệt scope hai tầng và gate |
| Repository/kiến trúc | Xanh | Monorepo, ADR, Spring Modulith boundary và ArchitectureTest đã chạy | Giữ boundary khi thêm vertical slice |
| Dữ liệu GIS | Vàng | `/GIS/` local có 6.810 tệp; đã copy đủ 5 tệp `BatXat_moi_2.*` vào `data/raw/boundary/batxat_moi_2/` và đối chiếu SHA-256; chưa xác minh/publish ranh giới | Hoàn thành inventory; xác minh ranh giới xã Bát Xát mới, DEM và OSM |
| Backend | Xanh foundation | Boot 3.5.16/Modulith 1.4.14; Flyway, deny-default, health và 4 tests pass | Chỉ thêm use case theo task dữ liệu |
| Frontend | Xanh foundation | Next 16.5.1/Leaflet; lint, type-check, build và health proxy pass | Thêm boundary đã xác minh, không vẽ giả |
| Python GIS/ML | Xanh foundation | Package/CLI/manifest validation; 3 tests, Ruff, MyPy pass | DAT-001 rồi mới thêm GIS dependency/pipeline |
| Thực nghiệm | Đỏ | Chưa có graph/hazard/model/metrics | Chỉ bắt đầu sau versioned inputs |
| Hạ tầng/CI | Xanh foundation | Compose PostGIS healthy; GitHub Actions Backend, Python và Frontend đều pass trên commit `761d1b1` | Giữ CI xanh khi thêm dữ liệu và chức năng |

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
- Sửa cấu hình Python 3.11 cho runner GitHub; ba job của run `51798343013` đều pass.
- Chuyển gói GIS tiếp nhận sang `/GIS/` bị Git bỏ qua, đối chiếu hai bộ ranh giới và xác định ứng viên phạm vi xã Bát Xát mới.
- Copy bộ shapefile ranh giới ứng viên vào `data/raw/boundary/batxat_moi_2/`; 5/5 tệp trùng SHA-256 với nguồn và được Git bỏ qua.
- Lập `docs/IMPLEMENTATION_PLAN.md` để triển khai ROADMAP thành task, phụ thuộc, cổng dữ liệu/bảo mật, kiểm thử và đầu ra theo từng mốc; tài liệu là kế hoạch, không chứng minh các task GIS đã hoàn thành.

## 3. Kiểm kê môi trường

| Công cụ | Kết quả đã ghi nhận |
| --- | --- |
| Git | 2.46.0; repository nhánh `main` tại `D:\KLTN`, đã push lên GitHub |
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
5. **Tiến độ GIS:** hạn GIS-001 (23/12) và GIS-002 (27/12) đã qua trong khi bước xác minh dữ liệu chưa đạt; cần kế hoạch phục hồi và báo GVHD nếu mốc MVP 09/01 không khả thi.

## 5. Việc ưu tiên tiếp theo

1. GOV-001: xin GVHD xác nhận scope hai tầng/gate ML; ADR-0003 vẫn `Proposed`.
2. DAT-001: lập inventory/gap matrix có nguồn, license, CRS, resolution và trạng thái truy cập; ưu tiên ranh giới, DEM, OSM, kiểm kê sạt lở và điểm trú.
3. GIS-001: chỉ import ranh giới xã mới sau khi nguồn và địa giới 01/07/2025 được xác minh.
4. GIS-002/GIS-003: DEM/slope và graph OSM theo metadata/version/checksum.
5. Không mở endpoint ghi/JWT hoặc tính hazard/route trước dữ liệu đầu vào tương ứng.

## 6. Build và test đã xác minh

| Cổng | Kết quả thực tế |
| --- | --- |
| Backend `mvnw.cmd verify` | PASS local 21/12 — ArchitectureTest 1/1; Testcontainers/Flyway/security health 3/3 |
| PostgreSQL/PostGIS | PASS local 21/12 — PostgreSQL 17.5, PostGIS 3.5, migration v3; SRID probe 4326 đã pass trước đó |
| Python | PASS local 21/12 — pytest 3/3; Ruff; MyPy strict trên Python 3.11.6 |
| Frontend | PASS local 21/12 — frozen install, peer check, ESLint, TypeScript, Next production build |
| E2E local | PASS — direct/proxy health `UP`; trang 200; anonymous admin 403 |
| GitHub Actions | PASS remote commit `761d1b1` — cả Backend, Python và Frontend xanh; [run 51798343013](https://github.com/tienhoclaptrinh2005/KLTN/actions/runs/51798343013) |
