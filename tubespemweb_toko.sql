-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.41 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for tubespemweb_toko
CREATE DATABASE IF NOT EXISTS `tubespemweb_toko` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `tubespemweb_toko`;

-- Dumping structure for table tubespemweb_toko.barang
CREATE TABLE IF NOT EXISTS `barang` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stok` int NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.barang: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.kategori_produk
CREATE TABLE IF NOT EXISTS `kategori_produk` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kategori_produk_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.kategori_produk: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.migrations: ~18 rows (approximately)
REPLACE INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2014_10_12_000000_create_users_table', 1),
	(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
	(3, '2019_08_19_000000_create_failed_jobs_table', 1),
	(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
	(5, '2025_11_26_145337_create_posts_table', 1),
	(6, '2025_12_03_202403_create_pegawai_table', 1),
	(7, '2025_12_03_204930_create_barangs_table', 1),
	(8, '2025_12_03_211708_add_image_deskripsi_to_barang_table', 1),
	(9, '2025_12_20_000001_add_role_to_users_table', 1),
	(10, '2025_12_20_000002_create_properties_table', 1),
	(11, '2025_12_20_000003_create_orders_table', 1),
	(12, '2026_01_14_000001_create_pesanan_table', 1),
	(13, '2026_01_14_000003_create_kategori_produk_table', 1),
	(14, '2026_01_14_000004_create_produk_table', 1),
	(15, '2026_01_14_000005_create_produk_gambar_table', 1),
	(16, '2026_01_14_000006_create_pengiriman_table', 1),
	(17, '2026_01_14_000007_ensure_users_have_role', 1),
	(18, '2026_01_14_000020_create_pesanan_item_table', 1);

-- Dumping structure for table tubespemweb_toko.orders
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyer_id` bigint unsigned NOT NULL,
  `seller_id` bigint unsigned NOT NULL,
  `property_id` bigint unsigned NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `price` decimal(15,2) NOT NULL,
  `total_price` decimal(15,2) NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `ordered_at` timestamp NULL DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_invoice_number_unique` (`invoice_number`),
  KEY `orders_buyer_id_foreign` (`buyer_id`),
  KEY `orders_seller_id_foreign` (`seller_id`),
  KEY `orders_property_id_foreign` (`property_id`),
  CONSTRAINT `orders_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_property_id_foreign` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.orders: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.pegawai
CREATE TABLE IF NOT EXISTS `pegawai` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.pegawai: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.pengiriman
CREATE TABLE IF NOT EXISTS `pengiriman` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pesanan_id` bigint unsigned NOT NULL,
  `ekspedisi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_resi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('menunggu','dalam_perjalanan','sampai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu',
  `ongkir` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengiriman_pesanan_id_foreign` (`pesanan_id`),
  CONSTRAINT `pengiriman_pesanan_id_foreign` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.pengiriman: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.personal_access_tokens: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.pesanan
CREATE TABLE IF NOT EXISTS `pesanan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nomor_invoice` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pembeli_id` bigint unsigned NOT NULL,
  `total` bigint NOT NULL,
  `status` enum('pending','dibayar','dikirim','selesai','dibatalkan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `catatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat_kirim` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ongkir` bigint NOT NULL DEFAULT '0',
  `metode_pembayaran` enum('Bayar Ditempat','Transfer') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pesanan_nomor_invoice_unique` (`nomor_invoice`),
  KEY `pesanan_pembeli_id_foreign` (`pembeli_id`),
  CONSTRAINT `pesanan_pembeli_id_foreign` FOREIGN KEY (`pembeli_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.pesanan: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.pesanan_item
