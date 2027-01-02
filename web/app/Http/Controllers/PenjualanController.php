<?php

namespace App\Http\Controllers;

use App\Models\Penjualan;
use App\Models\Pengguna;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PenjualanController extends Controller
{
    public function index(): View
    {
        $penjualans = Penjualan::with('pengguna')
            ->orderByDesc('tanggal_penjualan')
            ->orderByDesc('id')
            ->get();

        return view('penjualan.index', compact('penjualans'));
    }

    public function create(): View
    {
        $penggunas = Pengguna::orderBy('nama')->get();

        return view('penjualan.create', compact('penggunas'));
    }

    public function store(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'no_faktur' => ['required', 'string', 'max:50'],
            'tanggal_penjualan' => ['required', 'date'],
            'id_pengguna' => ['nullable', 'integer'],
            'no_meja' => ['nullable', 'string', 'max:20'],
            'subtotal' => ['required', 'numeric', 'min:0'],
            'diskon' => ['nullable', 'numeric', 'min:0'],
            'total' => ['required', 'numeric', 'min:0'],
            'metode_bayar' => ['required', 'string', 'max:30'],
            'status' => ['required', 'string', 'max:30'],
            'status_pesanan' => ['required', 'string', 'max:30'],
        ]);

        $validated['diskon'] = $validated['diskon'] ?? 0;

        Penjualan::create($validated);

        return redirect()
            ->route('penjualan.index')
            ->with('success', 'Data penjualan berhasil ditambahkan.');
    }

    public function show(Penjualan $penjualan): View
    {
        $penjualan->load(['pengguna', 'detailPenjualan.produk']);

        return view('penjualan.show', compact('penjualan'));
    }

    public function edit(Penjualan $penjualan): View
    {
        $penggunas = Pengguna::orderBy('nama')->get();

        return view('penjualan.edit', compact('penjualan', 'penggunas'));
    }

    public function update(Request $request, Penjualan $penjualan): RedirectResponse
    {
        $validated = $request->validate([
            'no_faktur' => ['required', 'string', 'max:50'],
            'tanggal_penjualan' => ['required', 'date'],
            'id_pengguna' => ['nullable', 'integer'],
            'no_meja' => ['nullable', 'string', 'max:20'],
            'subtotal' => ['required', 'numeric', 'min:0'],
            'diskon' => ['nullable', 'numeric', 'min:0'],
            'total' => ['required', 'numeric', 'min:0'],
            'metode_bayar' => ['required', 'string', 'max:30'],
            'status' => ['required', 'string', 'max:30'],
            'status_pesanan' => ['required', 'string', 'max:30'],
        ]);

        $validated['diskon'] = $validated['diskon'] ?? 0;

        $penjualan->update($validated);

        return redirect()
            ->route('penjualan.index')
            ->with('success', 'Data penjualan berhasil diperbarui.');
    }

    public function destroy(Penjualan $penjualan): RedirectResponse
    {
        $penjualan->delete();

        return redirect()
            ->route('penjualan.index')
            ->with('success', 'Data penjualan berhasil dihapus.');
    }
}
