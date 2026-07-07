<?php

namespace App\Http\Resources;

use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Override;

class PesananResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'alamat' => $this->alamat,
            'nama' => $this->nama,
            'email' => $this->email,
            'no_telp' => $this->no_telp,
            'kota' => $this->kota,
            'kode_pos' => $this->kode_pos,
            'status_pesanan' => $this->status_pesanan,
            'created_at' => $this->created_at?->toIso8601String(),
            'user' => [
                'id' => $this->user->id,
                'name' => $this->user->name,
                'email' => $this->user->email,
            ],
            'barang' => [
                'id' => $this->barang->id,
                'nama_barang' => $this->barang->nama_barang,
                'harga' => $this->barang->harga_barang,
                'image' => $this->barang->image,
            ],
        ];
    }

    #[Override]
    public function withResponse(Request $request, JsonResponse $response)
    {
        $originalData = $response->getData(true);

        $response->setData([
            "success" => $originalData["success"] ?? true,
            "message" => $originalData["message"] ?? "User Registered Successfully",
            "code" => $originalData["code"] ?? 201,
            "data" => $originalData["data"] ?? "",
        ]);
    }
}
