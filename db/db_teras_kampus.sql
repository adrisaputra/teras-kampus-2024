-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versi server:                 8.0.30 - MySQL Community Server - GPL
-- OS Server:                    Win64
-- HeidiSQL Versi:               12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- membuang struktur untuk table db_teras_kampus.activity_log
CREATE TABLE IF NOT EXISTS `activity_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `log_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint unsigned DEFAULT NULL,
  `causer_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causer_id` bigint unsigned DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `batch_uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subject` (`subject_type`,`subject_id`),
  KEY `causer` (`causer_type`,`causer_id`),
  KEY `activity_log_log_name_index` (`log_name`),
  CONSTRAINT `activity_log_chk_1` CHECK (json_valid(`properties`))
) ENGINE=InnoDB AUTO_INCREMENT=228 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.activity_log: ~183 rows (lebih kurang)
INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_type`, `event`, `subject_id`, `causer_type`, `causer_id`, `properties`, `batch_uuid`, `created_at`, `updated_at`) VALUES
	(1, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 17:24:45', '2024-10-17 17:24:45'),
	(2, 'default', 'Edit Data Setting With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 17:46:19', '2024-10-17 17:46:19'),
	(3, 'default', 'Ubah Data Profil dengan ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 17:53:22', '2024-10-17 17:53:22'),
	(4, 'default', 'Ubah Data Profil dengan ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 17:55:05', '2024-10-17 17:55:05'),
	(5, 'default', 'Tambah Data User', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 18:01:09', '2024-10-17 18:01:09'),
	(6, 'default', 'Hapus Data User dengan ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 18:01:26', '2024-10-17 18:01:26'),
	(7, 'default', 'Create Data Slider', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 18:11:52', '2024-10-17 18:11:52'),
	(8, 'default', 'Edit Data Slider With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 18:13:37', '2024-10-17 18:13:37'),
	(9, 'default', 'Delete Data Slider With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 18:13:48', '2024-10-17 18:13:48'),
	(10, 'default', 'Create Data Slider', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 18:13:59', '2024-10-17 18:13:59'),
	(11, 'default', 'Create Data News', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-17 19:07:04', '2024-10-17 19:07:04'),
	(12, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 14:38:47', '2024-10-18 14:38:47'),
	(13, 'default', 'Ubah Data User dengan ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 14:39:08', '2024-10-18 14:39:08'),
	(14, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:32:37', '2024-10-18 15:32:37'),
	(15, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:40:30', '2024-10-18 15:40:30'),
	(16, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:41:16', '2024-10-18 15:41:16'),
	(17, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:42:33', '2024-10-18 15:42:33'),
	(18, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:42:58', '2024-10-18 15:42:58'),
	(19, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:43:58', '2024-10-18 15:43:58'),
	(20, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:45:32', '2024-10-18 15:45:32'),
	(21, 'default', 'Edit Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:46:07', '2024-10-18 15:46:07'),
	(22, 'default', 'Create Data Proceeding', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:50:35', '2024-10-18 15:50:35'),
	(23, 'default', 'Create Data Proceeding', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:53:33', '2024-10-18 15:53:33'),
	(24, 'default', 'Edit Data Proceeding With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:53:57', '2024-10-18 15:53:57'),
	(25, 'default', 'Delete Data Proceeding With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:54:05', '2024-10-18 15:54:05'),
	(26, 'default', 'Delete Data Proceeding With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 15:54:43', '2024-10-18 15:54:43'),
	(27, 'default', 'Create Data Textbook', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 18:00:21', '2024-10-18 18:00:21'),
	(28, 'default', 'Edit Data Textbook With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-18 18:00:42', '2024-10-18 18:00:42'),
	(29, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 05:34:33', '2024-10-19 05:34:33'),
	(30, 'default', 'Create Data Monograph', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 05:48:43', '2024-10-19 05:48:43'),
	(31, 'default', 'Delete Data Monograph With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 05:48:47', '2024-10-19 05:48:47'),
	(32, 'default', 'Create Data Reference', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 05:57:11', '2024-10-19 05:57:11'),
	(33, 'default', 'Edit Data Reference With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 05:57:18', '2024-10-19 05:57:18'),
	(34, 'default', 'Delete Data Reference With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 05:57:22', '2024-10-19 05:57:22'),
	(35, 'default', 'Create Data Novel', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 06:22:04', '2024-10-19 06:22:04'),
	(36, 'default', 'Edit Data Novel With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 06:22:11', '2024-10-19 06:22:11'),
	(37, 'default', 'Edit Data Novel With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 06:22:27', '2024-10-19 06:22:27'),
	(38, 'default', 'Delete Data Novel With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 06:22:43', '2024-10-19 06:22:43'),
	(39, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 14:52:52', '2024-10-19 14:52:52'),
	(40, 'default', 'Ubah Data Profil dengan ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 14:53:14', '2024-10-19 14:53:14'),
	(41, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 14:53:21', '2024-10-19 14:53:21'),
	(42, 'default', 'Create Data Conference', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 15:27:59', '2024-10-19 15:27:59'),
	(43, 'default', 'Edit Data Conference With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 15:29:44', '2024-10-19 15:29:44'),
	(44, 'default', 'Edit Data Setting With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-19 15:37:07', '2024-10-19 15:37:07'),
	(45, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-20 00:24:28', '2024-10-20 00:24:28'),
	(46, 'default', 'Edit Data News With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-20 00:58:07', '2024-10-20 00:58:07'),
	(47, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 03:15:00', '2024-10-22 03:15:00'),
	(48, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 04:42:39', '2024-10-22 04:42:39'),
	(49, 'default', 'Delete Data News With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 04:42:53', '2024-10-22 04:42:53'),
	(50, 'default', 'Edit Data Slider With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 04:46:29', '2024-10-22 04:46:29'),
	(51, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 04:47:40', '2024-10-22 04:47:40'),
	(52, 'default', 'Delete Data Journal With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 04:47:51', '2024-10-22 04:47:51'),
	(53, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:00:24', '2024-10-22 05:00:24'),
	(54, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:00:24', '2024-10-22 05:00:24'),
	(55, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:00:24', '2024-10-22 05:00:24'),
	(56, 'default', 'Delete Data Journal With ID = 4', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:00:31', '2024-10-22 05:00:31'),
	(57, 'default', 'Delete Data Journal With ID = 3', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:01:03', '2024-10-22 05:01:03'),
	(58, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:12:48', '2024-10-22 05:12:48'),
	(59, 'default', 'Edit Data Journal With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:13:15', '2024-10-22 05:13:15'),
	(60, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:16:57', '2024-10-22 05:16:57'),
	(61, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:20:03', '2024-10-22 05:20:03'),
	(62, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:20:04', '2024-10-22 05:20:04'),
	(63, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:20:04', '2024-10-22 05:20:04'),
	(64, 'default', 'Delete Data Journal With ID = 8', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:20:09', '2024-10-22 05:20:09'),
	(65, 'default', 'Delete Data Journal With ID = 9', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:20:14', '2024-10-22 05:20:14'),
	(66, 'default', 'Create Data Journal', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:22:37', '2024-10-22 05:22:37'),
	(67, 'default', 'Create Data Proceeding', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:27:50', '2024-10-22 05:27:50'),
	(68, 'default', 'Edit Data Textbook With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:30:28', '2024-10-22 05:30:28'),
	(69, 'default', 'Edit Data Conference With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 05:31:07', '2024-10-22 05:31:07'),
	(70, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 06:02:53', '2024-10-22 06:02:53'),
	(71, 'default', 'Edit Data Slider With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 08:05:29', '2024-10-22 08:05:29'),
	(72, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 17:16:40', '2024-10-22 17:16:40'),
	(73, 'default', 'Create Data Supported', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 17:19:12', '2024-10-22 17:19:12'),
	(74, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 20:30:51', '2024-10-22 20:30:51'),
	(75, 'default', 'Edit Data Journal With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 20:31:12', '2024-10-22 20:31:12'),
	(76, 'default', 'Edit Data Journal With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-10-22 20:31:22', '2024-10-22 20:31:22'),
	(77, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-03 08:41:44', '2024-11-03 08:41:44'),
	(78, 'default', 'Create Data News', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-03 08:49:06', '2024-11-03 08:49:06'),
	(79, 'default', 'Create Data News', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-03 08:56:55', '2024-11-03 08:56:55'),
	(80, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-04 17:35:31', '2024-11-04 17:35:31'),
	(81, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-05 04:53:32', '2024-11-05 04:53:32'),
	(82, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-08 16:50:54', '2024-11-08 16:50:54'),
	(83, 'default', 'Edit Data Journal With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-08 16:51:43', '2024-11-08 16:51:43'),
	(84, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 01:51:28', '2024-11-09 01:51:28'),
	(85, 'default', 'Edit Data Journal With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 01:52:56', '2024-11-09 01:52:56'),
	(86, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 03:54:23', '2024-11-09 03:54:23'),
	(87, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 05:34:21', '2024-11-09 05:34:21'),
	(88, 'default', 'Edit Data Journal With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 05:35:50', '2024-11-09 05:35:50'),
	(89, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 07:00:35', '2024-11-09 07:00:35'),
	(90, 'default', 'Edit Data Proceeding With ID = 3', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 07:00:47', '2024-11-09 07:00:47'),
	(91, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 16:56:47', '2024-11-09 16:56:47'),
	(92, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 16:59:07', '2024-11-09 16:59:07'),
	(93, 'default', 'Edit Data Proceeding With ID = 3', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:00:02', '2024-11-09 17:00:02'),
	(94, 'default', 'Edit Data Journal With ID = 7', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:00:47', '2024-11-09 17:00:47'),
	(95, 'default', 'Edit Data Journal With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:01:12', '2024-11-09 17:01:12'),
	(96, 'default', 'Edit Data Journal With ID = 10', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:04:52', '2024-11-09 17:04:52'),
	(97, 'default', 'Create Data Proceeding', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:08:35', '2024-11-09 17:08:35'),
	(98, 'default', 'Create Data Proceeding', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:08:36', '2024-11-09 17:08:36'),
	(99, 'default', 'Create Data Proceeding', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:08:39', '2024-11-09 17:08:39'),
	(100, 'default', 'Delete Data Proceeding With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:08:43', '2024-11-09 17:08:43'),
	(101, 'default', 'Delete Data Proceeding With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 17:08:47', '2024-11-09 17:08:47'),
	(102, 'default', 'Edit Data Page With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 21:12:02', '2024-11-09 21:12:02'),
	(103, 'default', 'Edit Data Page With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 21:12:07', '2024-11-09 21:12:07'),
	(104, 'default', 'Edit Data Page With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 21:12:35', '2024-11-09 21:12:35'),
	(105, 'default', 'Edit Data Page With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 21:12:43', '2024-11-09 21:12:43'),
	(106, 'default', 'Edit Data Page With ID = 3', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-11-09 21:12:49', '2024-11-09 21:12:49'),
	(107, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-01 18:10:37', '2024-12-01 18:10:37'),
	(108, 'default', 'Edit Data Textbook With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-01 19:35:47', '2024-12-01 19:35:47'),
	(109, 'default', 'Edit Data Textbook With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-01 19:36:41', '2024-12-01 19:36:41'),
	(110, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 04:00:57', '2024-12-02 04:00:57'),
	(111, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 13:24:40', '2024-12-02 13:24:40'),
	(112, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:18:26', '2024-12-02 14:18:26'),
	(113, 'default', 'Edit Data Catalog With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:36:39', '2024-12-02 14:36:39'),
	(114, 'default', 'Edit Data Catalog With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:36:45', '2024-12-02 14:36:45'),
	(115, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:37:32', '2024-12-02 14:37:32'),
	(116, 'default', 'Delete Data Catalog With ID = 2', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:44:09', '2024-12-02 14:44:09'),
	(117, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:50:18', '2024-12-02 14:50:18'),
	(118, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:51:52', '2024-12-02 14:51:52'),
	(119, 'default', 'Delete Data Catalog With ID = 4', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:52:00', '2024-12-02 14:52:00'),
	(120, 'default', 'Delete Data Catalog With ID = 3', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:52:02', '2024-12-02 14:52:02'),
	(121, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:52:08', '2024-12-02 14:52:08'),
	(122, 'default', 'Edit Data Catalog With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:52:13', '2024-12-02 14:52:13'),
	(123, 'default', 'Edit Data Catalog With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:52:19', '2024-12-02 14:52:19'),
	(124, 'default', 'Edit Data Catalog With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:52:31', '2024-12-02 14:52:31'),
	(125, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:56:37', '2024-12-02 14:56:37'),
	(126, 'default', 'Edit Data Catalog With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:57:52', '2024-12-02 14:57:52'),
	(127, 'default', 'Edit Data Catalog With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:57:55', '2024-12-02 14:57:55'),
	(128, 'default', 'Edit Data Catalog With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:58:17', '2024-12-02 14:58:17'),
	(129, 'default', 'Delete Data Catalog With ID = 6', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:58:20', '2024-12-02 14:58:20'),
	(130, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:58:31', '2024-12-02 14:58:31'),
	(131, 'default', 'Edit Data Catalog With ID = 7', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:58:34', '2024-12-02 14:58:34'),
	(132, 'default', 'Delete Data Catalog With ID = 7', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 14:58:38', '2024-12-02 14:58:38'),
	(133, 'default', 'Create Data Catalog', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 15:01:52', '2024-12-02 15:01:52'),
	(134, 'default', 'Edit Data Catalog With ID = 8', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 15:01:56', '2024-12-02 15:01:56'),
	(135, 'default', 'Edit Data Catalog With ID = 8', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 15:02:01', '2024-12-02 15:02:01'),
	(136, 'default', 'Edit Data Catalog With ID = 8', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-02 15:02:11', '2024-12-02 15:02:11'),
	(137, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-24 19:27:59', '2024-12-24 19:27:59'),
	(138, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-25 04:42:08', '2024-12-25 04:42:08'),
	(139, 'default', 'Edit Data Catalog With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-25 05:21:07', '2024-12-25 05:21:07'),
	(140, 'default', 'Edit Data Catalog With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-25 05:25:09', '2024-12-25 05:25:09'),
	(141, 'default', 'Edit Data Setting With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-25 05:37:18', '2024-12-25 05:37:18'),
	(142, 'default', 'Edit Data Setting With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-25 05:58:03', '2024-12-25 05:58:03'),
	(143, 'default', 'Edit Data Catalog With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-25 06:12:38', '2024-12-25 06:12:38'),
	(144, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2024-12-30 03:39:13', '2024-12-30 03:39:13'),
	(145, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 02:56:51', '2024-12-31 02:56:51'),
	(146, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 03:34:59', '2024-12-31 03:34:59'),
	(147, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 03:35:42', '2024-12-31 03:35:42'),
	(148, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 03:35:54', '2024-12-31 03:35:54'),
	(149, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 15:38:47', '2024-12-31 15:38:47'),
	(150, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 19:59:05', '2024-12-31 19:59:05'),
	(151, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:04:35', '2024-12-31 20:04:35'),
	(152, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:04:35', '2024-12-31 20:04:35'),
	(153, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:04:51', '2024-12-31 20:04:51'),
	(154, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:04:51', '2024-12-31 20:04:51'),
	(155, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:05:21', '2024-12-31 20:05:21'),
	(156, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:05:21', '2024-12-31 20:05:21'),
	(157, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:05:48', '2024-12-31 20:05:48'),
	(158, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:05:48', '2024-12-31 20:05:48'),
	(159, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:08:18', '2024-12-31 20:08:18'),
	(160, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:08:19', '2024-12-31 20:08:19'),
	(161, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:08:46', '2024-12-31 20:08:46'),
	(162, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:08:51', '2024-12-31 20:08:51'),
	(163, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:08:57', '2024-12-31 20:08:57'),
	(164, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:09:33', '2024-12-31 20:09:33'),
	(165, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2024-12-31 20:09:39', '2024-12-31 20:09:39'),
	(166, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:01:58', '2025-01-01 05:01:58'),
	(167, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:53:48', '2025-01-01 05:53:48'),
	(168, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:53:54', '2025-01-01 05:53:54'),
	(169, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:54:06', '2025-01-01 05:54:06'),
	(170, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:54:38', '2025-01-01 05:54:38'),
	(171, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:55:29', '2025-01-01 05:55:29'),
	(172, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:57:48', '2025-01-01 05:57:48'),
	(173, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 05:58:48', '2025-01-01 05:58:48'),
	(174, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:14:23', '2025-01-01 06:14:23'),
	(175, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:17:38', '2025-01-01 06:17:38'),
	(176, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:18:15', '2025-01-01 06:18:15'),
	(177, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:19:33', '2025-01-01 06:19:33'),
	(178, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:20:11', '2025-01-01 06:20:11'),
	(179, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:20:50', '2025-01-01 06:20:50'),
	(180, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:20:56', '2025-01-01 06:20:56'),
	(181, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:21:20', '2025-01-01 06:21:20'),
	(182, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:21:28', '2025-01-01 06:21:28'),
	(183, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:21:56', '2025-01-01 06:21:56'),
	(184, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:21:59', '2025-01-01 06:21:59'),
	(185, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:22:02', '2025-01-01 06:22:02'),
	(186, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:23:09', '2025-01-01 06:23:09'),
	(187, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:23:42', '2025-01-01 06:23:42'),
	(188, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:23:45', '2025-01-01 06:23:45'),
	(189, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:24:28', '2025-01-01 06:24:28'),
	(190, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:24:31', '2025-01-01 06:24:31'),
	(191, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:24:34', '2025-01-01 06:24:34'),
	(192, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:25:40', '2025-01-01 06:25:40'),
	(193, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:31:00', '2025-01-01 06:31:00'),
	(194, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:00', '2025-01-01 06:32:00'),
	(195, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:03', '2025-01-01 06:32:03'),
	(196, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:06', '2025-01-01 06:32:06'),
	(197, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:10', '2025-01-01 06:32:10'),
	(198, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:13', '2025-01-01 06:32:13'),
	(199, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:17', '2025-01-01 06:32:17'),
	(200, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:48', '2025-01-01 06:32:48'),
	(201, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:32:55', '2025-01-01 06:32:55'),
	(202, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:33:00', '2025-01-01 06:33:00'),
	(203, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 06:33:03', '2025-01-01 06:33:03'),
	(204, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2025-01-01 13:50:18', '2025-01-01 13:50:18'),
	(205, 'default', 'Edit Data Catalog With ID = 1', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2025-01-01 14:15:55', '2025-01-01 14:15:55'),
	(206, 'default', 'Edit Data Catalog With ID = 5', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2025-01-01 14:52:18', '2025-01-01 14:52:18'),
	(207, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2025-01-01 15:11:45', '2025-01-01 15:11:45'),
	(208, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:06:59', '2025-01-01 16:06:59'),
	(209, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:08:34', '2025-01-01 16:08:34'),
	(210, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:09:04', '2025-01-01 16:09:04'),
	(211, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:11:13', '2025-01-01 16:11:13'),
	(212, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:13:06', '2025-01-01 16:13:06'),
	(213, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:13:47', '2025-01-01 16:13:47'),
	(214, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:14:05', '2025-01-01 16:14:05'),
	(215, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:15:07', '2025-01-01 16:15:07'),
	(216, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:15:16', '2025-01-01 16:15:16'),
	(217, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:15:53', '2025-01-01 16:15:53'),
	(218, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:16:11', '2025-01-01 16:16:11'),
	(219, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:16:20', '2025-01-01 16:16:20'),
	(220, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:16:38', '2025-01-01 16:16:38'),
	(221, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:17:28', '2025-01-01 16:17:28'),
	(222, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:17:32', '2025-01-01 16:17:32'),
	(223, 'default', 'Create Data Cart', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-01 16:18:07', '2025-01-01 16:18:07'),
	(224, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-02 03:17:05', '2025-01-02 03:17:05'),
	(225, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2025-01-02 03:20:10', '2025-01-02 03:20:10'),
	(226, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', NULL, '2025-01-04 16:04:58', '2025-01-04 16:04:58'),
	(227, 'default', 'Login', NULL, NULL, NULL, 'App\\Models\\User', 3, '[]', NULL, '2025-01-04 16:31:55', '2025-01-04 16:31:55');

-- membuang struktur untuk table db_teras_kampus.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.cache: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.cache_locks: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.carts
CREATE TABLE IF NOT EXISTS `carts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `selling_master_id` int unsigned NOT NULL,
  `catalog_id` int unsigned NOT NULL,
  `purchase_price` double DEFAULT NULL,
  `selling_price` double DEFAULT NULL,
  `qty` double DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `total` double DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carts_selling_master_id_foreign` (`selling_master_id`),
  KEY `carts_catalog_id_foreign` (`catalog_id`),
  KEY `carts_user_id_foreign` (`user_id`),
  CONSTRAINT `carts_catalog_id_foreign` FOREIGN KEY (`catalog_id`) REFERENCES `catalogs` (`id`),
  CONSTRAINT `carts_selling_master_id_foreign` FOREIGN KEY (`selling_master_id`) REFERENCES `selling_masters` (`id`),
  CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.carts: ~2 rows (lebih kurang)
INSERT INTO `carts` (`id`, `selling_master_id`, `catalog_id`, `purchase_price`, `selling_price`, `qty`, `discount`, `total`, `user_id`, `created_at`, `updated_at`) VALUES
	(20, 1, 1, NULL, 62000, 2, NULL, 124000, 3, '2025-01-01 16:17:28', '2025-01-01 16:17:32'),
	(21, 1, 8, NULL, 71000, 1, NULL, 71000, 3, '2025-01-01 16:18:07', '2025-01-01 16:18:07');

-- membuang struktur untuk table db_teras_kampus.catalogs
CREATE TABLE IF NOT EXISTS `catalogs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` enum('textbook','monograph','reference','novel') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publication_date` date DEFAULT NULL,
  `desc` text COLLATE utf8mb4_unicode_ci,
  `selling_price` double DEFAULT NULL,
  `stock` double DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `count_view` int DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `textbooks_user_id_foreign` (`user_id`),
  CONSTRAINT `textbooks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.catalogs: ~3 rows (lebih kurang)
INSERT INTO `catalogs` (`id`, `type`, `category`, `title`, `author`, `publication_date`, `desc`, `selling_price`, `stock`, `url`, `cover`, `file`, `count_view`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 'textbook', 'Ilmu Pendidikan', 'ilmu pendidikan', 'sss', '2024-10-16', '<p>ttttt</p>', 62000, 10, 'https://www.tokopedia.com/mafazacollectionksdi', '11729303220.png', '21729303220.pdf', NULL, 1, '2024-10-18 18:00:20', '2024-12-25 06:12:38'),
	(5, 'monograph', 'Budaya', 'sssa', NULL, '2024-12-03', NULL, 44444, 222, NULL, '11733179951.jpg', NULL, NULL, 1, '2024-12-02 14:52:08', '2025-01-01 14:52:18'),
	(8, 'novel', NULL, 'novel', 'as', '2024-12-02', NULL, 71000, 10, NULL, NULL, NULL, NULL, 1, '2024-12-02 15:01:52', '2024-12-02 15:02:11');

-- membuang struktur untuk table db_teras_kampus.conferences
CREATE TABLE IF NOT EXISTS `conferences` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `desc` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conference_user_id_foreign` (`user_id`),
  CONSTRAINT `conference_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.conferences: ~0 rows (lebih kurang)
INSERT INTO `conferences` (`id`, `title`, `location`, `start_date`, `end_date`, `desc`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 'pendidikan', 'aula kampus', '2024-10-09', '2024-10-11', '<p>konferensi</p>', 1, '2024-10-19 15:27:58', '2024-10-22 05:31:07');

-- membuang struktur untuk table db_teras_kampus.failed_jobs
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

-- Membuang data untuk tabel db_teras_kampus.failed_jobs: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.jobs: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.job_batches: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.journals
CREATE TABLE IF NOT EXISTS `journals` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publication_date` date DEFAULT NULL,
  `volume` int DEFAULT NULL,
  `issue` int DEFAULT NULL,
  `page_range` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc` text COLLATE utf8mb4_unicode_ci,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `count_view` int DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `journals_user_id_foreign` (`user_id`),
  CONSTRAINT `journals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.journals: ~5 rows (lebih kurang)
