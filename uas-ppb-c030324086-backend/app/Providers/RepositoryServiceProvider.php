<?php

namespace App\Providers;

use App\Contracts\AuthRepository;
use App\Contracts\BarangRepository;
use App\Contracts\PesananRepository;
use App\Repositories\AuthRepositoryImpl;
use App\Repositories\BarangRepositoryImpl;
use App\Repositories\PesananRepositoryImpl;
use Illuminate\Support\ServiceProvider;

class RepositoryServiceProvider extends ServiceProvider
{
    /**
     * Register services.
     */
    public function register(): void
    {
        $this->app->bind(AuthRepository::class, AuthRepositoryImpl::class);
        $this->app->bind(BarangRepository::class, BarangRepositoryImpl::class);
        $this->app->bind(PesananRepository::class, PesananRepositoryImpl::class);
    }

    /**
     * Bootstrap services.
     */
    public function boot(): void
    {
        //
    }
}
