# Quy tắc phát triển GuardBatXat

## Thứ tự đọc bắt buộc

1. `docs/PROJECT_STATUS.md` để biết trạng thái thực tế.
2. `docs/TASKS.md` để chọn đúng task đang ưu tiên.
3. `docs/ROADMAP.md` để kiểm tra cổng tiến độ và phạm vi.
4. `docs/MASTER_SPECIFICATION.md` và tài liệu/ADR liên quan đến task.
5. Mã nguồn, test, migration và hợp đồng dữ liệu hiện hữu trước khi sửa.

Khi có xung đột, ưu tiên theo thứ tự: yêu cầu mới nhất của người dùng/GVHD; bằng chứng dữ liệu đã kiểm chứng; phạm vi khóa luận trong `KLTN_VuManhTien_DH13C8_FINAL.docx`; quyết định trong ADR; Master Specification; roadmap và backlog. Không tự giải quyết xung đột khoa học bằng cách đổi tên hoặc phóng đại kết quả.

## Quy trình task

- Chỉ bắt đầu task có ID, mục tiêu, phạm vi, tiêu chí nghiệm thu và phụ thuộc rõ ràng.
- Giới hạn WIP: một task lớn hoặc tối đa hai task nhỏ cùng lúc đối với một người phát triển.
- Ưu tiên đường găng dữ liệu → nguy cơ → phơi nhiễm cạnh → định tuyến → WebGIS → thực nghiệm.
- Không bắt đầu P1/P2 nếu task P0 đang bị bỏ dở, trừ khi đó là cách duy nhất để gỡ blocker P0.
- Viết test cùng chức năng; chạy build, lint, type-check và test liên quan trước khi đánh dấu hoàn thành.
- Sau mỗi task, cập nhật `docs/TASKS.md` và `docs/PROJECT_STATUS.md`; quyết định kiến trúc quan trọng phải có ADR.
- Không tuyên bố build/test thành công nếu chưa chạy trong môi trường hiện tại.

## Ranh giới kiến trúc

- Backend là modular monolith với bốn mô-đun nghiệp vụ: `hazard`, `shelter`, `evacuation`, `simulation`.
- Mô-đun chỉ truy cập mô-đun khác qua public Module API, Named Interface hoặc domain event đã công bố.
- Không truy cập repository/entity nội bộ của mô-đun khác; không tạo phụ thuộc vòng.
- Domain cốt lõi không phụ thuộc Spring MVC, JPA, Redis, HTTP client hoặc định dạng truyền tải.
- `simulation` được phép điều phối `hazard`, `shelter`, `evacuation`; chiều ngược lại bị cấm.
- Python xử lý GIS/ML theo batch; Java điều phối nghiệp vụ và định tuyến. Không thêm FastAPI nếu chưa có ADR và nhu cầu đã đo được.
- Caffeine/Redis, WebSocket, XGBoost, Minimum Cost Flow và A* nâng cao không được làm chậm P0.

## Dữ liệu và tính liêm chính nghiên cứu

- Mỗi tập dữ liệu phải có nguồn, giấy phép, thời điểm thu thập, phạm vi, CRS, độ phân giải, checksum, bước xử lý, mức tin cậy và giới hạn.
- Phân loại bắt buộc: `OBSERVED`, `DERIVED`, `ESTIMATED`, `SIMULATED`. Không trộn dữ liệu mô phỏng với dữ liệu quan sát.
- Không commit secret, dữ liệu dân cư định danh, raster/model dung lượng lớn hoặc file môi trường thật.
- Không gọi chỉ số nguy cơ tương đối là xác suất sạt lở. Chỉ công bố kết quả ML nếu qua cổng dữ liệu, kiểm định theo không gian và kiểm tra leakage.
- Điểm trú chưa được địa phương xác minh phải ghi là `CANDIDATE`; sức chứa thiếu nguồn chỉ được dùng trong kịch bản `SIMULATED`.
- Không tính mét trực tiếp trên EPSG:4326; dùng geography hoặc CRS chiếu phù hợp, ưu tiên EPSG:32648 cho phép đo tại khu vực nghiên cứu.

## Kiểm thử tối thiểu

- Architecture test phải xác minh Spring Modulith và quy tắc phụ thuộc.
- Unit test bắt buộc cho hàm chi phí, Dijkstra, xử lý cạnh đóng, thiếu nguy cơ, sức chứa và phân bổ.
- Integration test dùng PostgreSQL/PostGIS thật qua Testcontainers khi môi trường cho phép.
- Thuật toán phải được kiểm tra bằng đồ thị nhỏ có đáp án biết trước trước khi dùng dữ liệu Bát Xát.
- Kết quả thực nghiệm phải lưu dataset/model/graph/config version, seed và commit SHA để tái lập.

## Bảo mật và vận hành

- Không hardcode secret, token, mật khẩu, URL môi trường hoặc ngưỡng khoa học.
- Không log dữ liệu cá nhân, JWT hoặc thông tin bí mật.
- Demo công khai phải là read-only cho tới khi auth/RBAC và kiểm tra upload hoàn thành.
- Migration Flyway là nguồn schema chính thức; không dùng `ddl-auto=update` ngoài thử nghiệm cục bộ tạm thời.
- Thay đổi phá hủy dữ liệu cần backup, kế hoạch rollback và phê duyệt rõ ràng.
