"use client";

import dynamic from "next/dynamic";

const ResearchMap = dynamic(
  () => import("@/components/research-map").then((module) => module.ResearchMap),
  {
    ssr: false,
    loading: () => (
      <div className="grid h-[520px] place-items-center bg-slate-100 text-sm text-slate-500">
        Đang khởi tạo bản đồ…
      </div>
    ),
  },
);

export function MapShell() {
  return <ResearchMap />;
}
