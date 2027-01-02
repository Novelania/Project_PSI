<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Edit Pemasok</title></head>
<body>
    <h1>Edit Pemasok</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('pemasok.update', $pemasok) }}" method="POST">
        @csrf @method('PUT')
        <div><label>Nama</label><input type="text" name="nama" value="{{ old('nama', $pemasok->nama) }}" required></div>
        <div><label>Telepon</label><input type="text" name="telepon" value="{{ old('telepon', $pemasok->telepon) }}"></div>
        <div><label>Alamat</label><textarea name="alamat">{{ old('alamat', $pemasok->alamat) }}</textarea></div>
        <button type="submit">Update</button>
        <a href="{{ route('pemasok.index') }}">Kembali</a>
    </form>
</body>
</html>
