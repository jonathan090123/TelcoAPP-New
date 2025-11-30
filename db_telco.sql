-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 21, 2025 at 08:21 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_telco`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer_behaviors`
--

CREATE TABLE `customer_behaviors` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `plan_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_brand` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avg_data_usage_gb` double NOT NULL,
  `pct_video_usage` double NOT NULL,
  `avg_call_duration` double NOT NULL,
  `sms_freq` int NOT NULL,
  `monthly_spend` double NOT NULL,
  `topup_freq` int NOT NULL,
  `travel_score` double NOT NULL,
  `complaint_count` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer_behaviors`
--

INSERT INTO `customer_behaviors` (`id`, `user_id`, `plan_type`, `device_brand`, `avg_data_usage_gb`, `pct_video_usage`, `avg_call_duration`, `sms_freq`, `monthly_spend`, `topup_freq`, `travel_score`, `complaint_count`, `created_at`, `updated_at`) VALUES
(1, 1, 'Prepaid', 'Realme', 16.5, 80.414602634505, 7.98, 13, 20185000, 7, 0.2844189968419545, 0, '2025-11-20 09:30:55', '2025-11-21 00:09:41'),
(2, 2, 'Postpaid', 'Vivo', 1.09, 10.768637529365, 9.56, 9, 63000, 3, 0.11508628205361705, 0, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(3, 3, 'Postpaid', 'Xiaomi', 3.24, 31.389398380624, 4.61, 13, 89000, 7, 0.40299759641160643, 0, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(4, 4, 'Prepaid', 'Apple', 5.32, 42.015759810356, 6.96, 8, 67000, 4, 0.3021685393268597, 0, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(5, 5, 'Prepaid', 'Huawei', 1.91, 25.163790064841, 11.01, 21, 72000, 5, 0.4879106397322117, 0, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(6, 6, 'Prepaid', 'Oppo', 3.3, 47.887274602075, 6.53, 17, 54000, 3, 0.37213455939361556, 0, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(7, 7, 'Prepaid', 'Oppo', 9.87, 37.588198938984, 11.17, 11, 140000, 5, 0.30822005818478887, 1, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(8, 8, 'Postpaid', 'Oppo', 13.91, 46.597736795018, 7.72, 14, 180000, 4, 0.28825699513470804, 2, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(9, 9, 'Postpaid', 'Realme', 1.25, 22.217832834033, 10.73, 20, 72000, 2, 0.27060115968284015, 0, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(10, 10, 'Postpaid', 'Huawei', 3.66, 19.67736601899, 13.36, 11, 83000, 1, 0.3427301707767397, 0, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(11, 11, 'Prepaid', 'Samsung', 13.69, 39.427909274491, 12.97, 16, 163000, 2, 0.2796367106251138, 0, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(12, 12, 'Postpaid', 'Huawei', 10.6, 54.58178895785, 12.09, 12, 185000, 4, 0.3615081826815109, 0, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(13, 13, 'Postpaid', 'Samsung', 9.87, 76.868909214585, 16.63, 11, 125000, 4, 0.41511032565703593, 0, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(14, 14, 'Prepaid', 'Oppo', 4.56, 3.4544542450594, 0.72, 19, 106000, 7, 0.33717389029509226, 0, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(15, 15, 'Prepaid', 'Vivo', 6.41, 36.059053042633, 9.85, 17, 127000, 3, 0.34585634096971357, 0, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(16, 16, 'Prepaid', 'Vivo', 8.63, 48.857396415805, 13.89, 11, 141000, 5, 0.42908338447781946, 0, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(17, 17, 'Prepaid', 'Samsung', 17.43, 47.305158505095, -0.26, 15, 227000, 3, 0.29104805643489234, 0, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(18, 18, 'Prepaid', 'Oppo', 2.86, 15.582389365825, 18.64, 14, 92000, 3, 0.1477056495244556, 1, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(19, 19, 'Prepaid', 'Huawei', 5.32, 25.46241053197, 8.5, 18, 98000, 3, 0.31795614929418414, 0, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(20, 20, 'Prepaid', 'Vivo', 4.53, 39.723698688533, 6.62, 15, 114000, 1, 0.18521730722382462, 0, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(21, 21, 'Postpaid', 'Samsung', 4.08, 93.668011310005, 13.84, 13, 84000, 3, 0.634599880745164, 0, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(22, 22, 'Prepaid', 'Huawei', 8.12, 58.86210603569, 6.13, 17, 147000, 2, 0.22411339290879412, 0, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(23, 23, 'Prepaid', 'Oppo', 8.03, 47.008585581581, 16.75, 7, 140000, 2, 0.4900659430432523, 0, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(24, 24, 'Prepaid', 'Xiaomi', 5.37, 0, 10.1, 14, 108000, 3, 0.10891396281085508, 1, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(25, 25, 'Prepaid', 'Oppo', 12.58, 13.651211823701, 17.09, 11, 142000, 3, 0.19400030516072012, 2, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(26, 26, 'Postpaid', 'Realme', 8.59, 15.422404531903, 16.16, 14, 146000, 5, 0.2829539589783602, 0, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(27, 27, 'Prepaid', 'Oppo', 10.4, 47.160284725566, 10.61, 14, 141000, 1, 0.3138297371902162, 0, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(28, 28, 'Prepaid', 'Huawei', 2.89, 37.275833872786, 6.6, 17, 86000, 3, 0.051453828758135096, 0, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(29, 29, 'Prepaid', 'Huawei', 5.53, 27.296056083146, 18.69, 13, 120000, 4, 0.4831550663193269, 0, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(30, 30, 'Prepaid', 'Apple', 10.13, 46.688929293236, 2.42, 14, 145000, 2, 0.1756723611203664, 0, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(31, 31, 'Postpaid', 'Apple', 1.97, 9.7857497817467, 8.3, 16, 39000, 2, 0.4430089364763723, 1, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(32, 32, 'Prepaid', 'Huawei', 8.26, 23.703700725345, 14.34, 14, 142000, 5, 0.1740006681790753, 0, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(33, 33, 'Prepaid', 'Huawei', 1.93, 38.682241065875, 2.67, 10, 59000, 4, 0.36392832858134744, 0, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(34, 34, 'Postpaid', 'Xiaomi', 8.83, 77.384335220014, 3.89, 21, 166000, 1, 0.19324117207567326, 1, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(35, 35, 'Postpaid', 'Xiaomi', 3.49, 57.912896112902, 9.09, 11, 56000, 2, 0.2526061611682914, 0, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(36, 36, 'Postpaid', 'Oppo', 6.89, 48.620755179624, 11.39, 21, 127000, 4, 0.14670826914345386, 0, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(37, 37, 'Prepaid', 'Realme', 3.2, 31.98534568351, 0.56, 12, 79000, 1, 0.018937184708430543, 1, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(38, 38, 'Prepaid', 'Vivo', 2.21, 39.636684969818, 15.66, 16, 70000, 2, 0.23125814336795084, 0, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(39, 39, 'Postpaid', 'Realme', 11.86, 64.321405745245, 9.24, 17, 187000, 1, 0.09491368633362283, 0, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(40, 40, 'Prepaid', 'Xiaomi', 1.6, 76.514850398132, 13.54, 16, 71000, 2, 0.15054988733657143, 1, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(41, 41, 'Prepaid', 'Oppo', 2.42, 35.200799922662, 6.27, 22, 75000, 2, 0.31777784849288293, 0, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(42, 42, 'Prepaid', 'Realme', 13.26, 49.012234844829, 8.08, 26, 175000, 4, 0.2478463975043198, 0, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(43, 43, 'Prepaid', 'Samsung', 3.16, 58.281980583932, 11.51, 14, 82000, 1, 0.04229674459770167, 0, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(44, 44, 'Postpaid', 'Apple', 1.65, 48.175928969245, 10.79, 10, 31000, 3, 0.4350792356380389, 2, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(45, 45, 'Prepaid', 'Realme', 5.98, 13.812648326415, 13.37, 21, 104000, 2, 0.31315688461204916, 1, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(46, 46, 'Postpaid', 'Vivo', 4, 25.100424487121, 13.62, 17, 80000, 2, 0.39317810470143755, 0, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(47, 47, 'Prepaid', 'Oppo', 2.79, 54.812635763846, 4.21, 16, 78000, 5, 0.15473335353616136, 0, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(48, 48, 'Prepaid', 'Realme', 7.5, 28.730234152479, 10.95, 19, 126000, 2, 0.5285109092462607, 0, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(49, 49, 'Prepaid', 'Huawei', 0.95, 75.872030945292, 9.17, 19, 58000, 3, 0.2715938589756983, 0, '2025-11-20 09:31:05', '2025-11-20 09:31:05'),
(50, 50, 'Prepaid', 'Samsung', 4.95, 33.848061617874, 11.98, 16, 104000, 2, 0.46670665238342973, 0, '2025-11-20 09:31:05', '2025-11-20 09:31:05'),
(51, 51, 'Prepaid', 'Unknown', 35, 50, 5, 2, 280000, 6, 1, 0, '2025-11-20 09:33:52', '2025-11-20 09:34:41'),
(52, 52, 'Prepaid', 'Unknown', 25, 50, 5, 2, 415000, 4, 1, 0, '2025-11-21 00:11:52', '2025-11-21 00:13:26');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_01_16_000001_create_paket_data_table', 1),
(5, '2025_11_20_111402_create_customer_behaviors_table', 1),
(6, '2025_11_20_112128_create_products_table', 1),
(7, '2025_12_30_000000_create_transaksi_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `paket_data`
--

CREATE TABLE `paket_data` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kuota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `masa_aktif` int NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ml_category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `operator` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_popular` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `ml_category`, `operator`, `price`, `description`, `is_popular`, `created_at`, `updated_at`) VALUES
(1, 'Paket Ekstra Kuota Harian', 'Data Booster', 'Telkomsel', 15000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(2, 'Combo Sakti Unlimited', 'General Offer', 'Telkomsel', 75000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(3, 'Bundling iPhone 15 Pro (Tsel)', 'Device Upgrade Offer', 'Telkomsel', 20000000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(4, 'Paket Roaming Asia-Australia', 'Roaming Pass', 'Telkomsel', 150000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(5, 'Kuota Nonton MAXstream', 'Streaming Partner Pack', 'Telkomsel', 25000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(6, 'Promo Spesial Loyalitas', 'Retention Offer', 'Telkomsel', 50000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(7, 'Bonus Pulsa Harian', 'Top-up Promo', 'Telkomsel', 5000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(8, 'Paket Nelpon Sepuasnya', 'Voice Bundle', 'Telkomsel', 40000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(9, 'Paket Halo Keluarga', 'Family Plan Offer', 'Telkomsel', 250000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(10, 'Freedom Apps 5GB', 'Data Booster', 'Indosat', 20000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(11, 'Freedom Internet 100GB', 'General Offer', 'Indosat', 120000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(12, 'Bundling Samsung S24 (IM3)', 'Device Upgrade Offer', 'Indosat', 18000000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(13, 'IM3 Travel Pass', 'Roaming Pass', 'Indosat', 100000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(14, 'Freedom U (Youtube/Netflix)', 'Streaming Partner Pack', 'Indosat', 35000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(15, 'Diskon Tagihan Pascabayar', 'Retention Offer', 'Indosat', 0.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(16, 'Cashback Isi Ulang', 'Top-up Promo', 'Indosat', 1000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(17, 'Obrolan Sepuasnya ke Sesama', 'Voice Bundle', 'Indosat', 15000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(18, 'IM3 Prime Family', 'Family Plan Offer', 'Indosat', 200000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(19, 'Kuota Ketengan Utama', 'Data Booster', 'XL', 10000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(20, 'Xtra Combo Flex', 'General Offer', 'XL', 60000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(21, 'Bundling Smartphone XL', 'Device Upgrade Offer', 'XL', 5000000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(22, 'XL Pass International', 'Roaming Pass', 'XL', 85000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(23, 'Xtra Kuota Youtube', 'Streaming Partner Pack', 'XL', 15000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(24, 'Prio Deal Eksklusif', 'Retention Offer', 'XL', 45000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(25, 'Xtra Bonus Pulsa', 'Top-up Promo', 'XL', 2000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(26, 'Paket Nelpon Semua Operator', 'Voice Bundle', 'XL', 30000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(27, 'XL Satu (Fiber + Mobile)', 'Family Plan Offer', 'XL', 350000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(28, 'Kuota Happy 5GB', 'Data Booster', 'Tri', 18000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(29, 'AlwaysOn Unlimited', 'General Offer', 'Tri', 55000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(30, 'Bundling HP Gaming Tri', 'Device Upgrade Offer', 'Tri', 8000000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(31, 'Tri Ibadah (Umroh/Haji)', 'Roaming Pass', 'Tri', 250000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(32, 'Kuota Nonton (Viu/KlikFilm)', 'Streaming Partner Pack', 'Tri', 20000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(33, 'Promo Balik Lagi', 'Retention Offer', 'Tri', 10000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(34, 'Dobel Pulsa', 'Top-up Promo', 'Tri', 5000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(35, 'Bebas Bicara', 'Voice Bundle', 'Tri', 10000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(36, 'Keluarga Hemat Tri', 'Family Plan Offer', 'Tri', 100000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(37, 'Kuota Nonstop', 'Data Booster', 'Smartfren', 30000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(38, 'Smartfren Unlimited Harian', 'General Offer', 'Smartfren', 80000.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(39, 'Bundling Modem WiFi', 'Device Upgrade Offer', 'Smartfren', 400000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(40, 'Smartfren Passport', 'Roaming Pass', 'Smartfren', 120000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(41, 'Smartfren Video Data', 'Streaming Partner Pack', 'Smartfren', 20000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(42, 'Bonus Kuota Setia', 'Retention Offer', 'Smartfren', 15000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(43, 'SmartPoin Bonus', 'Top-up Promo', 'Smartfren', 0.00, NULL, 1, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(44, 'Nelpon HD Voice', 'Voice Bundle', 'Smartfren', 10000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54'),
(45, 'Connex Family', 'Family Plan Offer', 'Smartfren', 150000.00, NULL, 0, '2025-11-20 09:30:54', '2025-11-20 09:30:54');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `paket_data_id` bigint UNSIGNED NOT NULL,
  `nomor_hp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `metode_pembayaran` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','success','failed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `kode_transaksi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `user_id`, `paket_data_id`, `nomor_hp`, `harga`, `metode_pembayaran`, `status`, `kode_transaksi`, `source`, `created_at`, `updated_at`) VALUES
(1, 51, 29, '08999956224', 55000.00, 'Pulsa', 'success', 'TRX-HWT4MWJ3YR', 'Web_Dashboard', '2025-11-20 09:33:52', '2025-11-20 09:33:52'),
(2, 51, 34, '08999956224', 5000.00, 'Pulsa', 'success', 'TRX-Y4P6LIGWBC', 'Web_Dashboard', '2025-11-20 09:34:24', '2025-11-20 09:34:24'),
(3, 51, 29, '08999956224', 55000.00, 'Pulsa', 'success', 'TRX-3VYBIWI523', 'Web_Dashboard', '2025-11-20 09:34:29', '2025-11-20 09:34:29'),
(4, 51, 29, '08999956224', 55000.00, 'Pulsa', 'success', 'TRX-66LVQKFF2E', 'Web_Dashboard', '2025-11-20 09:34:32', '2025-11-20 09:34:32'),
(5, 51, 29, '08999956224', 55000.00, 'Pulsa', 'success', 'TRX-BCGAZF8WIH', 'Web_Dashboard', '2025-11-20 09:34:38', '2025-11-20 09:34:38'),
(6, 51, 29, '08999956224', 55000.00, 'Pulsa', 'success', 'TRX-SOI174SIPK', 'Web_Dashboard', '2025-11-20 09:34:41', '2025-11-20 09:34:41'),
(7, 1, 2, '081200000000', 75000.00, 'Pulsa', 'success', 'TRX-PSMIXHARJX', 'Web_Dashboard', '2025-11-21 00:08:59', '2025-11-21 00:08:59'),
(8, 1, 3, '081200000000', 20000000.00, 'Pulsa', 'success', 'TRX-RMAJBIC9YG', 'Web_Dashboard', '2025-11-21 00:09:15', '2025-11-21 00:09:15'),
(9, 1, 8, '081200000000', 40000.00, 'Pulsa', 'success', 'TRX-DWN1VWQZTT', 'Web_Dashboard', '2025-11-21 00:09:41', '2025-11-21 00:09:41'),
(10, 52, 2, '081388077798', 75000.00, 'Pulsa', 'success', 'TRX-PCQSIURTOA', 'Web_Dashboard', '2025-11-21 00:11:52', '2025-11-21 00:11:52'),
(11, 52, 4, '081388077798', 150000.00, 'Pulsa', 'success', 'TRX-DUNPBH5VAN', 'Web_Dashboard', '2025-11-21 00:12:29', '2025-11-21 00:12:29'),
(12, 52, 8, '081388077798', 40000.00, 'Pulsa', 'success', 'TRX-PZSGLFQP55', 'Web_Dashboard', '2025-11-21 00:13:14', '2025-11-21 00:13:14'),
(13, 52, 4, '081388077798', 150000.00, 'Pulsa', 'success', 'TRX-P9LENM15QX', 'Web_Dashboard', '2025-11-21 00:13:26', '2025-11-21 00:13:26');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `phone_number`, `role`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'User Test 0', '081200000000', 'customer', '$2y$12$brm79WmfuI4y4fm6o5l3R.7YR/8smdHZnJCZXgOSo1ktff7KseqCS', NULL, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(2, 'User Test 1', '081200000001', 'customer', '$2y$12$V/Wo9Po7A4CAZB3Q0Uh4Le5NM4tdf3R/1hKomd/maBvATWoOLuPsW', NULL, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(3, 'User Test 2', '081200000002', 'customer', '$2y$12$hWBRjwKY1pcAM/XiYAiWp.HGpB2z8GEFAJ8qIwzfcv/xJ.8izYacW', NULL, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(4, 'User Test 3', '081200000003', 'customer', '$2y$12$zcz3K.z8zb3r0XxbDic4r.Fnm.lkWeb7ctuyefpNzmispeySYf3ea', NULL, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(5, 'User Test 4', '081200000004', 'customer', '$2y$12$C2YyPplYyy6fvvc/5gTeHeU.Kx3RvDKCcc8UmKBbEhW39i1cSkkO6', NULL, '2025-11-20 09:30:55', '2025-11-20 09:30:55'),
(6, 'User Test 5', '081200000005', 'customer', '$2y$12$F9tHSOSxWpn.ApF0xMTu/uW4XH855.1YuegMxmkaPCBIv9ecn5vRy', NULL, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(7, 'User Test 6', '081200000006', 'customer', '$2y$12$arNTuUAZYMTwyYyBWEm53.OtKCCFDaTM1f3.zF9c8d8TefvVnZSRa', NULL, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(8, 'User Test 7', '081200000007', 'customer', '$2y$12$nx6qLBHC5jOX6fW0azLBpObitcNreanEA3t9zKiPvsdwM8qWUgq1m', NULL, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(9, 'User Test 8', '081200000008', 'customer', '$2y$12$WRqS3l/yj9HQBjxZnmh7y.zSL9JGUsofN0a.MrCQ/lt5ow6YChM6u', NULL, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(10, 'User Test 9', '081200000009', 'customer', '$2y$12$YNs7fy.mE9GmD8DKbmxex.GUp6J6Y6iiCFYo3QVclqoc1buVvtkj2', NULL, '2025-11-20 09:30:56', '2025-11-20 09:30:56'),
(11, 'User Test 10', '081200000010', 'customer', '$2y$12$EJtkKbuWMT4njvzboJxCpOU2QTbWtaOPN1m0z0ozpTZEIlnyruYwG', NULL, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(12, 'User Test 11', '081200000011', 'customer', '$2y$12$6Jy/h1AmuWv52l11mj1CheM1QGk4.Wt/6B27id094QjHLWmZ6phNe', NULL, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(13, 'User Test 12', '081200000012', 'customer', '$2y$12$2rY.9joFk9t7LomFADWxIeS3ZCBe9isky.BtFNYzzBJ45uCMuUBVi', NULL, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(14, 'User Test 13', '081200000013', 'customer', '$2y$12$mn/TPkh61ejEpzY5KHsmButVX4RassoJYk.y/diVOH2d2ISQPJR6a', NULL, '2025-11-20 09:30:57', '2025-11-20 09:30:57'),
(15, 'User Test 14', '081200000014', 'customer', '$2y$12$cdfjat2RrnQoyK1kv5MVY.nLznvrVZL3/M.jOXMaHD.4uDN2GY8p6', NULL, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(16, 'User Test 15', '081200000015', 'customer', '$2y$12$PeVjnOvQNJBmjVC3hllr2OE7xx9kvESW8jYvyL16TaDU3aEFMBMP6', NULL, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(17, 'User Test 16', '081200000016', 'customer', '$2y$12$dhLflJNlxnYhhwdKeRqiPuHdubfSqOArWMC6QN4R2/.BrAcAVHA0i', NULL, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(18, 'User Test 17', '081200000017', 'customer', '$2y$12$BU7vJ7xUWBNJgyI/T9aGrOfGp0ozcs4FOtL83EbDvGiNUxoEM7Tkm', NULL, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(19, 'User Test 18', '081200000018', 'customer', '$2y$12$LGn3WYKHSrSNzdBbAfSWH.Dcq23sgvqMfkFOGRed5XTm7xEUbIiK6', NULL, '2025-11-20 09:30:58', '2025-11-20 09:30:58'),
(20, 'User Test 19', '081200000019', 'customer', '$2y$12$MY87YJxuWbwJc/3bQW/tXu0mYgyQTSgmyrOsFDRSUp4hgZbE8SDWi', NULL, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(21, 'User Test 20', '081200000020', 'customer', '$2y$12$jd.NRgIl/EXUhdCAnXf8Ae.OwWXC9OCOG.uKDIT0F2c/k.8OC6QBm', NULL, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(22, 'User Test 21', '081200000021', 'customer', '$2y$12$XJnLVLZz1e8IZMwd029LLOzNA.thsggnJPmr6ZUWZ7pnbnSCF7bVO', NULL, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(23, 'User Test 22', '081200000022', 'customer', '$2y$12$e44CVfWUA3GHCt.lePxNFuwZjO/0cz0QZK16rberdidVzu2OQvr22', NULL, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(24, 'User Test 23', '081200000023', 'customer', '$2y$12$H2Eog3WNRyBba5DQ5.ER7es3oiTg.nDCLBJYucjyPXR/9zEjkpO.S', NULL, '2025-11-20 09:30:59', '2025-11-20 09:30:59'),
(25, 'User Test 24', '081200000024', 'customer', '$2y$12$yr5Q5T4gquF23NaSIKFu/.H/p2lUWeVNeGvAe05crOG0JBVK.SgYC', NULL, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(26, 'User Test 25', '081200000025', 'customer', '$2y$12$pjkk2n.Zqb11MeMs6rL/OeRaXulSeQ7droB0pJ6cbKf9ZfDfFVGoq', NULL, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(27, 'User Test 26', '081200000026', 'customer', '$2y$12$LloYvnCkNduqMdjLjjy8kupV4RavrNdfBD5pJyREwxaXozYlAHZ7G', NULL, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(28, 'User Test 27', '081200000027', 'customer', '$2y$12$34kIbQm2/r67BLKYEIUldeuMsGdzzt/yO.q.pJLruy2VntPHsSEWG', NULL, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(29, 'User Test 28', '081200000028', 'customer', '$2y$12$VxpMYdnWHy3.HKaGJ/LOReunXSAxHnObWnouOb.f.MMTuBMA.Z/QS', NULL, '2025-11-20 09:31:00', '2025-11-20 09:31:00'),
(30, 'User Test 29', '081200000029', 'customer', '$2y$12$d4sN/MKtemGv6BibWgJr2e.33ClSjnVIcMMyfFu9lxD7Ryib9o4kS', NULL, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(31, 'User Test 30', '081200000030', 'customer', '$2y$12$HqpbL1NzR0jm88ChOYFR7eeb3HHRXq0Kpm07gptLJZGcZPYE0ntCK', NULL, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(32, 'User Test 31', '081200000031', 'customer', '$2y$12$aRtZygWbYFaaU9wy.Ectz.0zGroCKZS423c/IiTIcuWxz4Yf50uVG', NULL, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(33, 'User Test 32', '081200000032', 'customer', '$2y$12$psVXGzKwROw.yYgahLhteueLHpaxtUd6g.BxZtwhGR5iy6evjdoTu', NULL, '2025-11-20 09:31:01', '2025-11-20 09:31:01'),
(34, 'User Test 33', '081200000033', 'customer', '$2y$12$fNdgZx9g/lnUmAP4eoRUrOJf.Mv/rAG0FcYB.EbnC8HEeD7yeW62K', NULL, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(35, 'User Test 34', '081200000034', 'customer', '$2y$12$xPjbCSey0yNVReYHi75vuuY4cCXNRsGXKtWz0JFBXqULzAhM8VXKK', NULL, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(36, 'User Test 35', '081200000035', 'customer', '$2y$12$CAb97q8oQRrFXHFruYeDX.1J3C/XhM9Fekcp6dDPeiRwPu6pQXA8W', NULL, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(37, 'User Test 36', '081200000036', 'customer', '$2y$12$Hj8BOT8Ea7UyRlwVFmI2TePEv3qUZdGdA1ApsHHjELEt1o3eibYPe', NULL, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(38, 'User Test 37', '081200000037', 'customer', '$2y$12$UKdgatvbfgQBFZfFcmS2ROENmP/TkjiyVHNmgMFXv3o7NIjFkK3bK', NULL, '2025-11-20 09:31:02', '2025-11-20 09:31:02'),
(39, 'User Test 38', '081200000038', 'customer', '$2y$12$TyIQ12ByycuanCRxCg45D.Xs0DDydtKzJUoJRkq7TbElK.feqzwVi', NULL, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(40, 'User Test 39', '081200000039', 'customer', '$2y$12$0R3fE8ZvSqd1ZpitMsS.nepqMmqj2PEt6UUQVXYsLGdCqA7GH0Htm', NULL, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(41, 'User Test 40', '081200000040', 'customer', '$2y$12$qjWHf7cHSHeyyM1zqh0Db.D0Sw1Ev7NFQyrFju.TrGRYaBVXSNCvO', NULL, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(42, 'User Test 41', '081200000041', 'customer', '$2y$12$4hn/bRbEoDCPLxzcuTQpP.l0mgYjbVHgJ2ClxZKT/Snd8fzd/J8je', NULL, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(43, 'User Test 42', '081200000042', 'customer', '$2y$12$vj5hHfv8tKCREEpgwzpBkuXiKXb7KQY19KH2ZgXOhDhmKGmS5YZLK', NULL, '2025-11-20 09:31:03', '2025-11-20 09:31:03'),
(44, 'User Test 43', '081200000043', 'customer', '$2y$12$734u2bP9.757rQUdCoMRb.xLu.LBSE55.bgcXDugcpUyMaYYuJGWu', NULL, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(45, 'User Test 44', '081200000044', 'customer', '$2y$12$MPmHIM9F.hv2ueGHm0Cble98NGJOi1hE4BTBHEYqCLE9pF1jKsUUW', NULL, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(46, 'User Test 45', '081200000045', 'customer', '$2y$12$bGJ2TiBcZ2g2WZgxgww5vOV4GPx704qwM1RNxLGTFasrLUP2babQm', NULL, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(47, 'User Test 46', '081200000046', 'customer', '$2y$12$xqVCIIN8euziXeba4JcyOe94hyD1XF9KN.7Agexm6CbX5J50Qi2i.', NULL, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(48, 'User Test 47', '081200000047', 'customer', '$2y$12$ujkXkbWFPDSiQ/jyWo3H8udsjSWXYTq0zF.vDLcVZJ3XN24ykZN1i', NULL, '2025-11-20 09:31:04', '2025-11-20 09:31:04'),
(49, 'User Test 48', '081200000048', 'customer', '$2y$12$Y.7qntYvkK43KFr6tGFSbucDgUwA.Pls0Uv23MnWJet9SoYuFuXS2', NULL, '2025-11-20 09:31:05', '2025-11-20 09:31:05'),
(50, 'User Test 49', '081200000049', 'customer', '$2y$12$wjebh5FxtCYaggK8Sy2pMeiIVYtqOLUrhGo6EYy8uGUJmx4sWitVu', NULL, '2025-11-20 09:31:05', '2025-11-20 09:31:05'),
(51, 'krisna', '08999956224', 'customer', '$2y$12$RjfgswANp.5KReJl55jl.eIqrUjJiDPunDJGIl9b9LWBz6Rm6s.0S', NULL, '2025-11-20 09:33:43', '2025-11-20 09:33:43'),
(52, 'naufal', '081388077798', 'customer', '$2y$12$PA554d1ypA2Nni4q4iETyemCEfmEaMz1jA9E5s0eMRF9LgxjinJHm', NULL, '2025-11-21 00:11:09', '2025-11-21 00:11:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `customer_behaviors`
--
ALTER TABLE `customer_behaviors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_behaviors_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `paket_data`
--
ALTER TABLE `paket_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaksi_kode_transaksi_unique` (`kode_transaksi`),
  ADD KEY `transaksi_user_id_foreign` (`user_id`),
  ADD KEY `transaksi_paket_data_id_foreign` (`paket_data_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_phone_number_unique` (`phone_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer_behaviors`
--
ALTER TABLE `customer_behaviors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `paket_data`
--
ALTER TABLE `paket_data`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer_behaviors`
--
ALTER TABLE `customer_behaviors`
  ADD CONSTRAINT `customer_behaviors_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_paket_data_id_foreign` FOREIGN KEY (`paket_data_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaksi_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
