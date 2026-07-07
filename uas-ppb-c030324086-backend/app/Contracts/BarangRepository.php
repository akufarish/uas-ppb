<?php

namespace App\Contracts;

use App\Models\Barang;

interface BarangRepository
{
    public function getAll();
    public function getById(Barang $barang);
    public function create(array $payload);
    public function update(Barang $barang, array $payload);
    public function delete(Barang $barang);
}
