-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2026 at 08:10 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `printing_business`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `staff_name` varchar(120) NOT NULL,
  `work_date` date NOT NULL,
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `status` enum('Present','Late','Absent','Half Day','Leave','Voided') NOT NULL DEFAULT 'Present',
  `notes` varchar(255) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `hourly_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `hours_worked` decimal(8,2) NOT NULL DEFAULT 0.00,
  `salary_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `morning_in` time DEFAULT NULL,
  `morning_out` time DEFAULT NULL,
  `afternoon_in` time DEFAULT NULL,
  `afternoon_out` time DEFAULT NULL,
  `overtime_in` time DEFAULT NULL,
  `overtime_out` time DEFAULT NULL,
  `overtime_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `voided_at` datetime DEFAULT NULL,
  `void_reason` varchar(255) DEFAULT NULL,
  `deduction` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `staff_name`, `work_date`, `time_in`, `time_out`, `status`, `notes`, `user_id`, `hourly_rate`, `hours_worked`, `salary_amount`, `morning_in`, `morning_out`, `afternoon_in`, `afternoon_out`, `overtime_in`, `overtime_out`, `overtime_rate`, `voided_at`, `void_reason`, `deduction`) VALUES
(18, 'ADRAI', '2026-11-29', '08:30:00', '12:00:00', 'Present', '', 3, 48.00, 3.50, 168.00, '08:30:00', '12:00:00', NULL, NULL, NULL, NULL, 50.00, NULL, NULL, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `phone` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `expense_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `category`, `description`, `amount`, `expense_date`, `created_at`, `staff_id`) VALUES
(4, 'Staff Advance', 'Advance payment - ADRAI', 100.00, '2026-11-29', '2026-11-29 06:34:06', 3);

-- --------------------------------------------------------

--
-- Table structure for table `job_orders`
--

