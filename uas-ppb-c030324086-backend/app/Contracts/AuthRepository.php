<?php

namespace App\Contracts;

interface AuthRepository
{
    public function register(array $payload);
    public function findByEmail(string $email);
    public function findById(int $id);
}
