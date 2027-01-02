<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Pemasok extends Model
{
    protected $table = 'pemasok';

    protected $fillable = [
        'nama',
        'telepon',
        'alamat',
    ];

    public function produks(): HasMany
    {
        return $this->hasMany(Produk::class, 'id_pemasok');
    }
}
