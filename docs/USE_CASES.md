# Use case nền tảng GuardBatXat

Tài liệu này chốt tác nhân và ranh giới chức năng trước khi triển khai. GuardBatXat là nguyên mẫu nghiên cứu và hỗ trợ tham khảo; hệ thống không phát lệnh sơ tán chính thức và không bảo đảm an toàn tuyệt đối.

## 1. Tác nhân

- `GUEST`: người chưa xác thực; không phải role lưu trong cơ sở dữ liệu.
- `VIEWER`: người dùng đã xác thực, quản lý hồ sơ và dữ liệu cá nhân.
- `RESEARCHER`: tạo, phân tích và chia sẻ tài nguyên nghiên cứu theo quyền sở hữu.
- `OPERATOR`: cập nhật dữ liệu vận hành trong phạm vi địa lý được giao.
- `ADMIN`: vận hành kỹ thuật, quản trị tài khoản/quyền và công bố nội dung đã được duyệt.

Một tài khoản có thể có nhiều role. Permission quyết định hành động; ownership, chia sẻ tài nguyên và phạm vi địa lý quyết định tài nguyên cụ thể được phép tác động.

## 2. Sơ đồ use case

```mermaid
flowchart LR
    G[Guest] --> PUB[Tra cứu bản đồ, nguy cơ, điểm trú và phương án công khai]
    V[Viewer] --> PUB
    V --> PROFILE[Quản lý hồ sơ, vị trí quan tâm và lịch sử]
    V --> FEEDBACK[Gửi phản ánh dữ liệu]

    R[Researcher] --> DATA[Quản lý dataset và metadata sở hữu/được chia sẻ]
    R --> ANALYSIS[GIS, thủy văn và ML research workspace]
    R --> EXP[Scenario, simulation và experiment]
    R --> SUBMIT[Gửi phiên bản xin kiểm duyệt]
    R --> REVIEW[Đánh giá nội dung được phân công]

    O[Operator] --> LOCAL[Quản lý dân cư, điểm trú, đường và báo cáo thực địa]
    O --> PLAN[Tính phương án trong khu vực được giao]

    A[Admin] --> IAM[Quản lý user, role và permission]
    A --> OPS[Storage, job, audit, monitoring và cấu hình]
    A --> PUBLISH[Công bố hoặc thu hồi nội dung đã được duyệt]

    SUBMIT --> FLOW[DRAFT → PENDING_REVIEW → APPROVED/REJECTED → PUBLISHED → ARCHIVED/REVOKED]
    REVIEW --> FLOW
    PUBLISH --> FLOW
```

## 3. Quy tắc nghiệp vụ xuyên suốt

1. Mặc định từ chối; endpoint công khai phải được khai báo rõ.
2. Researcher chỉ đọc/sửa tài nguyên mình sở hữu hoặc được chia sẻ quyền tương ứng.
3. Người gửi không được tự phê duyệt phiên bản của chính mình.
4. `ADMIN` không mặc nhiên là người phê duyệt khoa học. Admin chỉ công bố phiên bản đã có quyết định chuyên môn hợp lệ.
5. Operator bị giới hạn đồng thời bởi permission và khu vực được phân công.
6. Mọi lần chuyển trạng thái công bố lưu người thực hiện, thời điểm, lý do, version và audit log.
7. Công bố phiên bản mới không sửa đầu vào hoặc kết quả thực nghiệm lịch sử.
8. Dữ liệu `OBSERVED`, `DERIVED`, `ESTIMATED`, `SIMULATED` luôn được phân loại tách biệt.

## 4. Trình tự triển khai

Foundation chỉ mở health/public read-only. Sau đó ưu tiên `GUEST`, `RESEARCHER`, `ADMIN`; `VIEWER` và `OPERATOR` được mở khi auth/RBAC, ownership và kiểm tra phạm vi địa lý đã có integration test.
