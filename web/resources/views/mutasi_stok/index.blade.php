<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Data Mutasi Stok</title></head>
<body>
    <h1>Data Mutasi Stok</h1>
    @if (session('success'))<p>{{ session('success') }}</p>@endif
    <a href="{{ route('mutasi-stok.create') }}">+ Tambah Mutasi</a>
    <table border="1" cellpadding="6">
        <thead><tr><th>No</th><th>Produk</th><th>Jenis</th><th>Jumlah</th><th>Keterangan</th><th>Aksi</th></tr></thead>
        <tbody>
            @forelse ($mutasis as $i => $mutasi)
                <tr>
                    <td>{{ $i + 1 }}</td>
                    <td>{{ $mutasi->produk->nama ?? '-' }}</td>
                    <td>{{ $mutasi->jenis }}</td>
                    <td>{{ $mutasi->jumlah }}</td>
                    <td>{{ $mutasi->keterangan ?? '-' }}</td>
                    <td>
                        <a href="{{ route('mutasi-stok.edit', $mutasi) }}">Edit</a>
                        <form action="{{ route('mutasi-stok.destroy', $mutasi) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button type="submit" onclick="return confirm('Hapus mutasi ini?')">Hapus</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="6">Belum ada data mutasi stok.</td></tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>
