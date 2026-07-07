<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('pesanans', function (Blueprint $table) {
            $table->id();
            $table->foreignId("user_id")->constrained(
                table:"users"
            );
            $table->foreignId("barang_id")->constrained(
                table:"barangs"
            );
            $table->string("nama_lengkap");
            $table->string("email");
            $table->char("no_telp", 12);
            $table->string("alamat");
            $table->string("kota");
            $table->char("kode_pos", 5);
            $table->enum("status_pesanan", ["pending", "done", "rejected"])->default("pending");
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('pesanans');
    }
};
