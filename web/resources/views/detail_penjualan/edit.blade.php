<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Edit Detail Penjualan</title></head>
<body>
    <h1>Edit Detail Penjualan</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('detail-penjualan.update', $detailPenjualan) }}" method="POST">
        @csrf @method('PUT')
        <div>
            <label>Penjualan</label>
            <select name="id_penjualan" required>
                @foreach ($penjualans as $penjualan)
                    <option value="{{ $penjualan->getKey() }}" @selected(old('id_penjualan', $detailPenjualan->id_penjualan) == $penjualan->getKey())>#{{ $penjualan->getKey() }} ({{ $penjualan->tanggal }})</option>
                @endforeach
            </select>
        </div>
        <div>
            <label>Produk</label>
            <select name="id_produk" required>
                @foreach ($produks as $produk)
                    <option value="{{ $produk->getKey() }}" @selected(old('id_produk', $detailPenjualan->id_produk) == $produk->getKey())>{{ $produk->nama }}</option>
                @endforeach
            </select>
        </div>
        <div><label>Jumlah</label><input type="number" name="jumlah" value="{{ old('jumlah', $detailPenjualan->jumlah) }}" required></div>
        <div><label>Harga Satuan</label><input type="number" step="0.01" name="harga_satuan" value="{{ old('harga_satuan', $detailPenjualan->harga_satuan) }}" required></div>
        <div><label>Subtotal</label><input type="number" step="0.01" name="subtotal" value="{{ old('subtotal', $detailPenjualan->subtotal) }}" required></div>
        <button type="submit">Update</button>
        <a href="{{ route('detail-penjualan.index') }}">Kembali</a>
    </form>
</body>
</html>
