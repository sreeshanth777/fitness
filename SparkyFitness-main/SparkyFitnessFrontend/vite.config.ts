import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react-swc';
import path from 'path';
import { componentTagger } from 'lovable-tagger';
import { VitePWA } from 'vite-plugin-pwa';

// https://vitejs.dev/config/
export default defineConfig(({ mode }) => {
  const backendHost = process.env.VITE_BACKEND_HOST || 'localhost';
  const target = `http://${backendHost}:3010`;
  return {
    server: {
      host: '::',
      port: 8080,
      allowedHosts: true,
      hmr: {
        overlay: false, // Faster HMR
      },
      proxy: {
        '/health-data': {
          target: target,
          changeOrigin: true,
          rewrite: (path) => `/api${path}`,
        },
        '/api': {
          target: target,
          changeOrigin: true,
        },
        '/uploads': {
          target: target,
          changeOrigin: true,
        },
      },
    },
    plugins: [
      react(),
      mode === 'development' && componentTagger(),
      // Temporarily disabled for development to debug refresh issue
      // mode === "production" && VitePWA({...})
      mode === 'production' &&
        VitePWA({
          registerType: 'autoUpdate',
          manifest: {
            name: 'FitPulse',
            short_name: 'FitPulse',
            description: 'Your personal fitness companion',
            theme_color: '#000000',
            icons: [
              {
                src: 'images/icons/icon-192x192.png',
                sizes: '192x192',
                type: 'image/png',
              },
              {
                src: 'images/icons/icon-512x512.png',
                sizes: '512x512',
                type: 'image/png',
              },
            ],
          },
          workbox: {
            maximumFileSizeToCacheInBytes: 5 * 1024 * 1024, // 5MB
            navigateFallback: '/index.html',
            navigateFallbackDenylist: [/^\/api/, /^\/uploads/], // Don't serve index.html for API or Uploads
          },
        }),
    ].filter(Boolean),
    build: {
      target: 'esnext',
      minify: 'esbuild',
      cssMinify: true,
      rollupOptions: {
        output: {
          manualChunks(id) {
            if (id.includes('node_modules')) {
              if (id.includes('recharts')) return 'vendor-recharts';
              if (id.includes('leaflet')) return 'vendor-leaflet';
              if (id.includes('@radix-ui')) return 'vendor-radix';
              if (
                id.includes('@ericblade/quagga2') ||
                id.includes('html5-qrcode') ||
                id.includes('@zxing/library')
              )
                return 'vendor-scanners';
              if (id.includes('@dnd-kit')) return 'vendor-dnd';
              return 'vendor-others';
            }
          },
        },
      },
      chunkSizeWarningLimit: 1000,
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, './src'),
      },
    },
  };
});
