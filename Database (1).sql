-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2023 at 01:49 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `it107`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `table_name` varchar(255) NOT NULL,
  `action` varchar(50) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `table_name`, `action`, `user_id`, `timestamp`) VALUES
(1, 'users', 'login', 41, '2023-12-10 10:21:37'),
(2, 'users', 'login', 41, '2023-12-10 10:22:00'),
(3, 'users', 'login', 31, '2023-12-10 10:23:20'),
(4, 'users', 'login', 38, '2023-12-10 10:49:20'),
(6, 'users', 'register', 48, '2023-12-10 11:12:51'),
(9, 'users', 'update password', 42, '2023-12-10 11:27:49'),
(10, 'users', 'register', 53, '2023-12-10 13:50:43'),
(11, 'users', 'login', 53, '2023-12-10 13:50:55'),
(12, 'users', 'update password', 45, '2023-12-10 13:51:18'),
(13, 'users', 'register', 54, '2023-12-10 14:59:06'),
(14, 'users', 'login', 54, '2023-12-10 14:59:57'),
(15, 'users', 'update password', 54, '2023-12-10 15:01:28'),
(16, 'users', 'login', 54, '2023-12-10 15:01:41'),
(17, 'users', 'login', 42, '2023-12-11 04:05:44'),
(18, 'users', 'login', 42, '2023-12-11 04:09:35'),
(19, 'users', 'login', 42, '2023-12-11 04:12:22'),
(20, 'users', 'login', 42, '2023-12-11 04:13:29'),
(21, 'users', 'login', 42, '2023-12-11 04:41:03'),
(22, 'users', 'login', 42, '2023-12-11 07:35:27'),
(23, 'users', 'login', 42, '2023-12-11 07:41:00'),
(24, 'users', 'login', 42, '2023-12-11 07:41:21'),
(25, 'users', 'login', 42, '2023-12-11 08:20:27'),
(26, 'users', 'login', 42, '2023-12-11 08:21:00'),
(27, 'users', 'login', 42, '2023-12-11 08:24:16'),
(28, 'users', 'login', 42, '2023-12-11 09:37:05'),
(29, 'users', 'login', 42, '2023-12-11 09:37:35');

-- --------------------------------------------------------

--
-- Table structure for table `entries`
--

CREATE TABLE `entries` (
  `entry_id` int(11) NOT NULL,
  `journal_id` int(11) DEFAULT NULL,
  `entry_title` varchar(100) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `entries`
--

INSERT INTO `entries` (`entry_id`, `journal_id`, `entry_title`, `content`, `created_at`) VALUES
(4, 2, 'God be the glory ', 'God Be the Glory', '2023-12-11 12:25:02'),
(5, 2, 'God be the Glory', 'God be the Glory', '2023-12-11 12:25:11'),
(6, 2, 'Thanks', 'Thanks', '2023-12-11 12:26:04');

-- --------------------------------------------------------

--
-- Table structure for table `journal`
--

CREATE TABLE `journal` (
  `journal_id` int(11) NOT NULL,
  `id` int(11) DEFAULT NULL,
  `journal_title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `journal`
--

INSERT INTO `journal` (`journal_id`, `id`, `journal_title`) VALUES
(2, 42, 'bantay lagi'),
(3, 42, 'Asa diay ang pinaka una'),
(4, 42, 'Lord');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `image` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `timestamp`, `image`) VALUES
(31, 'c', 'c', '$2y$10$VdWY8c10AmnVy7Z5GBhR5O77t.DYcSd11lfUlt8LQOWf0jI9je796', '2023-11-10 10:20:38', NULL),
(38, 'b', 'b@gmail.com', '$2y$10$EJ.ErOvGpnttPyQ1CQTMlekEczTLQQFSUqrUZ3.Hq4db7WoFyfKtK', '2023-11-27 05:44:36', NULL),
(41, 'a', 'a@gmail.com', '$2y$10$hZQVH69eOmXjJEiktUazsOTDZzBfAQljkQnZAvv5lzAW11QNPOHs.', '2023-12-10 08:22:42', NULL),
(42, 'jhed', 'jhed@gmail.com', '$2y$10$zPAkT3XO5fqHpH0zjIBNoOedf9KkpQzP2a82GcGPLEfc1tn9e4.Qe', '2023-12-10 10:50:44', NULL),
(45, 'uriel', 'uriel@gmail.com', '$2y$10$AnTCPfQ0rwdiBsdsmSHOm./HJQxrvWylZppHuXq6w46xgFL.P3e/i', '2023-12-10 11:04:09', NULL),
(48, 'me', 'me@gmail.com', '$2y$10$pDfIhwE31mprDKs5yJ2ANeet7ZlCwbxw/eJq3kLz2A.I6sEzFUM8i', '2023-12-10 11:12:51', NULL),
(52, 'uriel', 'uriel@gmail.com', '$2y$10$AnTCPfQ0rwdiBsdsmSHOm./HJQxrvWylZppHuXq6w46xgFL.P3e/i', '2023-12-10 13:49:33', NULL),
(53, 'urieljhed', 'urieljhed@gmail.com', '$2y$10$Min3XXOrE5lkRSPZ2VA9Nu5Pn/L0L6zXQ5jtJGHl2YjeuKRCxscCe', '2023-12-10 13:50:43', NULL),
(54, 'asdcasd', 'asdcasd@gmail.com', '$2y$10$py3FLBejrtahl3jjXagomOmHcwnJEmKOhnvoJ0ezXtjtfmjIBXA/.', '2023-12-10 14:59:06', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `entries`
--
ALTER TABLE `entries`
  ADD PRIMARY KEY (`entry_id`),
  ADD KEY `journal_id` (`journal_id`);

--
-- Indexes for table `journal`
--
ALTER TABLE `journal`
  ADD PRIMARY KEY (`journal_id`),
  ADD KEY `id` (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `entries`
--
ALTER TABLE `entries`
  MODIFY `entry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `journal`
--
ALTER TABLE `journal`
  MODIFY `journal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `entries`
--
ALTER TABLE `entries`
  ADD CONSTRAINT `entries_ibfk_1` FOREIGN KEY (`journal_id`) REFERENCES `journal` (`journal_id`);

--
-- Constraints for table `journal`
--
ALTER TABLE `journal`
  ADD CONSTRAINT `journal_ibfk_1` FOREIGN KEY (`id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