CREATE TABLE IF NOT EXISTS `pesanan_item` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pesanan_id` bigint unsigned NOT NULL,
  `produk_id` bigint unsigned NOT NULL,
  `nama_produk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` int NOT NULL,
  `harga_unit` bigint NOT NULL,
  `subtotal` bigint NOT NULL,
  `metode` enum('Bayar Ditempat','Transfer') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','berhasil','gagal') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `bukti` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pesanan_item_pesanan_id_foreign` (`pesanan_id`),
  KEY `pesanan_item_produk_id_foreign` (`produk_id`),
  CONSTRAINT `pesanan_item_pesanan_id_foreign` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pesanan_item_produk_id_foreign` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.pesanan_item: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.posts
CREATE TABLE IF NOT EXISTS `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.posts: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.produk
CREATE TABLE IF NOT EXISTS `produk` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `penambah_id` bigint unsigned NOT NULL,
  `kategori_id` bigint unsigned NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` bigint NOT NULL,
  `stok` int NOT NULL,
  `berat_gram` int NOT NULL,
  `dimensi` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gambar_utama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('aktif','nonaktif','habis') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `produk_sku_unique` (`sku`),
  KEY `produk_kategori_id_foreign` (`kategori_id`),
  KEY `produk_penambah_id_foreign` (`penambah_id`),
  CONSTRAINT `produk_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori_produk` (`id`),
  CONSTRAINT `produk_penambah_id_foreign` FOREIGN KEY (`penambah_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.produk: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.produk_gambar
