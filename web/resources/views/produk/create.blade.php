<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Tambah Produk</title></head>
<body>
    <h1>Tambah Produk</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('produk.store') }}" method="POST">
        @csrf
        <div><label>Nama</label><input type="text" name="nama" value="{{ old('nama') }}" required></div>
        <div>
            <label>Kategori</label>
            <select name="id_kategori" required>
                <option value="">-- Pilih Kategori --</option>
                @foreach ($kategoris as $kategori)
                    <option value="{{ $kategori->getKey() }}" @selected(old('id_kategori') == $kategori->getKey())>{{ $kategori->nama }}</option>
                @endforeach
            </select>
        </div>
        <div>
            <label>Pemasok</label>
            <select name="id_pemasok">
                <option value="">-- Opsional --</option>
                @foreach ($pemasoks as $pemasok)
                    <option value="{{ $pemasok->getKey() }}" @selected(old('id_pemasok') == $pemasok->getKey())>{{ $pemasok->nama }}</option>
                @endforeach
            </select>
        </div>
        <div><label>Harga</label><input type="number" step="0.01" name="harga" value="{{ old('harga', 0) }}" required></div>
        <div><label>Stok</label><input type="number" name="stok" value="{{ old('stok', 0) }}" required></div>
        <button type="submit">Simpan</button>
        <a href="{{ route('produk.index') }}">Kembali</a>
    </form>
</body>
</html>
