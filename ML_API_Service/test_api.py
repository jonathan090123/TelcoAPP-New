import requests
import json

# Alamat API Lokal Anda
url = 'http://127.0.0.1:5000/recommend'

# Data Pelanggan Pura-pura (Simulasi User Telkomsel)
payload = {
    "operator": "Tri",  # <-- Coba ganti jadi "Indosat" atau "XL" nanti
    "plan_type": "Prepaid",
    "device_brand": "Samsung",
    "avg_data_usage_gb": 50.5,
    "pct_video_usage": 80,    # Suka nonton video
    "avg_call_duration": 15.0,
    "sms_freq": 5,
    "monthly_spend": 150000,  # Budget lumayan
    "topup_freq": 3,
    "travel_score": 2.0,
    "complaint_count": 0
}

# Kirim POST Request
try:
    print("Mengirim data ke API...")
    response = requests.post(url, json=payload)
    
    # Cek Hasil
    if response.status_code == 200:
        print("\nSUKSES! API Merespons:")
        print(json.dumps(response.json(), indent=2))
    else:
        print(f"\nGAGAL. Status Code: {response.status_code}")
        print("Pesan Error:", response.text)

except Exception as e:
    print(f"\nERROR KONEKSI: {e}")
    print("Pastikan 'python app.py' sedang berjalan di terminal lain!")