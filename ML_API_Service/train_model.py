import pandas as pd
import joblib
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler, OneHotEncoder
from sklearn.compose import ColumnTransformer
from imblearn.over_sampling import SMOTE
from imblearn.pipeline import Pipeline as ImbPipeline
from sklearn.ensemble import RandomForestClassifier

# 1. Load Data
print("Memuat data...")
try:
    df = pd.read_csv("ac-01_telco.csv")
except FileNotFoundError:
    print("ERROR: File 'ac-01_telco.csv' tidak ditemukan! Pastikan ada di folder ini.")
    exit()

# 2. Feature Engineering
print("Melakukan Feature Engineering...")
df['spend_per_gb'] = df['monthly_spend'] / (df['avg_data_usage_gb'] + 1e-6)
df['non_video_usage'] = df['avg_data_usage_gb'] * (1 - df['pct_video_usage'])
df['high_complaint'] = (df['complaint_count'] > 0).astype(int)

# 3. Pisahkan Fitur
X = df.drop(['customer_id', 'target_offer'], axis=1)
y = df['target_offer']

# 4. Preprocessing
numeric_features = [
    'avg_data_usage_gb', 'pct_video_usage', 'avg_call_duration', 
    'sms_freq', 'monthly_spend', 'topup_freq', 'travel_score', 'complaint_count',
    'spend_per_gb', 'non_video_usage', 'high_complaint'
]
categorical_features = ['plan_type', 'device_brand']

preprocessor = ColumnTransformer(
    transformers=[
        ('num', StandardScaler(), numeric_features),
        ('cat', OneHotEncoder(handle_unknown='ignore'), categorical_features)
    ],
    remainder='passthrough'
)

# 5. Pipeline
model_pipeline = ImbPipeline(steps=[
    ('preprocessor', preprocessor),
    ('sampler', SMOTE(random_state=42)),
    ('classifier', RandomForestClassifier(random_state=42, n_jobs=-1))
])

# 6. Train & Save
print("Melatih model (tunggu sebentar)...")
model_pipeline.fit(X, y) # Latih dengan semua data agar maksimal
joblib.dump(model_pipeline, 'model_prediksi.pkl')
print("✅ SUKSES! 'model_prediksi.pkl' baru berhasil dibuat di laptop ini.")