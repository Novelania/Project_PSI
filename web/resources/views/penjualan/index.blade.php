<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Data Penjualan</title></head>
<body>
    <h1>Data Penjualan</h1>
    @if (session('success'))<p>{{ session('success') }}</p>@endif
    <a href="{{ route('penjualan.create') }}">+ Tambah Penjualan</a>
    <table border="1" cellpadding="6">
        <thead><tr><th>No</th><th>Tanggal</th><th>Pengguna</th><th>Total</th><th>Aksi</th></tr></thead>
        <tbody>
            @forelse ($penjualans as $i => $penjualan)
                <tr>
                    <td>{{ $i + 1 }}</td>
                    <td>{{ $penjualan->tanggal }}</td>
                    <td>{{ $penjualan->pengguna->nama ?? '-' }}</td>
                    <td>{{ number_format($penjualan->total, 0, ',', '.') }}</td>
                    <td>
                        <a href="{{ route('penjualan.edit', $penjualan) }}">Edit</a>
                        <form action="{{ route('penjualan.destroy', $penjualan) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button type="submit" onclick="return confirm('Hapus penjualan ini?')">Hapus</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="5">Belum ada data penjualan.</td></tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>
