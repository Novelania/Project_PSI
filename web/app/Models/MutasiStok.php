<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class MutasiStok extends Model
{
    protected $table = 'mutasi_stok';

    public $timestamps = false;

    protected $fillable = [
        'id_produk',
        'jenis',
        'jumlah',
        'catatan',
        'dibuat_pada',
    ];

    protected function casts(): array
    {
        return [
            'jumlah' => 'integer',
            'dibuat_pada' => 'datetime',
        ];
    }

    public function produk(): BelongsTo
    {
        return $this->belongsTo(Produk::class, 'id_produk');
    }
}
