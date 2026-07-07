<?php

namespace App\Http\Controllers;

use App\Http\Requests\BarangRequest;
use App\Http\Requests\UpdateBarangRequest;
use App\Http\Resources\BarangResource;
use App\Models\Barang;
use App\Services\BarangService;

class BarangController extends Controller
{
    public function __construct(
        private BarangService $barangService
    ) {}

    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $this->authorize("viewAny", Barang::class);

        $barangResource = new BarangResource($this->barangService->getAllBarang());
        $barangResource->additional([
            "success" => true,
            "message" => "Get All Barang Successfuly",
            "code" => 200
        ]);

        return $barangResource;
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(BarangRequest $request)
    {
        $this->authorize("create", Barang::class);

        $barangResource = new BarangResource($this->barangService->createBarang($request->validated()));
        $barangResource->additional([
            "success" => true,
            "message" => "Create Barang Successfuly",
            "code" => 201
        ]);

        return $barangResource;
    }

    /**
     * Display the specified resource.
     */
    public function show(Barang $barang)
    {
        $this->authorize("view", Barang::class);

        $barangResource = new BarangResource($this->barangService->getBarangById($barang));
        $barangResource->additional([
            "success" => true,
            "message" => "Operation successful",
            "code" => 200
        ]);

        return $barangResource;
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(UpdateBarangRequest $request, Barang $barang)
    {
        $this->authorize("update", Barang::class);

        $barangResource = new BarangResource($this->barangService->updateBarang($barang, $request->validated()));
        $barangResource->additional([
            "success" => true,
            "message" => "Operation successful",
            "code" => 200
        ]);

        return $barangResource;
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Barang $barang)
    {
        $this->authorize("delete", Barang::class);

        $this->barangService->deleteBarang($barang);

        return response()->json([
            "success" => true,
            "message" => "Data deleted successfuly",
            "code" => 200
        ])->setStatusCode(200);
    }
}
