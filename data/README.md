# Dữ liệu nghiên cứu

Các thư mục dữ liệu lớn bị loại khỏi Git. Mỗi dataset phải có manifest trong `data/metadata/` gồm nguồn, license, ngày thu thập, phạm vi, CRS, độ phân giải, checksum, bước xử lý, classification và limitation.

- `raw/`: bản sao bất biến từ nguồn.
- `interim/`: kết quả trung gian có thể tái tạo.
- `processed/`: dữ liệu chuẩn hóa sẵn sàng phân tích/import.
- `external/`: dữ liệu do bên ngoài cung cấp, giữ nguyên điều kiện license.
- `simulated/`: fixture/kịch bản mô phỏng, luôn gắn nhãn.
- `metadata/`: manifest nhỏ có thể commit sau kiểm tra thông tin nhạy cảm.