INSERT INTO `journals` (`id`, `title`, `author`, `publication_date`, `volume`, `issue`, `page_range`, `doi`, `issn`, `desc`, `url`, `cover`, `file`, `count_view`, `user_id`, `created_at`, `updated_at`) VALUES
	(2, 'Majalah Pengabdian Indonesia', 'La Ode Abdul Fajar Hasidu', '2024-08-31', NULL, NULL, NULL, 'prefix 10.69616/maindo', '(P: 3047-5252) - (E: 3047-5848)', '<p><strong>MAINDO (Majalah Pengabdian Indonesia)</strong>&nbsp;is one of the service journals published by&nbsp;<strong>Teras Kampus</strong>&nbsp;as a member of&nbsp;<strong>PT Palem Edukasi Nusantara</strong>. This journal contains thoughts, reflections and findings from activities carried out by researchers or practitioners in order to provide real benefits to society. Please read the writing guide carefully. Writers who wish to submit their manuscripts to the editorial team of&nbsp;<strong>MAINDO (Majalah Pengabdian Indonesia)</strong>&nbsp;must comply with the writing guidelines. If the submitted manuscript does not comply with the guidelines or is written using a different format, the manuscript will be REJECTED by the editor before further review. The editor will only accept manuscripts that meet the format and conditions provided.</p>', 'https://ejurnal.teraskampus.id/index.php/maindo', '11729654272.png', NULL, NULL, 1, '2024-10-22 05:00:23', '2024-11-08 16:51:43'),
	(5, 'Perkembangan Kajian Sosial', 'Indar Ismail Jamaluddin', '2024-04-30', NULL, NULL, NULL, 'prefix 10.69616/perkasa', '(P: 3047-6720) - (E: 3047-6712)', '<p>Welcome to the&nbsp;<strong>Perkembangan Kajian Sosial (PERKASA) Journal</strong>. This is an alternative journal for writers with a big vision of supporting the exchange of useful global information on a local scale, reducing access to knowledge from the ivory tower of higher education, bridging knowledge gaps, especially those related to the latest social science studies. Therefore, we hope that the results of research and studies in this journal can be enjoyed free of charge by the general public, not limited to academics/educators, researchers, state officials and social activists.</p>\r\n\r\n<p><strong>Perkembangan Kajian Sosial (PERKASA) Journal</strong>&nbsp;is a peer-reviewed scientific journal dedicated to promoting research results and theoretical and empirical reviews related to social sciences in Indonesia, Asia and internationally. This journal welcomes valuable articles in two languages, namely Indonesian and English. All manuscripts will go through an eligibility selection process by the editor and review by reviewers who are competent in their field, before being published on the journal page.</p>\r\n\r\n<p>Authors who wish to submit their manuscripts must comply with the writing guidelines. Writing guidelines can be read and downloaded on this page. This journal is&nbsp;<strong>published</strong>&nbsp;<strong>twice a year</strong>&nbsp;in&nbsp;<strong>April</strong>&nbsp;and&nbsp;<strong>October</strong>. The editor awaits the author&#39;s best articles.</p>', 'https://ejurnal.teraskampus.id/index.php/perkasa', '11729599168.png', NULL, NULL, 1, '2024-10-22 05:12:48', '2024-11-09 05:35:50'),
	(6, 'Media of Computer Science', 'Mutmainnah Muchtar', '2024-06-30', NULL, NULL, NULL, 'Prefix 10.69616/mcs', '(P: 3063-4822) - (E: 3063-4997)', '<p><strong>Media of Computer Science (MCS)</strong>, a two times annually provides a forum for the full range of scholarly study . MCS focuses on advanced computational intelligence, including the synergetic integration of neural networks, fuzzy logic and eveolutionary computation, so that more intelligent system can be built to industrial applications. The topics include but not limited to : fuzzy logic, neural network, genetic algorithm and evolutionary computation, hybrid systems, adaptation and learning systems, distributed intelligence systems, network systems, human interface, biologically inspired evolutionary system, artificial life and industrial applications. The paper published in this journal implies that the work described has not been, and will not be published elsewhere, except in abstract, as part of a lecture, review or academic thesis.</p>\r\n\r\n<p>Please read these&nbsp;<a href="https://epublikasi.digitallinnovation.com/index.php/mcs/authorguidelines"><strong>journal guidelines</strong></a>&nbsp;and&nbsp;<a href="https://docs.google.com/document/d/1SD14s1p0713uTBTQB1SvTJwX_4t1XfPJ/edit?usp=sharing&amp;ouid=115151628763513719667&amp;rtpof=true&amp;sd=true" target="_self" title="template"><strong>template</strong></a>&nbsp;carefully. Authors who want to submit their manuscript to the editorial office of Media of Computer Science (MCS) Journal should obey the writing guidelines. If the manuscript submitted is not appropriate with the guidelines or written in a different format, it will&nbsp;<strong>BE REJECTED</strong>&nbsp;by the editors before further reviewed. The editors will only accept the manuscripts which meet the assigned format.</p>', 'https://epublikasi.digitallinnovation.com/index.php/mcs/index', '11729599417.png', NULL, NULL, 1, '2024-10-22 05:16:57', '2024-11-09 17:01:12'),
	(7, 'Jurnal Media Informasi Teknologi', 'Jayanti Yusmah Sari', '2024-04-20', NULL, NULL, NULL, 'Prefix 10.69616/mit', '(P: 3047-521X) - (E: 3046-6970)', '<p>Welcome to the&nbsp;<strong>Jurnal</strong><strong>&nbsp;Media Informasi Teknologi (MIT)</strong>.&nbsp;<strong>MIT</strong>&nbsp;has been published by&nbsp;<strong>CV.</strong>&nbsp;<strong>Digital Innovation</strong>&nbsp;in collaboration with&nbsp;<strong><a href="https://drive.google.com/file/d/1HpwEGIjSL-F--v0KYWt9aWLBef8OFi2y/view?usp=sharing">Faculty of Information Technology, Universitas Sembilanbelas November Kolaka</a></strong>&nbsp;since February 2024. MIT contains manuscripts of research results in the fields of Information Technology and Computer Science. MIT is committed to publishing quality Indonesian language articles that can become the main reference for researchers in the fields of Information Technology and Computer Science.&nbsp;</p>\r\n\r\n<p><strong>MIT</strong>&nbsp;is also supported by the&nbsp;<strong><a href="https://drive.google.com/file/d/1FdL90cGvvrWV8I3jkMeojECkjP2NdNVk/view?usp=sharing">Asosiasi Pendidikan Tinggi Informatika dan Komputer (APTIKOM) Southeast Sulawesi</a></strong>.</p>\r\n\r\n<p><strong>ISSN online:</strong>&nbsp;3046-6970</p>\r\n\r\n<p>Media Information Technology (MIT), starting in 2024, will publish 2 (two) numbers every year, namely in&nbsp;<strong>February</strong>&nbsp;and&nbsp;<strong>October</strong>.</p>\r\n\r\n<p>contact us via email:&nbsp;<em>epublikasidigitalinnovation@gmail.com</em></p>', 'https://epublikasi.digitallinnovation.com/index.php/mit', '11729599603.png', NULL, NULL, 1, '2024-10-22 05:20:03', '2024-11-09 17:00:47'),
	(10, 'MEKONGGA: Jurnal Pengabdian Masyarakat', 'Suharsono Bantun', '2024-04-14', NULL, NULL, NULL, 'Prefix 10.69616/mekongga', '(P: 3047-4159) - (E: 3047-3993)', '<p>Welcome to&nbsp;<strong>MEKONGGA: Jurnal Pengabdian Masyarakat</strong>&nbsp;Journal.&nbsp;<strong>MEKONGGA: Jurnal Pengabdian Masyarakat</strong>&nbsp;has been published by&nbsp;<strong>CV.</strong>&nbsp;<strong>Digital Innovation</strong>&nbsp;in collaboration with&nbsp;<strong><a href="https://drive.google.com/file/d/1HpwEGIjSL-F--v0KYWt9aWLBef8OFi2y/view?usp=sharing">Faculty of Information Technology, Universitas Sembilanbelas November Kolaka</a></strong>&nbsp;since February 2024. This journal is a forum for academics, government, private companies, and social institutions to communicate community empowerment activities. It is hoped that each published article can provide new insights and inspire activities elsewhere regarding related issues.</p>', 'https://epublikasi.digitallinnovation.com/index.php/mekongga', '11729599757.png', NULL, NULL, 1, '2024-10-22 05:22:37', '2024-11-09 17:04:52');

