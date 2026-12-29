# Lộ trình hoàn thành GuardBatXat

Checklist theo task, phụ thuộc và tiêu chí nghiệm thu nằm trong [IMPLEMENTATION_PLAN.md](IMPLEMENTATION_PLAN.md).

Ngày lập baseline: **12/12/2026**. Mốc nguyên mẫu: **31/03/2027**. Kế hoạch giả định một sinh viên phát triển chính, có Codex hỗ trợ và GVHD/chuyên gia duyệt các quyết định khoa học.

**Cập nhật 14/12/2026:** cổng kỹ thuật P1 Foundation đã đạt (build/test ba workspace, PostGIS health, ArchitectureTest và E2E health). Hai việc P0 Recovery còn mở là quyết định scope với GVHD và data inventory; hoàn thành foundation không được hiểu là đã có dữ liệu hay kết quả nghiên cứu.

## Kế hoạch thực thi cập nhật 29/12/2026

Các hạn GIS-001 (23/12) và GIS-002 (27/12) đã qua; bảng dưới là thứ tự phục hồi đề xuất, không phải bằng chứng các đầu ra đã hoàn thành. Mốc 09/01 chỉ là MVP trên dữ liệu Bát Xát khi ranh giới và graph qua kiểm tra; nếu chưa đạt, báo GVHD và chỉ demo kỹ thuật với dữ liệu ứng viên được gắn nhãn.

| Cửa sổ | Task | Đầu ra kiểm chứng để chuyển bước |
| --- | --- | --- |
| 29–31/12 | GOV-001, DAT-001 | GVHD trả lời phạm vi P0-A/P0-B; inventory ưu tiên ranh giới, DEM, OSM, sạt lở, điểm trú với nguồn, license, checksum, CRS, độ phủ và gap |
| 01–04/01 | GIS-001, GIS-002, GIS-003 | Ranh giới xã hiện hành có nguồn được kiểm chứng; báo cáo sai khác với 5 đơn vị cũ; DEM/land cover phủ đủ vùng, NoData rõ; graph OSM có báo cáo topology, hướng và khả năng tiếp cận |
| 05–09/01 | GIS-004, ROUTE-001/002, WEB-001 | Graph versioned trong PostGIS; Dijkstra qua đồ thị nhỏ; API GeoJSON trả tuyến/không có tuyến; WebGIS hiển thị route, phiên bản và disclaimer |
| 10/01 | GATE-001/002 | GO/NO-GO bằng chứng cho ML; điểm trú/sức chứa được phân loại VERIFIED, CANDIDATE hoặc SIMULATED |
| 11–24/01 | HAZ-010, SHEL-010; ML-010 chỉ khi GO | Chỉ số nguy cơ tương đối và edge exposure versioned; điểm trú ứng viên có nguồn; nếu ML GO thì LR/RF qua spatial CV và kiểm tra leakage |
| 25/01–07/02 | ROUTE-010/011, WEB-010 | Cùng graph/hazard version so sánh tuyến ngắn nhất với đa tiêu chí; đường đóng không sửa graph gốc; UI có chỉ số và trường hợp vô tuyến |
| 08–14/02 | FREEZE-001, THESIS-010 | Đóng băng dataset, graph, hazard, trọng số, seed, commit; bản thảo phương pháp chỉ dùng số liệu tái lập được |
| 15–28/02 | ALLOC-010, SIM-010, RELEASE-THESIS | Greedy không vượt sức chứa, báo phần chưa bố trí; kịch bản lưu đầu vào; bản khóa luận ứng viên qua build/test và có minh chứng |
| 01–15/03 | WEB-020, EXP-001 | Tích hợp bốn mô-đun; thực nghiệm baseline, sensitivity và bảng/figure từ raw results cùng phiên bản đầu vào |
| 16–31/03 | DEPLOY-001, QA-001, RELEASE-001 | Demo read-only qua HTTPS, CI xanh, hồi quy/smoke, artifact/backup, video và tag V1.0; 25–31/03 là buffer |

Quy tắc điều chỉnh: khi dữ liệu sạt lở không đạt gate, giữ risk-index và không công bố metric ML; khi sức chứa chưa có nguồn, chỉ mô phỏng có nhãn; khi ranh giới chưa xác minh, không công bố kết quả nghiên cứu theo xã mới. Mọi trượt mốc 09/01 hoặc 28/02 phải được ghi trong `PROJECT_STATUS.md` và thống nhất với GVHD.

