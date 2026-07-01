
-- Schema generated from the latest saved state
-- Database: IM-finals102

CREATE DATABASE IF NOT EXISTS `IM-finals102`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `IM-finals102`;

CREATE TABLE IF NOT EXISTS `users` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(50) NOT NULL UNIQUE,
    `password_hash` VARCHAR(255) NOT NULL,
    `full_name` VARCHAR(100) NOT NULL,
    `role` ENUM('admin','staff') NOT NULL DEFAULT 'staff',
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `suppliers` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `supplier_name` VARCHAR(100) NOT NULL UNIQUE,
    `contact_person` VARCHAR(100) NOT NULL,
    `phone` VARCHAR(30) NOT NULL,
    `address` VARCHAR(255) NOT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `products` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `product_name` VARCHAR(150) NOT NULL UNIQUE,
    `category` VARCHAR(100) NOT NULL,
    `price` DECIMAL(10,2) NOT NULL,
    `stock_quantity` INT NOT NULL DEFAULT 0,
    `supplier_id` INT UNSIGNED NOT NULL,
    `created_by` INT DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed data (use INSERT IGNORE to avoid creating duplicates when re-running)

-- Users (password_hash left as empty string; run update_password.php to set secure hashes)
INSERT IGNORE INTO users (username, password_hash, full_name, role) VALUES
('admin', '', 'Nesh Admin', 'admin'),
('staff1', '', 'Mia Santos', 'staff'),
('staff2', '', 'Rey Cruz', 'staff'),
('staff3', '', 'Ana Lim', 'staff'),
('staff4', '', 'Jessa Dela Cruz', 'staff'),
('staff5', '', 'Luis Gomez', 'staff'),
('staff6', '', 'Joyce Rivera', 'staff'),
('staff7', '', 'Carlo Mendez', 'staff'),
('staff8', '', 'Tina Ferrer', 'staff'),
('staff9', '', 'Mark Aquino', 'staff');

-- Suppliers
INSERT IGNORE INTO suppliers (supplier_name, contact_person, phone, address) VALUES
('Glow Labs', 'Rina Gomez', '09170000001', 'Cebu City'),
('Beauty Union', 'Benedict Reyes', '09170000002', 'Mandaue City'),
('Luxe Imports', 'Cecilia Tan', '09170000003', 'Lapu-Lapu City'),
('Pure Skin Co.', 'Dylan Navarro', '09170000004', 'Tagbilaran'),
('Velvet Supply', 'Mara Flores', '09170000005', 'Bacolod'),
('Natural Bloom', 'Sofia Cruz', '09170000006', 'Iloilo City'),
('Salon Essentials', 'Noel Torres', '09170000007', 'Cagayan de Oro'),
('Dawn Cosmetics', 'Paula Mendoza', '09170000008', 'Davao City'),
('Style Makers', 'Kiko Santos', '09170000009', 'General Santos'),
('Fresh Glow', 'Liza Buenaventura', '09170000010', 'Baguio City');

-- Products
INSERT IGNORE INTO products (product_name, category, price, stock_quantity, supplier_id, created_by) VALUES
('Glow Serum', 'Skincare', 450.00, 30, 1, 2),
('Rose Toner', 'Skincare', 220.00, 40, 2, 3),
('Matte Lipstick', 'Makeup', 180.00, 25, 3, 4),
('Hydrating Mask', 'Skincare', 300.00, 18, 4, 5),
('Body Lotion', 'Body Care', 160.00, 50, 5, 6),
('Hair Serum', 'Hair Care', 280.00, 22, 6, 7),
('Compact Powder', 'Makeup', 240.00, 35, 7, 8),
('Shampoo Bar', 'Hair Care', 140.00, 28, 8, 9),
('Nail Polish', 'Nail Care', 120.00, 42, 9, 10),
('Face Cleanser', 'Skincare', 200.00, 33, 10, 2);

-- Notes:
-- - Passwords are left blank here; run update_password.php or use a migration script to set secure hashes.
-- - The INSERT IGNORE statements prevent duplicate rows on repeated imports.
