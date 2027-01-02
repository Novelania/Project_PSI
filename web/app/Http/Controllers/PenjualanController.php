<?php

namespace App\Http\Controllers;

use App\Models\DetailPenjualan;
use App\Models\Penjualan;
use App\Models\Produk;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class DetailPenjualanController extends Controller
{
    public function index(): View
    {
        $details = DetailPenjualan::with(['penjualan', 'produk'])
            ->orderByDesc('id')
            ->get();

        return view('detail_penjualan.index', compact('details'));
    }

    public function create(): View
    {
        $penjualans = Penjualan::orderByDesc('tanggal_penjualan')
            ->orderByDesc('id')
            ->get();
        $produks = Produk::orderBy('nama')->get();

        return view('detail_penjualan.create', compact('penjualans', 'produks'));
    }

    public function store(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'id_penjualan' => ['required', 'exists:penjualan,id'],
            'id_produk' => ['required', 'exists:produk,id'],
            'jumlah' => ['required', 'integer', 'min:1'],
            'harga' => ['required', 'numeric', 'min:0'],
            'subtotal' => ['required', 'numeric', 'min:0'],
        ]);

        DetailPenjualan::create($validated);

        return redirect()
            ->route('detail-penjualan.index')
            ->with('success', 'Detail penjualan berhasil ditambahkan.');
    }

    public function edit(DetailPenjualan $detailPenjualan): View
    {
        $penjualans = Penjualan::orderByDesc('tanggal_penjualan')
            ->orderByDesc('id')
            ->get();
        $produks = Produk::orderBy('nama')->get();

        return view('detail_penjualan.edit', compact('detailPenjualan', 'penjualans', 'produks'));
    }

    public function update(Request $request, DetailPenjualan $detailPenjualan): RedirectResponse
    {
        $validated = $request->validate([
            'id_penjualan' => ['required', 'exists:penjualan,id'],
            'id_produk' => ['required', 'exists:produk,id'],
            'jumlah' => ['required', 'integer', 'min:1'],
            'harga' => ['required', 'numeric', 'min:0'],
            'subtotal' => ['required', 'numeric', 'min:0'],
        ]);

        $detailPenjualan->update($validated);

        return redirect()
            ->route('detail-penjualan.index')
            ->with('success', 'Detail penjualan berhasil diperbarui.');
    }

    public function destroy(DetailPenjualan $detailPenjualan): RedirectResponse
    {
        $detailPenjualan->delete();

        return redirect()
            ->route('detail-penjualan.index')
            ->with('success', 'Detail penjualan berhasil dihapus.');
    }
}