## 1. Nguyên tắc giữ tiến độ

1. Hoàn thành P0-A khóa luận trước; ML không được chặn luồng nguy cơ tương đối → định tuyến → WebGIS.
2. Mỗi tuần chỉ có một mục tiêu tích hợp chính và một đầu ra có thể kiểm chứng.
3. Viết báo cáo song song từ artifact thật; không dồn tài liệu sang cuối tháng 3.
4. Đóng băng dữ liệu/thuật toán trước khi đóng băng giao diện; không thay dataset giữa các thí nghiệm so sánh.
5. Dành 25–31/03 làm buffer, không lên kế hoạch tính năng mới trong khoảng này.
6. Bất kỳ task trễ quá hai ngày làm việc phải cắt P1/P2 hoặc giảm bề rộng, không giảm test của đường găng.

## 2. Đường găng

```mermaid
flowchart LR
    B[Ranh giới + metadata] --> G[DEM/OSM + graph]
    G --> H[Lớp nguy cơ tương đối]
    H --> E[Phơi nhiễm theo cạnh]
    E --> R[Dijkstra đa tiêu chí]
    R --> W[WebGIS vertical slice]
    W --> X[Kịch bản + thực nghiệm]
    X --> D[Demo + báo cáo]
    M[ML có kiểm định] -. chỉ khi qua gate .-> H
    S[Capacity được xác minh] -. nếu có .-> A[Allocation]
    A -.-> X
```

ML và allocation đầy đủ là nhánh điều kiện. Khi dữ liệu chưa đạt, hệ thống vẫn phải hoàn thành đường găng bằng chỉ số nguy cơ tương đối, điểm trú ứng viên và kịch bản mô phỏng có nhãn.

## 3. Kế hoạch theo giai đoạn

| Giai đoạn | Thời gian | Đầu ra bắt buộc | Cổng thoát |
| --- | --- | --- | --- |
| P0 Recovery & Planning | 12–14/12/2026 | Baseline phạm vi, kiến trúc, roadmap, backlog, risk register, repo skeleton | Tài liệu thống nhất; không mô tả code chưa có |
| P1 Foundation | 15–21/12/2026 | Backend/Frontend/Python skeleton, PostGIS Compose, health checks, CI tối thiểu | Build/test 3 workspace; DB health; architecture test |
| P2 GIS vertical slice | 22/12/2026–04/01/2027 | Ranh giới ứng viên, DEM/OSM import, metadata, graph v0, lớp bản đồ đầu tiên | Có provenance; graph connectivity report; WebGIS đọc API |
| M0 Academic MVP | 05–09/01/2027 | Dijkstra baseline trên graph v0, route GeoJSON, bản đồ route, báo cáo tiến độ | Demo đầu-cuối và test đồ thị có đáp án biết trước |
| G-DATA Data feasibility gate | 10/01/2027 | Quyết định GO/NO-GO ML; quyết định mức xác minh shelter/capacity | Biên bản gate và scope cập nhật trong status/ADR |
| P3 Hazard + dataset | 11–24/01/2027 | Risk-index v1; edge exposure v1; ML baseline nếu GO; shelter candidates v0 | Layer/version/limitation rõ; không leakage; API truy vấn được |
| M1 Thesis core candidate | 25/01–07/02/2027 | Dijkstra distance/time/multi-criteria, road closure, shelter ranking, WebGIS routing | Đạt minh chứng chức năng cốt lõi; edge cases có test |
| P4 Freeze method + thesis draft | 08–14/02/2027 | Hazard/ML method freeze; routing config; chương phương pháp/thiết kế | Không đổi công thức hoặc dữ liệu nếu không có change record |
| P5 Allocation + simulation | 15–21/02/2027 | Greedy allocation, unallocated reporting, scenario run, metrics export | Không vượt capacity; input version được đóng băng |
| M2 Thesis release candidate | 22–28/02/2027 | Báo cáo, mã nguồn lõi, dữ liệu/metadata, kết quả chính, hồ sơ nộp | Build/test sạch; số liệu tái lập; GVHD review |
| P6 Four-module integration | 01–07/03/2027 | M01–M04 trên WebGIS, sửa góp ý sau chấm | Luồng chính có loading/error/empty state và disclaimer |
| P7 Research evaluation | 08–15/03/2027 | E01–E08 áp dụng theo dữ liệu khả dụng, sensitivity, benchmark, bảng/figure | Experiment freeze; không cherry-pick kết quả |
| P8 Hardening & deployment | 16–24/03/2027 | Test hồi quy, query review, Docker image, demo HTTPS/read-only, tài liệu vận hành | Code freeze 24/03; smoke test từ môi trường sạch |
| M3 Buffer & V1.0 | 25–31/03/2027 | Chỉ sửa blocker/bug, video demo, release notes, backup artifact | Tag V1.0; demo và artifact truy xuất được |
| Thesis defense | 01–30/04/2027 | Hoàn thiện báo cáo, slide, kịch bản demo và trả lời phản biện | Hồ sơ bảo vệ hoàn chỉnh |

