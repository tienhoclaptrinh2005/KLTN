# Ma trận role và permission

Ký hiệu: `✓` là quyền mặc định của role; `scope` nghĩa là còn phải qua kiểm tra ownership/chia sẻ hoặc phạm vi địa lý; `—` là không cấp mặc định. `GUEST` là anonymous principal nên không được ghi vào bảng `roles`.

| Nhóm permission | GUEST | VIEWER | RESEARCHER | OPERATOR | ADMIN |
| --- | ---: | ---: | ---: | ---: | ---: |
| `public:read` | ✓ | ✓ | ✓ | ✓ | ✓ |
| `profile:manage:self` | — | ✓ | ✓ | ✓ | ✓ |
| `saved-location:manage:self` | — | ✓ | — | — | — |
| `search-history:manage:self` | — | ✓ | — | — | — |
| `feedback:create` | — | ✓ | — | — | — |
| `dataset:create` | — | — | ✓ | — | — |
| `dataset:read` | — | — | scope | — | — |
| `dataset:update` | — | — | scope | — | — |
| `dataset:delete` | — | — | scope | — | — |
| `analysis:run` | — | — | scope | — | — |
| `model:manage` / `model:evaluate` | — | — | scope | — | — |
| `scenario:manage` / `simulation:run` | — | — | scope | — | — |
| `experiment:manage` / `report:export` | — | — | scope | — | — |
| `publication:submit` | — | — | scope | — | — |
| `publication:review` | — | — | scope, không tự duyệt | — | — |
| `population:manage` | — | — | — | scope địa lý | — |
| `shelter:manage` | — | — | — | scope địa lý | — |
| `road-status:manage` | — | — | — | scope địa lý | — |
| `evacuation-plan:calculate` | công khai theo kịch bản | ✓ | qua `simulation:run` | scope địa lý | — |
| `field-report:manage` | — | — | — | scope địa lý | — |
| `user:manage` / `role:manage` / `permission:manage` | — | — | — | — | ✓ |
| `dataset:governance` | — | — | — | — | ✓ metadata |
| `publication:publish` / `publication:revoke` | — | — | — | — | ✓ sau review |
| `storage:manage` / `job:manage` | — | — | — | — | ✓ |
| `audit:read` / `system:monitor` / `system:configure` | — | — | — | — | ✓ |

## Policy bổ sung

- Một user nhận hợp quyền của nhiều role, nhưng không role nào bỏ qua ownership hoặc geographic scope.
- Quyền đọc nội dung nghiên cứu riêng tư không được suy ra từ `ADMIN`; truy cập hỗ trợ khẩn cấp nếu có phải là luồng riêng, có lý do và audit.
- `publication:review` chỉ có hiệu lực khi người dùng được phân công review và không phải người tạo/người gửi phiên bản.
- Trạng thái `PUBLISHED` yêu cầu một review `APPROVED` hợp lệ; Admin không thể tự thay quyết định khoa học.
- Token chỉ chứa định danh và quyền cần thiết; thay đổi role/permission phải làm mất hiệu lực refresh token hoặc tăng security version của user.
