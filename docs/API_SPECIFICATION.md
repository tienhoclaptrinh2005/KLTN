# Đặc tả API nền tảng

Hợp đồng máy đọc nằm tại [`contracts/openapi.yaml`](../contracts/openapi.yaml). Tất cả endpoint dùng prefix `/api/v1`, trừ Spring Boot Actuator.

## 1. Endpoint foundation

| Method | Path | Auth | Mục đích | Trạng thái |
| --- | --- | --- | --- | --- |
| `GET` | `/actuator/health` | Public | Liveness/readiness của backend | Foundation |
| `GET` | `/api/v1/system/health` | Public | Xác minh Backend → PostgreSQL → PostGIS | Foundation |

`/api/v1/system/health` không trả hostname, credential hoặc chi tiết lỗi nội bộ. Khi DB/PostGIS không sẵn sàng, API trả trạng thái rõ và HTTP `503`.

## 2. Namespace đã dành trước

- `/api/v1/public/**`: bản đồ, nguy cơ, điểm trú và route công khai đã publish.
- `/api/v1/research/**`: dataset, analysis, model, scenario, simulation và experiment có ownership/share policy.
- `/api/v1/operations/**`: dữ liệu địa phương có geographic scope.
- `/api/v1/admin/**`: IAM, governance, publication, storage, job, audit và system configuration.
- `/api/v1/auth/**`: access/refresh token khi task xác thực được triển khai.

Namespace không đồng nghĩa với quyền. Mọi method vẫn cần permission và resource policy tương ứng.

## 3. Quy ước hợp đồng

- JSON dùng UTC ISO-8601; geometry dùng GeoJSON EPSG:4326.
- Lỗi theo `application/problem+json`, có `type`, `title`, `status`, `detail`, `instance`, `code`, `correlationId` và lỗi field khi validation thất bại.
- Tác vụ tạo/chạy/công bố dài hoặc có thể retry nhận header `Idempotency-Key`.
- Update trạng thái dùng version/ETag để phát hiện xung đột và trả `409` hoặc `412`.
- Response nghiên cứu trả kèm classification, source/version và limitations khi phù hợp.
- Pagination dùng `page`, `size`, `sort`; giới hạn `size` được cấu hình phía server.

## 4. Versioning

Thay đổi tương thích được thêm trong `v1`; thay đổi phá vỡ hợp đồng yêu cầu version mới hoặc giai đoạn deprecation. OpenAPI và integration test là cổng trước khi frontend phụ thuộc endpoint.
