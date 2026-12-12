# ADR-0002: Python tích hợp theo batch trước

- Trạng thái: Accepted
- Ngày: 12/12/2026

## Bối cảnh

GIS/ML chủ yếu tạo artifact theo phiên bản, không cần suy luận trực tuyến để đáp ứng MVP. Một dịch vụ FastAPI làm tăng vận hành, retry, auth và đồng bộ phiên bản.

## Quyết định

Python tạo GeoTIFF/COG, vector, bảng và manifest theo batch. Java đọc dữ liệu đã publish qua PostGIS/object storage và chịu trách nhiệm nghiệp vụ/định tuyến. Chỉ xem xét API Python khi có use case trực tuyến và benchmark rõ.

## Hệ quả

Luồng dễ tái lập và giảm phụ thuộc runtime. Độ trễ cập nhật artifact cao hơn, nhưng phù hợp nguyên mẫu nghiên cứu.
