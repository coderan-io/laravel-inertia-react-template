import { createInertiaApp } from '@inertiajs/react';
import { createRoot } from 'react-dom/client';
import { createElement } from 'react';
import '../style/app.css';

createInertiaApp({
    resolve: (name: string) => {
        const pages = import.meta.glob('./**/*.tsx', { eager: true });
        return pages[`./${name}.tsx`];
    },
    setup({ el, App, props }): void {
        createRoot(el).render(createElement(App, props));
    },
});
