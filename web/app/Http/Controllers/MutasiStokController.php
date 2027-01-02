<?php

namespace App\Http\Controllers;

use App\Models\MutasiStok;
use App\Models\Produk;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class MutasiStokController extends Controller
{
    public function index(): View
    {
        $mutasis = MutasiStok::with('produk')
            ->orderByDesc('dibuat_pada')
            ->orderByDesc('id')
            ->get();

        return view('mutasi_stok.index', compact('mutasis'));
    }

    public function create(): View
    {
        $produks = Produk::orderBy('nama')->get();

        return view('mutasi_stok.create', compact('produks'));
    }

    public function store(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'id_produk' => ['required', 'exists:produk,id'],
            'jenis' => ['required', 'string'],
            'jumlah' => ['required', 'integer'],
            'catatan' => ['nullable', 'string', 'max:255'],
            'dibuat_pada' => ['nullable', 'date'],
        ]);

        $validated['dibuat_pada'] = $validated['dibuat_pada'] ?? now();

        MutasiStok::create($validated);

        return redirect()
            ->route('mutasi-stok.index')
            ->with('success', 'Mutasi stok berhasil ditambahkan.');
    }

    public function edit(MutasiStok $mutasiStok): View
    {
        $produks = Produk::orderBy('nama')->get();

        return view('mutasi_stok.edit', compact('mutasiStok', 'produks'));
    }

    public function update(Request $request, MutasiStok $mutasiStok): RedirectResponse
    {
        $validated = $request->validate([
            'id_produk' => ['required', 'exists:produk,id'],
            'jenis' => ['required', 'string'],
            'jumlah' => ['required', 'integer'],
            'catatan' => ['nullable', 'string', 'max:255'],
            'dibuat_pada' => ['nullable', 'date'],
        ]);

        $mutasiStok->update($validated);

        return redirect()
            ->route('mutasi-stok.index')
            ->with('success', 'Mutasi stok berhasil diperbarui.');
    }

    public function destroy(MutasiStok $mutasiStok): RedirectResponse
    {
        $mutasiStok->delete();

        return redirect()
            ->route('mutasi-stok.index')
            ->with('success', 'Mutasi stok berhasil dihapus.');
    }
}
