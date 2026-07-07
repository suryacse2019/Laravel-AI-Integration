-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 07, 2026 at 08:26 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.3.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `demo_ai`
--

-- --------------------------------------------------------

--
-- Table structure for table `agent_conversations`
--

CREATE TABLE `agent_conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agent_conversations`
--

INSERT INTO `agent_conversations` (`id`, `user_id`, `title`, `created_at`, `updated_at`) VALUES
(5, 1, 'hello', '2026-07-07 02:15:01', '2026-07-07 02:15:01'),
(6, 1, 'category Electronics product has the lowest price?', '2026-07-07 02:16:33', '2026-07-07 02:16:33'),
(7, 1, 'Which product has the lowest price?', '2026-07-07 02:29:35', '2026-07-07 02:29:35'),
(8, 1, 'Electronics category', '2026-07-07 02:29:54', '2026-07-07 02:29:54');

-- --------------------------------------------------------

--
-- Table structure for table `agent_conversation_messages`
--

CREATE TABLE `agent_conversation_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` varchar(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `agent` varchar(255) DEFAULT NULL,
  `role` varchar(25) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `tool_calls` text DEFAULT NULL,
  `tool_results` text DEFAULT NULL,
  `usage` text DEFAULT NULL,
  `meta` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agent_conversation_messages`
--

INSERT INTO `agent_conversation_messages` (`id`, `conversation_id`, `user_id`, `agent`, `role`, `content`, `attachments`, `tool_calls`, `tool_results`, `usage`, `meta`, `created_at`, `updated_at`) VALUES
(1, '5', 1, NULL, 'user', 'hello', NULL, NULL, NULL, NULL, NULL, '2026-07-07 02:15:01', '2026-07-07 02:15:01'),
(2, '5', 1, NULL, 'agent', 'Hello! How can I help you today?', NULL, NULL, NULL, NULL, NULL, '2026-07-07 02:15:02', '2026-07-07 02:15:02'),
(3, '6', 1, NULL, 'user', 'category Electronics product has the lowest price?', NULL, NULL, NULL, NULL, NULL, '2026-07-07 02:16:33', '2026-07-07 02:16:33'),
(4, '7', 1, NULL, 'user', 'Which product has the lowest price?', NULL, NULL, NULL, NULL, NULL, '2026-07-07 02:29:35', '2026-07-07 02:29:35'),
(5, '7', 1, NULL, 'agent', 'I can\'t tell you which product has the lowest price. I can search for products by category, keyword and price range.', NULL, NULL, NULL, NULL, NULL, '2026-07-07 02:29:38', '2026-07-07 02:29:38'),
(6, '8', 1, NULL, 'user', 'Electronics category', NULL, NULL, NULL, NULL, NULL, '2026-07-07 02:29:54', '2026-07-07 02:29:54'),
(7, '8', 1, NULL, 'agent', 'Here are the products in the Electronics category:\n\n*   Wireless Mouse (SKU-00001) - 799.00\n*   Mechanical Keyboard (SKU-00002) - 2499.00\n*   USB-C Charging Cable (SKU-00003) - 249.00\n*   27-inch 4K Monitor (SKU-00004) - 18999.00\n*   Bluetooth Headphones (SKU-00005) - 3499.00\n*   Webcam 1080p (SKU-00007) - 1899.00\n*   Wireless Charger Pad (SKU-00013) - 1199.00\n*   Portable Bluetooth Speaker (SKU-00017) - 2999.00', NULL, '{\"name\":null}', '[{\"id\":1,\"name\":\"Wireless Mouse\",\"category\":\"Electronics\",\"price\":\"799.00\",\"stock\":120,\"sku\":\"SKU-00001\"},{\"id\":2,\"name\":\"Mechanical Keyboard\",\"category\":\"Electronics\",\"price\":\"2499.00\",\"stock\":60,\"sku\":\"SKU-00002\"},{\"id\":3,\"name\":\"USB-C Charging Cable\",\"category\":\"Electronics\",\"price\":\"249.00\",\"stock\":300,\"sku\":\"SKU-00003\"},{\"id\":4,\"name\":\"27-inch 4K Monitor\",\"category\":\"Electronics\",\"price\":\"18999.00\",\"stock\":25,\"sku\":\"SKU-00004\"},{\"id\":5,\"name\":\"Bluetooth Headphones\",\"category\":\"Electronics\",\"price\":\"3499.00\",\"stock\":80,\"sku\":\"SKU-00005\"},{\"id\":7,\"name\":\"Webcam 1080p\",\"category\":\"Electronics\",\"price\":\"1899.00\",\"stock\":45,\"sku\":\"SKU-00007\"},{\"id\":13,\"name\":\"Wireless Charger Pad\",\"category\":\"Electronics\",\"price\":\"1199.00\",\"stock\":110,\"sku\":\"SKU-00013\"},{\"id\":17,\"name\":\"Portable Bluetooth Speaker\",\"category\":\"Electronics\",\"price\":\"2999.00\",\"stock\":65,\"sku\":\"SKU-00017\"}]', NULL, NULL, '2026-07-07 02:29:59', '2026-07-07 02:29:59');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(4, '2026_07_06_123311_create_agent_conversations_table', 1),
(5, '2026_07_07_060703_create_products_table', 1);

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
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `sku` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `description`, `category`, `price`, `stock`, `sku`, `image`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Wireless Mouse', 'wireless-mouse', 'High quality wireless mouse for everyday use.', 'Electronics', 799.00, 120, 'SKU-00001', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(2, 'Mechanical Keyboard', 'mechanical-keyboard', 'High quality mechanical keyboard for everyday use.', 'Electronics', 2499.00, 60, 'SKU-00002', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(3, 'USB-C Charging Cable', 'usb-c-charging-cable', 'High quality usb-c charging cable for everyday use.', 'Electronics', 249.00, 300, 'SKU-00003', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(4, '27-inch 4K Monitor', '27-inch-4k-monitor', 'High quality 27-inch 4k monitor for everyday use.', 'Electronics', 18999.00, 25, 'SKU-00004', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(5, 'Bluetooth Headphones', 'bluetooth-headphones', 'High quality bluetooth headphones for everyday use.', 'Electronics', 3499.00, 80, 'SKU-00005', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(6, 'Laptop Stand', 'laptop-stand', 'High quality laptop stand for everyday use.', 'Accessories', 999.00, 150, 'SKU-00006', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(7, 'Webcam 1080p', 'webcam-1080p', 'High quality webcam 1080p for everyday use.', 'Electronics', 1899.00, 45, 'SKU-00007', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(8, 'Portable SSD 1TB', 'portable-ssd-1tb', 'High quality portable ssd 1tb for everyday use.', 'Storage', 6999.00, 40, 'SKU-00008', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(9, 'Smartphone Tripod', 'smartphone-tripod', 'High quality smartphone tripod for everyday use.', 'Accessories', 599.00, 200, 'SKU-00009', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(10, 'Gaming Chair', 'gaming-chair', 'High quality gaming chair for everyday use.', 'Furniture', 12999.00, 15, 'SKU-00010', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(11, 'Office Desk Lamp', 'office-desk-lamp', 'High quality office desk lamp for everyday use.', 'Furniture', 899.00, 90, 'SKU-00011', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(12, 'Notebook Cooling Pad', 'notebook-cooling-pad', 'High quality notebook cooling pad for everyday use.', 'Accessories', 1299.00, 70, 'SKU-00012', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(13, 'Wireless Charger Pad', 'wireless-charger-pad', 'High quality wireless charger pad for everyday use.', 'Electronics', 1199.00, 110, 'SKU-00013', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(14, 'Smart Watch', 'smart-watch', 'High quality smart watch for everyday use.', 'Wearables', 5999.00, 55, 'SKU-00014', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(15, 'Fitness Tracker Band', 'fitness-tracker-band', 'High quality fitness tracker band for everyday use.', 'Wearables', 1999.00, 130, 'SKU-00015', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(16, 'External Hard Drive 2TB', 'external-hard-drive-2tb', 'High quality external hard drive 2tb for everyday use.', 'Storage', 5499.00, 35, 'SKU-00016', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(17, 'Portable Bluetooth Speaker', 'portable-bluetooth-speaker', 'High quality portable bluetooth speaker for everyday use.', 'Electronics', 2999.00, 65, 'SKU-00017', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(18, 'Ergonomic Office Chair', 'ergonomic-office-chair', 'High quality ergonomic office chair for everyday use.', 'Furniture', 15999.00, 20, 'SKU-00018', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(19, 'HDMI Cable 2m', 'hdmi-cable-2m', 'High quality hdmi cable 2m for everyday use.', 'Accessories', 349.00, 250, 'SKU-00019', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23'),
(20, 'Laptop Backpack', 'laptop-backpack', 'High quality laptop backpack for everyday use.', 'Accessories', 1799.00, 100, 'SKU-00020', NULL, 1, '2026-07-07 02:05:23', '2026-07-07 02:05:23');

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
-- Indexes for table `agent_conversations`
--
ALTER TABLE `agent_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agent_conversations_user_id_updated_at_index` (`user_id`,`updated_at`);

--
-- Indexes for table `agent_conversation_messages`
--
ALTER TABLE `agent_conversation_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversation_index` (`conversation_id`,`user_id`,`updated_at`),
  ADD KEY `agent_conversation_messages_user_id_index` (`user_id`),
  ADD KEY `agent_conversation_messages_conversation_id_index` (`conversation_id`);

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
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`);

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
-- AUTO_INCREMENT for table `agent_conversations`
--
ALTER TABLE `agent_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `agent_conversation_messages`
--
ALTER TABLE `agent_conversation_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
