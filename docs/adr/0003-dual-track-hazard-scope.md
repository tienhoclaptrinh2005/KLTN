# ADR-0003: Scope hai tầng và cổng dữ liệu ML

- Trạng thái: Proposed — cần GVHD xác nhận trước 14/12/2026
- Ngày: 12/12/2026

## Bối cảnh

Master Specification đặt Logistic Regression/Random Forest trong P0, trong khi đề cương khóa luận xác định mô hình ML không phải mục tiêu bắt buộc và cho phép chỉ số nguy cơ tương đối khi thiếu dữ liệu kiểm chứng. Chưa có inventory sạt lở được kiểm kê trong repository.

## Quyết định đề xuất

P0-A khóa luận dùng risk-index có căn cứ, edge exposure, Dijkstra/A*, shelter candidate và WebGIS; không phụ thuộc ML. P0-B nghiên cứu bổ sung LR/RF nếu gate ngày 10/01/2027 đạt provenance, chất lượng covariate và spatial validation. Nếu gate không đạt, ghi ML là deferred và không tạo metric giả.

Allocation dùng capacity thật khi có nguồn; nếu không, capacity và kết quả mang nhãn `SIMULATED`.

## Hệ quả

Đường găng phần mềm và khóa luận không bị dữ liệu ML chặn, đồng thời bảo toàn tính liêm chính khoa học. Bản nghiên cứu có thể thiếu E01/E02 nếu dữ liệu không đạt; giới hạn này phải xuất hiện trong báo cáo và UI.
