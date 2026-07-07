<?php

namespace App\Http\Controllers;

use App\Http\Requests\LoginRequest;
use App\Http\Requests\RegisterRequest;
use App\Http\Resources\LoginResource;
use App\Http\Resources\RegisterResource;
use App\Services\AuthService;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
    public function __construct(
        private AuthService $authService
    ) {}

    function register(RegisterRequest $request) {
        $registerResource = new RegisterResource($this->authService->register($request->validated()));
        $registerResource->additional([
            "success" => true,
            "message" => "User Registered Successfully",
            "code" => 201,
        ]);

        return $registerResource;
    }

    function login(LoginRequest $request) {
        $loginResource = new LoginResource($this->authService->login($request->validated()));
        $loginResource->additional([
            "success" => true,
            "message" => "Operation successful",
            "code" => 200
        ]);

        return $loginResource;
    }

    function profile() {
        $userResource = new LoginResource($this->authService->profile(Auth::user()->id));
        $userResource->additional([
            "success" => true,
            "message" => "Operation successful",
            "code" => 200
        ]);
        return $userResource;
    }

    function logout() {
        $user = Auth::user();
        
        $this->authService->logout($user);

        return response()->json([
            "success" => true,
            "message" => "Logged out successfully",
            "code" => 200
        ], 200);
    }
}
