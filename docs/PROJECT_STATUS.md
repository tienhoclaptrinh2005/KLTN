# Trạng thái dự án

**Cập nhật:** 12/12/2026, Asia/Ho_Chi_Minh  
**Tình trạng chung:** 🔴 Có rủi ro — chưa có code/dataset chạy được và mốc 01–14/12 trong đề cương gần hết. Hạn 31/03/2027 vẫn khả thi nếu foundation hoàn thành 21/12 và cổng dữ liệu được chốt 10/01.

## 1. Tóm tắt theo trụ cột

| Trụ cột | Trạng thái | Bằng chứng hiện tại | Việc kế tiếp |
| --- | --- | --- | --- |
| Phạm vi/nghiên cứu | Vàng | Có đề cương V3, bản khóa luận và Master Specification; tồn tại xung đột ML | GVHD duyệt scope hai tầng và gate |
| Repository/kiến trúc | Vàng | Đã có monorepo skeleton và tài liệu; chưa bootstrap ứng dụng | Phase 1 foundation |
| Dữ liệu GIS | Đỏ | Chưa có inventory/metadata/dataset được xác minh trong repo | Xác minh ranh giới, DEM, OSM và inventory sạt lở |
| Backend | Đỏ | Chưa có Maven project, migration, API hoặc test | Bootstrap Boot/Modulith + ArchitectureTest |
| Frontend | Đỏ | Chưa có Next.js app | Bootstrap shell + health/map vertical slice |
| Python GIS/ML | Đỏ | Chưa có package/pipeline/test | Bootstrap package và data inventory |
| Thực nghiệm | Đỏ | Chưa có graph/hazard/model/metrics | Chỉ bắt đầu sau versioned inputs |
| Deployment | Đỏ | Docker daemon chưa chạy; chưa có Compose/CI | Khởi động Docker, Compose health, CI |

## 2. Đã thực hiện trong baseline

- Đọc và đối chiếu `Landslide_BatXatV3.docx`, `KLTN_VuManhTien_DH13C8_FINAL.docx` và Master Prompt.
- Xác định khác biệt phạm vi: khóa luận cho phép chỉ số nguy cơ tương đối và không bắt buộc ML; Master Prompt đặt LR/RF trong P0.
- Chọn kế hoạch hai tầng: P0-A khóa luận không phụ thuộc ML, P0-B nghiên cứu chỉ công bố ML khi qua gate dữ liệu.
- Tạo cấu trúc monorepo, quy tắc agent, kiến trúc, baseline công nghệ, thiết kế DB theo wave, roadmap, backlog và risk register.
- Lưu nguyên văn Master Prompt tại `docs/MASTER_SPECIFICATION.md`.

## 3. Kiểm kê môi trường

| Công cụ | Kết quả 12/12/2026 |
| --- | --- |
| Git | 2.46.0; repository đã được khởi tạo nhánh `main` tại `D:\KLTN` (chưa commit) |
| Java | 21.0.8 LTS |
| Maven | Chưa có trên PATH; dùng Maven Wrapper |
| Node.js / npm / pnpm | 24.18.0 / 11.16.0 / 11.25.0 |
| Python | 3.11.6 |
| Docker / Compose | 29.7.2 / 5.5.0; Docker daemon chưa chạy |

## 4. Blocker và quyết định cần người dùng/GVHD

1. **Phạm vi ML:** xác nhận gate ngày 10/01 và cho phép phát hành khóa luận bằng chỉ số nguy cơ tương đối nếu inventory không đủ.
2. **Ranh giới xã mới:** chọn nguồn geometry có thể kiểm chứng theo địa giới 01/07/2025.
3. **Sạt lở lịch sử:** chưa biết số lượng, chất lượng tọa độ, license và khả năng spatial CV.
4. **Điểm trú/sức chứa:** chưa có danh sách xác minh; allocation có thể chỉ là mô phỏng.
5. **Docker:** cần bật Docker Desktop trước task DB/Testcontainers.

## 5. Việc ưu tiên tiếp theo

1. GOV-001 và DAT-001: duyệt scope/gate, lập data inventory trước 14/12.
2. FND-BE-001 và FND-DB-001: backend + PostGIS trước 17/12.
3. FND-PY-001 và FND-FE-001: Python/Next skeleton trước 19/12.
4. FND-E2E-001/FND-CI-001: vertical health và CI trước 21/12.
5. Chỉ sau đó chuyển sang ranh giới, DEM và graph OSM.

## 6. Build và test

Chưa có code để build/test nên không có test ứng dụng nào được tuyên bố thành công. Kiểm tra baseline đã chạy: đủ các tài liệu bắt buộc, liên kết Markdown cục bộ hợp lệ, Master Specification có 1.804 dòng và quy tắc ignore cho dữ liệu/artifact lớn hoạt động.
