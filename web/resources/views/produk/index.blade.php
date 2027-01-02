<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Data Produk</title></head>
<body>
    <h1>Data Produk</h1>
    @if (session('success'))<p>{{ session('success') }}</p>@endif
    <a href="{{ route('produk.create') }}">+ Tambah Produk</a>
    <table border="1" cellpadding="6">
        <thead><tr><th>No</th><th>Nama</th><th>Kategori</th><th>Pemasok</th><th>Harga</th><th>Stok</th><th>Aksi</th></tr></thead>
        <tbody>
            @forelse ($produks as $i => $produk)
                <tr>
                    <td>{{ $i + 1 }}</td>
                    <td>{{ $produk->nama }}</td>
                    <td>{{ $produk->kategori->nama ?? '-' }}</td>
                    <td>{{ $produk->pemasok->nama ?? '-' }}</td>
                    <td>{{ number_format($produk->harga, 0, ',', '.') }}</td>
                    <td>{{ $produk->stok }}</td>
                    <td>
                        <a href="{{ route('produk.edit', $produk) }}">Edit</a>
                        <form action="{{ route('produk.destroy', $produk) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button type="submit" onclick="return confirm('Hapus produk ini?')">Hapus</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="7">Belum ada data produk.</td></tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>
