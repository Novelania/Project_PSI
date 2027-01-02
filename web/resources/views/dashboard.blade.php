<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Dashboard</title></head>
<body>
    <h1>Dashboard Sistem</h1>
    <ul>
        <li><a href="{{ route('kategori.index') }}">Kategori</a></li>
        <li><a href="{{ route('pemasok.index') }}">Pemasok</a></li>
        <li><a href="{{ route('pengguna.index') }}">Pengguna</a></li>
        <li><a href="{{ route('produk.index') }}">Produk</a></li>
        <li><a href="{{ route('penjualan.index') }}">Penjualan</a></li>
        <li><a href="{{ route('detail-penjualan.index') }}">Detail Penjualan</a></li>
        <li><a href="{{ route('mutasi-stok.index') }}">Mutasi Stok</a></li>
    </ul>
</body>
</html>
