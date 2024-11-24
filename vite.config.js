export default {
  // ...existing code...
  build: {
    rollupOptions: {
      external: ["@dimforge/rapier3d-compat"],
    },
  },
  // ...existing code...
};
