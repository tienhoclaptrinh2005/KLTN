# GuardBatXat Frontend

Next.js App Router + TypeScript strict + Tailwind CSS + React Leaflet. Foundation hiển thị basemap, disclaimer và health của Backend → PostgreSQL → PostGIS; chưa tự vẽ ranh giới hành chính hoặc lớp nguy cơ.

```powershell
if (-not (Test-Path .env.local)) { Copy-Item .env.example .env.local }
pnpm install --frozen-lockfile
pnpm dev
pnpm lint
pnpm typecheck
pnpm build
```

Next.js proxy `/backend/**` sang `BACKEND_BASE_URL` được cấu hình theo môi trường để browser không phải biết địa chỉ nội bộ. Tâm bản đồ và tile provider cũng nằm trong cấu hình, không hardcode trong component. UI phải tiếp tục phân biệt `OBSERVED`, `DERIVED`, `ESTIMATED`, `SIMULATED` và hiển thị nguồn/phiên bản/hạn chế khi thêm dữ liệu.
