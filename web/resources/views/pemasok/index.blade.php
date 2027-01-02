<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Data Pemasok</title></head>
<body>
    <h1>Data Pemasok</h1>
    @if (session('success'))<p>{{ session('success') }}</p>@endif
    <a href="{{ route('pemasok.create') }}">+ Tambah Pemasok</a>
    <table border="1" cellpadding="6">
        <thead>
            <tr>
                <th>No</th>
                <th>Nama</th>
                <th>Telepon</th>
                <th>Alamat</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($pemasoks as $i => $pemasok)
                <tr>
                    <td>{{ $i + 1 }}</td>
                    <td>{{ $pemasok->nama }}</td>
                    <td>{{ $pemasok->telepon ?? '-' }}</td>
                    <td>{{ $pemasok->alamat ?? '-' }}</td>
                    <td>
                        <a href="{{ route('pemasok.edit', $pemasok) }}">Edit</a>
                        <form action="{{ route('pemasok.destroy', $pemasok) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button type="submit" onclick="return confirm('Hapus pemasok ini?')">Hapus</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="5">Belum ada data pemasok.</td></tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>