-- membuang struktur untuk table db_teras_kampus.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.migrations: ~17 rows (lebih kurang)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2024_10_18_012322_create_activity_log_table', 2),
	(5, '2024_10_18_012323_add_event_column_to_activity_log_table', 2),
	(6, '2024_10_18_012324_add_batch_uuid_column_to_activity_log_table', 2),
	(7, '2024_10_18_032226_create_journals', 3),
	(8, '2024_10_18_224619_create_proceedings', 3),
	(9, '2024_10_18_235938_create_textbooks', 4),
	(10, '2024_10_19_000003_create_monographs', 4),
	(11, '2024_10_19_000028_create_references', 4),
	(12, '2024_10_19_000043_create_novels', 4),
	(13, '2024_10_19_231423_create_conference', 5),
	(14, '2024_10_19_233119_create_workshops', 6),
	(15, '2019_12_14_000001_create_personal_access_tokens_table', 7),
	(16, '2024_10_22_235708_create_supporteds', 7),
	(17, '2024_10_23_002159_create_related_links', 8),
	(18, '2024_11_10_044347_create_news_viewers', 9),
	(19, '2024_12_02_115720_create_selling_masters', 10),
	(20, '2024_12_02_115929_create_carts', 10);

-- membuang struktur untuk table db_teras_kampus.news
CREATE TABLE IF NOT EXISTS `news` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text` text COLLATE utf8mb4_unicode_ci,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `count_view` int DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `news_user_id_foreign` (`user_id`),
  CONSTRAINT `news_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.news: ~2 rows (lebih kurang)
