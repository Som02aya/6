-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2025 at 08:46 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `somaya`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `ProductID` int(11) NOT NULL,
  `ProductName` varchar(100) NOT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `StockQuantity` int(11) DEFAULT NULL,
  `SupplierID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`ProductID`, `ProductName`, `Price`, `StockQuantity`, `SupplierID`) VALUES
(7, 'Milk', 15.00, 50, 1),
(8, 'Bread', 25.00, 30, 1),
(10, 'Milk', 15.00, 50, 1),
(11, 'Bread', 25.00, 30, 1),
(13, 'Milk', 15.00, 50, 1),
(14, 'Bread', 25.00, 30, 1),
(16, 'Milk', 15.00, 50, 1),
(17, 'Bread', 25.00, 30, 1),
(19, 'Milk', 15.00, 50, 1),
(20, 'Bread', 25.00, 30, 1),
(22, 'Milk', 15.00, 50, 1),
(23, 'Bread', 25.00, 30, 1),
(25, 'Milk', 15.00, 50, 1),
(26, 'Bread', 25.00, 30, 1),
(28, 'Milk', 15.00, 50, 1),
(29, 'Bread', 25.00, 30, 1),
(31, 'Milk', 15.00, 50, 1),
(32, 'Bread', 25.00, 30, 1),
(34, 'Milk', 15.00, 50, 1),
(35, 'Bread', 25.00, 30, 1),
(37, 'Milk', 15.00, 50, 1),
(38, 'Bread', 25.00, 30, 1),
(40, 'Milk', 15.00, 50, 1),
(41, 'Bread', 25.00, 30, 1),
(43, 'Milk', 15.00, 50, 1),
(44, 'Bread', 25.00, 30, 1),
(46, 'Milk', 15.00, 50, 1),
(47, 'Bread', 25.00, 30, 1),
(49, 'Milk', 15.00, 50, 1),
(50, 'Bread', 25.00, 30, 1),
(52, 'Milk', 15.00, 50, 1),
(53, 'Bread', 25.00, 30, 1),
(55, 'Milk', 15.00, 50, 1),
(56, 'Bread', 25.00, 30, 1),
(58, 'Milk', 15.00, 50, 1),
(59, 'Bread', 25.00, 30, 1),
(61, 'Milk', 15.00, 50, 1),
(62, 'Bread', 25.00, 30, 1),
(64, 'Milk', 15.00, 50, 1),
(65, 'Bread', 25.00, 30, 1),
(67, 'Milk', 15.00, 50, 1),
(68, 'Bread', 25.00, 30, 1),
(70, 'Milk', 15.00, 50, 1),
(71, 'Bread', 25.00, 30, 1),
(73, 'Milk', 15.00, 50, 1),
(74, 'Bread', 25.00, 30, 1),
(76, 'Milk', 15.00, 50, 1),
(77, 'Bread', 25.00, 30, 1),
(79, 'Milk', 15.00, 50, 1),
(80, 'Bread', 25.00, 30, 1),
(82, 'Milk', 15.00, 50, 1),
(83, 'Bread', 25.00, 30, 1),
(85, 'Milk', 15.00, 50, 1),
(86, 'Bread', 25.00, 30, 1),
(88, 'Milk', 15.00, 50, 1),
(89, 'Bread', 25.00, 30, 1),
(91, 'Milk', 15.00, 50, 1),
(92, 'Bread', 25.00, 30, 1),
(94, 'Milk', 15.00, 50, 1),
(95, 'Bread', 25.00, 30, 1),
(97, 'Milk', 15.00, 50, 1),
(98, 'Bread', 25.00, 30, 1),
(100, 'Milk', 15.00, 50, 1),
(101, 'Bread', 25.00, 30, 1),
(103, 'Milk', 15.00, 50, 1),
(104, 'Bread', 25.00, 30, 1),
(106, 'Milk', 15.00, 50, 1),
(107, 'Bread', 25.00, 30, 1),
(109, 'Milk', 15.00, 50, 1),
(110, 'Bread', 25.00, 30, 1),
(112, 'Milk', 15.00, 50, 1),
(113, 'Bread', 25.00, 30, 1),
(115, 'Milk', 15.00, 50, 1),
(116, 'Bread', 25.00, 30, 1),
(118, 'Milk', 15.00, 50, 1),
(119, 'Bread', 25.00, 30, 1),
(121, 'Milk', 15.00, 50, 1),
(122, 'Bread', 25.00, 30, 1),
(124, 'Milk', 15.00, 50, 1),
(125, 'Bread', 25.00, 30, 1),
(127, 'Milk', 15.00, 50, 1),
(128, 'Bread', 25.00, 30, 1),
(130, 'Milk', 15.00, 50, 1),
(131, 'Bread', 25.00, 30, 1),
(133, 'Milk', 15.00, 50, 1),
(134, 'Bread', 25.00, 30, 1),
(136, 'Milk', 15.00, 50, 1),
(137, 'Bread', 25.00, 30, 1),
(139, 'Milk', 15.00, 50, 1),
(140, 'Bread', 25.00, 30, 1),
(142, 'Milk', 15.00, 50, 1),
(143, 'Bread', 25.00, 30, 1),
(145, 'Milk', 15.00, 50, 1),
(146, 'Bread', 25.00, 30, 1),
(148, 'Milk', 15.00, 50, 1),
(149, 'Bread', 25.00, 30, 1),
(151, 'Milk', 15.00, 50, 1),
(152, 'Bread', 25.00, 30, 1),
(154, 'Milk', 15.00, 50, 1),
(155, 'Bread', 25.00, 30, 1),
(157, 'Milk', 15.00, 50, 1),
(158, 'Bread', 25.00, 30, 1),
(160, 'Milk', 15.00, 50, 1),
(161, 'Bread', 25.00, 30, 1),
(163, 'Milk', 15.00, 50, 1),
(164, 'Bread', 25.00, 30, 1),
(166, 'Milk', 15.00, 50, 1),
(167, 'Bread', 25.00, 30, 1),
(169, 'Milk', 15.00, 50, 1),
(170, 'Bread', 25.00, 30, 1),
(172, 'Milk', 15.00, 50, 1),
(173, 'Bread', 25.00, 30, 1),
(175, 'Milk', 15.00, 50, 1),
(176, 'Bread', 25.00, 30, 1),
(178, 'Milk', 15.00, 50, 1),
(179, 'Bread', 25.00, 30, 1),
(181, 'Milk', 15.00, 50, 1),
(182, 'Bread', 25.00, 30, 1),
(184, 'Milk', 15.00, 50, 1),
(185, 'Bread', 25.00, 30, 1),
(187, 'Milk', 15.00, 50, 1),
(188, 'Bread', 25.00, 30, 1),
(190, 'Milk', 15.00, 50, 1),
(191, 'Bread', 25.00, 30, 1),
(193, 'Milk', 15.00, 50, 1),
(194, 'Bread', 25.00, 30, 1),
(196, 'Milk', 15.00, 50, 1),
(197, 'Bread', 25.00, 30, 1),
(199, 'Milk', 15.00, 50, 1),
(200, 'Bread', 25.00, 30, 1),
(202, 'Milk', 15.00, 50, 1),
(203, 'Bread', 25.00, 30, 1),
(205, 'Milk', 15.00, 50, 1),
(206, 'Bread', 25.00, 30, 1),
(208, 'Milk', 15.00, 50, 1),
(209, 'Bread', 25.00, 30, 1),
(211, 'Milk', 15.00, 50, 1),
(212, 'Bread', 25.00, 30, 1),
(214, 'Milk', 15.00, 50, 1),
(215, 'Bread', 25.00, 30, 1),
(217, 'Milk', 15.00, 50, 1),
(218, 'Bread', 25.00, 30, 1),
(220, 'Milk', 15.00, 50, 1),
(221, 'Bread', 25.00, 30, 1),
(223, 'Milk', 15.00, 50, 1),
(224, 'Bread', 25.00, 30, 1),
(226, 'Milk', 15.00, 50, 1),
(227, 'Bread', 25.00, 30, 1),
(229, 'Milk', 15.00, 50, 1),
(230, 'Bread', 25.00, 30, 1),
(232, 'Milk', 15.00, 50, 1),
(233, 'Bread', 25.00, 30, 1),
(235, 'Milk', 15.00, 50, 1),
(236, 'Bread', 25.00, 30, 1),
(238, 'Milk', 15.00, 50, 1),
(239, 'Bread', 25.00, 30, 1),
(241, 'Milk', 15.00, 50, 1),
(242, 'Bread', 25.00, 30, 1),
(244, 'Milk', 15.00, 50, 1),
(245, 'Bread', 25.00, 30, 1),
(247, 'Milk', 15.00, 50, 1),
(248, 'Bread', 25.00, 30, 1),
(250, 'Milk', 15.00, 50, 1),
(251, 'Bread', 25.00, 30, 1),
(253, 'Milk', 15.00, 50, 1),
(254, 'Bread', 25.00, 30, 1),
(256, 'Milk', 15.00, 50, 1),
(257, 'Bread', 25.00, 30, 1),
(259, 'Milk', 15.00, 50, 1),
(260, 'Bread', 25.00, 30, 1),
(262, 'Milk', 15.00, 50, 1),
(263, 'Bread', 25.00, 30, 1),
(265, 'Milk', 15.00, 50, 1),
(266, 'Bread', 25.00, 30, 1),
(268, 'Milk', 15.00, 50, 1),
(269, 'Bread', 25.00, 30, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `SaleID` int(11) NOT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `QuantitySold` int(11) DEFAULT NULL,
  `SaleDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`SaleID`, `ProductID`, `QuantitySold`, `SaleDate`) VALUES
