-- Uji CHECK kuantitas <= 0 (harus gagal)
INSERT INTO detail_pesanan (pesanan_id, produk_id, kuantitas, harga_satuan, updated_at)
VALUES ('PSN001', 'PRD01', 0, 12000000.00, NOW());

-- Uji CHECK harga_satuan negatif (harus gagal)
INSERT INTO detail_pesanan (pesanan_id, produk_id, kuantitas, harga_satuan, updated_at)
VALUES ('PSN001', 'PRD01', 1, -5000.00, NOW());

-- Uji FOREIGN KEY pelanggan fiktif (harus gagal)
INSERT INTO pesanan (pesanan_id, pelanggan_id, gerai_id, tanggal, status, updated_at)
VALUES ('PSN999', 'PLG999', 'GRI01', CURRENT_DATE, 'pending', NOW());

-- Uji UNIQUE / PRIMARY KEY duplikat (harus gagal)
INSERT INTO kategori (kategori_id, nama_kategori, updated_at)
VALUES ('KTG01', 'Duplikat Elektronik', NOW());
BEGIN;

UPDATE produk
SET harga = harga * 0.5,
    updated_at = NOW()
WHERE produk_id = 'PRD01';

-- Cek perubahan sementara di dalam transaksi
SELECT produk_id, nama_produk, harga FROM produk WHERE produk_id = 'PRD01';

ROLLBACK;

-- Verifikasi harga PRD01 kembali seperti semula
SELECT produk_id, nama_produk, harga FROM produk WHERE produk_id = 'PRD01';

BEGIN;

-- INSERT
INSERT INTO kategori (kategori_id, nama_kategori, updated_at)
VALUES ('KTG99', 'Kategori Uji', NOW());

-- UPDATE
UPDATE kategori
SET nama_kategori = 'Kategori Uji Revisi',
    updated_at = NOW()
WHERE kategori_id = 'KTG99';

-- DELETE
DELETE FROM kategori
WHERE kategori_id = 'KTG99';

COMMIT;

SELECT 'kategori' AS tabel, COUNT(*) AS total FROM kategori
UNION ALL SELECT 'gerai', COUNT(*) FROM gerai
UNION ALL SELECT 'pelanggan', COUNT(*) FROM pelanggan
UNION ALL SELECT 'produk', COUNT(*) FROM produk
UNION ALL SELECT 'pesanan', COUNT(*) FROM pesanan
UNION ALL SELECT 'detail_pesanan', COUNT(*) FROM detail_pesanan;
