-- Full database restore untuk aplikasi aw-laundry (Laravel)
-- Target: MySQL/MariaDB
-- Nama database: aw_laundry

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

START TRANSACTION;

CREATE DATABASE IF NOT EXISTS `aw_laundry`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `aw_laundry`;

-- ------------------------------------------------------------
-- Laravel default tables
-- ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sanctum
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Aplikasi tables
-- ------------------------------------------------------------

-- users (punya kolom role: owner/admin/kasir)
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('owner','admin','kasir') NOT NULL DEFAULT 'kasir',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pelanggans` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `no_hp` varchar(255) NOT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `hargas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `layanan` varchar(255) NOT NULL,
  `harga` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- transaksis (sesuai struktur yang dipakai project: estimasi_selesai + tanggal tahap)
CREATE TABLE IF NOT EXISTS `transaksis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pelanggan_id` bigint unsigned DEFAULT NULL,

  -- identitas transaksi
  `kode` varchar(255) NOT NULL,
  `nama_pelanggan` varchar(255) NOT NULL,
  `no_hp` varchar(255) NOT NULL,

  -- kebutuhan laundry
  `jenis_paket` varchar(255) DEFAULT NULL,
  `layanan` varchar(255) NOT NULL,
  `prioritas` varchar(255) DEFAULT NULL,

  -- perhitungan
  `berat` double NOT NULL,
  `harga` int NOT NULL,
  `total` int NOT NULL,
  `bayar` int DEFAULT NULL,
  `kembalian` int DEFAULT NULL,

  -- metode pembayaran
  `metode_pembayaran` varchar(20) NULL,


  -- proses
  `status` varchar(255) NOT NULL DEFAULT 'Proses',
  `estimasi_selesai` datetime DEFAULT NULL,
  `jumlah_plastik` int NOT NULL DEFAULT 0,

  -- tanggal tahap
  `tanggal_cuci_kering` timestamp NULL DEFAULT NULL,
  `tanggal_setrika` timestamp NULL DEFAULT NULL,
  `tanggal_packing` timestamp NULL DEFAULT NULL,

  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,

  PRIMARY KEY (`id`),
  KEY `transaksis_pelanggan_id_index` (`pelanggan_id`),
  KEY `transaksis_kode_index` (`kode`),
  CONSTRAINT `transaksis_pelanggan_id_foreign` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Seed data idempotent
-- ------------------------------------------------------------

-- Owner/admin user (password hash sesuai isi database_aw_laundry.sql yang ada)
INSERT INTO `users` (`id`,`name`,`email`,`password`,`role`,`created_at`,`updated_at`)
SELECT 1,'Owner','owner@awlaundry.com',
       '$2y$10$K1NQe5c7/6aBz1Aq9F8u9OGyq3sVY8pQf1rGdZxYtJqWmH0bC4e5K',
       'owner',NOW(),NOW()
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `email` = 'owner@awlaundry.com');

-- Harga
INSERT INTO `hargas` (`layanan`,`harga`,`created_at`,`updated_at`)
SELECT 'Cuci Kering',5000,NOW(),NOW()
WHERE NOT EXISTS (SELECT 1 FROM `hargas` WHERE `layanan`='Cuci Kering');

INSERT INTO `hargas` (`layanan`,`harga`,`created_at`,`updated_at`)
SELECT 'Cuci Setrika',8000,NOW(),NOW()
WHERE NOT EXISTS (SELECT 1 FROM `hargas` WHERE `layanan`='Cuci Setrika');

INSERT INTO `hargas` (`layanan`,`harga`,`created_at`,`updated_at`)
SELECT 'Setrika Saja',4000,NOW(),NOW()
WHERE NOT EXISTS (SELECT 1 FROM `hargas` WHERE `layanan`='Setrika Saja');

-- Pelanggan contoh
INSERT INTO `pelanggans` (`nama`,`no_hp`,`alamat`,`created_at`,`updated_at`)
SELECT 'Budi','081234567890','Jl. Contoh No.1',NOW(),NOW()
WHERE NOT EXISTS (SELECT 1 FROM `pelanggans` WHERE `no_hp`='081234567890');

COMMIT;