(1, 7, 2, '2025-05-20'),
(2, 7, 2, '2025-05-20'),
(3, 7, 2, '2025-05-20'),
(4, 7, 2, '2025-05-20'),
(5, 7, 2, '2025-05-20'),
(6, 7, 2, '2025-05-20'),
(7, 7, 2, '2025-05-20'),
(8, 7, 2, '2025-05-20'),
(9, 7, 2, '2025-05-20'),
(10, 7, 2, '2025-05-20'),
(11, 7, 2, '2025-05-20'),
(12, 7, 2, '2025-05-20'),
(13, 7, 2, '2025-05-20'),
(14, 7, 2, '2025-05-20'),
(15, 7, 2, '2025-05-20'),
(16, 7, 2, '2025-05-20'),
(17, 7, 2, '2025-05-20'),
(18, 7, 2, '2025-05-20'),
(19, 7, 2, '2025-05-20'),
(20, 7, 2, '2025-05-20'),
(21, 7, 2, '2025-05-20'),
(22, 7, 2, '2025-05-20'),
(23, 7, 2, '2025-05-20'),
(24, 7, 2, '2025-05-20'),
(25, 7, 2, '2025-05-20'),
(26, 7, 2, '2025-05-20'),
(27, 7, 2, '2025-05-20'),
(28, 7, 2, '2025-05-20'),
(29, 7, 2, '2025-05-20'),
(30, 7, 2, '2025-05-20'),
(31, 7, 2, '2025-05-20'),
(32, 7, 2, '2025-05-20'),
(33, 7, 2, '2025-05-20'),
(34, 7, 2, '2025-05-20'),
(35, 7, 2, '2025-05-20'),
(36, 7, 2, '2025-05-20'),
(37, 7, 2, '2025-05-20'),
(38, 7, 2, '2025-05-20'),
(39, 7, 2, '2025-05-20'),
(40, 7, 2, '2025-05-20'),
(41, 7, 2, '2025-05-20'),
(42, 7, 2, '2025-05-20'),
(43, 7, 2, '2025-05-20'),
(44, 7, 2, '2025-05-20'),
(45, 7, 2, '2025-05-20'),
(46, 7, 2, '2025-05-20'),
(47, 7, 2, '2025-05-20'),
(48, 7, 2, '2025-05-20'),
(49, 7, 2, '2025-05-20'),
(50, 7, 2, '2025-05-20'),
(51, 7, 2, '2025-05-20'),
(52, 7, 2, '2025-05-20'),
(53, 7, 2, '2025-05-20'),
(54, 7, 2, '2025-05-20'),
(55, 7, 2, '2025-05-20'),
(56, 7, 2, '2025-05-20'),
(57, 7, 2, '2025-05-20'),
(58, 7, 2, '2025-05-20'),
(59, 7, 2, '2025-05-20'),
(60, 7, 2, '2025-05-20'),
(61, 7, 2, '2025-05-20'),
(62, 7, 2, '2025-05-20'),
(63, 7, 2, '2025-05-20'),
(64, 7, 2, '2025-05-20'),
(65, 7, 2, '2025-05-20'),
(66, 7, 2, '2025-05-20'),
(67, 7, 2, '2025-05-20'),
(68, 7, 2, '2025-05-20'),
(69, 7, 2, '2025-05-20'),
(70, 7, 2, '2025-05-20'),
(71, 7, 2, '2025-05-20'),
(72, 7, 2, '2025-05-20'),
(73, 7, 2, '2025-05-20'),
(74, 7, 2, '2025-05-20'),
(75, 7, 2, '2025-05-20'),
(76, 7, 2, '2025-05-20'),
(77, 7, 2, '2025-05-20'),
(78, 7, 2, '2025-05-20'),
(79, 7, 2, '2025-05-20'),
(80, 7, 2, '2025-05-20'),
(81, 7, 2, '2025-05-20');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `SupplierID` int(11) NOT NULL,
  `SupplierName` varchar(100) DEFAULT NULL,
  `ContactNumber` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`SupplierID`, `SupplierName`, `ContactNumber`) VALUES