CREATE TABLE `job_orders` (
  `id` int(11) NOT NULL,
  `job_no` varchar(40) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `title` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `quantity` decimal(12,2) DEFAULT 1.00,
  `total` decimal(12,2) NOT NULL,
  `down_payment` decimal(12,2) DEFAULT 0.00,
  `balance` decimal(12,2) NOT NULL,
  `status` enum('Pending','In Progress','For Pickup','Completed','Cancelled') DEFAULT 'Pending',
  `due_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `paid_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `voided_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_orders`
--

INSERT INTO `job_orders` (`id`, `job_no`, `customer_id`, `title`, `description`, `quantity`, `total`, `down_payment`, `balance`, `status`, `due_date`, `created_at`, `paid_total`, `voided_at`) VALUES
(5, 'JO-261129-1662', NULL, 'Quotation QT-261129-7043 - METROBANK CALAPAN', 'Approved quotation QT-261129-7043 · TARPAULIN 12oz x5.00 (Size: 8 ft x 2 ft = 16.00 sqft)', 1.00, 1600.00, 0.00, 1600.00, 'Pending', NULL, '2026-11-29 06:22:00', 0.00, NULL),
(6, 'JO-261129-6308', NULL, 'PAPER - Kuya Jovs TV', 'Online order ON-261129-3745EE · PAPER · 3e · Contact: +639560825055', 1.00, 234.00, 0.00, 0.00, 'Completed', NULL, '2026-11-29 06:28:23', 234.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `job_order_items`
--

CREATE TABLE `job_order_items` (
  `id` int(11) NOT NULL,
  `job_order_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `item_name` varchar(180) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `qty` decimal(12,2) NOT NULL DEFAULT 1.00,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `line_total` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_order_items`
--

INSERT INTO `job_order_items` (`id`, `job_order_id`, `product_id`, `item_name`, `description`, `qty`, `unit_price`, `line_total`) VALUES
(7, 5, 14, 'TARPAULIN 12oz', 'Size: 8 ft x 2 ft = 16.00 sqft', 5.00, 20.00, 1600.00),
(8, 6, NULL, 'PAPER', '3e', 1.00, 234.00, 234.00);

-- --------------------------------------------------------

--
-- Table structure for table `marketing`
--

CREATE TABLE `marketing` (
  `id` int(11) NOT NULL,
  `title` varchar(180) NOT NULL,
  `channel` varchar(80) DEFAULT 'Facebook',
  `campaign_date` date DEFAULT NULL,
  `budget` decimal(12,2) DEFAULT 0.00,
  `status` varchar(40) DEFAULT 'Draft',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `online_orders`
--

CREATE TABLE `online_orders` (
  `id` int(11) NOT NULL,
  `tracking_code` varchar(40) NOT NULL,
  `customer_name` varchar(180) NOT NULL,
  `phone` varchar(80) NOT NULL,
  `address` text DEFAULT NULL,
  `service_type` varchar(80) NOT NULL,
  `order_details` text NOT NULL,
  `quantity` decimal(12,2) NOT NULL DEFAULT 1.00,
  `status` varchar(30) NOT NULL DEFAULT 'Received',
  `job_order_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `online_orders`
--

INSERT INTO `online_orders` (`id`, `tracking_code`, `customer_name`, `phone`, `address`, `service_type`, `order_details`, `quantity`, `status`, `job_order_id`, `created_at`, `updated_at`) VALUES
(1, 'ON-261129-3745EE', 'Kuya Jovs TV', '+639560825055', '1asd', 'PAPER', '3e', 1.00, 'Approved', 6, '2026-11-29 14:28:00', '2026-11-29 14:28:23');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category` varchar(80) NOT NULL,
  `name` varchar(150) NOT NULL,
  `unit` varchar(30) DEFAULT 'pcs',
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock` decimal(12,2) NOT NULL DEFAULT 0.00,
  `low_stock` int(11) DEFAULT 5,
  `active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `pricing_mode` enum('fixed','sqft') NOT NULL DEFAULT 'fixed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category`, `name`, `unit`, `price`, `cost`, `stock`, `low_stock`, `active`, `created_at`, `pricing_mode`) VALUES
(2, 'Printing Service', 'RUSH ID S1', 'set', 55.00, 0.00, 9971.00, 5, 1, '2026-11-28 06:32:57', 'fixed'),
(3, 'Printing Service', 'RUSH ID S1', 'set', 75.00, 0.00, 9985.00, 5, 1, '2026-11-28 06:33:54', 'fixed'),
(4, 'Printing Service', 'RUSH ID S3', 'set', 85.00, 0.00, 9998.00, 5, 1, '2026-11-28 06:34:09', 'fixed'),
(5, 'Printing Service', 'PHOTO A4 SIZE', 'pcs', 65.00, 0.00, 9992.00, 5, 1, '2026-11-28 06:35:01', 'fixed'),
(6, 'Printing Service', 'LAMINATION 2R', 'pcs', 25.00, 0.00, 9999.00, 5, 1, '2026-11-28 06:36:47', 'fixed'),
(7, 'Printing Service', 'LAMINATION 3R', 'pcs', 35.00, 0.00, 9999.00, 5, 1, '2026-11-28 06:37:00', 'fixed'),
(8, 'Printing Service', 'LAMINATION 4R', 'pcs', 45.00, 0.00, 9996.00, 5, 1, '2026-11-28 06:37:24', 'fixed'),
(9, 'Printing Service', 'LAMINATION 5R', 'pcs', 60.00, 0.00, 9996.00, 5, 1, '2026-11-28 06:37:38', 'fixed'),
(10, 'Printing Service', 'LAMINATION 6R', 'pcs', 70.00, 0.00, 99996.00, 5, 1, '2026-11-28 06:37:56', 'fixed'),
(11, 'Printing Service', 'LAMINATION 8R', 'pcs', 90.00, 0.00, 9996.00, 5, 1, '2026-11-28 06:38:20', 'fixed'),
(12, 'Printing Service', 'LAMINATION S8A4', 'pcs', 100.00, 0.00, 9995.00, 5, 1, '2026-11-28 06:38:44', 'fixed'),
(13, 'Tarpaulin', 'TARPAULIN 10oz', 'sqft', 18.00, 0.00, 948.00, 5, 1, '2026-11-28 07:32:02', 'sqft'),
(14, 'Tarpaulin', 'TARPAULIN 12oz', 'sqft', 20.00, 0.00, 9999.00, 5, 1, '2026-11-29 05:19:21', 'sqft'),
(15, 'Other', 'TARPAULIN 10oz (SUB)', 'pcs', 12.00, 0.00, 9999.00, 5, 1, '2026-11-29 05:20:20', 'sqft'),
(16, 'Other', 'SINTRABOARD 3mm', 'sqft', 195.00, 0.00, 99999.00, 5, 1, '2026-11-29 05:22:21', 'sqft'),
(17, 'Other', 'SINTRABOARD 5mm', 'pcs', 280.00, 0.00, 9998.00, 5, 1, '2026-11-29 05:24:04', 'sqft'),
(18, 'Printing Service', 'SINTRA A2 FLAT', 'pcs', 816.00, 0.00, 1000.00, 5, 1, '2026-11-29 06:47:33', 'fixed'),
(19, 'Printing Service', 'SINTRA A2 2D', 'pcs', 860.00, 0.00, 9999.00, 5, 1, '2026-11-29 06:48:06', 'fixed'),
(20, 'Printing Service', 'SINTRA A3 FLAT', 'pcs', 450.00, 0.00, 99999.00, 5, 1, '2026-11-29 06:48:30', 'fixed'),
(21, 'Printing Service', 'SINTRA A2 2D', 'pcs', 510.00, 0.00, 9999.00, 5, 1, '2026-11-29 06:48:50', 'fixed');

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

CREATE TABLE `quotations` (
  `id` int(11) NOT NULL,
  `quote_no` varchar(40) NOT NULL,
  `client_name` varchar(180) NOT NULL,
  `address` text DEFAULT NULL,
  `purchase_order_number` varchar(100) DEFAULT NULL,
  `project_type` varchar(150) NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `bank_type` varchar(100) DEFAULT NULL,
  `bank_name` varchar(180) DEFAULT NULL,
  `bank_account` varchar(100) DEFAULT NULL,
  `validity` varchar(120) DEFAULT NULL,
  `custom_message` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `voided_at` datetime DEFAULT NULL,
  `void_reason` varchar(255) DEFAULT NULL,
  `prepared_by` varchar(180) DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_mode` varchar(10) NOT NULL DEFAULT 'amount',
  `discount_value` decimal(12,2) NOT NULL DEFAULT 0.00,
  `approval_status` varchar(20) NOT NULL DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quotations`
--

INSERT INTO `quotations` (`id`, `quote_no`, `client_name`, `address`, `purchase_order_number`, `project_type`, `amount`, `bank_type`, `bank_name`, `bank_account`, `validity`, `custom_message`, `created_by`, `created_at`, `voided_at`, `void_reason`, `prepared_by`, `subtotal`, `discount`, `discount_mode`, `discount_value`, `approval_status`) VALUES
(3, 'QT-261129-7043', 'METROBANK CALAPAN', 'KJGH', 'PO9-124123', 'ID PICTURES', 1600.00, '', 'MANG KANOR', '109123701092', 'e.g. Valid for 15 days', 'Thank you for considering our quotation.', 1, '2026-11-29 14:14:24', NULL, NULL, NULL, 1600.00, 0.00, 'amount', 0.00, 'Approved');

-- --------------------------------------------------------

--
-- Table structure for table `quotation_items`
--

CREATE TABLE `quotation_items` (
  `id` int(11) NOT NULL,
  `quotation_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `item_name` varchar(180) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `qty` decimal(12,2) NOT NULL DEFAULT 1.00,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `width_ft` decimal(10,2) DEFAULT NULL,
  `height_ft` decimal(10,2) DEFAULT NULL,
  `line_total` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quotation_items`
--

INSERT INTO `quotation_items` (`id`, `quotation_id`, `product_id`, `item_name`, `description`, `qty`, `price`, `width_ft`, `height_ft`, `line_total`) VALUES
(14, 3, 14, 'TARPAULIN 12oz', 'Size: 8 ft x 2 ft = 16.00 sqft', 5.00, 20.00, 8.00, 2.00, 1600.00);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `receipt_no` varchar(40) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `discount` decimal(12,2) DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL,
  `paid` decimal(12,2) NOT NULL,
  `change_amount` decimal(12,2) DEFAULT 0.00,
  `payment_method` varchar(30) DEFAULT 'Cash',
  `created_at` datetime NOT NULL,
  `status` enum('Completed','Voided') NOT NULL DEFAULT 'Completed',
  `void_reason` varchar(255) DEFAULT NULL,
  `voided_at` datetime DEFAULT NULL,
  `customer_type` varchar(20) NOT NULL DEFAULT 'Walk-in'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `receipt_no`, `customer_id`, `user_id`, `subtotal`, `discount`, `total`, `paid`, `change_amount`, `payment_method`, `created_at`, `status`, `void_reason`, `voided_at`, `customer_type`) VALUES
(27, 'POS-261129-133502-83', NULL, 1, 130.00, 0.00, 130.00, 130.00, 0.00, 'Cash', '2026-11-29 13:35:02', 'Completed', NULL, NULL, 'Walk-in'),
(28, 'POS-261129-134102-20', NULL, 1, 365.00, 0.00, 365.00, 365.00, 0.00, 'Cash', '2026-11-29 13:41:02', 'Completed', NULL, NULL, 'Walk-in'),
(29, 'POS-261129-135156-38', NULL, 1, 280.00, 0.00, 280.00, 280.00, 0.00, 'Cash', '2026-11-29 13:51:56', 'Completed', NULL, NULL, 'Walk-in'),
(30, 'POS-261129-140309-10', NULL, 1, 280.00, 0.00, 280.00, 280.00, 0.00, 'Cash', '2026-11-29 14:03:09', 'Completed', NULL, NULL, 'Walk-in'),
(31, 'POS-261129-142429-82', NULL, 1, 55.00, 0.00, 55.00, 55.00, 0.00, 'Cash', '2026-11-29 14:24:29', 'Completed', NULL, NULL, 'Walk-in'),
(32, 'POS-261129-142451-77', NULL, 1, 190.00, 0.00, 190.00, 190.00, 0.00, 'Cash', '2026-11-29 14:24:51', 'Completed', NULL, NULL, 'Walk-in'),
(33, 'POS-261129-142924-23', NULL, 1, 234.00, 0.00, 234.00, 234.00, 0.00, 'Cash', '2026-11-29 14:29:24', 'Completed', NULL, NULL, 'Walk-in'),
(34, 'POS-261129-145000-19', NULL, 1, 220.00, 0.00, 220.00, 220.00, 0.00, 'Cash', '2026-11-29 14:50:00', 'Completed', NULL, NULL, 'Walk-in'),
(35, 'POS-261129-150828-97', NULL, 1, 140.00, 0.00, 140.00, 140.00, 0.00, 'Cash', '2026-11-29 15:08:28', 'Completed', NULL, NULL, 'Walk-in');

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `item_name` varchar(150) NOT NULL,
  `qty` decimal(12,2) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `line_total` decimal(12,2) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sale_items`
--

INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `item_name`, `qty`, `price`, `line_total`, `description`) VALUES
(46, 27, 2, 'RUSH ID S1', 1.00, 55.00, 55.00, ''),
(47, 27, 3, 'RUSH ID S1', 1.00, 75.00, 75.00, ''),
(48, 28, 2, 'RUSH ID S1', 1.00, 55.00, 55.00, ''),
(49, 28, 12, 'LAMINATION S8A4', 2.00, 100.00, 200.00, ''),
(50, 28, 5, 'PHOTO A4 SIZE', 1.00, 65.00, 65.00, ''),
(51, 28, 8, 'LAMINATION 4R', 1.00, 45.00, 45.00, ''),
(52, 29, 17, 'SINTRABOARD 5mm', 1.00, 280.00, 280.00, ''),
(53, 30, 11, 'LAMINATION 8R', 2.00, 90.00, 180.00, ''),
(54, 30, 12, 'LAMINATION S8A4', 1.00, 100.00, 100.00, ''),
(55, 31, 2, 'RUSH ID S1', 1.00, 55.00, 55.00, ''),
(56, 32, 11, 'LAMINATION 8R', 1.00, 90.00, 90.00, ''),
(57, 32, 12, 'LAMINATION S8A4', 1.00, 100.00, 100.00, ''),
(58, 33, NULL, 'Job Order JO-261129-6308 Payment', 1.00, 234.00, 234.00, 'Job Order JO-261129-6308 Payment'),
(59, 34, 3, 'RUSH ID S1', 1.00, 75.00, 75.00, ''),
(60, 34, 4, 'RUSH ID S3', 1.00, 85.00, 85.00, ''),
(61, 34, 9, 'LAMINATION 5R', 1.00, 60.00, 60.00, ''),
(62, 35, 3, 'RUSH ID S1', 1.00, 75.00, 75.00, ''),
(63, 35, 5, 'PHOTO A4 SIZE', 1.00, 65.00, 65.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL DEFAULT 1,
  `business_name` varchar(150) NOT NULL DEFAULT 'TINTECH PRINTING SERVICES',
  `address` varchar(255) DEFAULT '',
  `phone` varchar(80) DEFAULT '',
  `email` varchar(120) DEFAULT '',
  `currency` varchar(10) DEFAULT 'PHP',
  `low_stock` int(11) DEFAULT 5,
  `theme` varchar(30) NOT NULL DEFAULT 'light',
  `logo_path` varchar(255) DEFAULT NULL,
  `standard_work_hours` decimal(4,2) NOT NULL DEFAULT 8.00,
  `receipt_format` varchar(10) NOT NULL DEFAULT '80mm',
  `quotation_show_logo` tinyint(1) NOT NULL DEFAULT 0,
  `quotation_header_note` varchar(255) DEFAULT NULL,
  `billing_show_logo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `business_name`, `address`, `phone`, `email`, `currency`, `low_stock`, `theme`, `logo_path`, `standard_work_hours`, `receipt_format`, `quotation_show_logo`, `quotation_header_note`, `billing_show_logo`) VALUES
(1, 'TINTECH PRINTING SERVICES', 'M. Roxas Dr. Ilaya, Calapan City, Oriental Mindoro', '09560825055', 'tintech.printing@gmail.com', 'PHP', 5, 'light', 'uploads/business-logo.jpeg', 8.00, '58mm', 0, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `staff_shift_presets`
--

CREATE TABLE `staff_shift_presets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `shift_name` enum('morning','afternoon','overtime') NOT NULL,
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_shift_presets`
--

INSERT INTO `staff_shift_presets` (`id`, `user_id`, `shift_name`, `time_in`, `time_out`, `updated_at`) VALUES
(17, 3, 'morning', '08:30:00', '12:00:00', '2026-11-29 05:51:22');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(60) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `role` enum('admin','cashier','staff') NOT NULL DEFAULT 'cashier',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `hourly_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `overtime_rate` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `role`, `created_at`, `hourly_rate`, `overtime_rate`) VALUES
(1, 'admin', '$2y$10$VN7kmARMgZ4BxyuwQzpA7OMxCHPMbQfvAmYJb6E1F4zGMC6EG..Iu', 'Administrator', 'admin', '2026-11-27 04:03:04', 55.00, 0.00),
(2, 'Heizel 1', '$2y$10$xfAMl1qdelYGqnYOFWJmxOMu9bBrV9GCTUd7xF8rYRMESPlLkF4yG', 'Heizel', 'cashier', '2026-11-28 06:02:39', 55.00, 55.00),
(3, 'Andrai', '$2y$10$T6loEVdFPTY84dHTi/OvdeOptaTSWEO.2sQ7ohOXhWGPr2bV55LLq', 'ADRAI', 'staff', '2026-11-28 08:09:48', 48.00, 50.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `staff_day` (`staff_name`,`work_date`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_orders`
--
ALTER TABLE `job_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `job_no` (`job_no`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `job_order_items`
--
ALTER TABLE `job_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_order_id` (`job_order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `marketing`
--
ALTER TABLE `marketing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `online_orders`
--
ALTER TABLE `online_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tracking_code` (`tracking_code`),
  ADD KEY `status` (`status`),
  ADD KEY `job_order_id` (`job_order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quote_no` (`quote_no`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_id` (`quotation_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receipt_no` (`receipt_no`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff_shift_presets`
--
ALTER TABLE `staff_shift_presets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `staff_shift` (`user_id`,`shift_name`);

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
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `job_orders`
--
ALTER TABLE `job_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `job_order_items`
--
ALTER TABLE `job_order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `marketing`
--
ALTER TABLE `marketing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `online_orders`
--
ALTER TABLE `online_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `quotation_items`
--
ALTER TABLE `quotation_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `staff_shift_presets`
--
ALTER TABLE `staff_shift_presets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `job_orders`
--
ALTER TABLE `job_orders`
  ADD CONSTRAINT `job_orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `job_order_items`
--
ALTER TABLE `job_order_items`
  ADD CONSTRAINT `job_order_items_ibfk_1` FOREIGN KEY (`job_order_id`) REFERENCES `job_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `job_order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `quotations_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `quotation_items_ibfk_1` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quotation_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD CONSTRAINT `sale_items_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `staff_shift_presets`
--
ALTER TABLE `staff_shift_presets`
  ADD CONSTRAINT `staff_shift_presets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
