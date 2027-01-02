<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Edit Pengguna</title></head>
<body>
    <h1>Edit Pengguna</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('pengguna.update', $pengguna) }}" method="POST">
        @csrf @method('PUT')
        <div><label>Nama</label><input type="text" name="nama" value="{{ old('nama', $pengguna->nama) }}" required></div>
        <div><label>Email</label><input type="email" name="email" value="{{ old('email', $pengguna->email) }}" required></div>
        <div><label>Password (kosongkan jika tidak diubah)</label><input type="password" name="password"></div>
        <div><label>Peran</label><input type="text" name="peran" value="{{ old('peran', $pengguna->peran) }}"></div>
        <button type="submit">Update</button>
        <a href="{{ route('pengguna.index') }}">Kembali</a>
    </form>
</body>
</html>
