@extends('layouts.app')

@section('title', 'Riwayat Transaksi')

@section('extra-styles')
    <style>
        /* Gunakan Gaya Dasar dari Dashboard Baru agar Konsisten */
        .container-fluid {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Header Ungu (Sama seperti Dashboard) */
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2.5rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .page-header p {
            opacity: 0.9;
            font-size: 1rem;
            margin: 0;
        }

        /* Filter / Action Bar */
        .action-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        /* Card Container untuk Tabel */
        .table-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            overflow: hidden;
            border: 1px solid #e9ecef;
        }

        /* Table Styles */
        .custom-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        .custom-table th {
            background: #f8f9fa;
            padding: 1.2rem;
            text-align: left;
            font-weight: 600;
            color: #555;
            border-bottom: 2px solid #eee;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
        }

        .custom-table td {
            padding: 1.2rem;
            border-bottom: 1px solid #f1f1f1;
            color: #333;
            vertical-align: middle;
        }

        .custom-table tr:last-child td {
            border-bottom: none;
        }

        .custom-table tr:hover {
            background-color: #fafbff;
        }

        /* Badges */
        .status-badge {
            padding: 0.4rem 1rem;
            border-radius: 30px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: capitalize;
        }
        .status-success { background: #d1e7dd; color: #0f5132; }
        .status-pending { background: #fff3cd; color: #664d03; }
        .status-failed { background: #f8d7da; color: #842029; }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
        }
        .empty-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            color: #ddd;
        }
        .empty-text {
            color: #666;
            font-size: 1.1rem;
            margin-bottom: 1.5rem;
        }

        /* Buttons */
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 0.7rem 1.5rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: transform 0.2s;
            border: none;
            display: inline-block;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
            color: white;
        }

        .btn-outline {
            background: transparent;
            border: 2px solid #667eea;
            color: #667eea;
            padding: 0.6rem 1.5rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.2s;
        }
        .btn-outline:hover {
            background: #667eea;
            color: white;
        }

        @media (max-width: 768px) {
            .table-responsive {
                overflow-x: auto;
            }
            .page-header {
                padding: 1.5rem;
                flex-direction: column;
                text-align: center;
                gap: 1rem;
            }
            .action-bar {
                flex-direction: column;
                gap: 1rem;
            }
        }
    </style>
@endsection

@section('content')
<div class="container-fluid">

    <!-- Header Halaman (Gaya Baru) -->
    <div class="page-header">
        <div>
            <h1>💳 Riwayat Transaksi</h1>
            <p>Daftar semua pembelian paket data Anda</p>
        </div>
        <div>
            <div style="background: rgba(255,255,255,0.2); padding: 10px 20px; border-radius: 10px; backdrop-filter: blur(5px);">
                <small style="display:block; opacity: 0.8;">Total Pengeluaran</small>
                <!-- Hitung total pengeluaran user -->
                <strong style="font-size: 1.2rem;">Rp {{ number_format($transaksi->sum('harga'), 0, ',', '.') }}</strong>
            </div>
        </div>
    </div>

    <!-- Filter & Navigasi -->
    <div class="action-bar">
        <a href="{{ route('home') }}#paket-data" class="btn-primary">
            + Beli Paket Baru
        </a>
        <a href="{{ route('dashboard') }}" class="btn-outline">
            ← Kembali ke Dashboard
        </a>
    </div>

    <!-- Tabel Transaksi -->
    <div class="table-card">
        @if($transaksi->count() > 0)
            <div class="table-responsive">
                <table class="custom-table">
                    <thead>
                        <tr>
                            <th>Kode TRX</th>
                            <th>Paket Data</th>
                            <th>Harga</th>
                            <th>Status</th>
                            <th>Tanggal</th>
                            <th>Metode</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($transaksis as $transaksi)
                            <tr>
                                <td>
                                    <strong style="color: #667eea; font-family: monospace;">
                                        {{ $transaksi->kode_transaksi ?? '-' }}
                                    </strong>
                                </td>
                                <td>
                                    <div style="font-weight: 600;">
                                        @if($transaksi->paketData)
                                            {{ $transaksi->paketData->nama }}
                                        @elseif($transaksi->product)
                                            {{ $transaksi->product->product_name }}
                                        @else
                                            <span class="text-muted">Produk dihapus</span>
                                        @endif
                                    </div>
                                    <!-- Badge Operator Kecil (Opsional) -->
                                    @if(isset($transaksi->product->operator))
                                        <small style="background: #eee; padding: 2px 6px; border-radius: 4px; font-size: 0.7rem;">
                                            {{ $transaksi->product->operator }}
                                        </small>
                                    @endif
                                </td>
                                <td>
                                    <strong>Rp {{ number_format($transaksi->harga ?? 0, 0, ',', '.') }}</strong>
                                </td>
                                <td>
                                    @php
                                        $status = $transaksi->status ?? 'pending';
                                        $badgeClass = 'status-' . ($status == 'success' ? 'success' : ($status == 'pending' ? 'pending' : 'failed'));
                                    @endphp
                                    <span class="status-badge {{ $badgeClass }}">
                                        {{ ucfirst($status) }}
                                    </span>
                                </td>
                                <td style="color: #666; font-size: 0.9rem;">
                                    {{ $transaksi->created_at->format('d M Y, H:i') }}
                                </td>
                                <td>
                                    <span style="color: #888; font-size: 0.9rem;">
                                        {{ ucfirst($transaksi->metode_pembayaran ?? 'Pulsa') }}
                                    </span>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @else
            <!-- Tampilan Kosong (Empty State) -->
            <div class="empty-state">
                <div class="empty-icon">📭</div>
                <h3>Belum ada transaksi</h3>
                <p class="empty-text">Anda belum pernah melakukan pembelian paket data apapun.</p>
                <a href="{{ route('home') }}#paket-data" class="btn-primary">Mulai Belanja</a>
            </div>
        @endif
    </div>
</div>
@endsection
