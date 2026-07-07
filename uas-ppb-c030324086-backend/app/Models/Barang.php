<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Table;
use Illuminate\Database\Eloquent\Model;

#[Table("barangs")]
#[Fillable(["nama_barang", "harga_barang", "stok_barang", "deskripsi_barang", "image"])]
class Barang extends Model
{   
    public function getImageAttribute($value) {
        return $value ? "storage/barang/" . $value : null;
    }
}
