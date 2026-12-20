import type { NextConfig } from "next";

const backendBaseUrl = process.env.BACKEND_BASE_URL;

if (!backendBaseUrl) {
  throw new Error("BACKEND_BASE_URL is required. Copy .env.example to .env.local for local use.");
}

const nextConfig: NextConfig = {
  async rewrites() {
    return [
      {
        source: "/backend/:path*",
        destination: `${backendBaseUrl}/:path*`,
      },
    ];
  },
};

export default nextConfig;
