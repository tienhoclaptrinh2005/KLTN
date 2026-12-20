# Workflows

`ci.yml` kiểm tra ba workspace trên push vào `main` và pull request:

- Backend: Maven `verify`, gồm Spring Modulith ArchitectureTest và Testcontainers PostGIS.
- Python: CLI, pytest, Ruff và MyPy strict với dependency lock.
- Frontend: peer dependency check, ESLint, TypeScript và production build.

Workflow chỉ có quyền đọc nội dung repository và chưa triển khai deployment.
