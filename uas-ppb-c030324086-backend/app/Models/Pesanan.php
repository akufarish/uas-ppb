<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Table;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

#[Table("pesanans")]
#[Fillable(["user_id", "barang_id", "alamat", "kota", "kode_pos", "nama", "email", "no_telp", ""])]
class Pesanan extends Model
{
    function user() : BelongsTo {
        return $this->belongsTo(User::class, "user_id");
    }

    function barang() : BelongsTo {
        return $this->belongsTo(Barang::class, "barang_id");
    }
}
