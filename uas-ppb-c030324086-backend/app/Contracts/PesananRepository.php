<?php

namespace App\Contracts;

use App\Models\Pesanan;

interface PesananRepository
{
    public function getAll();
    
    public function getByUserId(int $userId);
    
    public function findById(int $id): ?Pesanan;
    
    public function create(array $data): Pesanan;
    
    public function update(int $id, array $data): bool;
    
    public function delete(int $id): bool;
}
