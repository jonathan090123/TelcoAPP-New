<?php

namespace App\Http\Controllers\Customer;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Product;
use App\Models\Transaction; 
use App\Models\CustomerBehavior;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class TransaksiController extends Controller
{
    /**
     * Halaman konfirmasi pembelian.
     */
    public function create($productId)
    {
        $product = Product::where('status', 'active')->findOrFail($productId);
        $user = Auth::user();
        $paket = $product;

        return view('customer.paket-data.beli', compact('product', 'paket', 'user'));
    }

    /**
     * Menyimpan transaksi baru.
     */
    public function store(Request $request, $productId)
    {
        $product = Product::findOrFail($productId);
        $user = Auth::user();

        $validated = $request->validate([
            'payment_type' => 'required|in:transfer,ewallet,gopay,ovo,dana',
        ]);

        DB::beginTransaction();
        try {
            $transaction = Transaction::create([
                'user_id'       => $user->id,
                'product_id'    => $product->id,
                'amount'        => $product->price,
                'payment_type'  => $validated['payment_type'],
                'status'        => 'pending',

                'order_id'       => 'ORD-' . time() . '-' . rand(100,999),
                'transaction_id' => 'TRX-' . time() . '-' . rand(1000,9999),
            ]);

            DB::commit();

            return redirect()
                ->route('customer.transaksi.pembayaran', $transaction->id)
                ->with('success', 'Transaksi berhasil dibuat.');

        } catch (\Exception $e) {
            DB::rollBack();
            return back()->with('error', 'Error: ' . $e->getMessage());
        }
    }

    /**
     * Halaman pembayaran.
     */
    public function pembayaran($id)
    {
        $transaksi = Transaction::with('product')
            ->where('id', $id)
            ->where('user_id', Auth::id())
            ->firstOrFail();

        return view('customer.paket-data.pembayaran', compact('transaksi'));
    }

    /**
     * Proses pembayaran sukses.
     */
    public function prosesPembayaran($id)
    {
        $transaksi = Transaction::where('id', $id)
            ->where('user_id', Auth::id())
            ->firstOrFail();

        $transaksi->update([
            'status' => 'success',
            'updated_at' => now(),
        ]);

        // Update CustomerBehavior
        try {
            $product = $transaksi->product;

            $behavior = CustomerBehavior::where('user_id', Auth::id())->latest()->first();
            if (!$behavior) {
                $behavior = CustomerBehavior::create([
                    'user_id' => Auth::id(),
                    'plan_type' => 'Unknown',
                    'device_brand' => 'Generic',
                    'avg_data_usage_gb' => 0,
                    'pct_video_usage' => 0,
                    'avg_call_duration' => 0,
                    'sms_freq' => 0,
                    'monthly_spend' => 0,
                    'topup_freq' => 0,
                    'travel_score' => 0,
                    'complaint_count' => 0,
                ]);
            }

            $preset = $this->behaviorPresetForCategory($product->ml_category);

            $behavior->monthly_spend += ($transaksi->amount ?? 0);
            $behavior->topup_freq += ($preset['topup_freq_delta'] ?? 1);

            // numeric blend
            $behavior->avg_data_usage_gb = $this->blendValue($behavior->avg_data_usage_gb, $preset['avg_data_usage_gb']);
            $behavior->pct_video_usage = $this->blendValue($behavior->pct_video_usage, $preset['pct_video_usage']);
            $behavior->avg_call_duration = $this->blendValue($behavior->avg_call_duration, $preset['avg_call_duration']);
            $behavior->sms_freq = $this->blendValue($behavior->sms_freq, $preset['sms_freq']);
            $behavior->travel_score = $this->blendValue($behavior->travel_score, $preset['travel_score']);

            $behavior->complaint_count = max(0, $behavior->complaint_count + ($preset['complaint_delta'] ?? 0));

            // categorical
            $behavior->plan_type    = $preset['plan_type'] ?? $behavior->plan_type;
            $behavior->device_brand = $preset['device_brand'] ?? $behavior->device_brand;

            $behavior->save();

        } catch (\Exception $e) {
            logger()->error('Gagal update CustomerBehavior: ' . $e->getMessage());
        }

        return redirect()
            ->route('customer.transaksi.riwayat')
            ->with('success', 'Pembayaran berhasil!');
    }

    /**
     * Riwayat transaksi user.
     */
    public function riwayat()
    {
        $transaksis = Transaction::with('product')
            ->where('user_id', Auth::id())
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return view('customer.transaksi.index', compact('transaksis'));
    }

    /**
     * Preset perilaku berdasarkan kategori ML.
     */
    private function behaviorPresetForCategory(?string $category): array
    {
        $default = [
            'plan_type' => 'Prepaid',
            'device_brand' => 'Generic',
            'avg_data_usage_gb' => 25,
            'pct_video_usage' => 30,
            'avg_call_duration' => 8,
            'sms_freq' => 10,
            'travel_score' => 1,
            'complaint_delta' => 0,
            'topup_freq_delta' => 1,
        ];

        $presets = [
            'Data Booster' => [
                'avg_data_usage_gb' => 45,
                'pct_video_usage' => 55,
                'avg_call_duration' => 6,
                'sms_freq' => 5,
                'topup_freq_delta' => 2,
            ],
            'General Offer' => [
                'avg_data_usage_gb' => 35,
                'pct_video_usage' => 40,
                'avg_call_duration' => 10,
            ],
            'Device Upgrade Offer' => [
                'plan_type' => 'Postpaid',
                'avg_data_usage_gb' => 40,
                'pct_video_usage' => 45,
                'avg_call_duration' => 12,
                'device_brand' => 'Premium Device',
            ],
            'Roaming Pass' => [
                'travel_score' => 4,
                'avg_data_usage_gb' => 25,
                'pct_video_usage' => 20,
                'avg_call_duration' => 6,
            ],
            'Streaming Partner Pack' => [
                'pct_video_usage' => 90,
                'avg_data_usage_gb' => 60,
                'avg_call_duration' => 4,
                'sms_freq' => 4,
            ],
            'Retention Offer' => [
                'plan_type' => 'Postpaid',
                'avg_data_usage_gb' => 30,
                'pct_video_usage' => 35,
                'avg_call_duration' => 10,
                'complaint_delta' => -1,
            ],
            'Top-up Promo' => [
                'avg_data_usage_gb' => 28,
                'pct_video_usage' => 25,
                'topup_freq_delta' => 3,
                'sms_freq' => 12,
            ],
            'Voice Bundle' => [
                'avg_call_duration' => 25,
                'sms_freq' => 18,
                'pct_video_usage' => 10,
                'avg_data_usage_gb' => 15,
            ],
            'Family Plan Offer' => [
                'plan_type' => 'Postpaid',
                'avg_data_usage_gb' => 50,
                'pct_video_usage' => 60,
                'topup_freq_delta' => 2,
                'sms_freq' => 15,
            ],
        ];

        return $presets[$category] ?? $default;
    }

    /**
     * Blend numeric value secara aman.
     */
    private function blendValue($current, $target, float $weight = 0.35)
    {
        $current = $current ?? 0;
        $target  = $target ?? 0;

        return round(($current * (1 - $weight)) + ($target * $weight), 2);
    }
}

