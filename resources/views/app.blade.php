<!DOCTYPE html>
<html lang="{{ app()->getLocale() }}">
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />
        @viteReactRefresh
        @vite('resources/style/utilities.css', 'dist')
        @vite('resources/frontend/index.ts', 'dist')
        @inertiaHead
    </head>
    <body>
        @inertia
        <div id="modal-root"></div>
    </body>
</html>
