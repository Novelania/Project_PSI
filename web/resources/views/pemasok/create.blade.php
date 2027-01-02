<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Tambah Pemasok</title></head>
<body>
    <h1>Tambah Pemasok</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('pemasok.store') }}" method="POST">
        @csrf
        <div><label>Nama</label><input type="text" name="nama" value="{{ old('nama') }}" required></div>
        <div><label>Telepon</label><input type="text" name="telepon" value="{{ old('telepon') }}"></div>
        <div><label>Alamat</label><textarea name="alamat">{{ old('alamat') }}</textarea></div>
        <button type="submit">Simpan</button>
        <a href="{{ route('pemasok.index') }}">Kembali</a>
    </form>
</body>
</html>
