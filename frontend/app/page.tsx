import { HealthStatus } from "@/components/health-status";
import { MapShell } from "@/components/map-shell";

const classifications = [
  { code: "OBSERVED", label: "Quan sát", color: "bg-sky-500" },
  { code: "DERIVED", label: "Dẫn xuất", color: "bg-emerald-500" },
  { code: "ESTIMATED", label: "Ước tính", color: "bg-amber-500" },
  { code: "SIMULATED", label: "Mô phỏng", color: "bg-violet-500" },
];

export default function Home() {
  return (
    <main className="min-h-screen bg-[var(--surface)] text-[var(--ink)]">
      <header className="border-b border-white/10 bg-[var(--navy)] text-white">
        <div className="mx-auto flex max-w-[1500px] items-center justify-between gap-6 px-5 py-4 lg:px-8">
          <div className="flex items-center gap-3">
            <div className="grid size-10 place-items-center rounded-xl border border-emerald-300/30 bg-emerald-300/10 text-sm font-black tracking-tight text-emerald-200">
              GBX
            </div>
            <div>
              <p className="text-lg font-semibold tracking-tight">GuardBatXat</p>
              <p className="text-xs text-slate-300">Research decision-support prototype</p>
            </div>
          </div>
          <nav className="hidden items-center gap-2 text-sm md:flex" aria-label="Điều hướng chính">
            <span className="rounded-full bg-white px-4 py-2 font-medium text-[var(--navy)]">
              Bản đồ công khai
            </span>
            <span className="rounded-full px-4 py-2 text-slate-300">Nghiên cứu</span>
            <span className="rounded-full px-4 py-2 text-slate-300">Quản trị</span>
          </nav>
        </div>
      </header>

      <section className="mx-auto max-w-[1500px] px-5 py-6 lg:px-8 lg:py-8">
        <div className="mb-6 flex flex-col justify-between gap-4 lg:flex-row lg:items-end">
          <div className="max-w-3xl">
            <p className="mb-2 text-xs font-bold uppercase tracking-[0.22em] text-emerald-700">
              WebGIS công khai · Foundation
            </p>
            <h1 className="text-3xl font-semibold tracking-[-0.035em] text-[var(--navy)] md:text-4xl">
              Không gian nghiên cứu phương án sơ tán Bát Xát
            </h1>
            <p className="mt-3 max-w-2xl text-sm leading-6 text-slate-600 md:text-base">
              Basemap dùng để định hướng giao diện. Chưa có ranh giới, lớp nguy cơ, tuyến đường
              hoặc điểm trú nào được công bố trong phiên bản nền tảng này.
            </p>
          </div>
          <div className="rounded-2xl border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-950 lg:max-w-md">
            <strong>Giới hạn sử dụng:</strong> nguyên mẫu nghiên cứu, không phải cảnh báo hay lệnh
            sơ tán chính thức.
          </div>
        </div>

        <div className="grid gap-5 xl:grid-cols-[minmax(0,1fr)_360px]">
          <section className="overflow-hidden rounded-[28px] border border-slate-200 bg-white shadow-[0_18px_60px_rgba(15,35,55,0.08)]">
            <div className="flex flex-col justify-between gap-3 border-b border-slate-100 px-5 py-4 sm:flex-row sm:items-center">
              <div>
                <h2 className="font-semibold text-[var(--navy)]">Bản đồ nền khu vực nghiên cứu</h2>
                <p className="mt-1 text-xs text-slate-500">
                  Tâm hiển thị chỉ phục vụ điều hướng; không đại diện ranh giới hành chính.
                </p>
              </div>
              <span className="w-fit rounded-full bg-slate-100 px-3 py-1.5 text-xs font-medium text-slate-600">
                OpenStreetMap · Public basemap
              </span>
            </div>
            <MapShell />
          </section>

          <aside className="space-y-5">
            <HealthStatus />

            <section className="rounded-[24px] border border-slate-200 bg-white p-5">
              <p className="text-xs font-bold uppercase tracking-[0.18em] text-slate-400">
                Nguyên tắc dữ liệu
              </p>
              <h2 className="mt-2 text-lg font-semibold text-[var(--navy)]">Nhãn bắt buộc</h2>
              <div className="mt-4 grid gap-3">
                {classifications.map((item) => (
                  <div key={item.code} className="flex items-center justify-between gap-3 text-sm">
                    <span className="flex items-center gap-2 text-slate-700">
                      <span className={`size-2.5 rounded-full ${item.color}`} />
                      {item.label}
                    </span>
                    <code className="rounded bg-slate-100 px-2 py-1 text-[11px] text-slate-600">
                      {item.code}
                    </code>
                  </div>
                ))}
              </div>
            </section>

            <section className="rounded-[24px] bg-[var(--navy)] p-5 text-white">
              <p className="text-xs font-bold uppercase tracking-[0.18em] text-emerald-300">
                Mốc tiếp theo
              </p>
              <h2 className="mt-2 text-lg font-semibold">Xác minh dữ liệu đầu vào</h2>
              <p className="mt-2 text-sm leading-6 text-slate-300">
                Chỉ thêm boundary, DEM, OSM và inventory sau khi có nguồn, giấy phép, CRS,
                checksum và giới hạn sử dụng.
              </p>
            </section>
          </aside>
        </div>
      </section>
    </main>
  );
}
