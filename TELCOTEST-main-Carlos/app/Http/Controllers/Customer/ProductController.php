<?php

namespace App\Http\Controllers\Customer;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Transaction; // Model baru
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ProductController extends Controller
{
    public function index(Request $request)
    {
        // 1. LOGIC PRODUK (tetap sama)
        $query = Product::query();

        if ($request->has('operator')) {
            $query->where('operator', $request->operator);
        }

        $products = $query->where('status', 'active')
            ->orderBy('price', 'asc')
            ->get();

        // 2. LOGIC TRANSAKSI (pakai model baru Transaction)
        $transaksi = Transaction::where('user_id', Auth::id())
            ->where('status', 'success')  // opsional
            ->get();

        // 3. KIRIM KE VIEW (pakai nama variabel lama biar tidak error)
        return view('customer.paket-data.index', [
            'paketData' => $products,
            'transaksis' => $transaksi,  // view lama pakai ini
            'transaksi' => $transaksi,   // alias tambahan
        ]);
    }

    public function show($id)
    {
        $product = Product::where('status', 'active')->findOrFail($id);

        return view('customer.paket-data.show', ['paket' => $product]);
    }
}
