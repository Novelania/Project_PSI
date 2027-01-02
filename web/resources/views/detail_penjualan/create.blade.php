<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Tambah Detail Penjualan</title></head>
<body>
    <h1>Tambah Detail Penjualan</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('detail-penjualan.store') }}" method="POST">
        @csrf
        <div>
            <label>Penjualan</label>
            <select name="id_penjualan" required>
                <option value="">-- Pilih Penjualan --</option>
                @foreach ($penjualans as $penjualan)
                    <option value="{{ $penjualan->getKey() }}" @selected(old('id_penjualan') == $penjualan->getKey())>#{{ $penjualan->getKey() }} ({{ $penjualan->tanggal }})</option>
                @endforeach
            </select>
        </div>
        <div>
            <label>Produk</label>
            <select name="id_produk" required>
                <option value="">-- Pilih Produk --</option>
                @foreach ($produks as $produk)
                    <option value="{{ $produk->getKey() }}" @selected(old('id_produk') == $produk->getKey())>{{ $produk->nama }}</option>
                @endforeach
            </select>
        </div>
        <div><label>Jumlah</label><input type="number" name="jumlah" value="{{ old('jumlah', 1) }}" required></div>
        <div><label>Harga Satuan</label><input type="number" step="0.01" name="harga_satuan" value="{{ old('harga_satuan', 0) }}" required></div>
        <div><label>Subtotal</label><input type="number" step="0.01" name="subtotal" value="{{ old('subtotal', 0) }}" required></div>
        <button type="submit">Simpan</button>
        <a href="{{ route('detail-penjualan.index') }}">Kembali</a>
    </form>
</body>
</html>
