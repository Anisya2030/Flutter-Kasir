-- ================================================================
-- DUMMY DATA: Produk Toko Kelontong
-- ================================================================
-- Jalankan script ini SETELAH:
-- 1. Menjalankan supabase_setup.sql
-- 2. Mendaftarkan akun demo melalui aplikasi
-- 
-- PENTING: Ganti 'USER_ID_HERE' dengan UUID user Anda
-- Cara mendapatkan user_id:
-- SELECT id FROM auth.users WHERE email = 'kasirria@gmail.com';

-- ================================================================
-- INSERT PRODUK DUMMY
-- ================================================================

-- Ganti USER_ID_HERE dengan UUID yang valid
-- Contoh: 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'

INSERT INTO products (id, user_id, name, price, category, stock, barcode, created_at) VALUES
-- Kategori: Minuman
('11111111-1111-1111-1111-111111111101', 'USER_ID_HERE', 'Aqua 600ml', 4000, 'Minuman', 50, '8998989898101', NOW()),
('11111111-1111-1111-1111-111111111102', 'USER_ID_HERE', 'Teh Botol Sosro', 6000, 'Minuman', 48, '8998989898102', NOW()),
('11111111-1111-1111-1111-111111111103', 'USER_ID_HERE', 'Pocari Sweat 500ml', 9500, 'Minuman', 36, '8998989898103', NOW()),
('11111111-1111-1111-1111-111111111104', 'USER_ID_HERE', 'Coca Cola 390ml', 7500, 'Minuman', 24, '8998989898104', NOW()),
('11111111-1111-1111-1111-111111111105', 'USER_ID_HERE', 'Sprite 390ml', 7500, 'Minuman', 24, '8998989898105', NOW()),
('11111111-1111-1111-1111-111111111106', 'USER_ID_HERE', 'Kopi ABC Susu', 3000, 'Minuman', 100, '8998989898106', NOW()),

-- Kategori: Makanan Ringan
('11111111-1111-1111-1111-111111111201', 'USER_ID_HERE', 'Indomie Goreng', 3500, 'Makanan', 120, '8998989898201', NOW()),
('11111111-1111-1111-1111-111111111202', 'USER_ID_HERE', 'Mie Sedaap Goreng', 3500, 'Makanan', 80, '8998989898202', NOW()),
('11111111-1111-1111-1111-111111111203', 'USER_ID_HERE', 'Pop Mie Ayam', 5500, 'Makanan', 45, '8998989898203', NOW()),
('11111111-1111-1111-1111-111111111204', 'USER_ID_HERE', 'Chitato 68g', 12000, 'Snack', 30, '8998989898204', NOW()),
('11111111-1111-1111-1111-111111111205', 'USER_ID_HERE', 'Lays 68g', 12000, 'Snack', 25, '8998989898205', NOW()),
('11111111-1111-1111-1111-111111111206', 'USER_ID_HERE', 'Oreo 133g', 11500, 'Snack', 40, '8998989898206', NOW()),
('11111111-1111-1111-1111-111111111207', 'USER_ID_HERE', 'Tango Wafer', 3500, 'Snack', 60, '8998989898207', NOW()),

-- Kategori: Sembako
('11111111-1111-1111-1111-111111111301', 'USER_ID_HERE', 'Beras 5kg', 75000, 'Sembako', 20, '8998989898301', NOW()),
('11111111-1111-1111-1111-111111111302', 'USER_ID_HERE', 'Gula 1kg', 16000, 'Sembako', 30, '8998989898302', NOW()),
('11111111-1111-1111-1111-111111111303', 'USER_ID_HERE', 'Minyak Goreng 1L', 19000, 'Sembako', 25, '8998989898303', NOW()),
('11111111-1111-1111-1111-111111111304', 'USER_ID_HERE', 'Tepung Terigu 1kg', 13000, 'Sembako', 35, '8998989898304', NOW()),
('11111111-1111-1111-1111-111111111305', 'USER_ID_HERE', 'Telur 1kg', 28000, 'Sembako', 15, '8998989898305', NOW()),
('11111111-1111-1111-1111-111111111306', 'USER_ID_HERE', 'Kecap Manis ABC', 15000, 'Sembako', 40, '8998989898306', NOW()),

-- Kategori: Susu & Dairy
('11111111-1111-1111-1111-111111111401', 'USER_ID_HERE', 'Ultra Milk 250ml', 6500, 'Susu', 48, '8998989898401', NOW()),
('11111111-1111-1111-1111-111111111402', 'USER_ID_HERE', 'Indomilk 250ml', 6000, 'Susu', 48, '8998989898402', NOW()),
('11111111-1111-1111-1111-111111111403', 'USER_ID_HERE', 'Yakult', 10000, 'Susu', 24, '8998989898403', NOW()),

