@extends('layouts.app')

@section('title', 'Detail Transaksi ' . $transaksi->order_id)

@section('extra-styles')
    <style>
        .payment-container {
            max-width: 700px;
            margin: 3rem auto;
        }

        .payment-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.1);
            overflow: hidden;
            border: 1px solid #f0f0f0;
        }

        .payment-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 2rem;
            text-align: center;
            color: white;
        }

        .payment-body {
            padding: 2.5rem;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 1rem 0;
            border-bottom: 1px dashed #eee;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: #666;
            font-weight: 500;
        }

        .detail-value {
            font-weight: 700;
            color: #333;
            text-align: right;
        }

        .total-row {
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 2px solid #f0f0f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .total-label {
            font-size: 1.1rem;
            font-weight: bold;
        }

        .total-value {
            font-size: 1.5rem;
            font-weight: 800;
            color: #667eea;
        }

        .status-badge {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: bold;
            background: rgba(255, 255, 255, 0.2);
            margin-top: 10px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            width: 100%;
            padding: 12px;
            font-weight: 600;
            border-radius: 8px;
            margin-top: 1.5rem;
        }

        .btn-secondary {
            background: #f8f9fa;
            color: #333;
            border: 1px solid #ddd;
            width: 100%;
            padding: 12px;
            font-weight: 600;
            border-radius: 8px;
            margin-top: 0.5rem;
        }
    </style>
@endsection

@section('content')
    <div class="container payment-container">
        <div class="payment-card">

            <div class="payment-header">
                <h2>Detail Transaksi</h2>
                <div class="status-badge">
                    {{ strtoupper($transaksi->status) }}
                </div>
                <p class="mb-0 mt-2 opacity-75">Kode: {{ $transaksi->order_id }}</p>
            </div>

            <div class="payment-body">

                <div class="detail-row">
                    <span class="detail-label">Produk Paket</span>
                    <span class="detail-value">
                        {{ $transaksi->product->product_name ?? 'Produk tidak tersedia' }}
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Nomor Tujuan</span>
                    <span class="detail-value">-</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Metode Pembayaran</span>
                    <span class="detail-value">{{ ucfirst($transaksi->payment_type ?? 'midtrans') }}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Tanggal</span>
                    <span class="detail-value">{{ $transaksi->created_at->format('d M Y, H:i') }}</span>
                </div>

                <div class="total-row">
                    <span class="total-label">Total Bayar</span>
                    <span class="total-value">Rp {{ number_format($transaksi->amount, 0, ',', '.') }}</span>
                </div>

                @if ($transaksi->status == 'pending')
                    <!-- Tombol Snap -->
                    <button id="pay-button" class="btn btn-primary">
                        Selesaikan Pembayaran
                    </button>
                @else
                    <button class="btn btn-success" style="width:100%; margin-top:1.5rem; cursor:default;">
                        ✅ Pembayaran Berhasil
                    </button>
                @endif

                <a href="{{ route('customer.transaksi.riwayat') }}"
                    class="btn btn-secondary text-center text-decoration-none d-block">
                    Kembali ke Riwayat
                </a>

            </div>
        </div>
    </div>

    <script src="https://app.sandbox.midtrans.com/snap/snap.js" data-client-key="{{ config('midtrans.client_key') }}">
    </script>

    <script>
        document.getElementById('pay-button')?.addEventListener('click', function() {
            snap.pay('{{ $snapToken }}', {
                onSuccess: function(result) {
                    console.log('Payment success:', result);
                    // Cek status ke Midtrans API
                    checkPaymentStatus();
                },
                onPending: function(result) {
                    console.log('Waiting for payment:', result);
                },
                onError: function(result) {
                    console.log('Payment failed:', result);
                },
                onClose: function() {
                    alert('Kamu menutup pembayaran sebelum selesai.');
                }
            });
        });

        function checkPaymentStatus() {
            const transactionId = {{ $transaksi->id }};
            const url = `/transaksi/${transactionId}/check-payment-status`;

            console.log('Checking payment status for transaction ID:', transactionId);
            console.log('URL:', url);

            // Tunggu 2 detik sebelum cek (biar Midtrans selesai proses)
            setTimeout(() => {
                fetch(url, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || ''
                    }
                })
                .then(response => {
                    console.log('Response status:', response.status);
                    return response.json();
                })
                .then(data => {
                    console.log('Payment status check result:', data);
                    if (data.success) {
                        // Redirect ke riwayat transaksi
                        window.location.href = "{{ route('customer.transaksi.riwayat') }}";
                    } else {
                        alert('Status: ' + data.message);
                        window.location.href = "{{ route('customer.transaksi.riwayat') }}";
                    }
                })
                .catch(error => {
                    console.error('Error checking payment status:', error);
                    window.location.href = "{{ route('customer.transaksi.riwayat') }}";
                });
            }, 2000);
        }
    </script>

@endsection
