import type { Metadata } from "next";
import "leaflet/dist/leaflet.css";
import "./globals.css";

export const metadata: Metadata = {
  title: "GuardBatXat | Bản đồ nghiên cứu sơ tán",
  description:
    "Nguyên mẫu WebGIS nghiên cứu phương án sơ tán trước nguy cơ sạt lở tại Bát Xát.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="vi">
      <body>{children}</body>
    </html>
  );
}
