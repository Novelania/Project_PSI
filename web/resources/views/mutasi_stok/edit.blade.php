<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Edit Mutasi Stok</title></head>
<body>
    <h1>Edit Mutasi Stok</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('mutasi-stok.update', $mutasiStok) }}" method="POST">
        @csrf @method('PUT')
        <div>
            <label>Produk</label>
            <select name="id_produk" required>
                @foreach ($produks as $produk)
                    <option value="{{ $produk->getKey() }}" @selected(old('id_produk', $mutasiStok->id_produk) == $produk->getKey())>{{ $produk->nama }}</option>
                @endforeach
            </select>
        </div>
        <div>
            <label>Jenis</label>
            <select name="jenis" required>
                <option value="masuk" @selected(old('jenis', $mutasiStok->jenis) == 'masuk')>Masuk</option>
                <option value="keluar" @selected(old('jenis', $mutasiStok->jenis) == 'keluar')>Keluar</option>
            </select>
        </div>
        <div><label>Jumlah</label><input type="number" name="jumlah" value="{{ old('jumlah', $mutasiStok->jumlah) }}" required></div>
        <div><label>Keterangan</label><input type="text" name="keterangan" value="{{ old('keterangan', $mutasiStok->keterangan) }}"></div>
        <button type="submit">Update</button>
        <a href="{{ route('mutasi-stok.index') }}">Kembali</a>
    </form>
</body>
</html>
