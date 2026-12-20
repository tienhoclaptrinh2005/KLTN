# GuardBatXat GIS/ML Batch Engine

Python 3.11 package cho các pipeline GIS/ML chạy theo batch. Foundation hiện chỉ cung cấp CLI, thứ tự stage và kiểm tra manifest/provenance; chưa tạo dữ liệu, mô hình hoặc metric nghiên cứu.

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.lock
.\.venv\Scripts\python.exe -m pip install --no-deps -e .
.\.venv\Scripts\guardbatxat-ml.exe --help
.\.venv\Scripts\python.exe -m pytest
.\.venv\Scripts\python.exe -m ruff check .
.\.venv\Scripts\python.exe -m mypy src
```

Các thư viện GIS nặng chỉ được thêm trong task dữ liệu tương ứng để tránh khóa foundation vào một binary stack chưa được dùng. ML chỉ được công bố sau cổng dữ liệu ngày 10/01/2027.
