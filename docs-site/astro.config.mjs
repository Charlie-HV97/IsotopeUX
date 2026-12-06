import { defineConfig } from 'astro/config';

const base = process.env.ASTRO_BASE || '/';

export default defineConfig({
  site: 'https://charlie-hv97.github.io',
  base,
  output: 'static',
});
