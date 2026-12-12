# GuardBatXat

GuardBatXat là nguyên mẫu WebGIS hỗ trợ phân tích phương án sơ tán trước nguy cơ sạt lở tại xã Bát Xát, tỉnh Lào Cai. Hệ thống kết hợp dữ liệu GIS, đánh giá nguy cơ tương đối, thuật toán đồ thị, quản lý điểm trú và mô phỏng kịch bản. Đây là sản phẩm nghiên cứu, không phải hệ thống cảnh báo hay điều hành sơ tán chính thức.

## Trạng thái hiện tại

Mốc cơ sở ngày 12/12/2026: repository mới ở giai đoạn lập kế hoạch và dựng cấu trúc; chưa có ứng dụng chạy được, migration, dữ liệu đã kiểm chứng hay kết quả thực nghiệm. Trạng thái tiến độ là **có rủi ro nhưng còn khả năng phục hồi** nếu khóa phạm vi P0 và hoàn thành cổng dữ liệu ngày 10/01/2027.

Hai tuyến bàn giao được quản lý riêng:

- **Tuyến khóa luận:** MVP ngày 09/01/2027, bản ứng viên ngày 26/01/2027, bản thảo hoàn chỉnh ngày 18/02/2027 và bản nộp ngày 28/02/2027.
- **Tuyến nghiên cứu GuardBatXat:** tích hợp bốn mô-đun trước 07/03/2027, đóng băng thực nghiệm trước 15/03/2027 và phát hành nguyên mẫu trước 31/03/2027.

## Cấu trúc repository

```text
GuardBatXat/
├── backend/            Java 21, Spring Boot, Spring Modulith
├── frontend/           Next.js, TypeScript, WebGIS
├── ml-engine/          Python GIS/ML chạy theo batch
├── data/               Dữ liệu theo các tầng raw/interim/processed
├── artifacts/          Mô hình, raster, vector và metrics được sinh ra
├── research/           Notebook, thực nghiệm, hình và kết quả
├── database/           Script init, seed và import hỗ trợ
├── contracts/          OpenAPI, JSON Schema và hợp đồng dữ liệu
├── infrastructure/     Docker, Nginx và monitoring
├── docs/               Đặc tả, kiến trúc, kế hoạch và trạng thái
├── scripts/            Tự động hóa cục bộ
└── .github/workflows/  CI/CD (khởi tạo ở Phase 1)
```

## Tài liệu điều hành

- [Đặc tả tổng thể](docs/MASTER_SPECIFICATION.md)
- [Tổng quan và phạm vi](docs/PROJECT_OVERVIEW.md)
- [Kiến trúc](docs/ARCHITECTURE.md)
- [Công nghệ](docs/TECH_STACK.md)
- [Thiết kế dữ liệu](docs/DATABASE_DESIGN.md)
- [Lộ trình](docs/ROADMAP.md)
- [Danh sách công việc](docs/TASKS.md)
- [Trạng thái dự án](docs/PROJECT_STATUS.md)
- [Sổ đăng ký rủi ro](docs/RISK_REGISTER.md)

## Bắt đầu phát triển

Chưa có lệnh chạy vì các ứng dụng chưa được bootstrap. Công việc kế tiếp là hoàn thành Phase 1 theo [TASKS.md](docs/TASKS.md): Maven Wrapper và backend health check, PostGIS bằng Docker Compose, Python package tối thiểu, Next.js shell và kiểm thử kết nối đầu-cuối.

Mọi dữ liệu mô phỏng phải gắn nhãn `SIMULATED`; dữ liệu chưa xác minh không được trình bày như dữ liệu thực tế.
"# KLTN" 
