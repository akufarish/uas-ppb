<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\BarangController;
use App\Http\Controllers\PesananController;
use Illuminate\Support\Facades\Route;

Route::prefix("/v1")->group(function () {
    Route::prefix("/auth")->group(function () {
        Route::post("/register", [AuthController::class, "register"]);
        Route::post("/login", [AuthController::class, "login"]);
    });

    Route::middleware("auth:sanctum")->group(function () {
        Route::apiResource('/barang', BarangController::class);
        Route::apiResource("/pesanan", PesananController::class);
        Route::get("/me", [AuthController::class, "profile"]);
        Route::post("/logout", [AuthController::class, "logout"]);
    });
});
