# Backlog điều hành

Cập nhật: 29/12/2026. Trạng thái: `DONE`, `NEXT`, `TODO`, `BLOCKED`, `CONDITIONAL`, `DEFERRED`.

## 1. Việc đã hoàn thành

| ID | P | Trạng thái | Công việc | Bằng chứng / tiêu chí |
| --- | --- | --- | --- | --- |
| PLN-001 | P0 | DONE | Kiểm kê repository và môi trường | Xác nhận chỉ có 2 DOCX, chưa có code/git; ghi toolchain trong status |
| PLN-002 | P0 | DONE | Đối chiếu Master Prompt và đề cương khóa luận | Phát hiện xung đột ML bắt buộc vs không bắt buộc; tạo scope hai tầng |
| PLN-003 | P0 | DONE | Tạo cấu trúc monorepo và tài liệu điều hành | README, AGENTS, overview, architecture, stack, DB, roadmap, tasks, status, risk |
| PLN-004 | P0 | DONE | Lưu Master Prompt vào repository | `docs/MASTER_SPECIFICATION.md` |
| PLN-005 | P0 | DONE | Lập kế hoạch thực thi chi tiết từ trạng thái 29/12 | `docs/IMPLEMENTATION_PLAN.md` nêu phụ thuộc, đầu ra, gate dữ liệu/bảo mật, kiểm thử và mốc khóa luận/V1.0; phụ thuộc PROJECT_STATUS, TASKS, ROADMAP, Master Specification và ADR |
| FND-SEC-001 | P0 | DONE | Thiết kế actor, role-permission, API và security foundation | Use case, matrix, `SECURITY_DESIGN.md`, OpenAPI và ADR-0004 thống nhất 5 nhóm người dùng |

## 2. Sprint phục hồi 12–21/12/2026

| ID | P | Trạng thái | Hạn | Công việc | Tiêu chí nghiệm thu |
| --- | --- | --- | --- | --- | --- |
| GOV-001 | P0 | NEXT | 14/12 | Xin GVHD xác nhận scope hai tầng và gate ML | Có quyết định GO/NO-GO rule bằng văn bản; cập nhật ADR-0003 |
| DAT-001 | P0 | NEXT | 14/12 | Chuẩn hóa data inventory và data gap matrix từ gói `/GIS/` | Đã có catalog/checksum nguồn; cần chuẩn hóa mỗi nguồn với owner, URL/citation, license, CRS, độ phân giải, classification và trạng thái sử dụng |
| FND-BE-001 | P0 | DONE | 16/12 | Bootstrap Spring Boot + Maven Wrapper | Java 21; Boot 3.5.16; Modulith 1.4.14; Maven `verify` pass |
| FND-BE-002 | P0 | DONE | 17/12 | Tạo module package/API và ArchitectureTest | `ApplicationModules.verify()` pass; không circular dependency |
| FND-DB-001 | P0 | DONE | 17/12 | Docker Compose PostgreSQL/PostGIS | Image 17-3.5 pin digest; Compose health `healthy`; PostGIS 3.5 hoạt động |
| FND-DB-002 | P0 | DONE | 18/12 | Flyway foundation migration | 3 migration tạo extension, RBAC, catalog/publication và least privilege; Testcontainers pass |
| FND-PY-001 | P0 | DONE | 18/12 | Bootstrap Python package/pipeline shell | Lockfile, CLI `--help`, 3 pytest, Ruff và MyPy pass |
| FND-FE-001 | P0 | DONE | 19/12 | Bootstrap Next.js/TS/Tailwind | pnpm lock; peer check, lint, type-check và production build pass |
| FND-E2E-001 | P0 | DONE | 20/12 | Health endpoints và kết nối FE–BE–DB | Direct/proxy health `UP`, SRID 4326, web 200; anonymous admin 403 |
| FND-CI-001 | P0 | DONE | 21/12 | Khắc phục và xác minh CI tối thiểu cho 3 workspace | GitHub Actions run `51798343013` pass cả Backend, Python và Frontend trên commit `761d1b1` |
| FND-DOC-001 | P0 | DONE | 21/12 | Cập nhật lệnh chạy và kết quả build/test | README/STATUS và tài liệu thiết kế phản ánh foundation thực tế |

## 3. GIS và MVP đến 10/01/2027

