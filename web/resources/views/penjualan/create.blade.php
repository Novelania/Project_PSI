<!DOCTYPE html>
<html lang="id">
<head><meta charset="UTF-8"><title>Tambah Penjualan</title></head>
<body>
    <h1>Tambah Penjualan</h1>
    @if ($errors->any())<ul>@foreach ($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul>@endif
    <form action="{{ route('penjualan.store') }}" method="POST">
        @csrf
        <div><label>Tanggal</label><input type="date" name="tanggal" value="{{ old('tanggal', date('Y-m-d')) }}" required></div>
        <div>
            <label>Pengguna</label>
            <select name="id_pengguna">
                <option value="">-- Opsional --</option>
                @foreach ($penggunas as $pengguna)
                    <option value="{{ $pengguna->getKey() }}" @selected(old('id_pengguna') == $pengguna->getKey())>{{ $pengguna->nama }}</option>
                @endforeach
            </select>
        </div>
        <div><label>Total</label><input type="number" step="0.01" name="total" value="{{ old('total', 0) }}" required></div>
        <button type="submit">Simpan</button>
        <a href="{{ route('penjualan.index') }}">Kembali</a>
    </form>
</body>
</html>
