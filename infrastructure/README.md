# Infrastructure

Docker Compose foundation nằm tại `../docker-compose.yml`; image PostgreSQL 17/PostGIS 3.5 đã pin digest và có healthcheck. Thư mục này dành cho cấu hình Nginx/monitoring ở giai đoạn demo. Không commit secret, backup hoặc volume dữ liệu.
