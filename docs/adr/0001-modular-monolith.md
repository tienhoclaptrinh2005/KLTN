# ADR-0001: Modular monolith với Spring Modulith

- Trạng thái: Accepted
- Ngày: 12/12/2026

## Bối cảnh

Dự án có bốn miền nghiệp vụ liên quan chặt, một người phát triển chính và hạn hoàn thành ngắn. Microservices làm tăng chi phí triển khai, quan sát, giao dịch và hợp đồng mạng mà chưa giải quyết rủi ro nghiên cứu cốt lõi.

## Quyết định

Dùng một Spring Boot deployable với các mô-đun `hazard`, `shelter`, `evacuation`, `simulation`; kiểm soát bằng Spring Modulith, public Module API và ArchitectureTest. Hexagonal architecture áp dụng sâu cho hazard/evacuation/simulation, nhẹ hơn cho CRUD đơn giản.

## Hệ quả

Build/deploy và transaction đơn giản hơn; module boundary vẫn được kiểm thử. Đổi lại, cần kỷ luật cấm truy cập repository/entity nội bộ và tránh biến `shared` thành kho logic chung.
