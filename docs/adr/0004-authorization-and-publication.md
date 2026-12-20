# ADR-0004: Authorization ba lớp và tách phê duyệt/công bố

- Trạng thái: Accepted
- Ngày: 14/12/2026

## Bối cảnh

GuardBatXat có dữ liệu nghiên cứu riêng tư, dữ liệu vận hành bị giới hạn địa lý và quy trình công bố cần tách trách nhiệm. Chỉ kiểm tra role ở controller không thể biểu diễn ownership, chia sẻ tài nguyên, phân công reviewer hoặc phạm vi Operator.

## Quyết định

Dùng bốn role lưu trữ `VIEWER`, `RESEARCHER`, `OPERATOR`, `ADMIN`; `GUEST` là anonymous principal. Authorization kết hợp RBAC, permission tại method/application boundary và resource policy cho ownership/share/geographic scope. Mặc định từ chối; endpoint public dùng allow-list.

Researcher có thể gửi và review nội dung được phân công nhưng không tự duyệt. Admin quản trị kỹ thuật và chỉ công bố/thu hồi phiên bản có quyết định chuyên môn hợp lệ; Admin không nhận `publication:review` mặc định. Trạng thái công bố được version hóa và audit.

## Hệ quả

Schema foundation cần bảng role/permission, token hash, audit, idempotency và lịch sử publication. JWT và endpoint ghi vẫn được hoãn tới task bảo mật có integration test đầy đủ. Query nghiệp vụ phải lọc theo principal/scope; không dựa vào việc ẩn nút ở frontend.
