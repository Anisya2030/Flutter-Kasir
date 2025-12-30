# Storage Setup untuk Aplikasi Kasir

## Membuat Bucket untuk Product Images

1. Buka **Supabase Dashboard** > **Storage**
2. Klik **New bucket**
3. Isi detail:
   - **Name**: `product-images`
   - **Public bucket**: ✅ Aktifkan (agar gambar bisa diakses publik)
   - **Allowed MIME types**: `image/jpeg, image/png, image/webp` (opsional)
   - **File size limit**: `5MB` (opsional)
4. Klik **Create bucket**

## Catatan Penting

- Gambar akan disimpan dengan struktur folder: `{user_id}/{image_uuid}.jpg`
- Setiap user hanya bisa upload dan delete gambar di folder mereka sendiri
- Gambar bisa diakses publik melalui URL yang digenerate oleh Supabase

## Troubleshooting

### Error: "new row violates row-level security policy"
Pastikan storage policies sudah dibuat dengan menjalankan SQL di `supabase_setup.sql`.

### Error: "Bucket not found"
Pastikan bucket `product-images` sudah dibuat di Supabase Dashboard.

### Gambar tidak muncul
Cek apakah bucket sudah di-set sebagai public bucket.
