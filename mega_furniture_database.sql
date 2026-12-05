-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2026 at 06:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `my-ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `created_at`, `updated_at`, `name`) VALUES
(4, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Office Furniture'),
(5, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Computer Equipment'),
(6, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Office Machines'),
(7, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Office Appliances'),
(8, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Office Supplies'),
(9, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Safety and Security'),
(10, '2026-12-05 00:23:04', '2026-12-05 00:23:04', 'Networking Equipment');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_05_071730_create_categories_table', 1),
(5, '2026_12_05_071741_create_products_table', 1),
(6, '2026_12_05_072800_create_categories_table', 2),
(7, '2026_12_05_072836_create_products_table', 2),
(8, '2026_12_05_073125_add_fields_to_categories_and_products_tables', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `created_at`, `updated_at`, `category_id`, `name`, `description`, `price`, `stock`, `image`) VALUES
(4, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Ergonomic Office Chair', 'Ergonomic Office Chair', 4500.00, 10, 'Ergonomic Office Chair.jpg'),
(5, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Executive Office Desk', 'Executive Office Desk', 8500.00, 5, 'Executive Office Desk.jpg'),
(6, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Computer Table', 'Computer Table', 3500.00, 10, 'Computer Table.jpg'),
(7, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'L-Shaped Office Desk', 'L-Shaped Office Desk', 9500.00, 5, 'L-Shaped Office Desk.jpg'),
(8, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Bookshelf', 'Bookshelf', 4000.00, 8, 'Bookshelf.jpg'),
(9, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Waiting Area Sofa (2-Seater)', 'Waiting Area Sofa (2-Seater)', 12000.00, 3, 'Waiting Area Sofa (2-Seater).jpg'),
(10, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Conference Room Chair', 'Conference Room Chair', 2800.00, 15, 'Conference Room Chair.jpg'),
(11, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 4, 'Steel Filing Cabinet (4-Drawer)', 'Steel Filing Cabinet (4-Drawer)', 6500.00, 5, 'Steel Filing Cabinet (4-Drawer).jpg'),
(12, '2026-12-05 00:24:42', '2026-12-05 01:24:49', 4, 'Desktop Computer', 'Desktop Computer', 28000.00, 5, 'Desktop Computer.jpg'),
(13, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 5, 'Laptop Computer', 'Laptop Computer', 35000.00, 5, 'Laptop Computer.jpg'),
(14, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 5, 'Computer Monitor (24-inch)', 'Computer Monitor (24-inch)', 6500.00, 10, 'Computer Monitor (24-inch).jpg'),
(15, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 5, 'Computer Mouse', 'Computer Mouse', 450.00, 20, 'Computer Mouse.jpg'),
(16, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 5, 'Keyboard', 'Keyboard', 700.00, 20, 'Keyboard.jpg'),
(17, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 6, 'All-in-One Printer', 'All-in-One Printer', 8500.00, 8, 'All-in-One Printer.jpg'),
(18, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 6, 'Photocopier Machine', 'Photocopier Machine', 45000.00, 3, 'Photocopier Machine.jpg'),
(19, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 6, 'Paper Shredder', 'Paper Shredder', 5500.00, 5, 'Paper Shredder.jpg'),
(20, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 7, 'Electric Stand Fan', 'Electric Stand Fan', 1800.00, 10, 'Electric Stand Fan.jpg'),
(21, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 7, 'Air Purifier', 'Air Purifier', 6500.00, 5, 'Air Purifier.jpg'),
(22, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 7, 'Water Dispenser', 'Water Dispenser', 4500.00, 5, 'Water Dispenser.jpg'),
(23, '2026-12-05 00:24:42', '2026-12-05 01:24:49', 4, 'Desk Organizer', 'Desk Organizer', 350.00, 20, 'Desk Organizer.jpg'),
(24, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 8, 'Document Holder', 'Document Holder', 250.00, 20, 'Document Holder.jpg'),
(25, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 9, 'CCTV Camera', 'CCTV Camera', 2500.00, 10, 'CCTV Camera.jpg'),
(26, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 9, 'Fire Extinguisher (10 lbs.)', 'Fire Extinguisher (10 lbs.)', 1800.00, 10, 'Fire Extinguisher (10 lbs.).jpg'),
(27, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 10, 'Wireless Router', 'Wireless Router', 1800.00, 10, 'Wireless Router.jpg'),
(28, '2026-12-05 00:24:42', '2026-12-05 00:24:42', 10, 'Network Switch (24-Port)', 'Network Switch (24-Port)', 5500.00, 5, 'Network Switch (24-Port).webp'),
(29, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 8, 'AVR (Automatic Voltage Regulator)', 'AVR (Automatic Voltage Regulator)', 350.00, 10, 'AVR (Automatic Voltage Regulator).jpg'),
(30, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 7, 'Automatic Coffee Maker', 'Automatic Coffee Maker', 1800.00, 10, 'Automatic Coffee Maker.jpg'),
(31, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 6, 'Barcode Scanner', 'Barcode Scanner', 3000.00, 10, 'Barcode Scanner.jpg'),
(32, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 6, 'Binding Machine', 'Binding Machine', 3000.00, 10, 'Binding Machine.jpg'),
(33, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 9, 'Biometric Time Attendance Machine', 'Biometric Time Attendance Machine', 1500.00, 10, 'Biometric Time Attendance Machine.jpg'),
(34, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 10, 'Cable Management Organizer', 'Cable Management Organizer', 1800.00, 10, 'Cable Management Organizer.jpg'),
(35, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 4, 'Calculator (Desktop)', 'Calculator (Desktop)', 3500.00, 10, 'Calculator (Desktop).jpg'),
(36, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 6, 'Cash Counting Machine', 'Cash Counting Machine', 3000.00, 10, 'Cash Counting Machine.jpg'),
(37, '2026-12-05 01:24:48', '2026-12-05 01:24:48', 4, 'Coat Rack', 'Coat Rack', 3500.00, 10, 'Coat Rack.jpg'),
(38, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Conference Speakerphone', 'Conference Speakerphone', 2500.00, 10, 'Conference Speakerphone.jpg'),
(39, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Conference Table (10-Seater)', 'Conference Table (10-Seater)', 3500.00, 10, 'Conference Table (10-Seater).jpg'),
(40, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Conference Table (6-Seater)', 'Conference Table (6-Seater)', 3500.00, 10, 'Conference Table (6-Seater).jpg'),
(41, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Desktop Speakers', 'Desktop Speakers', 3500.00, 10, 'Desktop Speakers.jpg'),
(42, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Digital Voice Recorder', 'Digital Voice Recorder', 350.00, 10, 'Digital Voice Recorder.jpg'),
(43, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Digital Wall Clock', 'Digital Wall Clock', 350.00, 10, 'Digital Wall Clock.jpg'),
(44, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Document Scanner', 'Document Scanner', 3000.00, 10, 'Document Scanner.jpg'),
(45, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Electric Desk Fan', 'Electric Desk Fan', 3500.00, 10, 'Electric Desk Fan.jpg'),
(46, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'Electric Hand Dryer', 'Electric Hand Dryer', 1800.00, 10, 'Electric Hand Dryer.jpg'),
(47, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'Electric Kettle', 'Electric Kettle', 1800.00, 10, 'Electric Kettle.jpg'),
(48, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Electric Stapler', 'Electric Stapler', 3000.00, 10, 'Electric Stapler.jpg'),
(49, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 9, 'Emergency Light', 'Emergency Light', 1500.00, 10, 'Emergency Light.jpg'),
(50, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Executive Office Chair', 'Executive Office Chair', 3500.00, 10, 'Executive Office Chair.jpg'),
(51, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Extension Cord (6-Gang)', 'Extension Cord (6-Gang)', 350.00, 10, 'Extension Cord (6-Gang).jpg'),
(52, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'External Hard Drive (1TB)', 'External Hard Drive (1TB)', 2500.00, 10, 'External Hard Drive (1TB).jpg'),
(53, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Fax Machine', 'Fax Machine', 3000.00, 10, 'Fax Machine.jpg'),
(54, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 9, 'First Aid Kit', 'First Aid Kit', 1500.00, 10, 'First Aid Kit.jpg'),
(55, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Folding Office Table', 'Folding Office Table', 3500.00, 10, 'Folding Office Table.jpg'),
(56, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Footrest for Office Chair', 'Footrest for Office Chair', 3500.00, 10, 'Footrest for Office Chair.jpg'),
(57, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Headset with Microphone', 'Headset with Microphone', 2500.00, 10, 'Headset with Microphone.jpg'),
(58, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'High-Back Office Chair', 'High-Back Office Chair', 3500.00, 10, 'High-Back Office Chair.jpg'),
(59, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'LED Ceiling Light', 'LED Ceiling Light', 1800.00, 10, 'LED Ceiling Light.jpg'),
(60, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Laminating Machine', 'Laminating Machine', 3000.00, 10, 'Laminating Machine.jpg'),
(61, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Laptop Stand', 'Laptop Stand', 2500.00, 10, 'Laptop Stand.jpg'),
(62, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Laser Printer', 'Laser Printer', 3000.00, 10, 'Laser Printer.jpg'),
(63, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Lateral Filing Cabinet', 'Lateral Filing Cabinet', 3500.00, 10, 'Lateral Filing Cabinet.jpg'),
(64, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Managerial Chair', 'Managerial Chair', 3500.00, 10, 'Managerial Chair.jpg'),
(65, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Mesh Office Chair', 'Mesh Office Chair', 3500.00, 10, 'Mesh Office Chair.jpg'),
(66, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'Microwave Oven', 'Microwave Oven', 1800.00, 10, 'Microwave Oven.jpg'),
(67, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Mobile Pedestal Cabinet', 'Mobile Pedestal Cabinet', 3500.00, 10, 'Mobile Pedestal Cabinet.jpg'),
(68, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Monitor Stand', 'Monitor Stand', 2500.00, 10, 'Monitor Stand.jpg'),
(69, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Office Coffee Table', 'Office Coffee Table', 3500.00, 10, 'Office Coffee Table.jpg'),
(70, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 9, 'Office Safe Box', 'Office Safe Box', 1500.00, 10, 'Office Safe Box.jpg'),
(71, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Office Side Table', 'Office Side Table', 3500.00, 10, 'Office Side Table.jpg'),
(72, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Office Staff Desk', 'Office Staff Desk', 3500.00, 10, 'Office Staff Desk.jpg'),
(73, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Office Storage Cabinet', 'Office Storage Cabinet', 3500.00, 10, 'Office Storage Cabinet.jpg'),
(74, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Office Waste Bin', 'Office Waste Bin', 350.00, 10, 'Office Waste Bin.jpg'),
(75, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Office Workstation', 'Office Workstation', 3500.00, 10, 'Office Workstation.jpg'),
(76, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Paper Puncher', 'Paper Puncher', 3000.00, 10, 'Paper Puncher.jpg'),
(77, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Paper Tray Organizer', 'Paper Tray Organizer', 350.00, 10, 'Paper Tray Organizer.jpg'),
(78, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Plastic Office Chair', 'Plastic Office Chair', 3500.00, 10, 'Plastic Office Chair.jpg'),
(79, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Portable Dehumidifier', 'Portable Dehumidifier', 3500.00, 10, 'Portable Dehumidifier.jpg'),
(80, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Printer (Ink Tank)', 'Printer (Ink Tank)', 3000.00, 10, 'Printer (Ink Tank).jpg'),
(81, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Projector Screen', 'Projector Screen', 2500.00, 10, 'Projector Screen.jpg'),
(82, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Projector', 'Projector', 2500.00, 10, 'Projector.jpg'),
(83, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Reception Desk', 'Reception Desk', 3500.00, 10, 'Reception Desk.jpg'),
(84, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'Refrigerator (7 cu. ft.)', 'Refrigerator (7 cu. ft.)', 1800.00, 10, 'Refrigerator (7 cu. ft.).jpg'),
(85, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Sliding Glass Door Cabinet', 'Sliding Glass Door Cabinet', 3500.00, 10, 'Sliding Glass Door Cabinet.jpg'),
(86, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'Split-Type Air Conditioner (1HP)', 'Split-Type Air Conditioner (1HP)', 1800.00, 10, 'Split-Type Air Conditioner (1HP).jpg'),
(87, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Staff Office Chair', 'Staff Office Chair', 3500.00, 10, 'Staff Office Chair.jpg'),
(88, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 6, 'Stapler (Heavy Duty)', 'Stapler (Heavy Duty)', 3000.00, 10, 'Stapler (Heavy Duty).jpg'),
(89, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Steel Filing Cabinet (2-Drawer)', 'Steel Filing Cabinet (2-Drawer)', 3500.00, 10, 'Steel Filing Cabinet (2-Drawer).jpg'),
(90, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Steel Locker Cabinet', 'Steel Locker Cabinet', 3500.00, 10, 'Steel Locker Cabinet.jpg'),
(91, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Surge Protector', 'Surge Protector', 350.00, 10, 'Surge Protector.jpg'),
(92, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Television (43-inch)', 'Television (43-inch)', 350.00, 10, 'Television (43-inch).jpg'),
(93, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'UPS (Uninterruptible Power Supply)', 'UPS (Uninterruptible Power Supply)', 2500.00, 10, 'UPS (Uninterruptible Power Supply).jpg'),
(94, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'USB Flash Drive (64GB)', 'USB Flash Drive (64GB)', 2500.00, 10, 'USB Flash Drive (64GB).jpg'),
(95, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 4, 'Visitor Chair', 'Visitor Chair', 3500.00, 10, 'Visitor Chair.jpg'),
(96, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 5, 'Webcam', 'Webcam', 2500.00, 10, 'Webcam.jpg'),
(97, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 8, 'Whiteboard (4 x 6 ft.)', 'Whiteboard (4 x 6 ft.)', 350.00, 10, 'Whiteboard (4 x 6 ft.).jpg'),
(98, '2026-12-05 01:24:49', '2026-12-05 01:24:49', 7, 'Window-Type Air Conditioner (1HP)', 'Window-Type Air Conditioner (1HP)', 1800.00, 10, 'Window-Type Air Conditioner (1HP).jpg'),
(99, '2026-12-05 07:08:47', '2026-12-05 07:08:47', 4, 'Office Banquette Seating', 'office', 13300.00, 16, 'products/qZ60gvLut5UrrzBGuD3Q4CfugHhBYLA2w4lnetHY.jpg'),
(100, '2026-12-05 07:28:12', '2026-12-05 07:28:12', 8, 'Archival Storage Box', 'Specialized Office Supplies', 800.00, 14, 'products/bbKzrWsEVNTSD86axAFOA34eMtxrQZBM8nXWeaip.jpg'),
(101, '2026-12-05 07:32:48', '2026-12-05 07:32:48', 7, 'USB-C Docking Station', 'Office Technology', 1700.00, 9, 'products/AsAvcxroG70xAqOjiC6diDYTu39NanpaDHrKrxzL.jpg'),
(102, '2026-12-05 07:35:26', '2026-12-05 07:35:26', 7, 'Digital Signature Pad', 'Office Technology', 1400.00, 10, 'products/4i9ESYyRTVoxJnV7CRRJ6Mi3B8CKu5tx1Z5nKyJC.jpg'),
(103, '2026-12-05 07:38:53', '2026-12-05 07:38:53', 9, 'ric Door ABiometccess Reader', 'specialized products', 28000.00, 10, 'products/bmiza2rRvCjWTHWXOba2AxkbDlB59gX6EX3uSZbZ.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('iflMgvOUrHyeBYJWgu8xmSqKz8967gySjcC3c4Fo', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiU0ZralBsY1lScHhqQU1NTHpjODRHYXNSUDFLRWo4djlKYWdlSDBuaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWN0cyI7czo1OiJyb3V0ZSI7czoxNDoicHJvZHVjdHMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjQ6ImNhcnQiO2E6Mzp7aTozODthOjQ6e3M6NDoibmFtZSI7czoyMzoiQ29uZmVyZW5jZSBTcGVha2VycGhvbmUiO3M6NToicHJpY2UiO3M6NzoiMjUwMC4wMCI7czo1OiJpbWFnZSI7czoyNzoiQ29uZmVyZW5jZSBTcGVha2VycGhvbmUuanBnIjtzOjg6InF1YW50aXR5IjtzOjE6IjEiO31pOjEwMjthOjQ6e3M6NDoibmFtZSI7czoyMToiRGlnaXRhbCBTaWduYXR1cmUgUGFkIjtzOjU6InByaWNlIjtzOjc6IjE0MDAuMDAiO3M6NToiaW1hZ2UiO3M6NTM6InByb2R1Y3RzLzRpOUVTWXlSVFZveEpuVjdDUlJKNk1pM0I4Q0t1NXR4MVo1bkt5SkMuanBnIjtzOjg6InF1YW50aXR5IjtpOjE7fWk6MTAzO2E6NDp7czo0OiJuYW1lIjtzOjI4OiJyaWMgRG9vciBBQmlvbWV0Y2Nlc3MgUmVhZGVyIjtzOjU6InByaWNlIjtzOjg6IjI4MDAwLjAwIjtzOjU6ImltYWdlIjtzOjUzOiJwcm9kdWN0cy9ibWl6YTJyUnZDaldUSFdYT2JhMkF4a2JEbEI1OWdYNkVYM3VTWmJaLmpwZyI7czo4OiJxdWFudGl0eSI7aTozO319fQ==', 1796488427);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