| ID | P | Trạng thái | Hạn | Công việc | Tiêu chí nghiệm thu |
| --- | --- | --- | --- | --- | --- |
| GIS-001 | P0 | TODO | 23/12 | Xác minh ranh giới xã mới | Đã copy 5 tệp ranh giới ứng viên, SHA-256 trùng nguồn; còn phải lọc đúng xã, đối chiếu địa giới chính thức, kiểm tra geometry/phiên bản và không nhầm huyện cũ |
| GIS-002 | P0 | TODO | 27/12 | Import DEM và dẫn xuất slope | CRS/grid/NoData/metadata được kiểm tra; artifact versioned |
| GIS-003 | P0 | TODO | 30/12 | Tải và kiểm tra mạng OSM | Báo cáo topology/connectivity/direction/access; graph v0 |
| GIS-004 | P0 | TODO | 02/01 | Import graph vào PostGIS | Node/edge count, geometry/index, version và checksum |
| HAZ-001 | P0 | TODO | 04/01 | Risk-index pipeline v0 | Công thức/config/NoData/limitation rõ; output có nhãn DERIVED |
| ROUTE-001 | P0 | TODO | 06/01 | Dijkstra baseline trên graph nhỏ | Test đáp án biết trước: optimal, unreachable, directed, parallel edge |
| ROUTE-002 | P0 | TODO | 08/01 | Routing API + route GeoJSON | Distance/time metrics; graph version; validation/error contract |
| WEB-001 | P0 | TODO | 09/01 | WebGIS vertical slice | Basemap, boundary, start/end, route, loading/error/disclaimer |
| GATE-001 | P0 | TODO | 10/01 | Đánh giá khả thi ML | GO/NO-GO có bằng chứng theo ROADMAP; cập nhật status/ADR |
| GATE-002 | P0 | TODO | 10/01 | Đánh giá shelter/capacity | Danh sách verified/candidate và quy tắc dùng simulated capacity |

## 4. Core thesis và nguyên mẫu

| ID | P | Trạng thái | Hạn | Công việc | Tiêu chí nghiệm thu |
| --- | --- | --- | --- | --- | --- |
| HAZ-010 | P0 | TODO | 17/01 | Risk-index v1 + edge exposure | Không dùng mean sai lệch theo segmentation; missing != safe |
| ML-010 | P0-B | CONDITIONAL | 24/01 | Dataset + LR/RF baseline | Chỉ chạy khi GATE-001 GO; spatial CV; metric/config/seed lưu đủ |
| SHEL-010 | P0 | TODO | 24/01 | Shelter candidate API/screening | Verification/capacity source/access snap được trả về |
| ROUTE-010 | P0 | TODO | 31/01 | Multi-criteria edge cost + Dijkstra | Trọng số hợp lệ; normalized refs versioned; unit tests pass |
| ROUTE-011 | P0 | TODO | 04/02 | Road closure + alternative route | Overlay bất biến; NO_FEASIBLE_ROUTE đúng; không sửa graph gốc |
| WEB-010 | P0 | TODO | 07/02 | Routing comparison UI | Baseline và proposed cùng input version, chỉ số hiển thị cạnh nhau |
| FREEZE-001 | P0 | TODO | 14/02 | Freeze dataset/method/config | Manifest, config hash, change-control rule và draft phương pháp |
| ALLOC-010 | P0-B | TODO | 19/02 | Greedy Allocation | Không vượt capacity; báo unallocated; deterministic tests |
| SIM-010 | P0-B | TODO | 21/02 | Scenario run v1 | Road/shelter overrides, frozen input versions, metric export |
| THESIS-010 | P0 | TODO | 18/02 | Bản thảo nội dung chính | Mô tả đúng artifact thật, có hạn chế và không có số giả |
| RELEASE-THESIS | P0 | TODO | 28/02 | Thesis release candidate | Build/test, data manifest, experiment result và báo cáo đồng bộ |

## 5. Tháng 03/2027

| ID | P | Trạng thái | Hạn | Công việc | Tiêu chí nghiệm thu |
| --- | --- | --- | --- | --- | --- |
| WEB-020 | P0-B | TODO | 07/03 | Tích hợp bốn mô-đun | Luồng M01–M04, state lỗi/rỗng/tải, provenance và disclaimer |
| EXP-001 | P0 | TODO | 15/03 | Thực nghiệm và sensitivity | Cùng input; đủ baseline; raw CSV/JSON + figure + manifest |
| PERF-001 | P1 | TODO | 18/03 | Benchmark/query review | JMH/API timing và EXPLAIN cho truy vấn chính; tối ưu có số đo |
| DEPLOY-001 | P0 | TODO | 22/03 | Demo read-only + HTTPS | DB không public; secret ngoài repo; health/smoke/rollback docs |
| QA-001 | P0 | TODO | 24/03 | Regression/code freeze | CI xanh; architecture/integration/e2e smoke; known issues ghi rõ |
| RELEASE-001 | P0 | TODO | 31/03 | GuardBatXat V1.0 | Tag, release note, backup, video demo, artifact truy xuất được |

## 6. Không đưa vào đường găng

`A*` nâng cao, XGBoost, Minimum Cost Flow, Redis, WebSocket/STOMP, FastAPI, R2, Prometheus/Grafana, Google Sign-In, Kafka, Kubernetes và microservices là `DEFERRED` cho tới khi toàn bộ P0 liên quan đã đạt cổng.
