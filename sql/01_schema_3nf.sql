-- Skema Operasional PostgreSQL 3NF - Marketplace Multi-Gerai (Kelompok 6)
-- Catatan: Seluruh data yang dimuat adalah DATA SINTETIS (bukan data transaksi aktual).

CREATE TABLE IF NOT EXISTS pelanggan (
    pelanggan_id VARCHAR(20) PRIMARY KEY,
    nama         VARCHAR(120) NOT NULL,
    email        VARCHAR(160) NOT NULL UNIQUE,
    kota         VARCHAR(80)  NOT NULL,
    updated_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS gerai (
    gerai_id     VARCHAR(20) PRIMARY KEY,
    nama_gerai   VARCHAR(120) NOT NULL,
    kota         VARCHAR(80)  NOT NULL,
    updated_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS kategori (
    kategori_id   VARCHAR(20) PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL UNIQUE,
    updated_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS produk (
    produk_id    VARCHAR(20)    PRIMARY KEY,
    kategori_id  VARCHAR(20)    NOT NULL REFERENCES kategori(kategori_id),
    nama_produk  VARCHAR(150)   NOT NULL,
    harga        NUMERIC(14, 2) NOT NULL CHECK (harga >= 0),
    updated_at   TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS pesanan (
    pesanan_id   VARCHAR(20) PRIMARY KEY,
    pelanggan_id VARCHAR(20) NOT NULL REFERENCES pelanggan(pelanggan_id),
    gerai_id     VARCHAR(20) NOT NULL REFERENCES gerai(gerai_id),
    tanggal      DATE        NOT NULL,
    status       VARCHAR(20) NOT NULL CHECK (status IN ('diproses', 'dikirim', 'selesai')),
    updated_at   TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS detail_pesanan (
    pesanan_id   VARCHAR(20)    NOT NULL REFERENCES pesanan(pesanan_id),
    produk_id    VARCHAR(20)    NOT NULL REFERENCES produk(produk_id),
    kuantitas    INTEGER        NOT NULL CHECK (kuantitas > 0),
    harga_satuan NUMERIC(14, 2) NOT NULL CHECK (harga_satuan >= 0),
    updated_at   TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (pesanan_id, produk_id)
);
