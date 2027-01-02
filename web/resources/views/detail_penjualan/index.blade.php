<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Data Detail Penjualan</title></head>
<body>
    <h1>Data Detail Penjualan</h1>
    @if (session('success'))<p>{{ session('success') }}</p>@endif
    <a href="{{ route('detail-penjualan.create') }}">+ Tambah Detail</a>
    <table border="1" cellpadding="6">
        <thead><tr><th>No</th><th>Penjualan</th><th>Produk</th><th>Jumlah</th><th>Harga Satuan</th><th>Subtotal</th><th>Aksi</th></tr></thead>
        <tbody>
            @forelse ($details as $i => $detail)
                <tr>
                    <td>{{ $i + 1 }}</td>
                    <td>#{{ $detail->id_penjualan }}</td>
                    <td>{{ $detail->produk->nama ?? '-' }}</td>
                    <td>{{ $detail->jumlah }}</td>
                    <td>{{ number_format($detail->harga_satuan, 0, ',', '.') }}</td>
                    <td>{{ number_format($detail->subtotal, 0, ',', '.') }}</td>
                    <td>
                        <a href="{{ route('detail-penjualan.edit', $detail) }}">Edit</a>
                        <form action="{{ route('detail-penjualan.destroy', $detail) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button type="submit" onclick="return confirm('Hapus detail ini?')">Hapus</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="7">Belum ada data detail penjualan.</td></tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>
