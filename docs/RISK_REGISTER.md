# Sổ đăng ký rủi ro

Thang: xác suất `Thấp/Trung bình/Cao`; ảnh hưởng `Trung bình/Cao/Nghiêm trọng`.

| ID | Rủi ro | Xác suất | Ảnh hưởng | Dấu hiệu kích hoạt | Ứng phó / hạn quyết định |
| --- | --- | --- | --- | --- | --- |
| R-01 | Inventory sạt lở thiếu hoặc không đủ kiểm định không gian | Cao | Nghiêm trọng | Thiếu provenance/toạ độ; fold không có mẫu dương hợp lệ | Gate 10/01: NO-GO ML; dùng risk-index, ghi hạn chế; chỉ mở rộng vùng khi GVHD duyệt |
| R-02 | Sai ranh giới xã sau sắp xếp 2025 | Cao | Nghiêm trọng | Geometry không có nguồn/không khớp văn bản | Xác minh trước mọi clip/metric; version boundary; không dùng huyện cũ |
| R-03 | Điểm trú và sức chứa chưa xác minh | Cao | Cao | Chỉ có POI công cộng hoặc capacity tự đặt | Gắn `CANDIDATE`/`SIMULATED`; tách demo thuật toán khỏi kết luận thực tế |
| R-04 | OSM thiếu kết nối/hướng/access | Trung bình | Cao | Nhiều component; snap xa; tuyến phi lý | Báo cáo topology; bổ sung buffer giáp ranh có ghi rõ; test thủ công mẫu tuyến |
| R-05 | Scope Master Prompt vượt scope khóa luận | Cao | Nghiêm trọng | ML/security/cache làm chậm routing/WebGIS | Scope hai tầng; ưu tiên P0-A; freeze P1/P2 theo roadmap |
| R-06 | Trễ do dồn báo cáo đến cuối | Trung bình | Cao | Artifact có nhưng chương 2–4 chưa cập nhật | Viết theo tuần từ artifact thật; draft 18/02; RC 28/02 |
| R-07 | Toolchain/Windows/Docker gây gián đoạn | Trung bình | Cao | Docker daemon off, Maven thiếu, native GIS lỗi | Wrapper + Compose; smoke CI sớm; không trì hoãn foundation quá 21/12 |
| R-08 | License/riêng tư dữ liệu | Trung bình | Nghiêm trọng | Không rõ quyền phân phối; dữ liệu dân cư định danh | Data inventory/license; chỉ lưu dữ liệu tổng hợp; không commit/public khi chưa được phép |
| R-09 | Sai công thức chi phí hoặc double-count slope/risk | Trung bình | Cao | Tuyến thay đổi bất thường; metric không cộng tính | Unit test graph biết trước; review công thức; sensitivity; version config |
| R-10 | Data leakage / metric ML quá lạc quan | Cao nếu ML | Nghiêm trọng | Random pixel split; preprocessing trước split | Spatial CV; pipeline trong fold; group sự kiện; review trước công bố |
| R-11 | Tích hợp muộn giữa Python/Java/Frontend | Trung bình | Cao | Mỗi phần chạy riêng tới cuối sprint | Vertical slice health tuần 1, route tuần 4; contract-first và fixture có nhãn |
| R-12 | Thêm công nghệ không tạo giá trị | Trung bình | Cao | Redis/WebSocket/FastAPI trước benchmark/use case | Yêu cầu ADR + số đo; cắt theo thứ tự trong ROADMAP |
| R-13 | Kết quả không tái lập | Trung bình | Nghiêm trọng | Không lưu seed/version/config/commit | Manifest bắt buộc; immutable run inputs; experiment freeze 15/03 |
| R-14 | Demo công khai gây rủi ro bảo mật | Trung bình | Cao | Endpoint ghi/DB/Actuator lộ Internet | Demo read-only; Nginx/HTTPS; DB private; secret ngoài repo; smoke security |

## Review cadence

Rủi ro được review mỗi cuối tuần và tại các gate 10/01, 14/02, 28/02, 15/03, 24/03. Mọi rủi ro chuyển thành blocker phải được ghi ngay trong `PROJECT_STATUS.md`, không chờ buổi review định kỳ.
