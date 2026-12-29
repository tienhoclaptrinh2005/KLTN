# GuardBatXat

GuardBatXat là nguyên mẫu WebGIS hỗ trợ phân tích phương án sơ tán trước nguy cơ sạt lở tại xã Bát Xát, tỉnh Lào Cai. Hệ thống kết hợp dữ liệu GIS, đánh giá nguy cơ tương đối, thuật toán đồ thị, quản lý điểm trú và mô phỏng kịch bản. Đây là sản phẩm nghiên cứu, không phải hệ thống cảnh báo hay điều hành sơ tán chính thức.

## Trạng thái hiện tại

Ngày 14/12/2026, Phase 1 foundation đã chạy được: Next.js/Leaflet → Spring Boot modular monolith → PostgreSQL/PostGIS và Python batch package. Build/test ba workspace cùng lát cắt health đầu-cuối đã pass. Dự án vẫn **có rủi ro dữ liệu**: chưa có ranh giới, DEM, OSM, inventory sạt lở hoặc điểm trú được xác minh, nên chưa có kết quả nguy cơ/định tuyến/thực nghiệm để công bố.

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
- [Use cases và role](docs/USE_CASES.md)
- [Ma trận role-permission](docs/ROLE_PERMISSION_MATRIX.md)
- [Thiết kế bảo mật](docs/SECURITY_DESIGN.md)
- [Đặc tả API](docs/API_SPECIFICATION.md)
- [Lộ trình](docs/ROADMAP.md)
- [Kế hoạch triển khai chi tiết](docs/IMPLEMENTATION_PLAN.md)
- [Danh sách công việc](docs/TASKS.md)
- [Trạng thái dự án](docs/PROJECT_STATUS.md)
- [Sổ đăng ký rủi ro](docs/RISK_REGISTER.md)

## Chạy local

Yêu cầu: Java 21, Node 24, pnpm 11.25, Python 3.11 và Docker Desktop.

```powershell
# 1. PostgreSQL/PostGIS
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
docker compose up -d postgis
docker compose ps

# 2. Backend (terminal riêng)
Set-Location backend
.\mvnw.cmd spring-boot:run

# 3. Frontend (terminal riêng, từ repository root)
Set-Location frontend
if (-not (Test-Path .env.local)) { Copy-Item .env.example .env.local }
pnpm install --frozen-lockfile
pnpm dev
```

Mở `http://localhost:3000`. Health trực tiếp ở `http://localhost:8080/api/v1/system/health` và qua frontend proxy ở `http://localhost:3000/backend/api/v1/system/health`.

Python batch foundation:

```powershell
Set-Location ml-engine
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.lock
.\.venv\Scripts\python.exe -m pip install --no-deps -e .
.\.venv\Scripts\guardbatxat-ml.exe --help
```

## Cổng kiểm tra

```powershell
# Backend unit + Testcontainers integration
Set-Location backend
.\mvnw.cmd verify

# Frontend
Set-Location ..\frontend
pnpm peers check
pnpm lint
pnpm typecheck
pnpm build

# Python
Set-Location ..\ml-engine
.\.venv\Scripts\python.exe -m pytest
.\.venv\Scripts\python.exe -m ruff check .
.\.venv\Scripts\python.exe -m mypy src tests
```

Mọi dữ liệu mô phỏng phải gắn nhãn `SIMULATED`; dữ liệu chưa xác minh không được trình bày như dữ liệu thực tế. Mật khẩu trong `.env.example` chỉ dành cho local và phải được thay ở môi trường khác.
