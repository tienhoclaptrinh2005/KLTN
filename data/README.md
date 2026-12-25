# Dữ liệu nghiên cứu

Các thư mục dữ liệu lớn bị loại khỏi Git. Mỗi dataset phải có manifest trong `data/metadata/` gồm nguồn, license, ngày thu thập, phạm vi, CRS, độ phân giải, checksum, bước xử lý, classification và limitation.

## Kho tiếp nhận cục bộ

Thư mục `/GIS/` ở gốc repository là kho local bị Git bỏ qua, dùng để giữ nguyên gói dữ liệu bên ngoài và file ZIP nguồn. Không chỉnh sửa, đổi tên rời rạc hoặc ghi kết quả pipeline vào gói tiếp nhận này. Chỉ dữ liệu đã được chọn, kiểm tra và gắn manifest mới đi qua các tầng làm việc bên dưới.

- `raw/`: bản sao bất biến từ nguồn.
- `interim/`: kết quả trung gian có thể tái tạo.
- `processed/`: dữ liệu chuẩn hóa sẵn sàng phân tích/import.
- `external/`: dữ liệu do bên ngoài cung cấp, giữ nguyên điều kiện license.
- `simulated/`: fixture/kịch bản mô phỏng, luôn gắn nhãn.
- `metadata/`: manifest nhỏ có thể commit sau kiểm tra thông tin nhạy cảm.
