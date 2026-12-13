import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  /* config options here */
  reactCompiler: true,
  images: {
    remotePatterns: [new URL("https://acvgmmipzczouyqnmszf.supabase.co/storage/v1/object/public/**")],
  },
};

export default nextConfig;
