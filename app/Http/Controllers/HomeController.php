<?php

declare(strict_types=1);

namespace App\Http\Controllers;

use Inertia\Response;
use Inertia\ResponseFactory;

class HomeController
{
    public function __construct(
        private readonly ResponseFactory $inertia,
    ) {}

    public function showHome(): Response
    {
        return $this->inertia->render('Home/Index');
    }
}
