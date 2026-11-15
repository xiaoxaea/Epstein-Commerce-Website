-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 14, 2026 at 08:53 AM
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
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `delivery_address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL DEFAULT 'Cash on Delivery',
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `full_name`, `phone`, `delivery_address`, `payment_method`, `total_amount`, `status`, `created_at`) VALUES
(1, 1, 'Juan Dela Cruz', '09171234567', '123 Test Street, Barangay San Isidro, Antipolo City, Rizal', 'Cash on Delivery', 1998.00, 'Cancelled', '2026-10-23 02:20:02'),
(2, 1, 'Test Buyer', '124124', 'sadfsafd', 'Cash on Delivery', 1499.00, 'Cancelled', '2026-10-23 02:22:45'),
(3, 3, 'sfajskf', '09478803011', 'Purok Tagumpay / & BRGY. Bagong Nayon\r\n1870', 'Cash on Delivery', 998.00, 'Pending', '2026-10-24 05:51:18'),
(4, 1, 'Profile user', 's', 's', 'Cash on Delivery', 499.00, 'Pending', '2026-11-03 10:47:45'),
(5, 6, 'buyer12', '409235098235', 'among us street', 'Cash on Delivery', 19999.00, 'Processing', '2026-11-14 06:25:04'),
(6, 6, 'buyer12', '409235098235', 'among us street', 'Cash on Delivery', 19999.00, 'Delivered', '2026-11-14 06:54:55'),
(7, 6, 'buyer121', '409235098235', 'among us street', 'Cash on Delivery', 19999.00, 'Processing', '2026-11-14 07:22:08');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `product_name` varchar(150) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `price`, `subtotal`) VALUES
(1, 1, 1, 'Wireless Mouse', 1, 499.00, 499.00),
(2, 1, 2, 'Mechanical Keyboard', 1, 1499.00, 1499.00),
(3, 2, 2, 'Mechanical Keyboard', 1, 1499.00, 1499.00),
(4, 3, 1, 'Wireless Mouse', 2, 499.00, 998.00),
(5, 4, 1, 'Wireless Mouse', 1, 499.00, 499.00),
(6, 5, 7, 'realme 11 Pro 5G (8GB RAM + 256GB storage)', 1, 19999.00, 19999.00),
(7, 6, 7, 'realme 11 Pro 5G (8GB RAM + 256GB storage)', 1, 19999.00, 19999.00),
(8, 7, 7, 'realme 11 Pro 5G (8GB RAM + 256GB storage)', 1, 19999.00, 19999.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `price`, `image`, `stock`, `created_at`) VALUES
(1, NULL, 'Wireless Mouse', 'A comfortable wireless mouse for everyday computing.', 499.00, NULL, 11, '2026-10-23 02:03:08'),
(2, NULL, 'Mechanical Keyboard', 'A mechanical keyboard designed for typing and gaming.', 1499.00, NULL, 8, '2026-10-23 02:03:08'),
(3, NULL, 'USB-C Hub', 'A compact USB-C hub for connecting additional devices.', 899.00, NULL, 20, '2026-10-23 02:03:08'),
(4, NULL, 'Bluetooth Headphones', 'Wireless headphones for music, entertainment, and calls.', 1299.00, NULL, 8, '2026-10-23 02:03:08'),
(5, NULL, 'Portable SSD', 'A portable solid-state drive for storing and transferring files.', 2499.00, NULL, 5, '2026-10-23 02:03:08'),
(6, NULL, 'Webcam', 'A webcam for online meetings, classes, and video calls.', 999.00, NULL, 12, '2026-10-23 02:03:08'),
(7, 5, 'realme 11 Pro 5G (8GB RAM + 256GB storage)', 'Key Highlights:\r\n• Display: 6.7\" 120Hz Curved AMOLED Screen (Super smooth & vibrant)\r\n• Camera: 100MP OIS ProLight Camera (Crisp photos & steady videos)\r\n• Performance: MediaTek Dimensity 7050 5G Processor (Great for daily multitasking & gaming)\r\n• Battery & Charging: 5,000mAh Battery with 67W SUPERVOOC Fast Charging\r\n• Design: Luxury vegan leather finish (or matte finish if Astral Black)\r\nCondition & Details:\r\n• Cosmetics: [e.g., 9.5/10 – No dents, minimal hairline scratches from case]\r\n• Functionality: 100% working (Fingerprint scanner, speakers, cameras, and buttons all tested)\r\n• History: Never opened, never repaired, no hidden issues. Openline to all networks.\r\n• RFS (Reason for Selling): [e.g., Upgraded to a new phone / Extra phone]\r\nInclusions:\r\n• Unit itself\r\n• Original 67W SUPERVOOC Charger & Cable\r\n• Original Box & Manuals\r\n• Freebies: [e.g., Extra phone case / Tempered glass installed]\r\nTransaction Terms:\r\n• Meetup around [Insert Preferred Meetup Spots, e.g., SM Masinag, Robinsons Antipolo, LRT-2] so you can test the unit thoroughly.\r\n• Delivery via Lalamove / Grab at buyer\'s expense (payment first / via video call verification).', 19999.00, 'seller/uploads/4fa804c74d69380736ad998eae190fe6.jpg', 48, '2026-11-14 06:00:12');

-- --------------------------------------------------------

--
-- Table structure for table `product_comments`
--

CREATE TABLE `product_comments` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_comments`
--

