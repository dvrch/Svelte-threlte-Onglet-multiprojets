import adapter from "@sveltejs/adapter-static"; // Change to adapter-static
// ...
  kit: {
    adapter: adapter({
      // default options are shown. On some platforms
      // these options are set automatically — see https://kit.svelte.dev/docs/adapter-static#options
      pages: 'build',
      assets: 'build',
      fallback: undefined,
      precompress: false,
      strict: true
    }),
    paths: {
      base: process.argv.includes('dev') ? undefined : '/threlte-app'
    }
  },
};

export default config;