INSERT INTO `news` (`id`, `title`, `cover`, `slug`, `text`, `file`, `count_view`, `user_id`, `created_at`, `updated_at`) VALUES
	(2, 'Jurnal Perkasa Terbitkan Edisi Kedua: Fokus pada Perkembangan Kajian Sosial', '1730648946.jpg', 'perkasa', '<p>Kendari, Oktober 2024 &ndash; Jurnal Perkasa, yang dikenal sebagai salah satu wadah ilmiah untuk kajian sosial di Indonesia, merilis edisi keduanya untuk volume pertama pada bulan Oktober ini. Dengan tema &quot;Perkembangan Kajian Sosial&quot;, edisi ini menghadirkan berbagai penelitian yang relevan dengan kondisi sosial ekonomi dan perkembangan daerah di berbagai wilayah di Indonesia.</p>\r\n\r\n<p>Edisi kali ini mencakup lima artikel ilmiah dengan tema yang bervariasi. Artikel pertama berjudul <strong>&ldquo;The Impact of Mining on Labor Absorption and the Economy of Working Families in Lasolo District, North Konawe Regency&rdquo;</strong>, yang ditulis oleh Devi Safitri, La Ode Turi, dan Kartomo. Penelitian ini membahas dampak industri pertambangan terhadap penyerapan tenaga kerja dan kondisi ekonomi keluarga pekerja di Lasolo, Konawe Utara.</p>\r\n\r\n<p>Penelitian kedua yang berjudul <strong>&ldquo;Productivity and Quality of Facilities and Infrastructure as Support for RRI Tolitoli Broadcasting&rdquo;</strong>, karya Zulfikar, Muhammad Iqbal, Nursifa, dan Syarif Makmur, menyoroti pentingnya kualitas fasilitas dan infrastruktur dalam mendukung produktivitas siaran RRI di Tolitoli.</p>\r\n\r\n<p>Artikel ketiga, <strong>&ldquo;Performance of Village-Owned Enterprises in Tanggetada Village, The Importance of Tanggetada, Kolaka Regency&rdquo;</strong>, ditulis oleh Syamsurya Kastam, La Ode Asrun Aziz R., dan Anis Ribcaalia Septiana, menganalisis kinerja BUMDes di Desa Tanggetada sebagai tulang punggung ekonomi masyarakat lokal.</p>\r\n\r\n<p>Topik pariwisata juga diangkat dalam penelitian berjudul <strong>&ldquo;Tourism Development in Soppeng Regency: Analysis of the Role of the Tourism Office in the Development of Ompo Natural Tourism&rdquo;</strong>. Ditulis oleh Evan Gunawan, Herlina Sakawati, Sulimah, dan Anisa Fitri, artikel ini mengkaji peran Dinas Pariwisata Kabupaten Soppeng dalam mengembangkan pariwisata alam di Ompo.</p>\r\n\r\n<p>Terakhir, artikel yang ditulis oleh Irfan B., Muhammad Hidayat Djabarbi, Dedy Herianto, Erwing Yanto, dan Andi Fahri Faisal, <strong>&ldquo;Digital Leadership: Its Influence on Driving Digital Policy Adoption in the Public Sector&rdquo;</strong>, mengulas bagaimana kepemimpinan digital mempengaruhi adopsi kebijakan digital di sektor publik.</p>\r\n\r\n<p>Edisi ini diterbitkan oleh PT. Palem Edukasi Nusantara dan tersedia dalam bentuk daring melalui situs resmi Jurnal Perkasa di <strong>www.ejurnal.teraskampus.id</strong>. Dengan hadirnya berbagai kajian ini, diharapkan dapat memperkaya referensi ilmiah dan memberikan kontribusi nyata bagi pengembangan sosial dan ekonomi di Indonesia.</p>\r\n\r\n<p>Untuk informasi lebih lanjut mengenai penerbitan atau akses jurnal, dapat menghubungi pihak penerbit melalui kontak WhatsApp di nomor <strong>+62 823-4507-3047</strong>.</p>', NULL, 1, 1, '2024-11-03 08:49:06', '2024-11-09 22:50:17'),
	(3, 'Jurnal Media Informasi Teknologi Terbitkan Issue Kedua: Fokus pada Inovasi Teknologi dan Pembelajaran Digital', '1730649415.jpg', 'MIT', '<p>Kendari, 31 Oktober 2024 &ndash; Jurnal <em>Media Informasi Teknologi (MIT)</em> resmi menerbitkan edisi kedua dari volume pertamanya. Jurnal yang dikenal luas di kalangan akademisi dan praktisi teknologi ini terus berupaya menghadirkan penelitian terkini yang berfokus pada inovasi teknologi informasi, khususnya dalam pendidikan. Volume 1, Issue 2 yang dirilis pada Oktober 2024 ini memuat lima artikel pilihan yang membahas berbagai pendekatan inovatif dalam dunia teknologi informasi.</p>\r\n\r\n<p>Beberapa topik unggulan dalam edisi ini mencakup pengembangan sistem informasi layanan laundry berbasis web, penggunaan aplikasi editing video dalam peningkatan prestasi belajar, serta metode <em>Simple Additive Weighting (SAW)</em> dalam sistem pendukung keputusan untuk menentukan siswa berprestasi. Para peneliti dari berbagai institusi pendidikan dan lembaga riset ikut berkontribusi, membawa perspektif yang berbeda-beda terhadap penerapan teknologi di bidang yang relevan.</p>\r\n\r\n<p>Artikel pertama, berjudul <em>&quot;The ABC Laundry Service Information System Based on Web using SDLC Method&quot;</em> oleh Frans Adetya, menawarkan solusi teknologi berbasis web untuk manajemen layanan laundry. Penelitian ini berpotensi memberikan dampak besar pada efisiensi bisnis kecil dan menengah, terutama di sektor layanan yang terus berkembang.</p>\r\n\r\n<p>Selain itu, artikel oleh Alfa Aini, Amril Huda, dan Adam Mudiinillah membahas bagaimana aplikasi video editing dapat menjadi alat yang efektif dalam meningkatkan capaian belajar siswa dalam pelajaran Fiqih. Penelitian yang dilakukan di MTs MTI Pariangan ini menunjukkan adanya korelasi positif antara penggunaan teknologi visual dengan pemahaman materi pelajaran.</p>\r\n\r\n<p>Adapun topik yang tak kalah menarik adalah inovasi pembelajaran di daerah pesisir melalui teknologi Augmented Reality dan gamifikasi, yang ditulis oleh Arianto, Fadilla Dwi Hudaibah, dan rekan-rekannya. Artikel ini mengungkapkan potensi besar teknologi digital untuk menjangkau area-area terpencil dan memberikan pengalaman belajar yang interaktif.</p>\r\n\r\n<p>Melalui terbitan ini, MIT semakin memperkuat posisinya sebagai jurnal yang mendorong kolaborasi antara akademisi, praktisi, dan pelaku industri teknologi. Edisi kedua dari <em>Media Informasi Teknologi</em> diharapkan mampu memberikan wawasan dan inspirasi bagi para peneliti, mahasiswa, dan praktisi di bidang teknologi informasi di Indonesia.</p>', NULL, 1, 1, '2024-11-03 08:56:55', '2024-11-09 20:56:58');

