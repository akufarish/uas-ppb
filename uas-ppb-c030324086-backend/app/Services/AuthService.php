<?php
namespace App\Services;

use App\Contracts\AuthRepository;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthService {
    public function __construct(
        private AuthRepository $authRepository
    ) {}

    function register(array $payload) {
        $userExists = $this->authRepository->findByEmail($payload["email"]);

        if ($userExists) {
            throw ValidationException::withMessages([
                "email" => ["Email already registered"]
            ]);
        }

        $payload["password"] = Hash::make($payload["password"]);

        $user = $this->authRepository->register($payload);

        return $user;
    }

    function login(array $payload) {
        $userExists = $this->authRepository->findByEmail($payload["email"]);

        if (!$userExists || !Hash::check($payload["password"], $userExists->password)) {
            throw ValidationException::withMessages([
                "message" => ["Email atau password salah"]
            ]);
        }

        $token = $userExists->createToken("auth_token")->plainTextToken;
        $userExists->token = $token;

        return $userExists;
    }

    function profile(int|string $id) {
        return $this->authRepository->findById($id);
    }

    function logout($user) {
        if ($user) {
            $user->currentAccessToken()->delete();
            return true;
        }
        return false;
    }
}