import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
    plugins: [
        react(),
        laravel({
            input: ['resources/frontend/index.ts'],
            buildDirectory: 'public/dist',
            refresh: {
                paths: [
                    'resources/frontend/**/*'
                ]
            },
        }),
        tailwindcss(),
    ],
    server: {
        origin: 'http://frontend.secretwhisper.orb.local',
        // allowedHosts: ['frontend.webapp.orb.local'],
        cors: {
            origin: /https?:\/\/.+\.secretwhisper\.orb\.local/
        },
    },
    define: {
        __DEV__: true,
    }
});
