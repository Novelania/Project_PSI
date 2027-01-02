<?php

namespace App\Http\Controllers;

use App\Models\Pengguna;
use App\Models\Penjualan;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PenjualanController extends Controller
{
    public function index(): View
    {
        $penjualans = Penjualan::with('pengguna')
            ->latest()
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
            'id_pengguna' => ['nullable', 'exists:pengguna,id'],
            'tanggal' => ['required', 'date'],
            'total' => ['required', 'numeric', 'min:0'],
        ]);

        Penjualan::create($validated);

        return redirect()
            ->route('penjualan.index')
            ->with('success', 'Penjualan berhasil ditambahkan.');
    }

    public function edit(Penjualan $penjualan): View
    {
        $penggunas = Pengguna::orderBy('nama')->get();

        return view('penjualan.edit', compact('penjualan', 'penggunas'));
    }

    public function update(Request $request, Penjualan $penjualan): RedirectResponse
    {
        $validated = $request->validate([
            'id_pengguna' => ['nullable', 'exists:pengguna,id'],
            'tanggal' => ['required', 'date'],
            'total' => ['required', 'numeric', 'min:0'],
        ]);

        $penjualan->update($validated);

        return redirect()
            ->route('penjualan.index')
            ->with('success', 'Penjualan berhasil diperbarui.');
    }

    public function destroy(Penjualan $penjualan): RedirectResponse
    {
        $penjualan->delete();

        return redirect()
            ->route('penjualan.index')
            ->with('success', 'Penjualan berhasil dihapus.');
    }
}
