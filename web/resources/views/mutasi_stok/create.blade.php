<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Tambah Mutasi Stok</title></head>
<body>
    <h1>Tambah Mutasi Stok</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('mutasi-stok.store') }}" method="POST">
        @csrf
        <div>
            <label>Produk</label>
            <select name="id_produk" required>
                <option value="">-- Pilih Produk --</option>
                @foreach ($produks as $produk)
                    <option value="{{ $produk->getKey() }}" @selected(old('id_produk') == $produk->getKey())>{{ $produk->nama }}</option>
                @endforeach
            </select>
        </div>
        <div>
            <label>Jenis</label>
            <select name="jenis" required>
                <option value="masuk" @selected(old('jenis') == 'masuk')>Masuk</option>
                <option value="keluar" @selected(old('jenis') == 'keluar')>Keluar</option>
            </select>
        </div>
        <div><label>Jumlah</label><input type="number" name="jumlah" value="{{ old('jumlah', 1) }}" required></div>
        <div><label>Keterangan</label><input type="text" name="keterangan" value="{{ old('keterangan') }}"></div>
        <button type="submit">Simpan</button>
        <a href="{{ route('mutasi-stok.index') }}">Kembali</a>
    </form>
</body>
</html>
