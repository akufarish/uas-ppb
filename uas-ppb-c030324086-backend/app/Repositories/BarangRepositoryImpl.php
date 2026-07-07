<?php 

namespace App\Repositories;

use App\Contracts\BarangRepository;
use App\Models\Barang;
use Override;

class BarangRepositoryImpl implements BarangRepository {
    
    #[Override]
    public function getAll()
    {
       $barang = Barang::select([
            "id",
            "nama_barang",
            "harga_barang",
            "stok_barang",
            "deskripsi_barang",
            "image"
        ])->get();

        return $barang;
    }

    #[Override]
    public function getById(Barang $barang)
    {
        $barang::select([
            "id",
            "nama_barang",
            "harga_barang",
            "stok_barang",
            "deskripsi_barang",
            "image"
        ])->get();

        return $barang;
    }

    #[Override]
    public function create(array $payload)
    {
        return Barang::create($payload);
    }

    #[Override]
    public function update(Barang $barang, array $payload)
    {
        $barang->update($payload);
        return $barang;
    }

    #[Override]
    public function delete(Barang $barang)
    {
        $barang->delete();
    }
}