-- membuang struktur untuk table db_teras_kampus.news_viewers
CREATE TABLE IF NOT EXISTS `news_viewers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `news_id` int unsigned NOT NULL,
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `news_viewers_news_id_foreign` (`news_id`),
  CONSTRAINT `news_viewers_news_id_foreign` FOREIGN KEY (`news_id`) REFERENCES `news` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.news_viewers: ~2 rows (lebih kurang)
INSERT INTO `news_viewers` (`id`, `news_id`, `ip_address`, `created_at`, `updated_at`) VALUES
	(1, 3, '::1', '2024-11-09 20:56:58', '2024-11-09 20:56:58'),
	(2, 2, '::1', '2024-11-09 22:50:17', '2024-11-09 22:50:17');

-- membuang struktur untuk table db_teras_kampus.pages
CREATE TABLE IF NOT EXISTS `pages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.pages: ~3 rows (lebih kurang)
INSERT INTO `pages` (`id`, `title`, `text`, `image`, `menu`, `created_at`, `updated_at`) VALUES
	(1, 'Tentang Kami', '<p>xxx</p>', NULL, 'about_us', '2024-10-19 22:57:34', '2024-11-09 21:12:43'),
	(2, 'Proses Publish', '<p>sss</p>', NULL, 'publishing_process', '2024-10-19 22:57:35', '2024-11-09 21:12:35'),
	(3, 'Syarat dan Ketentuan', '<p>xxx</p>', NULL, 'term_and_condition', '2024-10-19 22:57:36', '2024-11-09 21:12:49');

