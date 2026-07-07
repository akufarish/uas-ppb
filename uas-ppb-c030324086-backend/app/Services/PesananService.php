<?php 

namespace App\Services;

use App\Contracts\PesananRepository;
use App\Models\Pesanan;
use Illuminate\Support\Facades\Auth;

class PesananService
{
    protected PesananRepository $pesananRepo;

    public function __construct(PesananRepository $pesananRepo)
    {
        $this->pesananRepo = $pesananRepo;
    }

    public function getPesananList()
    {
        $user = Auth::user();

        if ($user->role == "admin") {
            return $this->pesananRepo->getAll();
        }

        return $this->pesananRepo->getByUserId($user->id);
    }

    public function getPesananDetail(int $id): ?Pesanan
    {
        return $this->pesananRepo->findById($id);
    }

    public function createPesanan(array $data): Pesanan
    {
        $data['user_id'] = Auth::id();
        
        return $this->pesananRepo->create($data);
    }

    public function updatePesanan(int $id, array $data): bool
    {
        return $this->pesananRepo->update($id, $data);
    }

    public function deletePesanan(int $id): bool
    {
        return $this->pesananRepo->delete($id);
    }
}