CREATE TABLE IF NOT EXISTS `produk_gambar` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `produk_id` bigint unsigned NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produk_gambar_produk_id_foreign` (`produk_id`),
  CONSTRAINT `produk_gambar_produk_id_foreign` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.produk_gambar: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.properties
CREATE TABLE IF NOT EXISTS `properties` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `seller_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `postal_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(15,2) NOT NULL,
  `stock` int NOT NULL DEFAULT '1',
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` decimal(8,2) NOT NULL,
  `bedrooms` int DEFAULT NULL,
  `bathrooms` int DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `properties_seller_id_foreign` (`seller_id`),
  CONSTRAINT `properties_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.properties: ~0 rows (approximately)

-- Dumping structure for table tubespemweb_toko.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'buyer',
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table tubespemweb_toko.users: ~22 rows (approximately)
REPLACE INTO `users` (`id`, `name`, `email`, `role`, `phone`, `address`, `city`, `province`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Test Buyer', 'buyer@test.com', 'buyer', NULL, NULL, NULL, NULL, '2026-01-17 11:49:05', '$2y$12$mQ8XLAVMlvZwhY5A11dRtObAQuw/SRUJ8df.x3E2j55Tbu4R2BpMK', NULL, '2026-01-17 11:49:05', '2026-01-17 11:49:05'),
	(2, 'Test Seller', 'seller@test.com', 'seller', NULL, NULL, NULL, NULL, '2026-01-17 11:49:05', '$2y$12$qiHxpNyOmlLmNfilEnql5eFZLdYQdauKTiZBAHZlJcqiHHs/YfATW', NULL, '2026-01-17 11:49:05', '2026-01-17 11:49:05'),
	(3, 'Hasna Sudiati', 'betania.lestari@example.org', 'seller', '0357 5778 3305', 'Ki. Orang No. 826, Jayapura 61599, Lampung', 'Dumai', 'Kalimantan Selatan', '2026-01-17 11:49:07', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'yqs49CYbBq', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(4, 'Warsa Sihotang', 'nasyidah.emil@example.com', 'seller', '0857 393 661', 'Psr. Sentot Alibasa No. 940, Tebing Tinggi 94028, Sumsel', 'Subulussalam', 'Nusa Tenggara Timur', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'GjXuClboPp', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(5, 'Hamima Hassanah', 'naradi.fujiati@example.org', 'seller', '(+62) 529 7027 577', 'Gg. Rajawali Timur No. 460, Banjar 89722, Sumut', 'Kediri', 'Kalimantan Tengah', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'bynV2nzBTh', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(6, 'Cahyanto Waluyo', 'anurdiyanti@example.org', 'seller', '0921 5174 5506', 'Ds. Yos No. 644, Surakarta 15733, Malut', 'Pematangsiantar', 'Bengkulu', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'RNgdtpIhLD', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(7, 'Alambana Vinsen Pratama', 'hutagalung.gandewa@example.net', 'buyer', '0843 7972 4271', 'Ds. Sam Ratulangi No. 621, Pangkal Pinang 32784, Kaltim', 'Surabaya', 'Lampung', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'hRHXuCIJSF', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(8, 'Teguh Megantara', 'najam.adriansyah@example.org', 'seller', '(+62) 722 3183 1563', 'Ds. Lembong No. 98, Banjarmasin 56471, Sumut', 'Pasuruan', 'Maluku', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'JjB6WoJVIT', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(9, 'Edi Narpati', 'atma.fujiati@example.net', 'buyer', '0705 0572 313', 'Kpg. Imam No. 438, Solok 44363, Kaltara', 'Ambon', 'Maluku Utara', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'lSs9lk33AE', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(10, 'Sidiq Yusuf Widodo M.Ak', 'cici.samosir@example.org', 'buyer', '027 4706 403', 'Dk. Basoka Raya No. 642, Parepare 60416, DIY', 'Sukabumi', 'Sulawesi Utara', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'PqKQh9S2Oq', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(11, 'Ilsa Lidya Farida S.E.', 'umar03@example.org', 'buyer', '0521 8390 239', 'Gg. Dago No. 539, Bandung 67894, Jabar', 'Sibolga', 'Nusa Tenggara Barat', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'MEevpkvnEn', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(12, 'Nabila Vicky Palastri', 'soleh.nainggolan@example.net', 'seller', '0358 2385 5135', 'Gg. Adisumarmo No. 422, Tasikmalaya 60684, Aceh', 'Tanjungbalai', 'Sumatera Barat', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'MJ433OOXDu', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(13, 'Pia Winarsih S.T.', 'almira30@example.net', 'buyer', '(+62) 927 1589 6419', 'Jln. Bakhita No. 253, Administrasi Jakarta Timur 77648, Sulbar', 'Bengkulu', 'Sulawesi Tenggara', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'D4bUtLxs7i', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(14, 'Opung Simanjuntak', 'virman87@example.net', 'seller', '0486 7740 213', 'Ds. Sumpah Pemuda No. 287, Surabaya 15537, Kepri', 'Pekanbaru', 'Sumatera Utara', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', '1gUbqGSLvK', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(15, 'Sari Ayu Palastri', 'bala.purnawati@example.net', 'seller', '0894 410 691', 'Ki. Cikutra Barat No. 4, Binjai 83276, Papua', 'Yogyakarta', 'Kalimantan Selatan', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'D5U5o3Yp3p', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(16, 'Gawati Icha Farida S.Psi', 'ade24@example.org', 'buyer', '023 4690 762', 'Jln. Krakatau No. 23, Malang 60388, Lampung', 'Banjarmasin', 'Jawa Tengah', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'k2EKOBgURN', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(17, 'Ulya Fujiati', 'wlaksita@example.org', 'buyer', '0318 1389 9280', 'Psr. Wahidin Sudirohusodo No. 911, Padangpanjang 32105, Sulteng', 'Surabaya', 'Nusa Tenggara Timur', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'QU4cT4gEUa', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(18, 'Jane Mardhiyah', 'agnes77@example.org', 'buyer', '(+62) 999 9098 8839', 'Kpg. Basudewo No. 254, Parepare 98801, Sulteng', 'Pasuruan', 'Sumatera Barat', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'hiKgVMHsgW', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(19, 'Purwadi Maulana S.Farm', 'sarah.usada@example.net', 'buyer', '(+62) 435 2648 700', 'Dk. Baja Raya No. 292, Palopo 72809, Sultra', 'Bontang', 'Kalimantan Tengah', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'GThU9VR8yG', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(20, 'Ira Cornelia Sudiati', 'sirait.lantar@example.org', 'seller', '0268 5233 147', 'Psr. Agus Salim No. 247, Sungai Penuh 84141, Kaltim', 'Tarakan', 'Nusa Tenggara Timur', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', '8KrRMrEcP9', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(21, 'Gilang Najmudin', 'hoktaviani@example.net', 'seller', '(+62) 877 914 527', 'Ds. Bass No. 812, Bogor 68110, Kalsel', 'Administrasi Jakarta Selatan', 'Kalimantan Tengah', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'TzOoIESEzp', '2026-01-17 11:49:08', '2026-01-17 11:49:08'),
	(22, 'Tasdik Megantara', 'lagustina@example.org', 'seller', '0665 3069 870', 'Gg. Bawal No. 578, Bima 80341, DKI', 'Sabang', 'Jawa Barat', '2026-01-17 11:49:08', '$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC', 'UsccwuFrbq', '2026-01-17 11:49:08', '2026-01-17 11:49:08');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