(1, 'FreshFoods', '01001234567'),
(9, 'FreshFoods', '01001234567'),
(10, 'FreshFoods', '01001234567'),
(11, 'FreshFoods', '01001234567'),
(12, 'FreshFoods', '01001234567'),
(13, 'FreshFoods', '01001234567'),
(14, 'FreshFoods', '01001234567'),
(15, 'FreshFoods', '01001234567'),
(16, 'FreshFoods', '01001234567'),
(17, 'FreshFoods', '01001234567'),
(18, 'FreshFoods', '01001234567'),
(19, 'FreshFoods', '01001234567'),
(20, 'FreshFoods', '01001234567'),
(21, 'FreshFoods', '01001234567'),
(22, 'FreshFoods', '01001234567'),
(23, 'FreshFoods', '01001234567'),
(24, 'FreshFoods', '01001234567'),
(25, 'FreshFoods', '01001234567'),
(26, 'FreshFoods', '01001234567'),
(27, 'FreshFoods', '01001234567'),
(28, 'FreshFoods', '01001234567'),
(29, 'FreshFoods', '01001234567'),
(30, 'FreshFoods', '01001234567'),
(31, 'FreshFoods', '01001234567'),
(32, 'FreshFoods', '01001234567'),
(33, 'FreshFoods', '01001234567'),
(34, 'FreshFoods', '01001234567'),
(35, 'FreshFoods', '01001234567'),
(36, 'FreshFoods', '01001234567'),
(37, 'FreshFoods', '01001234567'),
(38, 'FreshFoods', '01001234567'),
(39, 'FreshFoods', '01001234567'),
(40, 'FreshFoods', '01001234567'),
(41, 'FreshFoods', '01001234567'),
(42, 'FreshFoods', '01001234567'),
(43, 'FreshFoods', '01001234567'),
(44, 'FreshFoods', '01001234567'),
(45, 'FreshFoods', '01001234567'),
(46, 'FreshFoods', '01001234567'),
(47, 'FreshFoods', '01001234567'),
(48, 'FreshFoods', '01001234567'),
(49, 'FreshFoods', '01001234567'),
(50, 'FreshFoods', '01001234567'),
(51, 'FreshFoods', '01001234567'),
(52, 'FreshFoods', '01001234567'),
(53, 'FreshFoods', '01001234567'),
(54, 'FreshFoods', '01001234567'),
(55, 'FreshFoods', '01001234567'),
(56, 'FreshFoods', '01001234567'),
(57, 'FreshFoods', '01001234567'),
(58, 'FreshFoods', '01001234567'),
(59, 'FreshFoods', '01001234567'),
(60, 'FreshFoods', '01001234567'),
(61, 'FreshFoods', '01001234567'),
(62, 'FreshFoods', '01001234567'),
(63, 'FreshFoods', '01001234567'),
(64, 'FreshFoods', '01001234567'),
(65, 'FreshFoods', '01001234567'),
(66, 'FreshFoods', '01001234567'),
(67, 'FreshFoods', '01001234567'),
(68, 'FreshFoods', '01001234567'),
(69, 'FreshFoods', '01001234567'),
(70, 'FreshFoods', '01001234567'),
(71, 'FreshFoods', '01001234567'),
(72, 'FreshFoods', '01001234567'),
(73, 'FreshFoods', '01001234567'),
(74, 'FreshFoods', '01001234567'),
(75, 'FreshFoods', '01001234567'),
(76, 'FreshFoods', '01001234567'),
(77, 'FreshFoods', '01001234567'),
(78, 'FreshFoods', '01001234567'),
(79, 'FreshFoods', '01001234567'),
(80, 'FreshFoods', '01001234567'),
(81, 'FreshFoods', '01001234567'),
(82, 'FreshFoods', '01001234567'),
(83, 'FreshFoods', '01001234567'),
(84, 'FreshFoods', '01001234567'),
(85, 'FreshFoods', '01001234567'),
(86, 'FreshFoods', '01001234567'),
(87, 'FreshFoods', '01001234567'),
(88, 'FreshFoods', '01001234567'),
(89, 'FreshFoods', '01001234567'),
(90, 'FreshFoods', '01001234567'),
(91, 'FreshFoods', '01001234567'),
(92, 'FreshFoods', '01001234567'),
(93, 'FreshFoods', '01001234567'),
(94, 'FreshFoods', '01001234567'),
(95, 'FreshFoods', '01001234567'),
(96, 'FreshFoods', '01001234567'),
(97, 'FreshFoods', '01001234567'),
(98, 'FreshFoods', '01001234567');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`ProductID`),
  ADD KEY `SupplierID` (`SupplierID`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`SaleID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`SupplierID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `ProductID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=271;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `SaleID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `SupplierID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `suppliers` (`SupplierID`);

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`ProductID`) REFERENCES `products` (`ProductID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
