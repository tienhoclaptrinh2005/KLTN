# Tổng quan dự án GuardBatXat

## 1. Bài toán

GuardBatXat nghiên cứu cách kết hợp dữ liệu không gian, đánh giá nguy cơ sạt lở tương đối và thuật toán đồ thị để hỗ trợ trả lời ba câu hỏi: khu dân cư nào cần được xem xét, điểm sơ tán ứng viên nào có thể tiếp cận, và tuyến nào tạo ra sự đánh đổi hợp lý giữa thời gian di chuyển với mức phơi nhiễm nguy cơ.

Phạm vi không gian là xã Bát Xát, tỉnh Lào Cai theo địa giới có hiệu lực từ 01/07/2025. Ranh giới phải được xác minh bằng nguồn chính thức; không dùng phạm vi huyện Bát Xát cũ thay thế.

## 2. Tuyên bố sản phẩm

Đây là nguyên mẫu nghiên cứu WebGIS, không phải hệ thống cảnh báo sạt lở, dự báo thời gian thực, điều hành cứu hộ hoặc khuyến nghị sơ tán chính thức. Mọi kết quả phải hiển thị nguồn, phiên bản, giả định và độ bất định phù hợp.

## 3. Hai phạm vi bàn giao

### 3.1. P0-A — Phạm vi khóa luận bắt buộc

Phạm vi này phải hoàn thành trước và không phụ thuộc việc có đủ dữ liệu học máy:

- Bộ dữ liệu GIS nền có metadata và ranh giới nghiên cứu được xác minh.
- Lớp **chỉ số nguy cơ tương đối** có phương pháp, trọng số và hạn chế được công bố.
- Mạng đường OSM đã kiểm tra topology, hướng, tính liên thông và phiên bản.
- Phơi nhiễm nguy cơ theo cạnh và hàm chi phí đa tiêu chí.
- Dijkstra làm baseline; A* chỉ được dùng khi heuristic hợp lệ và không làm trễ baseline.
- Điểm sơ tán ứng viên được sàng lọc/xếp hạng; sức chứa chỉ dùng khi có nguồn hoặc mang nhãn mô phỏng.
- WebGIS hiển thị bản đồ, tuyến baseline, tuyến đa tiêu chí, đường đóng và chỉ số so sánh.
- Thực nghiệm độ nhạy trọng số, đường bị chặn, khả năng tìm tuyến và thời gian chạy.

### 3.2. P0-B — Phạm vi nguyên mẫu nghiên cứu đến 31/03/2027

Bổ sung trên nền P0-A:

- Bốn mô-đun `hazard`, `shelter`, `evacuation`, `simulation` được tích hợp.
- Logistic Regression và Random Forest chỉ khi cổng dữ liệu ML ngày 10/01/2027 đạt yêu cầu.
- Kịch bản mưa và lớp nguy cơ theo kịch bản có căn cứ, không diễn giải thành dự báo thời gian thực.
- Quản lý khu dân cư, điểm trú, khả dụng theo kịch bản và Greedy Allocation.
- Báo cáo số người chưa thể bố trí; không phân bổ vượt sức chứa hay qua tuyến không khả thi.
- Dashboard và bộ kết quả thực nghiệm có thể tái lập.

Nếu cổng ML không đạt, P0-B vẫn phát hành với lớp nguy cơ tương đối và ghi ML là phần chưa hoàn thành; không tạo nhãn hoặc metric giả để lấp khoảng trống.

## 4. Người sử dụng

- Nhà nghiên cứu: quản lý phiên bản dữ liệu, chạy kịch bản và phân tích kết quả.
- Cán bộ/quản lý dữ liệu: kiểm tra lớp dữ liệu và điểm trú ứng viên.
- Người xem: tra cứu các lớp và kết quả được phép công bố.

Dữ liệu dân cư định danh không nằm trong phạm vi công khai của nguyên mẫu.

## 5. Bốn mô-đun nghiệp vụ

| Mô-đun | Trách nhiệm chính | Kết quả tối thiểu |
| --- | --- | --- |
| M01 Hazard | Phiên bản dữ liệu, lớp nguy cơ/nhạy cảm, truy vấn tại vị trí | Hazard layer có nguồn, version và limitation |
| M02 Shelter | Khu dân cư, điểm trú ứng viên, sức chứa, xác minh, khả dụng | Danh sách/sàng lọc điểm trú không làm mất provenance |
| M03 Evacuation | Graph, chi phí cạnh, định tuyến, phân bổ | Tuyến GeoJSON và chỉ số; kế hoạch không vượt sức chứa |
| M04 Simulation | Kịch bản, đường đóng, trạng thái điểm trú, thực nghiệm | Run tái lập được, so sánh cùng điều kiện đầu vào |

## 6. Tiêu chí thành công

Dự án được coi là đạt bản nguyên mẫu khi:

1. Luồng dọc tối thiểu chạy được từ PostGIS → Java API → WebGIS.
2. Một kịch bản có thể tạo tuyến baseline và tuyến đa tiêu chí với cùng graph/hazard version.
3. Đường đóng làm thay đổi tập cạnh khả dụng mà không sửa graph snapshot dùng chung.
4. Trường hợp không có tuyến hoặc thiếu sức chứa trả kết quả nghiệp vụ rõ ràng.
5. Kết quả thực nghiệm có cấu hình, phiên bản và mã nguồn để tái lập.
6. Build/test liên quan thành công; hạn chế dữ liệu được ghi trong giao diện và báo cáo.

## 7. Ngoài phạm vi

Microservices, Kafka, Kubernetes, điều phối sơ tán thực tế, mobile độc lập, IoT, deep learning, dự báo thời gian thực, bản đồ ngoại tuyến đầy đủ và bảo đảm an toàn tuyệt đối đều nằm ngoài bản V1.0.