-- membuang struktur untuk table db_teras_kampus.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.password_reset_tokens: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.personal_access_tokens: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.proceedings
CREATE TABLE IF NOT EXISTS `proceedings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publication_date` date DEFAULT NULL,
  `volume` int DEFAULT NULL,
  `issue` int DEFAULT NULL,
  `page_range` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc` text COLLATE utf8mb4_unicode_ci,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `count_view` int DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proceedings_user_id_foreign` (`user_id`),
  CONSTRAINT `proceedings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.proceedings: ~2 rows (lebih kurang)
INSERT INTO `proceedings` (`id`, `title`, `author`, `publication_date`, `volume`, `issue`, `page_range`, `doi`, `issn`, `desc`, `url`, `cover`, `file`, `count_view`, `user_id`, `created_at`, `updated_at`) VALUES
	(3, 'Prosiding SIMETRIS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '<p><strong>Prosiding SIMETRIS</strong>&nbsp;(Seminar NasIonal Pembangunan Ekonomi Berkelanjutan dan Riset Ilmu Sosial) merupakan kumpulan makalah dari seminar ilmiah yang diadakan pada&nbsp;<strong>15 Oktober 2024</strong>&nbsp;oleh Fakultas Ilmu Sosial dan Ilmu Ekonomi (<strong>FISIE</strong>), Universitas Sembilanbelas November Kolaka (<strong>USN Kolaka</strong>) bekerja sama dengan&nbsp;<strong>PT. Palem Edukasi Nusantara</strong>. Ruang lingkup&nbsp;<strong>bidang</strong>&nbsp;kajian prosiding ini meliputi: Pembangunan Sumber Daya Manusia, Inovasi dan Teknologi, Ekonomi Berkelanjutan dan Inklusif, Infrastruktur dan Konektivitas, Kebijakan Publik dan Tata Kelola, Pemerintahan, Pembangunan Sosial dan Budaya, Ketahanan Pangan dan Keamanan Nasional, serta Partisipasi dan Peran Pemuda. Berikut merupakan&nbsp;<strong>panduan untuk mengirimkan naskah</strong>&nbsp;di prosising SIMETRIS klik&nbsp;<strong><a href="https://drive.google.com/file/d/1BAu8P-GQpLdkH9-pokvOu6lfvgBjVCAh/view?usp=sharing">di sini</a></strong>.</p>', 'https://ejurnal.teraskampus.id/index.php/simetris', '11729600070.png', NULL, NULL, 1, '2024-10-22 05:27:50', '2024-11-09 17:00:02'),
	(4, 'Prosiding Konferensi Nasional Fakultas Hukum Universitas Sembilanbelas November Kolaka', NULL, '2024-11-05', NULL, NULL, NULL, NULL, NULL, '<p>Prosiding&nbsp;<strong>Konferensi Nasional Fakultas Hukum Universitas Sembilanbelas November Kolaka</strong>&nbsp;ini mencakup karya ilmiah yang berfokus pada berbagai aspek hukum pertambangan, mulai dari kebijakan dan regulasi, penegakan hukum, tanggung jawab korporasi, perlindungan lingkungan, hingga inovasi teknologi dalam sektor pertambangan. Dengan tema utama&nbsp;<em>&quot;Penegakan Hukum Pertambangan untuk Mewujudkan Sustainable Mining dalam Pengelolaan Pertambangan di Indonesia,&quot;</em>&nbsp;prosiding ini bertujuan untuk memberikan kontribusi bagi pengembangan ilmu hukum serta solusi berkelanjutan dalam pengelolaan sumber daya alam, khususnya dalam menghadapi tantangan penambangan ilegal dan kerusakan lingkungan. Artikel-artikel dalam prosiding ini diharapkan dapat menjadi referensi penting bagi akademisi, praktisi, dan pembuat kebijakan di bidang hukum dan pertambangan.</p>', 'https://ejurnal.teraskampus.id/index.php/knfhusn', '11731197313.png', NULL, NULL, 1, '2024-11-09 17:08:35', '2024-11-09 17:08:35');

-- membuang struktur untuk table db_teras_kampus.related_links
CREATE TABLE IF NOT EXISTS `related_links` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.related_links: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_teras_kampus.selling_masters
CREATE TABLE IF NOT EXISTS `selling_masters` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `transaction_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('CART','DONE') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` enum('Tunai','Transfer','Kredit') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `credit_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `pay_cost` double DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `selling_masters_user_id_foreign` (`user_id`),
  CONSTRAINT `selling_masters_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.selling_masters: ~0 rows (lebih kurang)
INSERT INTO `selling_masters` (`id`, `transaction_number`, `status`, `method`, `credit_number`, `date`, `time`, `pay_cost`, `total_price`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 'TRX17356940971', 'CART', NULL, NULL, '2025-01-01', '01:14:57', NULL, NULL, 3, '2024-12-31 17:14:57', '2024-12-31 17:14:57');

-- membuang struktur untuk table db_teras_kampus.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.sessions: ~13 rows (lebih kurang)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('1GlHLKfwppxahQYh0wUk6EdVFQzg1BdDDrMBB1GY', NULL, '167.71.241.254', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEhqYU5Vc21iMjJFWldNZENxUWpQVmE1TlU5WWY5R25McFRmZ3kzVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1731209338),
	('6E2uvtoDo6bOavBRt3J5VA57JBvlLnqmBXofUf6c', NULL, '45.143.81.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:122.0) Gecko/20100101 Firefox/122.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTExWMlVvaXBKRnppaXRQWjcwSDBnbkhydGdjaWFpU21wMGFqZHVEMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1731209250),
	('BkTgIfpXdzEnGix5I357ezcZwR1JXmNfoqTzdkzy', 1, '116.254.97.18', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRzZwNXRWRGF2VkpGWFZJQVVQY2FXQW0xTTFjYkp3ZWx2N1lPRGIxaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDA6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljL3BhZ2UtYWJvdXQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1731197359),
	('fkyojKhkOk5p4eDmBOxVpgJcy4f1OFD5rvPD8yKE', NULL, '167.71.241.254', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmpjMjZBUXJMTzlucXBpNWJmeTRIdmhCNUZFb016Wk5OYmVwTGg1NiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1731209332),
	('GDp4o71DbEJmGC8XWq0uqSg9JWLvtaQ31vyrwnZR', NULL, '45.143.81.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:122.0) Gecko/20100101 Firefox/122.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHFjWXJTZnB0dmxtMUJDZEtSZ3FzR1JuWmdVZkxQUHAxejQybFpKTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1731209250),
	('GodNKBMCLMaHpeHjQvOUhqsa4vpdQ7LEWkFBP5U1', NULL, '140.213.5.145', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/26.0 Chrome/122.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHE3VkxveTBWOFlOUGRwNHh5UWsxZkZINW9lZGRzNTNRUndMWU5vQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDI6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljL3BhZ2UtY29udGFjdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1731200508),
	('HID2Y6kxbLD4KMtUoT1TgCX1RmfBYQWZwf5Fpz2b', NULL, '79.117.222.86', 'Mozilla/5.0 (Linux; Android 4.4.2; Nexus 4 Build/KOT49H) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/34.0.1847.114 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2hJOGdKUFcySlRxN2ZVQmdYNWNBdThSaVdTb0tXM0YxZ0RqZTBkVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1731209111),
	('J9hxWmmNlB5OszqhwBTUVhlm3KhtkOhlR25Iwq0F', 1, '116.254.97.18', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:132.0) Gecko/20100101 Firefox/132.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiY3NwdWJLZDlCdlh4MmVGSGtEOFJiTGs0aExadjhLNHR2NUoxUExKaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDA6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljL3Byb2NlZWRpbmciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1731196803),
	('rAbYiq1edg04yRJLnqC3ACcjdRkZlfAiGovXMnK6', NULL, '182.4.133.248', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjlpYWo0RmhGdG10a0U3Y2l6blVtbnNleFBSUE9Ma3E2ZExYVmlZTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1731195373),
	('UsbfZAhHzNKJNe5N2odMi35uZIkzZeaBz3UMGOAv', NULL, '91.201.115.174', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDBVcXRSV1dPTEJ6QlY3a1o1NFZpSXJkdmc4bGJMZzJtVUNScFNLViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTQ6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljL3BhZ2UtcHJvY2VlZGluZy1kZXRhaWwvMyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1731202361),
	('vhu6O6lvZcQTcEGXNdoNLsvbggXJUGkXaQQgPSwc', NULL, '217.113.194.79', 'Mozilla/5.0 (compatible; Barkrowler/0.9; +https://babbar.tech/crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkZxVGVpeEh6R2lOSTdRZ3d2ZWZjamxHVTVnRUs2YjRxWUlUTENGOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1731200448),
	('vY8J6LtfRy6DEGQqI9VcAJLd5Crs3l8EQ9hwQWMS', NULL, '180.251.146.192', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWw5WXgyTk1icXJUTkRDbU9DVm5ROWRPNUttRnNUdms4VWNBNGZiQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljL3BhZ2UtbmV3cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1731209837),
	('Z7xMqS1SaPVScADHtqbqhloGbWvyDiC57zhJ4LGz', NULL, '66.249.79.33', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWtkN3huM25MMzU5clVHcWJLMjM2ZHVIblpnc2tVVGhBT2ZQeUU5eSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vdGVyYXNrYW1wdXMuaWQvcHVibGljIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1731196595);

-- membuang struktur untuk table db_teras_kampus.settings
CREATE TABLE IF NOT EXISTS `settings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `application_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_application_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `small_icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `large_icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `background_login` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `background_sidebar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gmaps_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `running_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsapp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.settings: ~1 rows (lebih kurang)
INSERT INTO `settings` (`id`, `application_name`, `short_application_name`, `small_icon`, `large_icon`, `background_login`, `background_sidebar`, `gmaps_key`, `running_text`, `office_name`, `email`, `phone`, `whatsapp`, `address`, `created_at`, `updated_at`) VALUES
	(1, 'Teras Kampus', 'Teras Kampus', '11729215979.png', '21729215979.png', '31729215979.jpg', NULL, NULL, NULL, NULL, NULL, NULL, 'https://wa.me/08114038411', 'Antero Hamra Komp Street. River View Shophouse Block A Number 3. Bende Village. Kadia District. Kendari City. Southeast Sulawesi Province. Indonesia', NULL, '2024-12-25 05:58:03');

-- membuang struktur untuk table db_teras_kampus.sliders
CREATE TABLE IF NOT EXISTS `sliders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.sliders: ~0 rows (lebih kurang)
INSERT INTO `sliders` (`id`, `image`, `created_at`, `updated_at`) VALUES
	(2, '1729609529.jpg', '2024-10-17 18:13:59', '2024-10-22 08:05:29');

