<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Penjualan extends Model
{
    protected $table = 'penjualan';

    protected $fillable = [
        'id_pengguna',
        'no_faktur',
        'no_meja',
        'subtotal',
        'diskon',
        'total',
        'jumlah_bayar',
        'kembalian',
        'metode_bayar',
        'status',
        'status_pesanan',
    ];

    protected function casts(): array
    {
        return [
            'subtotal' => 'decimal:2',
            'diskon' => 'decimal:2',
            'total' => 'decimal:2',
            'jumlah_bayar' => 'decimal:2',
            'kembalian' => 'decimal:2',
        ];
    }

    public function pengguna(): BelongsTo
    {
        return $this->belongsTo(Pengguna::class, 'id_pengguna');
    }

    public function details(): HasMany
    {
        return $this->hasMany(DetailPenjualan::class, 'id_penjualan');
    }
}