INSERT INTO `product_comments` (`id`, `product_id`, `user_id`, `comment`, `created_at`) VALUES
(1, 2, 2, 'Very good product 👍', '2026-11-01 11:10:33'),
(2, 2, 1, 'Very bad product 😡', '2026-11-13 11:37:38'),
(3, 7, 6, 'very good product 👍', '2026-11-14 06:45:28');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('buyer','seller') NOT NULL DEFAULT 'buyer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `profile_picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`, `profile_picture`) VALUES
(1, 'user', 'buyer@example.com', '$2y$10$pNiq8ehgNtMF0sFa94iGjeUo9Jny5fAWlviilrJn6KSHGNrnQFj/S', 'buyer', '2026-10-23 01:20:34', 'uploads/profile-pictures/7e34cd2375eac31493e9cf2aa8f920e3.jpg'),
(2, 'Steadfast_shopper123', 'profile@gmail.com', '$2y$10$XBnJKxyollaSpxMcdVRqMu3AUvD0IcfhTPYGrz34HbE/6N9x7vKie', 'buyer', '2026-10-23 14:58:22', 'uploads/profile-pictures/aabca28960aec8563ac612e2f83f5d11.jpg'),
(3, 'jeremy', 'tite@gmail.com', '$2y$10$MUTPeSqH7kh8jj60Czi3.OzVi2plffsz4YZWEJ.nxPBgbidNRW3Cq', 'buyer', '2026-10-24 05:48:27', 'uploads/profile-pictures/1a01495a062480c642427ab171678637.jpg'),
(4, 'seller1', 'seller@gmail.com', '$2y$10$pswx81cQPg30OkszI0taTedkeGkARtDmYOp5ojyh6xSQP/anqqoVa', 'seller', '2026-11-14 05:30:21', NULL),
(5, 'seller12', 'seller12@gmail.com', '$2y$10$Hm3RRsRVzyA9eE2Yb1iPSekzpE5DOkgF82wGLOUCMmWRDDA6yyUme', 'seller', '2026-11-14 05:50:47', NULL),
(6, 'buyer121', 'buyer12@gmail.com', '$2y$10$sjBo8.8INCN.VgFzxe4CTONSNH5b/VilqHUIYt7adc1SWWBV0Px1.', 'buyer', '2026-11-14 06:24:29', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_products_seller_id` (`seller_id`);

--
-- Indexes for table `product_comments`
--
ALTER TABLE `product_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `product_comments`
--
ALTER TABLE `product_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
