-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 01, 2026 at 11:42 AM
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
-- Database: `im-finals102`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `category` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `supplier_id` int(11) NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `category`, `price`, `stock_quantity`, `supplier_id`, `created_by`, `created_at`) VALUES
(1, 'Glow Serum', 'Skincare', 450.33, 9270, 1, 2, '2026-06-29 01:18:09'),
(2, 'Rose Toner', 'Skincare', 220.00, 12360, 2, 3, '2026-06-29 01:18:09'),
(3, 'Matte Lipstick', 'Makeup', 180.00, 7725, 3, 4, '2026-06-29 01:18:09'),
(4, 'Hydrating Mask', 'Skincare', 300.00, 5562, 4, 5, '2026-06-29 01:18:09'),
(5, 'Body Lotion', 'Body Care', 160.00, 15450, 5, 6, '2026-06-29 01:18:09'),
(6, 'Hair Serum', 'Hair Care', 280.00, 6798, 6, 7, '2026-06-29 01:18:09'),
(7, 'Compact Powder', 'Makeup', 240.00, 10815, 7, 8, '2026-06-29 01:18:09'),
(8, 'Shampoo Bar', 'Hair Care', 140.00, 8652, 8, 9, '2026-06-29 01:18:09'),
(9, 'Nail Polish', 'Nail Care', 120.00, 12978, 9, 10, '2026-06-29 01:18:09'),
(10, 'Face Cleanser', 'Skincare', 202.59, 10164, 10, 2, '2026-06-29 01:18:09'),
(3503, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:39'),
(3504, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:39'),
(3505, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:39'),
(3506, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:39'),
(3507, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:39'),
(3508, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:39'),
(3509, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:39'),
(3510, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:39'),
(3511, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:39'),
(3512, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:39'),
(3513, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:41'),
(3514, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:41'),
(3515, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:41'),
(3516, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:41'),
(3517, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:41'),
(3518, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:41'),
(3519, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:41'),
(3520, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:41'),
(3521, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:41'),
(3522, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:41'),
(3523, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:43'),
(3524, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:43'),
(3525, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:43'),
(3526, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:43'),
(3527, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:43'),
(3528, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:43'),
(3529, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:43'),
(3530, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:43'),
(3531, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:43'),
(3532, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:43'),
(3533, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:44'),
(3534, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:44'),
(3535, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:44'),
(3536, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:44'),
(3537, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:44'),
(3538, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:44'),
(3539, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:44'),
(3540, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:44'),
(3541, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:44'),
(3542, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:44'),
(3543, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:46'),
(3544, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:46'),
(3545, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:46'),
(3546, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:46'),
(3547, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:46'),
(3548, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:46'),
(3549, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:46'),
(3550, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:46'),
(3551, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:46'),
(3552, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:46'),
(3553, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:46'),
(3554, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:46'),
(3555, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:46'),
(3556, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:46'),
(3557, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:46'),
(3558, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:46'),
(3559, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:46'),
(3560, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:46'),
(3561, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:46'),
(3562, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:46'),
(3563, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:47'),
(3564, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:47'),
(3565, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:47'),
(3566, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:47'),
(3567, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:47'),
(3568, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:47'),
(3569, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:47'),
(3570, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:47'),
(3571, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:47'),
(3572, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:47'),
(3573, 'Glow Serum', 'Skincare', 450.00, 30, 1, 2, '2026-07-01 09:41:47'),
(3574, 'Rose Toner', 'Skincare', 220.00, 40, 2, 3, '2026-07-01 09:41:47'),
(3575, 'Matte Lipstick', 'Makeup', 180.00, 25, 3, 4, '2026-07-01 09:41:47'),
(3576, 'Hydrating Mask', 'Skincare', 300.00, 18, 4, 5, '2026-07-01 09:41:47'),
(3577, 'Body Lotion', 'Body Care', 160.00, 50, 5, 6, '2026-07-01 09:41:47'),
(3578, 'Hair Serum', 'Hair Care', 280.00, 22, 6, 7, '2026-07-01 09:41:47'),
(3579, 'Compact Powder', 'Makeup', 240.00, 35, 7, 8, '2026-07-01 09:41:47'),
(3580, 'Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9, '2026-07-01 09:41:47'),
(3581, 'Nail Polish', 'Nail Care', 120.00, 42, 9, 10, '2026-07-01 09:41:47'),
(3582, 'Face Cleanser', 'Skincare', 200.00, 33, 10, 2, '2026-07-01 09:41:47');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `supplier_name` varchar(100) NOT NULL,
  `contact_person` varchar(100) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `address` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `supplier_name`, `contact_person`, `phone`, `address`, `created_at`) VALUES
(1, 'Glow Labs', 'Rina Gomez', '09170000001', 'Cebu City', '2026-06-29 01:18:09'),
(2, 'Beauty Union', 'Benedict Reyes', '09170000002', 'Mandaue City', '2026-06-29 01:18:09'),
(3, 'Luxe Imports', 'Cecilia Tan', '09170000003', 'Lapu-Lapu City', '2026-06-29 01:18:09'),
(4, 'Pure Skin Co.', 'Dylan Navarro', '09170000004', 'Tagbilaran', '2026-06-29 01:18:09'),
(5, 'Velvet Supply', 'Mara Flores', '09170000005', 'Bacolod', '2026-06-29 01:18:09'),
(6, 'Natural Bloom', 'Sofia Cruz', '09170000006', 'Iloilo City', '2026-06-29 01:18:09'),
(7, 'Salon Essentials', 'Noel Torres', '09170000007', 'Cagayan de Oro', '2026-06-29 01:18:09'),
(8, 'Dawn Cosmetics', 'Paula Mendoza', '09170000008', 'Davao City', '2026-06-29 01:18:09'),
(9, 'Style Makers', 'Kiko Santos', '09170000009', 'General Santos', '2026-06-29 01:18:09'),
(10, 'Fresh Glow', 'Liza Buenaventura', '09170000010', 'Baguio City', '2026-06-29 01:18:09'),
(3561, 'Glow Labs', 'Rina Gomez', '09170000001', 'Cebu City', '2026-07-01 09:41:47'),
(3562, 'Beauty Union', 'Benedict Reyes', '09170000002', 'Mandaue City', '2026-07-01 09:41:47'),
(3563, 'Luxe Imports', 'Cecilia Tan', '09170000003', 'Lapu-Lapu City', '2026-07-01 09:41:47'),
(3564, 'Pure Skin Co.', 'Dylan Navarro', '09170000004', 'Tagbilaran', '2026-07-01 09:41:47'),
(3565, 'Velvet Supply', 'Mara Flores', '09170000005', 'Bacolod', '2026-07-01 09:41:47'),
(3566, 'Natural Bloom', 'Sofia Cruz', '09170000006', 'Iloilo City', '2026-07-01 09:41:47'),
(3567, 'Salon Essentials', 'Noel Torres', '09170000007', 'Cagayan de Oro', '2026-07-01 09:41:47'),
(3568, 'Dawn Cosmetics', 'Paula Mendoza', '09170000008', 'Davao City', '2026-07-01 09:41:47'),
(3569, 'Style Makers', 'Kiko Santos', '09170000009', 'General Santos', '2026-07-01 09:41:47'),
(3570, 'Fresh Glow', 'Liza Buenaventura', '09170000010', 'Baguio City', '2026-07-01 09:41:47'),
(3571, 'Glow Labs', 'Rina Gomez', '09170000001', 'Cebu City', '2026-07-01 09:41:47'),
(3572, 'Beauty Union', 'Benedict Reyes', '09170000002', 'Mandaue City', '2026-07-01 09:41:47'),
(3573, 'Luxe Imports', 'Cecilia Tan', '09170000003', 'Lapu-Lapu City', '2026-07-01 09:41:47'),
(3574, 'Pure Skin Co.', 'Dylan Navarro', '09170000004', 'Tagbilaran', '2026-07-01 09:41:47'),
(3575, 'Velvet Supply', 'Mara Flores', '09170000005', 'Bacolod', '2026-07-01 09:41:47'),
(3576, 'Natural Bloom', 'Sofia Cruz', '09170000006', 'Iloilo City', '2026-07-01 09:41:47'),
(3577, 'Salon Essentials', 'Noel Torres', '09170000007', 'Cagayan de Oro', '2026-07-01 09:41:47'),
(3578, 'Dawn Cosmetics', 'Paula Mendoza', '09170000008', 'Davao City', '2026-07-01 09:41:47'),
(3579, 'Style Makers', 'Kiko Santos', '09170000009', 'General Santos', '2026-07-01 09:41:47'),
(3580, 'Fresh Glow', 'Liza Buenaventura', '09170000010', 'Baguio City', '2026-07-01 09:41:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('admin','staff') NOT NULL DEFAULT 'staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `full_name`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$4reFTbFL.FOKfeQP6CUW8.gaJm5zJNeIEvdxTWJIfaqsoFyaGEDme', 'Nesh Admin', 'admin', '2026-06-29 01:18:09'),
(2, 'staff1', '$2y$10$POS09OycteynRYNAVGRhb.R1pyM/M7EtpVFUTf/DKD4IiFV3yRqKi', 'Mia Santos', 'staff', '2026-06-29 01:18:09'),
(3, 'staff2', '$2y$10$QPBAouHZ88qzkXu7x170Y.2VQa6J.qun1dW.gpj73l1RXHi/wBDv2', 'Rey Cruz', 'staff', '2026-06-29 01:18:09'),
(4, 'staff3', '$2y$10$hGbJwWhNcTZv8nLeUp6pGO8hy95Fb9txJVZEeib5jnWtxDoi0W0fy', 'Ana Lim', 'staff', '2026-06-29 01:18:09'),
(5, 'staff4', '$2y$10$LljECCbUQ18OEaZwlVng1etFfbhFX3fzTSnTEHyUIIQR.2x7fulwa', 'Jessa Dela Cruz', 'staff', '2026-06-29 01:18:09'),
(6, 'staff5', '$2y$10$kbOaWoQl0EooN3ieR4X6k.6hCjmd/rmBNSCWHhihvRZfGDKxFSpKy', 'Luis Gomez', 'staff', '2026-06-29 01:18:09'),
(7, 'staff6', '$2y$10$95ORM/HLzKFJ1.ge6XtGkOjtJhLhMdBQg/pgK6oQWnQ5Bm4ieKIC2', 'Joyce Rivera', 'staff', '2026-06-29 01:18:09'),
(8, 'staff7', '$2y$10$v.upQKtmkvnk7JAsKvNX/u32vvb.lD7AVHtH8mXOY19bDNpUiu9D.', 'Carlo Mendez', 'staff', '2026-06-29 01:18:09'),
(9, 'staff8', '$2y$10$u5Dxp85/Ih8/55HugEVwNOIpop01MQ9Dc.r.Xjz4abQHT15Er2xNq', 'Tina Ferrer', 'staff', '2026-06-29 01:18:09'),
(10, 'staff9', '$2y$10$i1qSFjyFhB5r..t54nrJ0uKdBDP9x8sBYOriLAkW/pao9GrAEYM4e', 'Mark Aquino', 'staff', '2026-06-29 01:18:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3583;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3581;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3581;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
