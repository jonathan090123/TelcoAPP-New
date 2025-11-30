import joblib
import pandas as pd
import numpy as np
from flask import Flask, request, jsonify
import traceback

app = Flask(__name__)

# --- BAGIAN 1: KAMUS PRODUK (CATALOG) ---
# Ini adalah database sederhana di dalam kode kita.
# Kita memetakan "Output Model" -> "Produk Nyata per Operator"
PRODUCT_CATALOG = {
    "Telkomsel": {
        "Data Booster": "Paket Ekstra Kuota Harian",
        "General Offer": "Combo Sakti Unlimited",
        "Device Upgrade Offer": "Bundling iPhone 15 Pro (Tsel)",
        "Roaming Pass": "Paket Roaming Asia-Australia",
        "Streaming Partner Pack": "Kuota Nonton MAXstream",
        "Retention Offer": "Promo Spesial Loyalitas",
        "Top-up Promo": "Bonus Pulsa Harian",
        "Voice Bundle": "Paket Nelpon Sepuasnya",
        "Family Plan Offer": "Paket Halo Keluarga"
    },
    "Indosat": {
        "Data Booster": "Freedom Apps 5GB",
        "General Offer": "Freedom Internet 100GB",
        "Device Upgrade Offer": "Bundling Samsung S24 (IM3)",
        "Roaming Pass": "IM3 Travel Pass",
        "Streaming Partner Pack": "Freedom U (Youtube/Netflix)",
        "Retention Offer": "Diskon Tagihan Pascabayar",
        "Top-up Promo": "Cashback Isi Ulang",
        "Voice Bundle": "Obrolan Sepuasnya ke Sesama",
        "Family Plan Offer": "IM3 Prime Family"
    },
    "XL": {
        "Data Booster": "Kuota Ketengan Utama",
        "General Offer": "Xtra Combo Flex",
        "Device Upgrade Offer": "Bundling Smartphone XL",
        "Roaming Pass": "XL Pass International",
        "Streaming Partner Pack": "Xtra Kuota Youtube",
        "Retention Offer": "Prio Deal Eksklusif",
        "Top-up Promo": "Xtra Bonus Pulsa",
        "Voice Bundle": "Paket Nelpon Semua Operator",
        "Family Plan Offer": "XL Satu (Fiber + Mobile)"
    },
    "Tri": {
        "Data Booster": "Kuota Happy 5GB",
        "General Offer": "AlwaysOn Unlimited",
        "Device Upgrade Offer": "Bundling HP Gaming Tri",
        "Roaming Pass": "Tri Ibadah (Umroh/Haji)",
        "Streaming Partner Pack": "Kuota Nonton (Viu/KlikFilm)",
        "Retention Offer": "Promo Balik Lagi",
        "Top-up Promo": "Dobel Pulsa",
        "Voice Bundle": "Bebas Bicara",
        "Family Plan Offer": "Keluarga Hemat Tri"
    },
    "Smartfren": {
        "Data Booster": "Kuota Nonstop",
        "General Offer": "Smartfren Unlimited Harian",
        "Device Upgrade Offer": "Bundling Modem WiFi",
        "Roaming Pass": "Smartfren Passport",
        "Streaming Partner Pack": "Smartfren Video Data",
        "Retention Offer": "Bonus Kuota Setia",
        "Top-up Promo": "SmartPoin Bonus",
        "Voice Bundle": "Nelpon HD Voice",
        "Family Plan Offer": "Connex Family"
    }
}

# Muat model pipeline
try:
    model_pipeline = joblib.load('model_prediksi.pkl')
    print("Model berhasil dimuat.")
except Exception as e:
    print(f"Error memuat model: {e}")
    model_pipeline = None

# Mapping label numerik ke kategori ml_category
LABEL_TO_ML_CATEGORY = {
    0: "User Hemat",
    1: "User Video/Gamer",
    2: "User Sultan/Bisnis"
}

# --- BAGIAN 2: LOGIKA PREDIKSI & MAPPING ---
def proses_prediksi(data_input):
    # 1. Ambil Operator dari input (Default ke Telkomsel jika kosong)
    # .title() memastikan huruf kapital (telkomsel -> Telkomsel)
    operator_user = data_input.get('operator', 'Telkomsel').title()
    
    # Jika operator tidak ada di kamus kita, default ke Telkomsel
    if operator_user not in PRODUCT_CATALOG:
        operator_user = "Telkomsel"

    # 2. Feature Engineering (Sama seperti sebelumnya)
    try:
        pct_video_usage_float = float(data_input['pct_video_usage']) / 100.0
    except:
        pct_video_usage_float = 0.0

    spend_per_gb = float(data_input['monthly_spend']) / (float(data_input['avg_data_usage_gb']) + 1e-6)
    non_video_usage = float(data_input['avg_data_usage_gb']) * (1 - pct_video_usage_float)
    high_complaint = 1 if int(data_input['complaint_count']) > 0 else 0
    
    # 3. Buat DataFrame
    new_data = pd.DataFrame({
        'avg_data_usage_gb': [float(data_input['avg_data_usage_gb'])],
        'pct_video_usage': [pct_video_usage_float],
        'avg_call_duration': [float(data_input['avg_call_duration'])],
        'sms_freq': [int(data_input['sms_freq'])],
        'monthly_spend': [float(data_input['monthly_spend'])],
        'topup_freq': [int(data_input['topup_freq'])],
        'travel_score': [float(data_input['travel_score'])],
        'complaint_count': [int(data_input['complaint_count'])],
        'plan_type': [data_input['plan_type']],
        'device_brand': [data_input['device_brand']],
        'spend_per_gb': [spend_per_gb],
        'non_video_usage': [non_video_usage],
        'high_complaint': [high_complaint]
    })
    
    # 4. Prediksi Probabilitas
    probs = model_pipeline.predict_proba(new_data)[0]
    labels = model_pipeline.classes_
    
    # 5. Ambil teratas
    top3_idx = np.argsort(probs)[::-1][:5]
    
    rekomendasi = []
    for i in top3_idx:
        kategori_prediksi = labels[i] # Misal: "Data Booster"
        
        # --- LOGIKA MAPPING DI SINI ---
        # Kita cari nama asli produk berdasarkan Operator dan Kategori Prediksi
        nama_produk_asli = PRODUCT_CATALOG[operator_user].get(kategori_prediksi, kategori_prediksi)
        
        # Mapping kategori_prediksi ke ml_category 
        try:
            ml_category_label = int(kategori_prediksi) if kategori_prediksi.isdigit() else None
        except:
            ml_category_label = None

        ml_category_str = LABEL_TO_ML_CATEGORY.get(ml_category_label, "Kategori Tidak Diketahui")
        
        rekomendasi.append({
            "kategori_ai": kategori_prediksi,
            "ml_category": ml_category_str,
            "produk": nama_produk_asli,         
            "operator": operator_user,
            "keyakinan": f"{probs[i]*100:.2f}%" 
        })
        
    return rekomendasi

@app.route('/recommend', methods=['POST'])
def recommend():
    if model_pipeline is None:
        return jsonify({"error": "Model tidak dimuat"}), 500

    try:
        data = request.get_json()
        hasil_rekomendasi = proses_prediksi(data)
        return jsonify({"rekomendasi_teratas": hasil_rekomendasi})
        
    except Exception as e:
        return jsonify({"error": str(e), "trace": traceback.format_exc()}), 400

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)