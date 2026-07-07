<?php 

namespace App\Services;

use App\Contracts\BarangRepository;
use App\Models\Barang;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Str;

class BarangService {
    public function __construct(
        private BarangRepository $barangRepository
    ) {}

    public function getAllBarang() {
        return $this->barangRepository->getAll();
    }

    public function getBarangById(Barang $barang) {
        return $this->barangRepository->getById($barang);
    }

    public function createBarang(array $payload) {
        if ($payload['image'] instanceof UploadedFile) {
            $file = $payload["image"];
            $extension = $file->extension();

            if (!$extension) {
                $extension = $file->getClientOriginalExtension();
            }

            $name = Str::random(32) . "." . $extension;
            $file->storeAs("barang", $name, "public");
            $payload["image"] = $name;
        }

        return $this->barangRepository->create($payload);
    }

    public function updateBarang(Barang $barang, array $payload) {
        if ($payload['image'] instanceof UploadedFile) {
            $file = $payload["image"];
            $extension = $file->extension();

            if (!$extension) {
                $extension = $file->getClientOriginalExtension();
            }

            $name = Str::random(32) . "." . $extension;
            $file->storeAs("barang", $name, "public");
            $payload["image"] = $name;
        }

        return $this->barangRepository->update($barang, $payload);
    }

    public function deleteBarang(Barang $barang) {
        $this->barangRepository->delete($barang);
    }
}