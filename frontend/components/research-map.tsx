"use client";

import { MapContainer, TileLayer } from "react-leaflet";

function requiredNumber(name: string, rawValue: string | undefined): number {
  const value = Number(rawValue);
  if (!rawValue || !Number.isFinite(value)) {
    throw new Error(`${name} must be configured as a number`);
  }
  return value;
}

function requiredString(name: string, value: string | undefined): string {
  if (!value?.trim()) {
    throw new Error(`${name} must be configured`);
  }
  return value;
}

const navigationCenter: [number, number] = [
  requiredNumber("NEXT_PUBLIC_MAP_CENTER_LAT", process.env.NEXT_PUBLIC_MAP_CENTER_LAT),
  requiredNumber("NEXT_PUBLIC_MAP_CENTER_LNG", process.env.NEXT_PUBLIC_MAP_CENTER_LNG),
];
const initialZoom = requiredNumber(
  "NEXT_PUBLIC_MAP_INITIAL_ZOOM",
  process.env.NEXT_PUBLIC_MAP_INITIAL_ZOOM,
);
const tileUrl = requiredString("NEXT_PUBLIC_TILE_URL", process.env.NEXT_PUBLIC_TILE_URL);
const tileAttribution = requiredString(
  "NEXT_PUBLIC_TILE_ATTRIBUTION",
  process.env.NEXT_PUBLIC_TILE_ATTRIBUTION,
);

export function ResearchMap() {
  return (
    <div className="relative h-[520px]">
      <MapContainer
        center={navigationCenter}
        zoom={initialZoom}
        minZoom={5}
        maxZoom={18}
        scrollWheelZoom
        className="h-full w-full"
      >
        <TileLayer
          attribution={tileAttribution}
          url={tileUrl}
        />
      </MapContainer>
      <div className="pointer-events-none absolute bottom-6 left-4 z-[500] max-w-xs rounded-xl border border-white/60 bg-white/90 px-3 py-2 text-[11px] leading-4 text-slate-600 shadow-lg backdrop-blur">
        Tâm hiển thị gần đúng, chỉ để điều hướng. Không phải dữ liệu ranh giới hoặc điểm sự kiện.
      </div>
    </div>
  );
}
