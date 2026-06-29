import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// CampusFlow frontend Vite configuration
export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    open: true,
  },
  build: {
    outDir: 'dist',
    sourcemap: false,
  },
})
