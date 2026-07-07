<?php
namespace App\Repositories;

use App\Contracts\AuthRepository;
use App\Models\User;
use Override;

class AuthRepositoryImpl implements AuthRepository {

    #[Override]
    public function register(array $payload)
    {
        return User::create($payload);
    }

    #[Override]
    public function findByEmail(string $email)
    {
        return User::where("email", $email)->first();
    }

    #[Override]
    public function findById(int $id)
    {
        return User::where("id", $id)->first();
    }
}