-- membuang struktur untuk table db_teras_kampus.supporteds
CREATE TABLE IF NOT EXISTS `supporteds` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.supporteds: ~0 rows (lebih kurang)
INSERT INTO `supporteds` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
	(3, 'USN Kolaka', '1729642752.png', '2024-10-22 17:19:12', '2024-10-22 17:19:12');

-- membuang struktur untuk table db_teras_kampus.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_id` int DEFAULT NULL,
  `photo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Non Active') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.users: ~0 rows (lebih kurang)
INSERT INTO `users` (`id`, `name`, `email`, `address`, `phone`, `email_verified_at`, `password`, `remember_token`, `group_id`, `photo`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'administrator', 'administrator@gmail.com', '', '', NULL, '$2y$12$64UzfFoVmJw6jnJvszH60e5HhJ.oASsqkfTWNBdxUrV4tQC/O/zl6', NULL, 1, '1729216505.png', 'Active', '2024-10-06 19:14:16', '2024-10-19 14:53:14'),
	(3, 'adri', 'adri.saputra.ibrahim@gmail.com', 'BTN Permata Anawai Blok D6 No 12', '082259504093', NULL, '$2y$10$T61i1EgzOeFnPd8HbhLDJeUKO5gLP7omCfLsUNDx/xuZ5gICnAsIO', NULL, 2, NULL, 'Active', '2024-12-30 04:45:16', '2024-12-30 04:45:16');

-- membuang struktur untuk table db_teras_kampus.workshops
CREATE TABLE IF NOT EXISTS `workshops` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `desc` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `workshops_user_id_foreign` (`user_id`),
  CONSTRAINT `workshops_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_teras_kampus.workshops: ~0 rows (lebih kurang)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
