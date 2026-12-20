# Contracts

`openapi.yaml` là hợp đồng máy đọc của API foundation, hiện mô tả Actuator health và lát cắt Backend → PostgreSQL → PostGIS. JSON Schema cho manifest/dataset và hợp đồng GeoJSON sẽ được thêm cùng vertical slice sử dụng chúng, không tạo schema không có consumer. Contract phải có version; thay đổi phá vỡ cần migration hoặc version API mới.
