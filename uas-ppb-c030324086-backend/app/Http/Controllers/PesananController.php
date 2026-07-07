<?php

namespace App\Http\Controllers;

use App\Http\Requests\PesananRequest;
use App\Http\Requests\UpdatePesananRequest;
use App\Http\Resources\PesananResource;
use App\Models\Pesanan;
use App\Services\PesananService;
use Illuminate\Http\Request;

class PesananController extends Controller
{
    protected PesananService $pesananService;

    public function __construct(PesananService $pesananService)
    {
        $this->pesananService = $pesananService;
    }

    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $this->authorize("viewAny", Pesanan::class);

        $pesananPaginator = $this->pesananService->getPesananList();

        $resource = PesananResource::collection($pesananPaginator);
        $resource->additional([
            "success" => true,
            "message" => "Daftar pesanan berhasil diambil",
            "code" => 200
        ]);

        return $resource;
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(PesananRequest $request)
    {
        $this->authorize("create", Pesanan::class);

        $pesanan = $this->pesananService->createPesanan($request->validated());

        $pesanan->load(['user', 'barang']);

        $resource = new PesananResource($pesanan);
        $resource->additional([
            "success" => true,
            "message" => "Pesanan berhasil dibuat",
            "code" => 201
        ]);

        return $resource->response()->setStatusCode(201);
    }

    /**
     * Display the specified resource.
     */
    public function show(Pesanan $pesanan)
    {
        $this->authorize('view', $pesanan);

        $pesananDetail = $this->pesananService->getPesananDetail($pesanan->id);

        $resource = new PesananResource($pesananDetail);
        $resource->additional([
            "success" => true,
            "message" => "Detail pesanan berhasil diambil",
            "code" => 200
        ]);

        return $resource;
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(UpdatePesananRequest $request, Pesanan $pesanan)
    {
        $this->authorize("update", Pesanan::class);

        $this->pesananService->updatePesanan($pesanan->id, $request->validated());

        $pesananUpdated = $this->pesananService->getPesananDetail($pesanan->id);

        $resource = new PesananResource($pesananUpdated);
        $resource->additional([
            "success" => true,
            "message" => "Pesanan berhasil diperbarui",
            "code" => 200
        ]);

        return $resource;
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Pesanan $pesanan)
    {
        $this->authorize('delete', $pesanan);

        $this->pesananService->deletePesanan($pesanan->id);

        return response()->json([
            "success" => true,
            "message" => "Pesanan berhasil dihapus",
            "code" => 200
        ], 200);
    }
}
