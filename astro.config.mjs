// @ts-check
import { defineConfig } from "astro/config";

// https://astro.build/config
export default defineConfig({
  experimental: {
    responsiveImages: true,
  },
  image: {
    domains: ["/csimg.nyc3.cdn.digitaloceanspaces.com"],
    experimentalLayout: "constrained",
  },
  i18n: {
    locales: ["en", "nl", "fr", "de"],
    defaultLocale: "en",
  },
});
