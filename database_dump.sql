-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: tubespemweb_toko
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barang` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stok` int NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori_produk`
--

DROP TABLE IF EXISTS `kategori_produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategori_produk` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kategori_produk_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori_produk`
--

LOCK TABLES `kategori_produk` WRITE;
/*!40000 ALTER TABLE `kategori_produk` DISABLE KEYS */;
INSERT INTO `kategori_produk` VALUES (1,'Furniture','furniture','All types of furniture','2026-01-17 12:30:09','2026-01-17 12:30:09'),(2,'Living Room','living-room','Kenyamanan maksimal untuk ruang keluarga Anda','2026-01-17 13:00:28','2026-01-17 13:00:28'),(3,'Dining Room','dining-room','Set meja makan dan kursi elegan','2026-01-17 13:00:28','2026-01-17 13:00:28'),(4,'Bedroom','bedroom','Tempat tidur dan lemari pakaian modern','2026-01-17 13:00:28','2026-01-17 13:00:28'),(5,'Office','office','Meja dan kursi kerja ergonomis','2026-01-17 13:00:28','2026-01-17 13:00:28');
/*!40000 ALTER TABLE `kategori_produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_reset_tokens_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2019_12_14_000001_create_personal_access_tokens_table',1),(5,'2025_11_26_145337_create_posts_table',1),(6,'2025_12_03_202403_create_pegawai_table',1),(7,'2025_12_03_204930_create_barangs_table',1),(8,'2025_12_03_211708_add_image_deskripsi_to_barang_table',1),(9,'2025_12_20_000001_add_role_to_users_table',1),(10,'2025_12_20_000002_create_properties_table',1),(11,'2025_12_20_000003_create_orders_table',1),(12,'2026_01_14_000001_create_pesanan_table',1),(13,'2026_01_14_000003_create_kategori_produk_table',1),(14,'2026_01_14_000004_create_produk_table',1),(15,'2026_01_14_000005_create_produk_gambar_table',1),(16,'2026_01_14_000006_create_pengiriman_table',1),(17,'2026_01_14_000007_ensure_users_have_role',1),(18,'2026_01_14_000020_create_pesanan_item_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pegawai`
--

DROP TABLE IF EXISTS `pegawai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pegawai` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pegawai`
--

LOCK TABLES `pegawai` WRITE;
/*!40000 ALTER TABLE `pegawai` DISABLE KEYS */;
/*!40000 ALTER TABLE `pegawai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengiriman`
--

DROP TABLE IF EXISTS `pengiriman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengiriman` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengiriman`
--

LOCK TABLES `pengiriman` WRITE;
/*!40000 ALTER TABLE `pengiriman` DISABLE KEYS */;
/*!40000 ALTER TABLE `pengiriman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan`
--

DROP TABLE IF EXISTS `pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pesanan` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan`
--

LOCK TABLES `pesanan` WRITE;
/*!40000 ALTER TABLE `pesanan` DISABLE KEYS */;
/*!40000 ALTER TABLE `pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan_item`
--

DROP TABLE IF EXISTS `pesanan_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pesanan_item` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan_item`
--

LOCK TABLES `pesanan_item` WRITE;
/*!40000 ALTER TABLE `pesanan_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `pesanan_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produk` (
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
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk`
--

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES (1,2,1,'Valid Product','-','VALID-001',1000,10,0,'-','produk/9BG9Ts4pKu7p0u6fqpfFAPnAkF2B3Fjkni6uqnzK.jpg','aktif','2026-01-17 12:35:55','2026-01-17 12:56:25'),(2,2,2,'Sofa Chesterfield Klasik','Sofa kulit asli bergaya klasik dengan detail kancing dalam. Cocok untuk ruang tamu mewah.','SOFA-001',8500000,5,65000,'220x90x80 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(3,2,3,'Meja Makan Jati 6 Kursi','Set meja makan dari kayu jati solid, tahan lama dan anti rayap. Termasuk 6 kursi.','MEJA-002',4200000,3,85000,'180x100x75 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(4,2,4,'Tempat Tidur King Size Minimalis','Rangka tempat tidur modern dengan headboard empuk. Tidak termasuk kasur.','BED-003',3800000,8,55000,'200x180x100 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(5,2,5,'Kursi Kerja Ergonomis Mesh','Kursi kantor dengan sandaran jaring breathable dan lumbar support. Nyaman dipakai seharian.','OFFICE-004',1200000,20,12000,'60x60x110 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(6,2,4,'Lemari Pakaian 3 Pintu Cermin','Lemari pakaian luas dengan cermin full body di pintu tengah. Bahan MDF premium.','LEMARI-005',2500000,10,95000,'150x55x200 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(7,2,2,'Coffee Table Kaca Tempered','Meja tamu dengan kaca tempered tebal dan kaki besi gold. Tampilan modern dan mewah.','TABLE-006',950000,15,18000,'100x60x45 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(8,2,5,'Rak Buku Industrial 5 tingkat','Rak serbaguna dengan rangka besi hitam dan ambalan kayu rustic.','RAK-007',850000,12,22000,'80x35x180 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(9,2,2,'Lampu Lantai Standing Arc','Lampu hias berdiri dengan tiang melengkung. Memberikan nuansa hangat di sudut ruangan.','LAMP-008',650000,25,8000,'40x40x160 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(10,2,2,'Meja TV Minimalis Scandinavian','Meja TV pendek dengan kaki kayu solid khas skandinavian. Banyak ruang penyimpanan.','TV-009',1400000,6,30000,'140x40x50 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28'),(11,2,3,'Kursi Makan Eames Style (Set 4)','Set 4 kursi makan modern gaya Eames. Kaki kayu beech kokoh.','CHAIR-010',1100000,10,16000,'45x50x82 cm','products/default.jpg','aktif','2026-01-17 13:00:28','2026-01-17 13:00:28');
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produk_gambar`
--

DROP TABLE IF EXISTS `produk_gambar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produk_gambar` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk_gambar`
--

LOCK TABLES `produk_gambar` WRITE;
/*!40000 ALTER TABLE `produk_gambar` DISABLE KEYS */;
/*!40000 ALTER TABLE `produk_gambar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `properties`
--

DROP TABLE IF EXISTS `properties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `properties` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `properties`
--

LOCK TABLES `properties` WRITE;
/*!40000 ALTER TABLE `properties` DISABLE KEYS */;
/*!40000 ALTER TABLE `properties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Test Buyer','buyer@test.com','buyer',NULL,NULL,NULL,NULL,'2026-01-17 11:49:05','$2y$12$mQ8XLAVMlvZwhY5A11dRtObAQuw/SRUJ8df.x3E2j55Tbu4R2BpMK',NULL,'2026-01-17 11:49:05','2026-01-17 11:49:05'),(2,'Test Seller','seller@test.com','seller',NULL,NULL,NULL,NULL,'2026-01-17 11:49:05','$2y$12$qiHxpNyOmlLmNfilEnql5eFZLdYQdauKTiZBAHZlJcqiHHs/YfATW',NULL,'2026-01-17 11:49:05','2026-01-17 11:49:05'),(3,'Hasna Sudiati','betania.lestari@example.org','seller','0357 5778 3305','Ki. Orang No. 826, Jayapura 61599, Lampung','Dumai','Kalimantan Selatan','2026-01-17 11:49:07','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','yqs49CYbBq','2026-01-17 11:49:08','2026-01-17 11:49:08'),(4,'Warsa Sihotang','nasyidah.emil@example.com','seller','0857 393 661','Psr. Sentot Alibasa No. 940, Tebing Tinggi 94028, Sumsel','Subulussalam','Nusa Tenggara Timur','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','GjXuClboPp','2026-01-17 11:49:08','2026-01-17 11:49:08'),(5,'Hamima Hassanah','naradi.fujiati@example.org','seller','(+62) 529 7027 577','Gg. Rajawali Timur No. 460, Banjar 89722, Sumut','Kediri','Kalimantan Tengah','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','bynV2nzBTh','2026-01-17 11:49:08','2026-01-17 11:49:08'),(6,'Cahyanto Waluyo','anurdiyanti@example.org','seller','0921 5174 5506','Ds. Yos No. 644, Surakarta 15733, Malut','Pematangsiantar','Bengkulu','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','RNgdtpIhLD','2026-01-17 11:49:08','2026-01-17 11:49:08'),(7,'Alambana Vinsen Pratama','hutagalung.gandewa@example.net','buyer','0843 7972 4271','Ds. Sam Ratulangi No. 621, Pangkal Pinang 32784, Kaltim','Surabaya','Lampung','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','hRHXuCIJSF','2026-01-17 11:49:08','2026-01-17 11:49:08'),(8,'Teguh Megantara','najam.adriansyah@example.org','seller','(+62) 722 3183 1563','Ds. Lembong No. 98, Banjarmasin 56471, Sumut','Pasuruan','Maluku','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','JjB6WoJVIT','2026-01-17 11:49:08','2026-01-17 11:49:08'),(9,'Edi Narpati','atma.fujiati@example.net','buyer','0705 0572 313','Kpg. Imam No. 438, Solok 44363, Kaltara','Ambon','Maluku Utara','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','lSs9lk33AE','2026-01-17 11:49:08','2026-01-17 11:49:08'),(10,'Sidiq Yusuf Widodo M.Ak','cici.samosir@example.org','buyer','027 4706 403','Dk. Basoka Raya No. 642, Parepare 60416, DIY','Sukabumi','Sulawesi Utara','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','PqKQh9S2Oq','2026-01-17 11:49:08','2026-01-17 11:49:08'),(11,'Ilsa Lidya Farida S.E.','umar03@example.org','buyer','0521 8390 239','Gg. Dago No. 539, Bandung 67894, Jabar','Sibolga','Nusa Tenggara Barat','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','MEevpkvnEn','2026-01-17 11:49:08','2026-01-17 11:49:08'),(12,'Nabila Vicky Palastri','soleh.nainggolan@example.net','seller','0358 2385 5135','Gg. Adisumarmo No. 422, Tasikmalaya 60684, Aceh','Tanjungbalai','Sumatera Barat','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','MJ433OOXDu','2026-01-17 11:49:08','2026-01-17 11:49:08'),(13,'Pia Winarsih S.T.','almira30@example.net','buyer','(+62) 927 1589 6419','Jln. Bakhita No. 253, Administrasi Jakarta Timur 77648, Sulbar','Bengkulu','Sulawesi Tenggara','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','D4bUtLxs7i','2026-01-17 11:49:08','2026-01-17 11:49:08'),(14,'Opung Simanjuntak','virman87@example.net','seller','0486 7740 213','Ds. Sumpah Pemuda No. 287, Surabaya 15537, Kepri','Pekanbaru','Sumatera Utara','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','1gUbqGSLvK','2026-01-17 11:49:08','2026-01-17 11:49:08'),(15,'Sari Ayu Palastri','bala.purnawati@example.net','seller','0894 410 691','Ki. Cikutra Barat No. 4, Binjai 83276, Papua','Yogyakarta','Kalimantan Selatan','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','D5U5o3Yp3p','2026-01-17 11:49:08','2026-01-17 11:49:08'),(16,'Gawati Icha Farida S.Psi','ade24@example.org','buyer','023 4690 762','Jln. Krakatau No. 23, Malang 60388, Lampung','Banjarmasin','Jawa Tengah','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','k2EKOBgURN','2026-01-17 11:49:08','2026-01-17 11:49:08'),(17,'Ulya Fujiati','wlaksita@example.org','buyer','0318 1389 9280','Psr. Wahidin Sudirohusodo No. 911, Padangpanjang 32105, Sulteng','Surabaya','Nusa Tenggara Timur','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','QU4cT4gEUa','2026-01-17 11:49:08','2026-01-17 11:49:08'),(18,'Jane Mardhiyah','agnes77@example.org','buyer','(+62) 999 9098 8839','Kpg. Basudewo No. 254, Parepare 98801, Sulteng','Pasuruan','Sumatera Barat','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','hiKgVMHsgW','2026-01-17 11:49:08','2026-01-17 11:49:08'),(19,'Purwadi Maulana S.Farm','sarah.usada@example.net','buyer','(+62) 435 2648 700','Dk. Baja Raya No. 292, Palopo 72809, Sultra','Bontang','Kalimantan Tengah','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','GThU9VR8yG','2026-01-17 11:49:08','2026-01-17 11:49:08'),(20,'Ira Cornelia Sudiati','sirait.lantar@example.org','seller','0268 5233 147','Psr. Agus Salim No. 247, Sungai Penuh 84141, Kaltim','Tarakan','Nusa Tenggara Timur','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','8KrRMrEcP9','2026-01-17 11:49:08','2026-01-17 11:49:08'),(21,'Gilang Najmudin','hoktaviani@example.net','seller','(+62) 877 914 527','Ds. Bass No. 812, Bogor 68110, Kalsel','Administrasi Jakarta Selatan','Kalimantan Tengah','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','TzOoIESEzp','2026-01-17 11:49:08','2026-01-17 11:49:08'),(22,'Tasdik Megantara','lagustina@example.org','seller','0665 3069 870','Gg. Bawal No. 578, Bima 80341, DKI','Sabang','Jawa Barat','2026-01-17 11:49:08','$2y$12$PRJFE5P0zVbxLFRvLer2M./zVUA.hE4XRWeoTWbfEaRytHBOpaGGC','UsccwuFrbq','2026-01-17 11:49:08','2026-01-17 11:49:08');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-18  3:00:39
