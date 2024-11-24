import adapter from "@sveltejs/adapter-auto";
import { vitePreprocess } from "@sveltejs/vite-plugin-svelte";
import sveltePreprocess from "svelte-preprocess";
import { defineConfig } from "vite";
import { sveltekit } from "@sveltejs/kit/vite";

/** @type {import('@sveltejs/kit').Config} */
const config = defineConfig({
  plugins: [sveltekit()],
  preprocess: [
    vitePreprocess(),
    sveltePreprocess({
      typescript: true,
      // Additional preprocess options, if needed
    }),
  ],

  kit: {
    // adapter-auto only supports some environments, see https://kit.svelte.dev/docs/adapter-auto for a list.
    // If your environment is not supported, or you settled on a specific environment, switch out the adapter.
    // See https://kit.svelte.dev/docs/adapters for more information about adapters.
    adapter: adapter(),
    alias: {
      "@": "src",
    },
  },
});

export default config;
