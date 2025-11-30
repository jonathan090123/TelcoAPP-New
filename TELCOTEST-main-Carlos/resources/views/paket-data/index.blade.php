@extends('layouts.app')

@section('title', 'Paket Data')

@section('extra-styles')
    {{-- CSS Tambahan (Hanya CSS) --}}
    <style>
        .back-link-container {
            margin-top: 2rem;
            text-align: center;
            padding-bottom: 2rem;
        }
        .btn-back {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            font-size: 1rem;
        }
        .btn-back:hover {
            text-decoration: underline;
        }
    </style>
@endsection

@section('content')
    {{-- Panggil Konten Utama --}}
    <div class="container">
        
        {{-- Memanggil file view dari frontend --}}
        @include('customer.paket-data.index')
        
        {{-- Tombol Kembali --}}
        <div class="back-link-container">
            <a href="{{ route('home') }}" class="btn-back">
                ← Kembali ke Beranda
            </a>
        </div>
        
    </div>
@endsection