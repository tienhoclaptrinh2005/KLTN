# Thiết kế bảo mật GuardBatXat

## 1. Mô hình ủy quyền

Hệ thống kết hợp ba lớp kiểm tra:

1. **RBAC**: tài khoản có nhiều role; role có nhiều permission.
2. **Permission policy**: method security kiểm tra hành động cụ thể, không hardcode toàn bộ logic trong controller.
3. **Resource policy**: application service xác minh ownership, quyền được chia sẻ, phân công review hoặc phạm vi địa lý.

Quy tắc tổng quát là deny-by-default và least privilege. `GUEST` là anonymous principal, chỉ đi qua allow-list endpoint public. Bốn role lưu trữ là `VIEWER`, `RESEARCHER`, `OPERATOR`, `ADMIN`.

## 2. Biên xác thực

- Foundation chỉ cho phép `GET /actuator/health`, `GET /api/v1/system/health` và các endpoint `/api/v1/public/**` được khai báo rõ; mọi request khác bị từ chối.
- Giai đoạn auth dùng access JWT ngắn hạn và refresh token xoay vòng. Chỉ hash refresh token được lưu; không log token.
- Thay đổi mật khẩu, role, permission hoặc khóa tài khoản làm tăng `security_version` và thu hồi refresh token hiện hữu.
- Password dùng encoder thích ứng do Spring Security quản lý; không lưu/plaintext và không đưa secret vào repository.
- WebSocket chỉ được mở sau khi có xác thực handshake và kiểm tra quyền theo destination; hiện chưa nằm trong P0.

## 3. Method và resource authorization

- Controller chỉ parse/validate request; application service là điểm thực thi policy.
- Method security sử dụng permission như `hasAuthority('dataset:update')`.
- `DatasetPolicy` kiểm tra owner hoặc grant có hiệu lực; `OperatorScopePolicy` kiểm tra geometry/area assignment; `PublicationPolicy` kiểm tra người gửi khác reviewer và trạng thái chuyển hợp lệ.
- Không dùng `ADMIN` như superuser ngầm. Các quyền kỹ thuật được cấp tường minh và không bao gồm `publication:review`.
- Query phải lọc theo principal/scope ngay tại tầng truy cập dữ liệu, không tải toàn bộ rồi lọc ở UI.

## 4. Vòng đời công bố

```mermaid
stateDiagram-v2
    [*] --> DRAFT
    DRAFT --> PENDING_REVIEW: owner submit
    PENDING_REVIEW --> APPROVED: assigned reviewer approves
    PENDING_REVIEW --> REJECTED: assigned reviewer rejects
    REJECTED --> DRAFT: owner revises as a new version
    APPROVED --> PUBLISHED: admin publishes
    PUBLISHED --> ARCHIVED: superseded
    PUBLISHED --> REVOKED: admin revokes with reason
```

Mỗi chuyển trạng thái dùng optimistic locking, idempotency key cho submit/publish và transaction ghi đồng thời lịch sử/audit. Khi `PUBLISHED` hoặc `REVOKED`, domain event chứa resource id và version để cập nhật read model/cache; event không sửa bản ghi thực nghiệm cũ.

## 5. Dữ liệu và audit

- Audit ghi actor id, action, resource type/id, timestamp UTC, result, reason và correlation id; không ghi JWT, mật khẩu, payload cá nhân hoặc dữ liệu nghiên cứu riêng tư.
- Dữ liệu cá nhân chỉ thu thập tối thiểu; dữ liệu dân cư phải tổng hợp và không định danh.
- Dataset riêng tư là mặc định. Metadata công khai không kéo theo quyền tải artifact.
- Upload phải qua allow-list định dạng, giới hạn kích thước, kiểm tra checksum và quy trình cách ly trước khi endpoint ghi được mở công khai.

## 6. Kiểm soát vận hành

- Rate limiting áp dụng theo IP cho public và theo principal cho authenticated endpoint khi lưu lượng thực tế yêu cầu; không đưa Redis vào P0 khi chưa đo.
- CORS chỉ cho phép origin cấu hình theo môi trường.
- Production dùng HTTPS, secret ngoài repository, DB không public Internet và log có cơ chế che dữ liệu nhạy cảm.
- Các tác vụ mô phỏng/công bố nhận idempotency key và trả lại kết quả cũ nếu cùng principal, operation và payload hash.

## 7. Kiểm thử bắt buộc trước khi mở endpoint ghi

- Anonymous, đúng permission, thiếu permission và tài khoản bị khóa.
- Owner, người được chia sẻ, người không liên quan và Admin không có quyền nội dung.
- Operator trong/ngoài phạm vi địa lý.
- Tác giả tự review, reviewer được phân công và publish khi chưa approved.
- Thay đổi role/permission làm token cũ mất hiệu lực.
- Request lặp với cùng idempotency key và cập nhật đồng thời sai version.

Foundation hiện thực allow-list read-only và schema RBAC/audit. JWT, method policy nghiệp vụ và endpoint ghi chỉ được mở trong task bảo mật riêng có các test trên.
