¡import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import path from 'path'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
  server: {
    port: 3001,
    proxy: {
      '/api': {
        target: 'http://localhost:4000',
        changeOrigin: true,
      },
    },
  },
})
¡*cascade08"(724cbb97494cd6708ff0ee991c38b88f250d758b2^file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/rentally-admin/vite.config.ts:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly