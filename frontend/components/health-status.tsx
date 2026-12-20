"use client";

import { useEffect, useState } from "react";

type HealthResponse = {
  status: "UP" | "DOWN";
  database: "UP" | "DOWN";
  postgis: "UP" | "DOWN" | "UNKNOWN";
  spatialReferenceId: number | null;
  checkedAt: string;
};

type HealthState =
  | { state: "checking" }
  | { state: "up"; response: HealthResponse }
  | { state: "down"; message: string };

export function HealthStatus() {
  const [health, setHealth] = useState<HealthState>({ state: "checking" });

  useEffect(() => {
    const controller = new AbortController();

    async function checkHealth() {
      try {
        const response = await fetch("/backend/api/v1/system/health", {
          cache: "no-store",
          signal: controller.signal,
        });
        if (!response.ok) {
          throw new Error(`HTTP ${response.status}`);
        }
        const payload = (await response.json()) as HealthResponse;
        if (payload.status !== "UP" || payload.database !== "UP" || payload.postgis !== "UP") {
          throw new Error("Một thành phần chưa sẵn sàng");
        }
        setHealth({ state: "up", response: payload });
      } catch (error) {
        if (error instanceof DOMException && error.name === "AbortError") {
          return;
        }
        setHealth({
          state: "down",
          message: error instanceof Error ? error.message : "Không thể kiểm tra hệ thống",
        });
      }
    }

    void checkHealth();
    return () => controller.abort();
  }, []);

  const isUp = health.state === "up";

  return (
    <section className="rounded-[24px] border border-slate-200 bg-white p-5" aria-live="polite">
      <div className="flex items-start justify-between gap-4">
        <div>
          <p className="text-xs font-bold uppercase tracking-[0.18em] text-slate-400">
            Vertical health
          </p>
          <h2 className="mt-2 text-lg font-semibold text-[var(--navy)]">Trạng thái nền tảng</h2>
        </div>
        <span
          className={`mt-1 size-3 rounded-full ${
            health.state === "checking"
              ? "animate-pulse bg-amber-400"
              : isUp
                ? "bg-emerald-500"
                : "bg-rose-500"
          }`}
        />
      </div>

      {health.state === "checking" && (
        <p className="mt-4 text-sm text-slate-500">Đang kiểm tra Backend → DB → PostGIS…</p>
      )}

      {health.state === "down" && (
        <div className="mt-4 rounded-xl bg-rose-50 p-3 text-sm text-rose-800">
          Chưa kết nối: {health.message}
        </div>
      )}

      {health.state === "up" && (
        <div className="mt-4 grid grid-cols-3 gap-2">
          {[
            ["Backend", health.response.status],
            ["Database", health.response.database],
            ["PostGIS", health.response.postgis],
          ].map(([label, status]) => (
            <div key={label} className="rounded-xl bg-emerald-50 p-3 text-center">
              <p className="text-[10px] uppercase tracking-wide text-emerald-700">{label}</p>
              <p className="mt-1 text-sm font-bold text-emerald-900">{status}</p>
            </div>
          ))}
          <p className="col-span-3 mt-1 text-center text-[11px] text-slate-400">
            Spatial reference probe: EPSG:{health.response.spatialReferenceId}
          </p>
        </div>
      )}
    </section>
  );
}
