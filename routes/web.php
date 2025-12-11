<?php

declare(strict_types=1);

use App\Http\Controllers\HomeController;
use Illuminate\Foundation\Application;
use Illuminate\Routing\Router;
use Illuminate\Routing\RouteRegistrar;

/** @var RouteRegistrar|Router $router */
$router = Application::getInstance()
    ->make('router');

$router->get('/', [HomeController::class, 'showHome'])
    ->name('landing');
