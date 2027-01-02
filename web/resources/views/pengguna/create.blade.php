<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Tambah Pengguna</title></head>
<body>
    <h1>Tambah Pengguna</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('pengguna.store') }}" method="POST">
        @csrf
        <div><label>Nama</label><input type="text" name="nama" value="{{ old('nama') }}" required></div>
        <div><label>Email</label><input type="email" name="email" value="{{ old('email') }}" required></div>
        <div><label>Password</label><input type="password" name="password" required></div>
        <div><label>Peran</label><input type="text" name="peran" value="{{ old('peran') }}"></div>
        <button type="submit">Simpan</button>
        <a href="{{ route('pengguna.index') }}">Kembali</a>
    </form>
</body>
</html>