-- Kategori: Rokok
('11111111-1111-1111-1111-111111111501', 'USER_ID_HERE', 'Sampoerna Mild 16', 30000, 'Rokok', 50, '8998989898501', NOW()),
('11111111-1111-1111-1111-111111111502', 'USER_ID_HERE', 'Gudang Garam Filter', 24000, 'Rokok', 50, '8998989898502', NOW()),
('11111111-1111-1111-1111-111111111503', 'USER_ID_HERE', 'Djarum Super 12', 22000, 'Rokok', 40, '8998989898503', NOW()),

-- Kategori: Perlengkapan
('11111111-1111-1111-1111-111111111601', 'USER_ID_HERE', 'Sabun Lifebuoy', 4500, 'Perlengkapan', 30, '8998989898601', NOW()),
('11111111-1111-1111-1111-111111111602', 'USER_ID_HERE', 'Sampo Pantene 170ml', 28000, 'Perlengkapan', 20, '8998989898602', NOW()),
('11111111-1111-1111-1111-111111111603', 'USER_ID_HERE', 'Pasta Gigi Pepsodent', 10000, 'Perlengkapan', 35, '8998989898603', NOW()),
('11111111-1111-1111-1111-111111111604', 'USER_ID_HERE', 'Tissue Paseo 250', 20000, 'Perlengkapan', 25, '8998989898604', NOW()),
('11111111-1111-1111-1111-111111111605', 'USER_ID_HERE', 'Dettol Hand Sanitizer', 15000, 'Perlengkapan', 40, '8998989898605', NOW());

-- ================================================================
-- INSERT TRANSAKSI DUMMY
-- ================================================================

INSERT INTO transactions (id, user_id, items, total_price, created_at) VALUES
-- Transaksi 1 (hari ini)
('22222222-2222-2222-2222-222222222201', 'USER_ID_HERE', 
 '[{"menuId": "11111111-1111-1111-1111-111111111101", "menuName": "Aqua 600ml", "quantity": 2, "price": 4000}, 
   {"menuId": "11111111-1111-1111-1111-111111111201", "menuName": "Indomie Goreng", "quantity": 3, "price": 3500}]', 
 18500, NOW()),

-- Transaksi 2 (hari ini)
('22222222-2222-2222-2222-222222222202', 'USER_ID_HERE', 
 '[{"menuId": "11111111-1111-1111-1111-111111111302", "menuName": "Gula 1kg", "quantity": 1, "price": 16000}, 
   {"menuId": "11111111-1111-1111-1111-111111111303", "menuName": "Minyak Goreng 1L", "quantity": 2, "price": 19000}]', 
 54000, NOW()),

-- Transaksi 3 (kemarin)
('22222222-2222-2222-2222-222222222203', 'USER_ID_HERE', 
 '[{"menuId": "11111111-1111-1111-1111-111111111401", "menuName": "Ultra Milk 250ml", "quantity": 4, "price": 6500}, 
   {"menuId": "11111111-1111-1111-1111-111111111206", "menuName": "Oreo 133g", "quantity": 2, "price": 11500}]', 
 49000, NOW() - INTERVAL '1 day'),

-- Transaksi 4 (kemarin)
('22222222-2222-2222-2222-222222222204', 'USER_ID_HERE', 
 '[{"menuId": "11111111-1111-1111-1111-111111111501", "menuName": "Sampoerna Mild 16", "quantity": 2, "price": 30000}]', 
 60000, NOW() - INTERVAL '1 day'),

-- Transaksi 5 (3 hari lalu)
('22222222-2222-2222-2222-222222222205', 'USER_ID_HERE', 
 '[{"menuId": "11111111-1111-1111-1111-111111111301", "menuName": "Beras 5kg", "quantity": 1, "price": 75000}, 
   {"menuId": "11111111-1111-1111-1111-111111111305", "menuName": "Telur 1kg", "quantity": 2, "price": 28000}]', 
 131000, NOW() - INTERVAL '3 days'),

-- Transaksi 6 (minggu lalu)
('22222222-2222-2222-2222-222222222206', 'USER_ID_HERE', 
 '[{"menuId": "11111111-1111-1111-1111-111111111102", "menuName": "Teh Botol Sosro", "quantity": 6, "price": 6000}, 
   {"menuId": "11111111-1111-1111-1111-111111111204", "menuName": "Chitato 68g", "quantity": 3, "price": 12000}]', 
 72000, NOW() - INTERVAL '7 days');