## 4. Các mốc không được trượt

| Ngày | Mốc | Nếu không đạt |
| --- | --- | --- |
| 21/12/2026 | Foundation chạy được | Dừng mọi tính năng; xử lý toolchain/DB trước |
| 09/01/2027 | MVP WebGIS + route baseline | Cắt UI phụ, auth và cache; chỉ giữ vertical slice |
| 10/01/2027 | Gate dữ liệu | NO-GO ML nếu thiếu provenance/khả năng kiểm định; không kéo dài “chờ dữ liệu” |
| 26/01/2027 | Core candidate xét tiến độ | Dùng risk-index, Dijkstra và shelter candidate làm bản chứng minh |
| 14/02/2027 | Freeze phương pháp | Mọi thay đổi sau đó cần change record và chạy lại toàn bộ experiment liên quan |
| 18/02/2027 | Bản thảo khóa luận | Chèn kết quả thật hiện có; để rõ phần đang chờ, không dùng số giả |
| 28/02/2027 | Thesis RC | P1/P2 bị đóng băng cho tới khi nộp xong |
| 07/03/2027 | WebGIS bốn mô-đun | Nếu thiếu dữ liệu thật, dùng fixture có nhãn cho luồng mô phỏng, không cho kết luận khoa học |
| 15/03/2027 | Experiment freeze | Không thêm thuật toán/mô hình mới |
| 24/03/2027 | Code freeze | Chỉ nhận bug blocker/critical |
| 31/03/2027 | V1.0 | Chuyển tồn đọng sang hậu khóa luận |

## 5. Cổng dữ liệu ngày 10/01/2027

### ML GO khi đồng thời đạt

- Kiểm kê sạt lở có tọa độ/phạm vi, nguồn, giấy phép và quy trình kiểm tra chất lượng.
- Sau làm sạch/khử trùng lặp, dữ liệu hỗ trợ chia theo không gian với mẫu dương và nền hợp lệ trong các fold; không chia pixel cùng cụm vào train/test.
- Các covariate có phạm vi, CRS, grid, NoData và thời điểm phù hợp; không dùng biến rò rỉ nhãn.
- Có thể công bố rõ vùng huấn luyện, vùng đánh giá và giới hạn chuyển giao; GVHD chấp thuận nếu mở rộng ngoài xã.

Nếu một điều kiện không đạt: ML là `CONDITIONAL/DEFERRED`; dùng chỉ số nguy cơ tương đối cho khóa luận và không báo cáo AUC/F1 giả.

### Shelter/capacity GO khi

- Vị trí có nguồn và trạng thái xác minh.
- Capacity có căn cứ (hồ sơ, diện tích + quy tắc được duyệt, hoặc nguồn địa phương).
- Điểm snap lên graph có khoảng cách/khả năng tiếp cận chấp nhận được.

Nếu chưa đạt: chỉ dùng `CANDIDATE` và capacity `SIMULATED`; kết quả allocation chỉ minh họa thuật toán.

## 6. Nhịp thực hiện hàng tuần

- Đầu tuần: chọn một mục tiêu tích hợp, cập nhật phụ thuộc và tiêu chí nghiệm thu.
- Giữa tuần: tích hợp sớm, không để backend/frontend/data ghép vào ngày cuối.
- Cuối tuần: chạy test, tạo demo/artifact, cập nhật TASKS/STATUS/risk và viết phần báo cáo tương ứng.
- Mỗi hai tuần: review với GVHD về phạm vi, dữ liệu và cách diễn giải; ghi quyết định thành ADR/change record.

## 7. Quy tắc cắt phạm vi

Cắt theo thứ tự: dashboard trang trí → auth nâng cao → Redis/R2 → WebSocket/job async → A* nâng cao → XGBoost → Minimum Cost Flow → monitoring nâng cao. Không cắt provenance, test thuật toán, version input, disclaimer hoặc thực nghiệm baseline.
