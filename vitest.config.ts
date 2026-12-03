/// <reference types="vitest/config" />
import { getViteConfig } from "astro/config";

export default getViteConfig({
  test: {
    coverage: {
      include: ["src/**/*.{ts,tsx}"],
      exclude: ["**/*.d.ts"],
      reporter: ["text"],
      thresholds: {
        lines: 50,
        branches: 67,
        functions: 69,
        statements: 50,
      },
    },
    include: ["tests/**/*.test.ts"],
  },
});
