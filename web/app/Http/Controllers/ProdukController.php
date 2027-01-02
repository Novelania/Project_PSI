<?php

namespace App\Http\Controllers;

use App\Models\Kategori;
use App\Models\Pemasok;
use App\Models\Produk;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class ProdukController extends Controller
{
    public function index(): View
    {
        $produks = Produk::with(['kategori', 'pemasok'])
            ->orderBy('nama')
            ->get();

        return view('produk.index', compact('produks'));
    }

    public function create(): View
    {
        $kategoris = Kategori::orderBy('nama')->get();
        $pemasoks = Pemasok::orderBy('nama')->get();

        return view('produk.create', compact('kategoris', 'pemasoks'));
    }

    public function store(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'id_kategori' => ['required', 'exists:kategori,id'],
            'id_pemasok' => ['nullable', 'exists:pemasok,id'],
            'nama' => ['required', 'string', 'max:150'],
            'harga' => ['required', 'numeric', 'min:0'],
            'stok' => ['required', 'integer', 'min:0'],
        ]);

        Produk::create($validated);

        return redirect()
            ->route('produk.index')
            ->with('success', 'Produk berhasil ditambahkan.');
    }

    public function edit(Produk $produk): View
    {
        $kategoris = Kategori::orderBy('nama')->get();
        $pemasoks = Pemasok::orderBy('nama')->get();

        return view('produk.edit', compact('produk', 'kategoris', 'pemasoks'));
    }

    public function update(Request $request, Produk $produk): RedirectResponse
    {
        $validated = $request->validate([
            'id_kategori' => ['required', 'exists:kategori,id'],
            'id_pemasok' => ['nullable', 'exists:pemasok,id'],
            'nama' => ['required', 'string', 'max:150'],
            'harga' => ['required', 'numeric', 'min:0'],
            'stok' => ['required', 'integer', 'min:0'],
        ]);

        $produk->update($validated);

        return redirect()
            ->route('produk.index')
            ->with('success', 'Produk berhasil diperbarui.');
    }

    public function destroy(Produk $produk): RedirectResponse
    {
        $produk->delete();

        return redirect()
            ->route('produk.index')
            ->with('success', 'Produk berhasil dihapus.');
    }
}
