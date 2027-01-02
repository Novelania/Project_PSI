<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Data Pengguna</title></head>
<body>
    <h1>Data Pengguna</h1>
    @if (session('success'))<p>{{ session('success') }}</p>@endif
    <a href="{{ route('pengguna.create') }}">+ Tambah Pengguna</a>
    <table border="1" cellpadding="6">
        <thead><tr><th>No</th><th>Nama</th><th>Email</th><th>Peran</th><th>Aksi</th></tr></thead>
        <tbody>
            @forelse ($penggunas as $i => $pengguna)
                <tr>
                    <td>{{ $i + 1 }}</td>
                    <td>{{ $pengguna->nama }}</td>
                    <td>{{ $pengguna->email }}</td>
                    <td>{{ $pengguna->peran ?? '-' }}</td>
                    <td>
                        <a href="{{ route('pengguna.edit', $pengguna) }}">Edit</a>
                        <form action="{{ route('pengguna.destroy', $pengguna) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button type="submit" onclick="return confirm('Hapus pengguna ini?')">Hapus</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="5">Belum ada data pengguna.</td></tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>
