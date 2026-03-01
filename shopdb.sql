-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 28, 2026 at 06:54 AM
-- Server version: 5.7.24
-- PHP Version: 8.2.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shopdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `message` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderId` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `address` text,
  `phone` varchar(20) DEFAULT NULL,
  `slip` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `qty`, `price`) VALUES
(2, 8, 13, 1, 176000),
(3, 8, 15, 1, 67500),
(4, 9, 16, 1, 240);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `image` text,
  `detail` text,
  `stock` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `image`, `detail`, `stock`) VALUES
(37, 'ดัมเบลหุ้มยาง North Fitness', 29000, 'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcRDnq8mdqKhh2KOG5TRA7d1B0xVyigtIUDCMeV19_RQ4R5sok70qdY748C9vWuWhnbIhytFh5vQfW8u5BSpFSMV7ZhSexVFNJ2GQVow-sqwNR9oAaPOxhBrroKZ49W6_NCPu39RPg&usqp=CAc', 'ดัมเบลหุ้มยาง North Fitness รุ่น DVR 30 คุณภาพสูงที่ออกแบบมาเพื่อการฝึกกล้ามเนื้อที่มีประสิทธิภาพ ด้ามจับทำจากวัสดุที่ทนทานและมีพื้นผิวกันลื่น เพื่อความปลอดภัยในการใช้งาน น้ำหนักที่หลากหลายช่วยให้ผู้ใช้สามารถปรับเปลี่ยนการฝึกได้ตามความต้องการ เหมาะสำหรับการใช้งานทั้งในบ้านและฟิตเนส', 3),
(38, 'ดัมเบลหุ้มยาง North Fitness รุ่น SKG10 ', 69000, 'https://northfitnessthailand.com/wp-content/uploads/2025/11/dumbell-north-fitness-SKG10.webp', 'ดัมเบลหุ้มยาง North Fitness รุ่น SKG10 รุ่นใหม่ แข็งแรงทนทาน กันสนิม ด้ามจับทำจากวัสดุที่ทนทานและมีพื้นผิวกันลื่น เพื่อความปลอดภัยในการใช้งาน น้ำหนักที่หลากหลายช่วยให้ผู้ใช้สามารถปรับเปลี่ยนการฝึกได้ตามความต้องการ เหมาะสำหรับการใช้งานทั้งในบ้านและฟิตเนส', 0),
(39, 'ลู่วิ่งไฟฟ้า North Fitness รุ่น NT91 ', 19000, 'https://northfitnessthailand.com/wp-content/uploads/2024/05/treadmill-NT91-1.webp', 'ลู่วิ่งไฟฟ้าสำหรับใช้ในบ้านต้อง ลู่วิ่งไฟฟ้า North Fitness รุ่น NT91 เป็นลู่วิ่งที่ออกแบบมาให้ใช้งานง่ายและมีความทนทานช่วยให้คุณวิ่งหรือเดินได้ตามที่ต้องการในทุกๆวัน คุณสามารถปรับความเร็วหรือความชันได้ตามที่ต้องการและยังสามารถรองรับน้ำหนักได้ถึง 110 กก.ทำให้คุณวิ่งได้อย่างมั่นใจ', 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderId`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
