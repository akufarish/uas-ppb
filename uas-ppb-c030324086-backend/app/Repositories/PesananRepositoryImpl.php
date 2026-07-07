<?php 

namespace App\Repositories;

use App\Contracts\PesananRepository;
use App\Models\Pesanan;
use Override;

class PesananRepositoryImpl implements PesananRepository {
    protected $model;

    public function __construct(Pesanan $pesanan)
    {
        $this->model = $pesanan;
    }

    #[Override]
    public function getAll()
    {
        return $this->model->with(['user', 'barang'])->get(); 
    }

    #[Override]
    public function getByUserId(int $userId)
    {
        return $this->model->with(['user', 'barang'])->where('user_id', $userId)->get();
    }

    #[Override]
    public function findById(int $id): ?Pesanan
    {
        return $this->model->with(['user', 'barang'])->find($id);
    }

    #[Override]
    public function create(array $data): Pesanan
    {
        return $this->model->create($data);
    }

    #[Override]
    public function update(int $id, array $data): bool
    {
        $pesanan = $this->findById($id);
        if ($pesanan) {
            return $pesanan->update($data);
        }
        return false;
    }

    #[Override]
    public function delete(int $id): bool
    {
        $pesanan = $this->findById($id);
        if ($pesanan) {
            return $pesanan->delete();
        }
        return false;
    }
}