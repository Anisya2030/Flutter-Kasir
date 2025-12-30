# 📱 Kasir Kelontong - Aplikasi Kasir Toko Kelontong

Aplikasi kasir (Point of Sale) sederhana berbasis Flutter dengan backend Supabase. Dirancang khusus untuk toko kelontong, warung, dan usaha retail kecil menengah.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

---

## ✨ Fitur Utama

| Fitur | Deskripsi |
|-------|-----------|
| 🔐 **Autentikasi** | Registrasi & login dengan email/password |
| 📊 **Dashboard** | Statistik penjualan harian, total produk, total pendapatan |
| 📦 **Manajemen Produk** | CRUD produk dengan stok, kategori, barcode, dan gambar |
| 🛒 **Transaksi** | Sistem keranjang belanja dengan konfirmasi pembayaran |
| 📈 **Laporan** | Filter laporan (hari ini, minggu ini, bulan ini, custom) |
| 🏷️ **Stok & Barcode** | Tracking stok dan dukungan barcode produk |
| 🎨 **Tema Hijau** | UI modern dengan Material Design 3 |
| 🔔 **Toast Notifikasi** | Feedback untuk setiap aksi pengguna |

---

## 🎮 Demo Account

Gunakan akun demo berikut untuk mencoba aplikasi:

| Email | Password |
|-------|----------|
| `kasirria@gmail.com` | `password` |

> ⚠️ **Catatan**: Akun demo ini sudah memiliki data produk contoh untuk toko kelontong.

---

## 📦 Produk Demo

Aplikasi demo sudah dilengkapi dengan produk-produk kelontong:

| Kategori | Contoh Produk |
|----------|---------------|
| **Minuman** | Aqua 600ml, Teh Botol, Coca Cola, Kopi ABC |
| **Makanan** | Indomie Goreng, Mie Sedaap, Pop Mie |
| **Snack** | Chitato, Lays, Oreo, Tango Wafer |
| **Sembako** | Beras, Gula, Minyak Goreng, Tepung, Telur |
| **Susu** | Ultra Milk, Indomilk, Yakult |
| **Perlengkapan** | Sabun, Sampo, Pasta Gigi, Tissue |

---

## 🚀 Instalasi

### Prerequisites
- Flutter SDK 3.10.3 atau lebih baru
- Android Studio / VS Code
- Device Android atau Emulator

### Clone & Run

```bash
# Clone repository
git clone <repository-url>
cd kasir

# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

---

## ⚙️ Konfigurasi Supabase (Untuk Project Sendiri)

Jika ingin menggunakan Supabase project sendiri:

### 1. Buat Project
Buat project baru di [supabase.com](https://supabase.com)

### 2. Setup Database
Jalankan SQL berikut di SQL Editor:

```sql
-- Enable UUID
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Products table
CREATE TABLE products (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users NOT NULL,
  name TEXT NOT NULL,
  price NUMERIC(12,2) NOT NULL,
  image_url TEXT,
  category TEXT,
  stock INTEGER DEFAULT 0,
  barcode TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Transactions table
CREATE TABLE transactions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users NOT NULL,
  items JSONB NOT NULL,
  total_price NUMERIC(12,2) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Profiles table
CREATE TABLE profiles (
  id UUID REFERENCES auth.users PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Policies
CREATE POLICY "Own data only" ON products FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Own data only" ON transactions FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Own profile" ON profiles FOR ALL USING (auth.uid() = id);
```

### 3. Setup Storage
1. Buat bucket `product-images`
2. Set sebagai **Public bucket**

### 4. Insert Dummy Data
Jalankan `supabase/dummy_data.sql` setelah mendaftar akun.

### 5. Update Config
Edit `lib/config/supabase_config.dart`:
```dart
static const String supabaseUrl = 'YOUR_URL';
static const String supabaseAnonKey = 'YOUR_KEY';
```

---

## 📱 Flow Aplikasi

```
Login/Register
      ↓
  Dashboard
   ├── Kelola Produk (CRUD + Stok)
   ├── Buat Transaksi (Cart → Bayar)
   └── Lihat Laporan (Filter Tanggal)
```

---

## 📂 Struktur Project

```
lib/
├── config/
│   └── supabase_config.dart
├── models/
│   ├── user_model.dart
│   ├── product_model.dart
│   ├── transaction_model.dart
│   └── transaction_item_model.dart
├── services/
│   ├── auth_service.dart
│   ├── product_service.dart
│   └── transaction_service.dart
├── screens/
│   ├── register_screen.dart
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── product_screen.dart
│   ├── product_form_screen.dart
│   ├── transaction_screen.dart
│   └── report_screen.dart
├── widgets/
│   ├── toast_helper.dart
│   ├── loading_overlay.dart
│   └── product_card.dart
└── main.dart
```

---

## 🛠️ Tech Stack

- **Frontend**: Flutter 3.x + Dart
- **Backend**: Supabase
  - Authentication (Email/Password)
  - PostgreSQL Database
  - Storage (Gambar Produk)
- **Dependencies**:
  - `supabase_flutter` - Supabase SDK
  - `image_picker` - Upload gambar
  - `fluttertoast` - Notifikasi toast
  - `intl` - Format mata uang & tanggal
  - `cached_network_image` - Cache gambar
  - `uuid` - Generate unique ID

---

## 📄 Lisensi

Distributed under the MIT License.

---

## 👨‍💻 Author

Dibuat dengan ❤️ untuk toko kelontong Indonesia
