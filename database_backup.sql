/*
SQLyog Community v12.4.0 (64 bit)
MySQL - 10.4.32-MariaDB : Database - plant_nursery_db
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`plant_nursery_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `plant_nursery_db`;

/*Table structure for table `__efmigrationshistory` */

DROP TABLE IF EXISTS `__efmigrationshistory`;

CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) NOT NULL,
  `ProductVersion` varchar(32) NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `__efmigrationshistory` */

/*Table structure for table `analytics` */

DROP TABLE IF EXISTS `analytics`;

CREATE TABLE `analytics` (
  `analytics_id` int(11) NOT NULL AUTO_INCREMENT,
  `plant_id` int(11) DEFAULT NULL,
  `total_sold` int(11) DEFAULT NULL,
  `total_revenue` decimal(10,2) DEFAULT NULL,
  `report_date` date DEFAULT NULL,
  PRIMARY KEY (`analytics_id`),
  KEY `plant_id` (`plant_id`),
  CONSTRAINT `analytics_ibfk_1` FOREIGN KEY (`plant_id`) REFERENCES `plants` (`plant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `analytics` */

/*Table structure for table `customers` */

DROP TABLE IF EXISTS `customers`;

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `customers` */

insert  into `customers`(`customer_id`,`name`,`email`,`contact_number`,`address`,`created_at`,`updated_at`) values 
(1,'Gerald Paul D. Suriaga ','suriagageraldpaul@mail.com','09120336800','koronadal City','2026-04-19 10:28:15','2026-04-26 21:19:03'),
(2,'Cristian Agapay','AgapayCristian@mail.com','09689878157','Davao City\r\n','2026-04-19 10:28:15','2026-04-26 21:19:49'),
(3,'Vic James Gomez','Vicgomez@mail.com','0988380417','Kidapawan City','2026-04-19 10:28:15','2026-04-26 21:20:34'),
(4,'LG june Pareja','pareja123@mail.com','09372267646','Koronadal City','2026-04-19 10:28:15','2026-04-26 21:21:52'),
(5,'Kevin Benez','benez223@mail.com','09596197007','Tacurong City','2026-04-19 10:28:15','2026-04-26 21:22:23'),
(6,'Rhea Sultan','Sultan452@gmail.com','09238273721','Polomolok City','2026-04-26 21:25:28','2026-04-26 21:25:28'),
(7,'KING JAY','KING@gmail.com','09689878157','Koronadal City','2026-04-27 11:24:32','2026-04-27 11:24:32');

/*Table structure for table `employees` */

DROP TABLE IF EXISTS `employees`;

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `role` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `employees` */

insert  into `employees`(`employee_id`,`name`,`role`,`email`,`contact_number`,`created_at`,`updated_at`) values 
(1,'Gerald Paul D. Suriaga','Admin','Suriagageraldpaul@mail.com','09263749902','2026-04-19 10:28:21','2026-05-08 13:56:39'),
(2,'Agapay','Admin','emp2@mail.com','09532319663','2026-04-19 10:28:21','2026-05-06 21:45:15'),
(3,'Benez','Staff','emp3@mail.com','0969051954','2026-04-19 10:28:21','2026-05-06 21:43:11'),
(4,'Gomez','Staff','emp4@mail.com','09748300814','2026-04-19 10:28:21','2026-05-06 21:45:15'),
(5,'Pareja','Staff','emp5@mail.com','09534348239','2026-04-19 10:28:21','2026-05-06 21:43:11'),
(7,'Admin Principal','Admin','admin@nursery.com','000-000','2026-05-06 21:57:03','2026-05-06 21:57:03'),
(11,'sultan','Staff','Sultan452@gmail.com','09120336800','2026-05-08 15:12:07','2026-05-08 15:12:07'),
(13,'firewolfcurry','Staff','firewolfcurry@gmail.com','09238273721','2026-05-09 09:05:24','2026-05-09 09:05:24');

/*Table structure for table `inventory_logs` */

DROP TABLE IF EXISTS `inventory_logs`;

CREATE TABLE `inventory_logs` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `plant_id` int(11) DEFAULT NULL,
  `change_type` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `log_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `plant_id` (`plant_id`),
  CONSTRAINT `inventory_logs_ibfk_1` FOREIGN KEY (`plant_id`) REFERENCES `plants` (`plant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `inventory_logs` */

insert  into `inventory_logs`(`log_id`,`plant_id`,`change_type`,`quantity`,`log_date`,`remarks`) values 
(1,63,'Sale',2,'2026-04-27 10:34:10','Sold in Order #37'),
(2,26,'Sale',5,'2026-04-27 11:19:19','Sold in Order #38'),
(3,5000,'Sale',6,'2026-04-27 13:56:25','Sold in Order #40'),
(4,6,'Sale',19,'2026-04-27 13:59:38','Sold in Order #41'),
(5,12,'Sale',0,'2026-05-06 13:52:03','Sold in Order #42'),
(6,16,'Sale',0,'2026-05-06 13:52:04','Sold in Order #42'),
(7,17,'Sale',0,'2026-05-06 13:52:04','Sold in Order #42'),
(8,35,'Sale',0,'2026-05-06 13:52:04','Sold in Order #42'),
(9,126,'Sale',0,'2026-05-06 13:52:04','Sold in Order #42'),
(10,5001,'Sale',0,'2026-05-06 13:54:04','Sold in Order #43'),
(11,5001,'Sale',0,'2026-05-06 13:58:38','Sold in Order #44'),
(12,15,'Sale',1,'2026-05-06 15:02:09','Sold in Order #45'),
(13,16,'Sale',1,'2026-05-06 16:02:33','Sold in Order #46'),
(14,12,'Sale',1,'2026-05-06 16:20:04','Order #47'),
(15,3,'Sale',4,'2026-05-06 17:09:47','Sale Order #48'),
(16,13,'Sale',4,'2026-05-06 17:09:47','Sale Order #48'),
(17,5002,'Sale',1,'2026-05-06 17:10:39','Sale Order #50'),
(18,24,'Sale',10,'2026-05-08 13:39:25','Sale Order #51');

/*Table structure for table `order_items` */

DROP TABLE IF EXISTS `order_items`;

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `plant_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `price` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `plant_id` (`plant_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`plant_id`) REFERENCES `plants` (`plant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=281 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `order_items` */

insert  into `order_items`(`order_item_id`,`order_id`,`plant_id`,`quantity`,`price`,`subtotal`) values 
(1,17,11,4,74.46,NULL),
(2,20,8,4,194.50,NULL),
(3,6,6,1,91.08,NULL),
(4,26,12,4,238.68,NULL),
(5,11,6,4,110.96,NULL),
(6,17,9,3,30.64,NULL),
(7,20,6,5,477.95,NULL),
(8,21,8,5,497.27,NULL),
(9,9,3,5,186.96,NULL),
(10,17,3,1,460.45,NULL),
(11,10,5,3,252.57,NULL),
(12,15,5,5,34.64,NULL),
(13,7,5,2,246.98,NULL),
(14,26,7,4,134.65,NULL),
(15,20,3,5,412.38,NULL),
(16,18,11,1,459.85,NULL),
(17,23,8,2,409.24,NULL),
(18,14,12,4,10.35,NULL),
(19,7,12,2,214.20,NULL),
(20,21,7,1,359.29,NULL),
(21,26,9,5,401.46,NULL),
(22,10,6,4,167.96,NULL),
(23,15,9,3,222.48,NULL),
(24,8,9,1,111.73,NULL),
(25,7,11,2,87.63,NULL),
(26,24,7,3,371.15,NULL),
(27,14,11,3,222.57,NULL),
(28,3,3,2,47.03,NULL),
(29,6,12,5,62.46,NULL),
(30,19,9,3,423.51,NULL),
(31,22,6,1,469.97,NULL),
(32,12,11,5,137.61,NULL),
(33,16,4,1,85.64,NULL),
(34,11,7,1,432.27,NULL),
(35,21,12,4,309.32,NULL),
(36,13,8,1,174.35,NULL),
(37,6,10,3,456.68,NULL),
(38,26,4,2,112.70,NULL),
(39,6,3,4,216.25,NULL),
(40,8,11,1,93.21,NULL),
(41,21,4,2,135.42,NULL),
(42,3,12,2,371.88,NULL),
(43,22,11,1,436.71,NULL),
(44,16,12,1,491.12,NULL),
(45,15,6,4,166.60,NULL),
(46,9,5,4,160.42,NULL),
(47,25,10,2,164.02,NULL),
(48,14,8,5,315.02,NULL),
(49,16,7,4,429.54,NULL),
(50,4,9,3,321.05,NULL),
(51,9,6,3,410.77,NULL),
(52,7,3,1,162.19,NULL),
(53,3,9,1,56.97,NULL),
(54,5,10,3,265.19,NULL),
(55,5,11,3,112.16,NULL),
(56,6,4,2,341.05,NULL),
(57,2,12,4,231.34,NULL),
(58,18,4,5,307.37,NULL),
(59,11,11,3,72.02,NULL),
(60,11,4,4,7.36,NULL),
(61,25,9,5,245.81,NULL),
(62,10,10,4,340.60,NULL),
(63,13,9,3,214.07,NULL),
(64,8,4,3,244.08,NULL),
(65,19,4,4,200.26,NULL),
(66,13,5,5,272.09,NULL),
(67,26,6,1,445.04,NULL),
(68,13,10,1,101.57,NULL),
(69,21,11,2,103.32,NULL),
(70,9,4,1,382.22,NULL),
(71,4,4,3,255.71,NULL),
(72,18,10,1,308.04,NULL),
(73,24,8,1,412.10,NULL),
(74,13,11,5,192.73,NULL),
(75,14,7,2,115.37,NULL),
(76,18,3,5,130.47,NULL),
(77,26,11,5,17.37,NULL),
(78,9,8,3,285.50,NULL),
(79,23,6,1,77.46,NULL),
(80,21,9,4,183.00,NULL),
(81,26,8,1,164.22,NULL),
(82,7,10,2,186.99,NULL),
(83,11,12,2,431.49,NULL),
(84,17,12,2,64.96,NULL),
(85,3,8,2,156.03,NULL),
(86,23,12,1,71.29,NULL),
(87,19,12,3,416.35,NULL),
(88,4,11,4,416.35,NULL),
(89,6,8,4,221.20,NULL),
(90,4,10,5,483.25,NULL),
(91,22,5,5,123.45,NULL),
(92,2,3,1,91.99,NULL),
(93,5,12,1,253.40,NULL),
(94,20,11,5,48.99,NULL),
(95,15,7,4,382.61,NULL),
(96,12,12,5,294.81,NULL),
(97,23,9,4,382.28,NULL),
(98,20,7,5,413.00,NULL),
(99,10,12,5,499.98,NULL),
(100,9,12,5,483.15,NULL),
(101,17,10,2,226.74,NULL),
(102,9,11,5,418.20,NULL),
(103,9,10,2,8.65,NULL),
(104,5,6,2,131.10,NULL),
(105,10,3,5,448.98,NULL),
(106,5,5,4,74.42,NULL),
(107,14,3,3,347.17,NULL),
(108,22,3,3,302.69,NULL),
(109,25,6,3,263.88,NULL),
(110,13,6,5,134.33,NULL),
(111,2,9,1,442.01,NULL),
(112,22,12,4,128.41,NULL),
(113,11,3,5,284.26,NULL),
(114,2,11,4,317.13,NULL),
(115,15,10,1,122.74,NULL),
(116,12,9,1,12.03,NULL),
(117,23,10,4,264.01,NULL),
(118,2,4,1,343.29,NULL),
(119,13,4,3,459.26,NULL),
(120,5,7,3,459.80,NULL),
(121,13,12,4,417.94,NULL),
(122,3,7,5,168.42,NULL),
(123,12,8,4,95.11,NULL),
(124,7,8,5,379.44,NULL),
(125,15,11,3,183.16,NULL),
(126,7,7,1,295.40,NULL),
(127,10,7,3,280.17,NULL),
(128,19,11,5,59.94,NULL),
(129,22,7,4,306.63,NULL),
(130,4,5,4,202.02,NULL),
(131,19,8,5,406.87,NULL),
(132,19,10,1,342.52,NULL),
(133,16,9,5,180.26,NULL),
(134,8,7,2,450.10,NULL),
(135,23,3,1,246.14,NULL),
(136,18,6,4,119.82,NULL),
(137,26,10,3,58.41,NULL),
(138,18,9,4,430.37,NULL),
(139,25,8,4,420.08,NULL),
(140,9,9,2,381.34,NULL),
(141,21,10,3,190.44,NULL),
(142,25,12,4,279.31,NULL),
(143,23,4,5,12.47,NULL),
(144,8,6,1,368.34,NULL),
(145,10,11,4,302.09,NULL),
(146,24,6,4,31.43,NULL),
(147,17,4,2,110.76,NULL),
(148,2,10,3,247.77,NULL),
(149,14,6,2,26.56,NULL),
(150,24,12,3,21.42,NULL),
(151,15,3,3,231.77,NULL),
(152,26,3,2,73.96,NULL),
(153,12,6,5,49.19,NULL),
(154,8,10,5,316.97,NULL),
(155,8,12,5,114.39,NULL),
(156,20,4,5,350.18,NULL),
(157,17,5,1,8.68,NULL),
(158,3,5,4,224.07,NULL),
(159,25,4,4,55.58,NULL),
(160,14,4,4,260.43,NULL),
(161,22,4,2,378.86,NULL),
(162,6,9,5,5.31,NULL),
(163,24,11,5,320.12,NULL),
(164,12,4,4,356.83,NULL),
(165,16,11,1,414.21,NULL),
(166,14,9,3,398.49,NULL),
(167,17,8,1,262.01,NULL),
(168,12,7,5,219.86,NULL),
(169,14,10,2,300.20,NULL),
(170,13,7,3,42.93,NULL),
(171,23,11,5,75.03,NULL),
(172,26,5,5,77.01,NULL),
(173,9,7,5,69.98,NULL),
(174,17,7,1,244.99,NULL),
(175,10,4,4,62.63,NULL),
(176,4,7,4,390.17,NULL),
(177,3,4,2,481.87,NULL),
(178,22,8,4,202.93,NULL),
(179,20,5,5,391.61,NULL),
(180,4,8,2,111.72,NULL),
(181,19,7,2,165.16,NULL),
(182,16,6,1,376.42,NULL),
(183,24,4,4,83.29,NULL),
(184,24,10,2,33.10,NULL),
(185,14,5,4,14.86,NULL),
(186,5,8,2,109.68,NULL),
(187,10,9,2,358.00,NULL),
(188,23,7,2,170.93,NULL),
(189,8,3,2,348.55,NULL),
(190,6,7,2,305.07,NULL),
(191,11,8,5,63.29,NULL),
(192,3,10,1,432.31,NULL),
(193,24,9,3,47.87,NULL),
(194,2,5,3,425.30,NULL),
(195,5,9,1,249.66,NULL),
(196,16,8,1,247.33,NULL),
(197,2,6,1,124.02,NULL),
(198,6,5,4,157.00,NULL),
(199,12,10,3,479.53,NULL),
(200,15,8,5,13.22,NULL),
(201,20,9,1,429.59,NULL),
(202,2,7,3,359.13,NULL),
(203,18,5,3,317.37,NULL),
(204,11,9,1,199.79,NULL),
(205,17,6,4,203.19,NULL),
(206,18,12,3,228.46,NULL),
(207,12,5,2,430.70,NULL),
(208,4,12,2,143.30,NULL),
(209,22,9,1,244.15,NULL),
(210,13,3,1,225.65,NULL),
(211,20,12,2,145.96,NULL),
(212,19,6,5,53.54,NULL),
(213,21,6,4,414.36,NULL),
(214,21,5,3,225.59,NULL),
(215,5,4,2,472.46,NULL),
(216,8,8,1,490.50,NULL),
(217,7,4,3,446.35,NULL),
(218,23,5,5,369.44,NULL),
(219,4,3,3,279.63,NULL),
(220,8,5,2,367.52,NULL),
(221,18,8,3,367.21,NULL),
(222,4,6,5,439.15,NULL),
(223,21,3,2,483.33,NULL),
(224,15,12,4,462.47,NULL),
(225,16,3,2,108.44,NULL),
(226,19,3,5,473.35,NULL),
(227,20,10,2,486.22,NULL),
(228,2,8,5,40.39,NULL),
(229,12,3,3,328.20,NULL),
(230,6,11,2,165.97,NULL),
(231,25,11,5,416.32,NULL),
(232,11,5,5,346.73,NULL),
(233,11,10,2,201.76,NULL),
(234,16,10,1,458.36,NULL),
(235,25,3,2,163.95,NULL),
(236,10,8,1,83.25,NULL),
(237,3,6,2,222.28,NULL),
(238,24,5,2,201.30,NULL),
(239,15,4,5,2.48,NULL),
(240,16,5,1,308.44,NULL),
(241,25,5,4,479.33,NULL),
(242,22,10,3,401.34,NULL),
(243,5,3,2,216.44,NULL),
(244,18,7,1,169.82,NULL),
(245,19,5,5,433.59,NULL),
(246,7,6,2,227.02,NULL),
(247,3,11,4,78.29,NULL),
(248,7,9,1,471.42,NULL),
(249,24,3,4,81.17,NULL),
(250,25,7,2,370.08,NULL),
(252,2,10,2,150.00,NULL),
(254,36,8,15,145.00,NULL),
(255,37,63,2,5000.00,NULL),
(256,38,26,5,500.00,NULL),
(257,40,5000,6,999.00,NULL),
(258,41,6,19,1561.00,NULL),
(259,42,12,0,1527.00,NULL),
(260,42,16,0,510.00,NULL),
(261,42,17,0,1006.00,NULL),
(262,42,35,0,1603.00,NULL),
(263,42,126,0,623.00,NULL),
(264,43,5001,0,299.00,NULL),
(265,44,5001,0,299.00,NULL),
(266,45,15,1,1660.00,1660.00),
(267,46,16,1,510.00,510.00),
(268,47,12,1,1527.00,1527.00),
(269,48,3,4,224.00,896.00),
(270,48,13,4,820.00,3280.00),
(271,50,5002,1,20.00,20.00),
(272,51,24,10,562.00,5620.00),
(273,52,1,1,1429.00,1429.00),
(274,53,51,3,1291.00,3873.00),
(275,53,17,1,1006.00,1006.00),
(276,53,11,2,1206.00,2412.00),
(277,53,17,4,1006.00,4024.00),
(279,55,5003,23,10000.00,230000.00);

/*Table structure for table `orders` */

DROP TABLE IF EXISTS `orders`;

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `orders` */

insert  into `orders`(`order_id`,`customer_id`,`employee_id`,`order_date`,`total_amount`,`status`) values 
(2,5,4,'2026-04-19 10:35:06',3686.43,'Completed'),
(3,2,4,'2026-04-19 10:35:06',1835.28,'Completed'),
(4,4,4,'2026-04-19 10:35:06',2340.62,'Completed'),
(5,2,3,'2026-04-19 10:35:06',3124.21,'Completed'),
(6,3,5,'2026-04-19 10:35:06',4567.66,'Completed'),
(7,3,3,'2026-04-19 10:35:06',3489.67,'Completed'),
(8,2,5,'2026-04-19 10:35:06',4376.67,'Completed'),
(9,5,1,'2026-04-19 10:35:06',2948.48,'Completed'),
(10,2,2,'2026-04-19 10:35:06',303.64,'Completed'),
(11,5,2,'2026-04-19 10:35:06',4299.00,'Completed'),
(12,4,3,'2026-04-19 10:35:06',2285.85,'Completed'),
(13,1,5,'2026-04-19 10:35:06',3076.55,'Completed'),
(14,4,5,'2026-04-19 10:35:06',1495.54,'Completed'),
(15,3,4,'2026-04-19 10:35:06',4987.27,'Completed'),
(16,5,5,'2026-04-19 10:35:06',1406.31,'Completed'),
(17,3,1,'2026-04-19 10:35:06',925.02,'Completed'),
(18,1,2,'2026-04-19 10:35:06',3565.26,'Completed'),
(19,5,3,'2026-04-19 10:35:06',1124.19,'Completed'),
(20,1,3,'2026-04-19 10:35:06',2774.48,'Completed'),
(21,1,1,'2026-04-19 10:35:06',410.28,'Completed'),
(22,2,1,'2026-04-19 10:35:06',290.40,'Completed'),
(23,4,1,'2026-04-19 10:35:06',4061.77,'Completed'),
(24,4,2,'2026-04-19 10:35:06',4222.94,'Completed'),
(25,1,4,'2026-04-19 10:35:06',4887.00,'Completed'),
(26,3,2,'2026-04-19 10:35:06',2781.88,'Completed'),
(36,6,NULL,'2026-04-27 08:24:17',2175.00,'Completed'),
(37,1,NULL,'2026-04-27 10:34:10',10000.00,'Completed'),
(38,3,NULL,'2026-04-27 11:19:19',2500.00,'Completed'),
(40,5,NULL,'2026-04-27 13:56:25',5994.00,'Completed'),
(41,7,NULL,'2026-04-27 13:59:38',29659.00,'Completed'),
(42,3,NULL,'2026-05-06 13:52:03',5269.00,'Completed'),
(43,7,NULL,'2026-05-06 13:54:04',14352.00,'Completed'),
(44,4,NULL,'2026-05-06 13:58:37',14651.00,'Completed'),
(45,2,NULL,'2026-05-06 15:02:09',3320.00,'Completed'),
(46,3,NULL,'2026-05-06 16:02:33',510.00,'Completed'),
(47,1,NULL,'2026-05-06 16:20:04',1527.00,'Completed'),
(48,7,NULL,'2026-05-06 17:09:47',4176.00,'Completed'),
(50,7,NULL,'2026-05-06 17:10:39',20.00,'Completed'),
(51,5,NULL,'2026-05-08 13:39:24',5620.00,'Completed'),
(52,1,NULL,'2026-05-09 21:19:16',1429.00,'Completed'),
(53,7,NULL,'2026-05-12 13:39:43',11315.00,'Completed'),
(55,3,NULL,'2026-05-13 08:31:25',230000.00,'Completed');

/*Table structure for table `payments` */

DROP TABLE IF EXISTS `payments`;

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_method` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `payments` */

insert  into `payments`(`payment_id`,`order_id`,`amount`,`payment_date`,`payment_method`) values 
(1,2,3686.43,'2026-04-19 10:35:27','Online'),
(2,3,1835.28,'2026-04-19 10:35:27','Online'),
(3,4,2340.62,'2026-04-19 10:35:27','Card'),
(4,5,3124.21,'2026-04-19 10:35:27','Card'),
(5,6,4567.66,'2026-04-19 10:35:27','Card'),
(6,7,3489.67,'2026-04-19 10:35:27','Online'),
(7,8,4376.67,'2026-04-19 10:35:27','Card'),
(8,9,2948.48,'2026-04-19 10:35:27','Online'),
(9,10,303.64,'2026-04-19 10:35:27','Online'),
(10,11,4299.00,'2026-04-19 10:35:27','Online'),
(11,12,2285.85,'2026-04-19 10:35:27','Card'),
(12,13,3076.55,'2026-04-19 10:35:27','Cash'),
(13,14,1495.54,'2026-04-19 10:35:27','Online'),
(14,15,4987.27,'2026-04-19 10:35:27','Online'),
(15,16,1406.31,'2026-04-19 10:35:27','Cash'),
(16,17,925.02,'2026-04-19 10:35:27','Card'),
(17,18,3565.26,'2026-04-19 10:35:27','Card'),
(18,19,1124.19,'2026-04-19 10:35:27','Card'),
(19,20,2774.48,'2026-04-19 10:35:27','Card'),
(20,21,410.28,'2026-04-19 10:35:27','Online'),
(21,22,290.40,'2026-04-19 10:35:27','Card'),
(22,23,4061.77,'2026-04-19 10:35:27','Online'),
(23,24,4222.94,'2026-04-19 10:35:27','Card'),
(24,25,4887.00,'2026-04-19 10:35:27','Cash'),
(25,26,2781.88,'2026-04-19 10:35:27','Cash'),
(26,52,1429.00,'2026-05-09 21:19:16','Cash'),
(27,53,11315.00,'2026-05-12 13:39:43','Online'),
(29,55,230000.00,'2026-05-13 08:31:25','Cash');

/*Table structure for table `plant_categories` */

DROP TABLE IF EXISTS `plant_categories`;

CREATE TABLE `plant_categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `plant_categories` */

insert  into `plant_categories`(`category_id`,`category_name`,`description`) values 
(1,'Indoor Plants','Indoor'),
(2,'Outdoor Plants','Outdoor'),
(3,'Medicinal Plants','Medicinal'),
(4,'Ornamental Plants','Decorative'),
(5,'Fruit Plants','Fruit bearing');

/*Table structure for table `plants` */

DROP TABLE IF EXISTS `plants`;

CREATE TABLE `plants` (
  `plant_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `care_instructions` text DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `supplier_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `species` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`plant_id`),
  KEY `category_id` (`category_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `plants_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `plant_categories` (`category_id`),
  CONSTRAINT `plants_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5004 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `plants` */

insert  into `plants`(`plant_id`,`name`,`category_id`,`price`,`care_instructions`,`stock_quantity`,`supplier_id`,`created_at`,`updated_at`,`species`) values 
(1,'Spider Plant #0001',NULL,1429.00,NULL,43,1,'2026-04-19 21:08:21','2026-05-13 09:09:49','Fern'),
(2,'Rubber Plant #0002',NULL,921.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(3,'Calathea Orbifolia #0003',NULL,224.00,NULL,51,1,'2026-04-19 21:08:21','2026-05-06 17:09:47','Indoor'),
(4,'Lavender #0004',NULL,941.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(5,'Calathea Orbifolia #0005',NULL,1298.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(6,'Philodendron #0006',NULL,1561.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-27 13:59:38','Fern'),
(7,'Boston Fern #0007',NULL,1072.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(8,'ZZ Plant #0008',NULL,1658.00,NULL,2,1,'2026-04-19 21:08:21','2026-04-27 08:24:17','Indoor'),
(9,'Calathea Orbifolia #0009',NULL,235.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(10,'Monstera Deliciosa #0010',NULL,1539.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(11,'Philodendron #0011',NULL,1206.00,NULL,53,1,'2026-04-19 21:08:21','2026-05-12 13:39:43','Fern'),
(12,'Aloe Vera #0012',NULL,1527.00,NULL,38,1,'2026-04-19 21:08:21','2026-05-06 16:20:04','Succulent'),
(13,'Fiddle Leaf Fig #0013',NULL,820.00,NULL,44,1,'2026-04-19 21:08:21','2026-05-06 17:09:47','Indoor'),
(14,'Spider Plant #0014',NULL,1542.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(15,'Spider Plant #0015',NULL,1660.00,NULL,21,1,'2026-04-19 21:08:21','2026-05-06 15:02:09','Tropical'),
(16,'Aloe Vera #0016',NULL,510.00,NULL,9,1,'2026-04-19 21:08:21','2026-05-06 16:02:33','Fern'),
(17,'Chinese Money Plant #0017',NULL,1006.00,NULL,17,1,'2026-04-19 21:08:21','2026-05-12 13:39:43','Succulent'),
(18,'Spider Plant #0018',NULL,1231.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(19,'Lavender #0019',NULL,228.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(20,'Chinese Money Plant #0020',NULL,531.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(21,'Calathea Orbifolia #0021',NULL,646.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(22,'Chinese Money Plant #0022',NULL,240.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(23,'Aloe Vera #0023',NULL,1246.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(24,'Pothos Gold #0024',NULL,562.00,NULL,7,1,'2026-04-19 21:08:21','2026-05-08 13:39:25','Flowering'),
(25,'Monstera Deliciosa #0025',NULL,1437.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(26,'Calathea Orbifolia #0026',NULL,689.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-27 11:19:19','Fern'),
(27,'Snake Plant #0027',NULL,1064.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(28,'Pothos Gold #0028',NULL,401.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(29,'ZZ Plant #0029',NULL,980.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(30,'Boston Fern #0030',NULL,1570.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(31,'Rubber Plant #0031',NULL,957.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(32,'Lavender #0032',NULL,397.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(33,'ZZ Plant #0033',NULL,1600.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(34,'Birds of Paradise #0034',NULL,961.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(35,'Monstera Deliciosa #0035',NULL,1603.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(36,'Fiddle Leaf Fig #0036',NULL,988.00,NULL,4,1,'2026-04-19 21:08:21','2026-04-27 08:19:54','Fern'),
(37,'Rubber Plant #0037',NULL,1214.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(38,'Snake Plant #0038',NULL,1123.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(39,'Fiddle Leaf Fig #0039',NULL,1587.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(40,'Monstera Deliciosa #0040',NULL,1002.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(41,'Calathea Orbifolia #0041',NULL,1165.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(42,'Chinese Money Plant #0042',NULL,1214.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(43,'Monstera Deliciosa #0043',NULL,355.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(44,'Snake Plant #0044',NULL,991.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(45,'Peace Lily #0045',NULL,285.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(46,'Snake Plant #0046',NULL,729.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(47,'Calathea Orbifolia #0047',NULL,1638.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(48,'Peace Lily #0048',NULL,1621.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(49,'Fiddle Leaf Fig #0049',NULL,1037.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(50,'Philodendron #0050',NULL,280.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(51,'Lavender #0051',NULL,1291.00,NULL,40,1,'2026-04-19 21:08:21','2026-05-12 13:39:43','Fern'),
(52,'Monstera Deliciosa #0052',NULL,389.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(53,'Lavender #0053',NULL,1160.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(54,'Monstera Deliciosa #0054',NULL,329.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(55,'Pothos Gold #0055',NULL,650.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(56,'Boston Fern #0056',NULL,1581.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(57,'Chinese Money Plant #0057',NULL,1213.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(58,'Aloe Vera #0058',NULL,1171.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(59,'Snake Plant #0059',NULL,921.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(60,'Lavender #0060',NULL,575.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(61,'Aloe Vera #0061',NULL,1299.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(62,'Rubber Plant #0062',NULL,357.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(63,'Calathea Orbifolia #0063',NULL,1003.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-27 10:34:10','Indoor'),
(64,'Boston Fern #0064',NULL,1388.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(65,'Boston Fern #0065',NULL,407.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(66,'ZZ Plant #0066',NULL,221.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(67,'Boston Fern #0067',NULL,1571.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(68,'Aloe Vera #0068',NULL,1497.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(69,'Aloe Vera #0069',NULL,1102.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(70,'Snake Plant #0070',NULL,298.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(71,'Pothos Gold #0071',NULL,1013.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(72,'Birds of Paradise #0072',NULL,1570.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(73,'Philodendron #0073',NULL,290.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(74,'Chinese Money Plant #0074',NULL,1623.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(75,'Boston Fern #0075',NULL,746.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(76,'Boston Fern #0076',NULL,1390.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(77,'Peace Lily #0077',NULL,1438.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(78,'Peace Lily #0078',NULL,645.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(79,'Fiddle Leaf Fig #0079',NULL,637.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(80,'Fiddle Leaf Fig #0080',NULL,1196.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(81,'Calathea Orbifolia #0081',NULL,472.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(82,'ZZ Plant #0082',NULL,1388.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(83,'Monstera Deliciosa #0083',NULL,377.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(84,'ZZ Plant #0084',NULL,290.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(85,'ZZ Plant #0085',NULL,1075.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(86,'Fiddle Leaf Fig #0086',NULL,656.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(87,'Aloe Vera #0087',NULL,968.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(88,'Snake Plant #0088',NULL,598.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(89,'Snake Plant #0089',NULL,1374.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(90,'Chinese Money Plant #0090',NULL,900.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(91,'Rubber Plant #0091',NULL,1509.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(92,'Peace Lily #0092',NULL,1272.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(93,'Rubber Plant #0093',NULL,723.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(94,'Calathea Orbifolia #0094',NULL,570.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(95,'Aloe Vera #0095',NULL,924.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(96,'Philodendron #0096',NULL,363.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(97,'Peace Lily #0097',NULL,1042.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(98,'Snake Plant #0098',NULL,1584.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(99,'ZZ Plant #0099',NULL,1695.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(100,'Philodendron #0100',NULL,369.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(101,'Calathea Orbifolia #0101',NULL,1194.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(102,'Pothos Gold #0102',NULL,1335.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(103,'Lavender #0103',NULL,602.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(104,'Calathea Orbifolia #0104',NULL,537.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(105,'Rubber Plant #0105',NULL,1332.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(106,'Rubber Plant #0106',NULL,286.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(107,'Rubber Plant #0107',NULL,634.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(108,'ZZ Plant #0108',NULL,1089.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(109,'Lavender #0109',NULL,294.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(110,'Pothos Gold #0110',NULL,1113.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(111,'Philodendron #0111',NULL,558.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(112,'Snake Plant #0112',NULL,1647.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(113,'Calathea Orbifolia #0113',NULL,1516.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(114,'Birds of Paradise #0114',NULL,226.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(115,'ZZ Plant #0115',NULL,517.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(116,'Birds of Paradise #0116',NULL,1516.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(117,'Aloe Vera #0117',NULL,271.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(118,'Birds of Paradise #0118',NULL,252.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(119,'Chinese Money Plant #0119',NULL,1184.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(120,'Aloe Vera #0120',NULL,854.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(121,'Fiddle Leaf Fig #0121',NULL,1317.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(122,'Birds of Paradise #0122',NULL,1148.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(123,'Peace Lily #0123',NULL,303.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(124,'Fiddle Leaf Fig #0124',NULL,487.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(125,'Boston Fern #0125',NULL,650.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(126,'Pothos Gold #0126',NULL,623.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(127,'Lavender #0127',NULL,868.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(128,'Pothos Gold #0128',NULL,942.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(129,'ZZ Plant #0129',NULL,1017.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(130,'Calathea Orbifolia #0130',NULL,664.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(131,'Pothos Gold #0131',NULL,841.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(132,'Boston Fern #0132',NULL,1326.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(133,'Boston Fern #0133',NULL,214.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(134,'Calathea Orbifolia #0134',NULL,1106.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(135,'Peace Lily #0135',NULL,1104.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(136,'Peace Lily #0136',NULL,1014.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(137,'ZZ Plant #0137',NULL,1419.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(138,'Lavender #0138',NULL,1312.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(139,'Monstera Deliciosa #0139',NULL,480.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(140,'Lavender #0140',NULL,991.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(141,'ZZ Plant #0141',NULL,1085.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(142,'Chinese Money Plant #0142',NULL,765.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(143,'Fiddle Leaf Fig #0143',NULL,742.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(144,'Calathea Orbifolia #0144',NULL,391.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(145,'Monstera Deliciosa #0145',NULL,1644.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(146,'Aloe Vera #0146',NULL,399.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(147,'ZZ Plant #0147',NULL,253.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(148,'Aloe Vera #0148',NULL,621.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(149,'Aloe Vera #0149',NULL,847.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(150,'Pothos Gold #0150',NULL,444.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(151,'Birds of Paradise #0151',NULL,1125.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(152,'Pothos Gold #0152',NULL,1527.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(153,'Pothos Gold #0153',NULL,937.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(154,'Birds of Paradise #0154',NULL,378.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(155,'Calathea Orbifolia #0155',NULL,433.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(156,'Snake Plant #0156',NULL,1654.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(157,'Birds of Paradise #0157',NULL,376.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(158,'Rubber Plant #0158',NULL,416.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(159,'Fiddle Leaf Fig #0159',NULL,1490.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(160,'Spider Plant #0160',NULL,566.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(161,'Philodendron #0161',NULL,1087.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(162,'Calathea Orbifolia #0162',NULL,616.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(163,'Aloe Vera #0163',NULL,844.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(164,'Lavender #0164',NULL,242.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(165,'Rubber Plant #0165',NULL,1634.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(166,'Rubber Plant #0166',NULL,508.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(167,'Fiddle Leaf Fig #0167',NULL,1534.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(168,'ZZ Plant #0168',NULL,1116.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(169,'Spider Plant #0169',NULL,1369.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(170,'Fiddle Leaf Fig #0170',NULL,1189.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(171,'Birds of Paradise #0171',NULL,768.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(172,'Birds of Paradise #0172',NULL,378.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(173,'Snake Plant #0173',NULL,1001.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(174,'Peace Lily #0174',NULL,990.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(175,'Pothos Gold #0175',NULL,904.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(176,'Snake Plant #0176',NULL,500.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(177,'ZZ Plant #0177',NULL,1017.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(178,'Monstera Deliciosa #0178',NULL,1212.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(179,'Philodendron #0179',NULL,337.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(180,'Chinese Money Plant #0180',NULL,655.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(181,'Aloe Vera #0181',NULL,787.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(182,'Boston Fern #0182',NULL,852.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(183,'Snake Plant #0183',NULL,1469.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(184,'Spider Plant #0184',NULL,294.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(185,'Rubber Plant #0185',NULL,326.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(186,'Rubber Plant #0186',NULL,1270.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(187,'ZZ Plant #0187',NULL,1492.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(188,'Fiddle Leaf Fig #0188',NULL,251.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(189,'Pothos Gold #0189',NULL,803.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(190,'Boston Fern #0190',NULL,1019.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(191,'Rubber Plant #0191',NULL,1134.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(192,'Peace Lily #0192',NULL,815.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(193,'Peace Lily #0193',NULL,980.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(194,'Lavender #0194',NULL,1345.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(195,'Fiddle Leaf Fig #0195',NULL,1444.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(196,'Chinese Money Plant #0196',NULL,1283.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(197,'Pothos Gold #0197',NULL,1525.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(198,'Calathea Orbifolia #0198',NULL,717.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(199,'Birds of Paradise #0199',NULL,293.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(200,'Monstera Deliciosa #0200',NULL,770.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(201,'Pothos Gold #0201',NULL,552.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(202,'Peace Lily #0202',NULL,1635.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(203,'ZZ Plant #0203',NULL,1443.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(204,'Boston Fern #0204',NULL,1528.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(205,'ZZ Plant #0205',NULL,1292.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(206,'Calathea Orbifolia #0206',NULL,1195.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(207,'Monstera Deliciosa #0207',NULL,1383.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(208,'Aloe Vera #0208',NULL,756.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(209,'Snake Plant #0209',NULL,287.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(210,'Spider Plant #0210',NULL,484.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(211,'Aloe Vera #0211',NULL,640.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(212,'Lavender #0212',NULL,1271.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(213,'Monstera Deliciosa #0213',NULL,1157.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(214,'Philodendron #0214',NULL,373.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(215,'Calathea Orbifolia #0215',NULL,887.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(216,'Aloe Vera #0216',NULL,331.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(217,'Fiddle Leaf Fig #0217',NULL,373.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(218,'Calathea Orbifolia #0218',NULL,1689.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(219,'Fiddle Leaf Fig #0219',NULL,250.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(220,'Rubber Plant #0220',NULL,1317.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(221,'Rubber Plant #0221',NULL,365.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(222,'Chinese Money Plant #0222',NULL,1495.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(223,'Rubber Plant #0223',NULL,268.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(224,'Calathea Orbifolia #0224',NULL,967.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(225,'Birds of Paradise #0225',NULL,669.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(226,'Rubber Plant #0226',NULL,1262.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(227,'Birds of Paradise #0227',NULL,538.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(228,'Spider Plant #0228',NULL,1497.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(229,'Monstera Deliciosa #0229',NULL,1499.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(230,'Pothos Gold #0230',NULL,701.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(231,'Spider Plant #0231',NULL,1245.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(232,'Birds of Paradise #0232',NULL,663.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(233,'Birds of Paradise #0233',NULL,902.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(234,'Spider Plant #0234',NULL,1641.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(235,'Birds of Paradise #0235',NULL,1252.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(236,'Chinese Money Plant #0236',NULL,818.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(237,'Fiddle Leaf Fig #0237',NULL,1017.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(238,'Peace Lily #0238',NULL,1661.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(239,'Fiddle Leaf Fig #0239',NULL,483.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(240,'Chinese Money Plant #0240',NULL,769.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(241,'Fiddle Leaf Fig #0241',NULL,1135.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(242,'Snake Plant #0242',NULL,718.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(243,'Lavender #0243',NULL,1442.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(244,'Birds of Paradise #0244',NULL,460.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(245,'Lavender #0245',NULL,1053.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(246,'Rubber Plant #0246',NULL,1676.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(247,'Boston Fern #0247',NULL,720.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(248,'Fiddle Leaf Fig #0248',NULL,1211.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(249,'Philodendron #0249',NULL,306.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(250,'Boston Fern #0250',NULL,1202.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(251,'Chinese Money Plant #0251',NULL,1470.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(252,'Philodendron #0252',NULL,327.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(253,'Rubber Plant #0253',NULL,476.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(254,'Fiddle Leaf Fig #0254',NULL,1235.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(255,'Rubber Plant #0255',NULL,1333.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(256,'Snake Plant #0256',NULL,1019.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(257,'Chinese Money Plant #0257',NULL,1691.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(258,'Rubber Plant #0258',NULL,385.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(259,'Boston Fern #0259',NULL,1649.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(260,'ZZ Plant #0260',NULL,707.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(261,'Fiddle Leaf Fig #0261',NULL,745.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(262,'Fiddle Leaf Fig #0262',NULL,1304.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(263,'ZZ Plant #0263',NULL,1269.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(264,'Boston Fern #0264',NULL,919.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(265,'Aloe Vera #0265',NULL,1041.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(266,'Boston Fern #0266',NULL,1161.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(267,'Pothos Gold #0267',NULL,461.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(268,'Philodendron #0268',NULL,332.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(269,'Calathea Orbifolia #0269',NULL,1402.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(270,'Fiddle Leaf Fig #0270',NULL,594.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(271,'Peace Lily #0271',NULL,838.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(272,'Calathea Orbifolia #0272',NULL,898.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(273,'Aloe Vera #0273',NULL,337.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(274,'Philodendron #0274',NULL,217.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(275,'Monstera Deliciosa #0275',NULL,826.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(276,'Aloe Vera #0276',NULL,564.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(277,'Boston Fern #0277',NULL,1467.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(278,'Calathea Orbifolia #0278',NULL,959.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(279,'Rubber Plant #0279',NULL,403.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(280,'Aloe Vera #0280',NULL,1382.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(281,'Boston Fern #0281',NULL,403.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(282,'ZZ Plant #0282',NULL,1613.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(283,'Fiddle Leaf Fig #0283',NULL,273.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(284,'Aloe Vera #0284',NULL,572.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(285,'Rubber Plant #0285',NULL,1559.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(286,'Birds of Paradise #0286',NULL,938.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(287,'Aloe Vera #0287',NULL,1650.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(288,'Lavender #0288',NULL,1440.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(289,'Pothos Gold #0289',NULL,396.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(290,'Philodendron #0290',NULL,1685.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(291,'ZZ Plant #0291',NULL,1526.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(292,'Spider Plant #0292',NULL,1548.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(293,'Lavender #0293',NULL,928.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(294,'Calathea Orbifolia #0294',NULL,207.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(295,'Pothos Gold #0295',NULL,1090.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(296,'Fiddle Leaf Fig #0296',NULL,1540.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(297,'Spider Plant #0297',NULL,1037.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(298,'Lavender #0298',NULL,614.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(299,'Snake Plant #0299',NULL,607.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(300,'Pothos Gold #0300',NULL,1256.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(301,'ZZ Plant #0301',NULL,1564.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(302,'Rubber Plant #0302',NULL,1621.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(303,'Philodendron #0303',NULL,254.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(304,'Fiddle Leaf Fig #0304',NULL,249.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(305,'Birds of Paradise #0305',NULL,1108.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(306,'Spider Plant #0306',NULL,482.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(307,'Monstera Deliciosa #0307',NULL,463.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(308,'Calathea Orbifolia #0308',NULL,1603.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(309,'Chinese Money Plant #0309',NULL,298.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(310,'Monstera Deliciosa #0310',NULL,1402.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(311,'Lavender #0311',NULL,472.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(312,'Birds of Paradise #0312',NULL,496.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(313,'Lavender #0313',NULL,1548.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(314,'Fiddle Leaf Fig #0314',NULL,649.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(315,'Lavender #0315',NULL,951.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(316,'Calathea Orbifolia #0316',NULL,960.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(317,'Rubber Plant #0317',NULL,419.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(318,'Lavender #0318',NULL,1199.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(319,'Lavender #0319',NULL,1510.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(320,'Snake Plant #0320',NULL,744.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(321,'Birds of Paradise #0321',NULL,1401.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(322,'Birds of Paradise #0322',NULL,1071.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(323,'Snake Plant #0323',NULL,1616.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(324,'Monstera Deliciosa #0324',NULL,1155.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(325,'Snake Plant #0325',NULL,1050.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(326,'Snake Plant #0326',NULL,1178.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(327,'Philodendron #0327',NULL,1463.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(328,'ZZ Plant #0328',NULL,900.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(329,'Snake Plant #0329',NULL,732.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(330,'Rubber Plant #0330',NULL,676.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(331,'Philodendron #0331',NULL,1411.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(332,'Pothos Gold #0332',NULL,1630.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(333,'Boston Fern #0333',NULL,1334.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(334,'Fiddle Leaf Fig #0334',NULL,1176.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(335,'Rubber Plant #0335',NULL,557.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(336,'Lavender #0336',NULL,205.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(337,'Monstera Deliciosa #0337',NULL,726.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(338,'Spider Plant #0338',NULL,270.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(339,'Birds of Paradise #0339',NULL,570.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(340,'Spider Plant #0340',NULL,1062.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(341,'Aloe Vera #0341',NULL,1450.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(342,'Philodendron #0342',NULL,516.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(343,'Monstera Deliciosa #0343',NULL,423.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(344,'Boston Fern #0344',NULL,302.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(345,'Fiddle Leaf Fig #0345',NULL,676.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(346,'ZZ Plant #0346',NULL,418.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(347,'Chinese Money Plant #0347',NULL,333.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(348,'Fiddle Leaf Fig #0348',NULL,387.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(349,'Pothos Gold #0349',NULL,1202.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(350,'Snake Plant #0350',NULL,1175.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(351,'Boston Fern #0351',NULL,1244.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(352,'Calathea Orbifolia #0352',NULL,1547.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(353,'Aloe Vera #0353',NULL,1584.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(354,'Rubber Plant #0354',NULL,561.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(355,'Snake Plant #0355',NULL,1173.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(356,'Aloe Vera #0356',NULL,895.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(357,'Peace Lily #0357',NULL,344.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(358,'Lavender #0358',NULL,815.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(359,'Lavender #0359',NULL,1046.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(360,'Pothos Gold #0360',NULL,955.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(361,'Snake Plant #0361',NULL,1163.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(362,'Snake Plant #0362',NULL,431.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(363,'Snake Plant #0363',NULL,233.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(364,'Pothos Gold #0364',NULL,213.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(365,'Snake Plant #0365',NULL,623.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(366,'Philodendron #0366',NULL,1026.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(367,'Birds of Paradise #0367',NULL,1085.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(368,'ZZ Plant #0368',NULL,1658.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(369,'ZZ Plant #0369',NULL,1355.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(370,'Philodendron #0370',NULL,1597.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(371,'ZZ Plant #0371',NULL,597.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(372,'Peace Lily #0372',NULL,1221.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(373,'Birds of Paradise #0373',NULL,687.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(374,'Monstera Deliciosa #0374',NULL,352.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(375,'ZZ Plant #0375',NULL,946.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(376,'Spider Plant #0376',NULL,695.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(377,'Snake Plant #0377',NULL,1360.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(378,'Chinese Money Plant #0378',NULL,1464.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(379,'Aloe Vera #0379',NULL,1596.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(380,'ZZ Plant #0380',NULL,1068.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(381,'Chinese Money Plant #0381',NULL,900.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(382,'Philodendron #0382',NULL,703.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(383,'Philodendron #0383',NULL,594.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(384,'Lavender #0384',NULL,555.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(385,'Lavender #0385',NULL,982.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(386,'Fiddle Leaf Fig #0386',NULL,633.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(387,'ZZ Plant #0387',NULL,1447.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(388,'Spider Plant #0388',NULL,897.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(389,'Pothos Gold #0389',NULL,651.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(390,'Fiddle Leaf Fig #0390',NULL,215.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(391,'Fiddle Leaf Fig #0391',NULL,813.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(392,'Monstera Deliciosa #0392',NULL,391.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(393,'Snake Plant #0393',NULL,607.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(394,'Snake Plant #0394',NULL,1681.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(395,'ZZ Plant #0395',NULL,715.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(396,'Chinese Money Plant #0396',NULL,540.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(397,'Rubber Plant #0397',NULL,686.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(398,'Peace Lily #0398',NULL,563.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(399,'Peace Lily #0399',NULL,209.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(400,'Lavender #0400',NULL,210.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(401,'Fiddle Leaf Fig #0401',NULL,1532.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(402,'Fiddle Leaf Fig #0402',NULL,504.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(403,'Monstera Deliciosa #0403',NULL,711.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(404,'Lavender #0404',NULL,627.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(405,'Lavender #0405',NULL,1086.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(406,'Monstera Deliciosa #0406',NULL,419.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(407,'Spider Plant #0407',NULL,395.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(408,'Snake Plant #0408',NULL,422.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(409,'Calathea Orbifolia #0409',NULL,352.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(410,'Monstera Deliciosa #0410',NULL,1496.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(411,'Snake Plant #0411',NULL,615.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(412,'Philodendron #0412',NULL,1453.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(413,'Philodendron #0413',NULL,1535.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(414,'Rubber Plant #0414',NULL,1184.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(415,'Philodendron #0415',NULL,1188.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(416,'Rubber Plant #0416',NULL,418.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(417,'Rubber Plant #0417',NULL,1630.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(418,'Calathea Orbifolia #0418',NULL,1291.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(419,'Chinese Money Plant #0419',NULL,404.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(420,'Boston Fern #0420',NULL,828.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(421,'Chinese Money Plant #0421',NULL,284.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(422,'Monstera Deliciosa #0422',NULL,1548.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(423,'Pothos Gold #0423',NULL,354.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(424,'Philodendron #0424',NULL,331.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(425,'Spider Plant #0425',NULL,1155.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(426,'Spider Plant #0426',NULL,1596.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(427,'Pothos Gold #0427',NULL,1054.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(428,'Peace Lily #0428',NULL,1445.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(429,'Philodendron #0429',NULL,247.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(430,'Aloe Vera #0430',NULL,240.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(431,'ZZ Plant #0431',NULL,1261.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(432,'Chinese Money Plant #0432',NULL,787.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(433,'Birds of Paradise #0433',NULL,1332.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(434,'Spider Plant #0434',NULL,340.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(435,'Snake Plant #0435',NULL,840.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(436,'Spider Plant #0436',NULL,1436.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(437,'Lavender #0437',NULL,1430.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(438,'Aloe Vera #0438',NULL,209.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(439,'Calathea Orbifolia #0439',NULL,671.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(440,'Calathea Orbifolia #0440',NULL,854.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(441,'Fiddle Leaf Fig #0441',NULL,263.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(442,'Aloe Vera #0442',NULL,622.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(443,'Chinese Money Plant #0443',NULL,1070.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(444,'Calathea Orbifolia #0444',NULL,1023.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(445,'Snake Plant #0445',NULL,480.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(446,'Rubber Plant #0446',NULL,1269.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(447,'Spider Plant #0447',NULL,558.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(448,'Philodendron #0448',NULL,472.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(449,'Lavender #0449',NULL,1414.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(450,'Pothos Gold #0450',NULL,245.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(451,'Lavender #0451',NULL,857.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(452,'Chinese Money Plant #0452',NULL,992.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(453,'Calathea Orbifolia #0453',NULL,1233.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(454,'ZZ Plant #0454',NULL,224.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(455,'Pothos Gold #0455',NULL,560.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(456,'Chinese Money Plant #0456',NULL,734.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(457,'Aloe Vera #0457',NULL,460.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(458,'Lavender #0458',NULL,440.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(459,'Snake Plant #0459',NULL,548.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(460,'Peace Lily #0460',NULL,961.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(461,'Calathea Orbifolia #0461',NULL,1241.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(462,'Birds of Paradise #0462',NULL,1445.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(463,'Boston Fern #0463',NULL,1503.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(464,'Chinese Money Plant #0464',NULL,1482.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(465,'ZZ Plant #0465',NULL,271.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(466,'Snake Plant #0466',NULL,1587.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(467,'Snake Plant #0467',NULL,491.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(468,'ZZ Plant #0468',NULL,1205.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(469,'Snake Plant #0469',NULL,405.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(470,'Peace Lily #0470',NULL,862.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(471,'Birds of Paradise #0471',NULL,1564.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(472,'Philodendron #0472',NULL,1434.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(473,'Birds of Paradise #0473',NULL,630.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(474,'Spider Plant #0474',NULL,1275.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(475,'Aloe Vera #0475',NULL,1698.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(476,'Calathea Orbifolia #0476',NULL,1692.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(477,'Fiddle Leaf Fig #0477',NULL,1443.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(478,'Philodendron #0478',NULL,946.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(479,'Monstera Deliciosa #0479',NULL,832.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(480,'Fiddle Leaf Fig #0480',NULL,1218.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(481,'Monstera Deliciosa #0481',NULL,725.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(482,'Monstera Deliciosa #0482',NULL,527.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(483,'Chinese Money Plant #0483',NULL,1620.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(484,'Snake Plant #0484',NULL,1336.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(485,'Birds of Paradise #0485',NULL,516.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(486,'Lavender #0486',NULL,1305.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(487,'Fiddle Leaf Fig #0487',NULL,981.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(488,'ZZ Plant #0488',NULL,1008.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(489,'Peace Lily #0489',NULL,449.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(490,'Boston Fern #0490',NULL,364.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(491,'Birds of Paradise #0491',NULL,1217.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(492,'Snake Plant #0492',NULL,753.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(493,'ZZ Plant #0493',NULL,1404.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(494,'Chinese Money Plant #0494',NULL,1594.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(495,'Spider Plant #0495',NULL,397.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(496,'Spider Plant #0496',NULL,1556.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(497,'Snake Plant #0497',NULL,568.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(498,'Monstera Deliciosa #0498',NULL,1161.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(499,'Philodendron #0499',NULL,1029.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(500,'Calathea Orbifolia #0500',NULL,417.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(501,'Aloe Vera #0501',NULL,607.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(502,'Calathea Orbifolia #0502',NULL,1455.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(503,'Fiddle Leaf Fig #0503',NULL,1459.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(504,'Chinese Money Plant #0504',NULL,1408.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(505,'Peace Lily #0505',NULL,525.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(506,'Lavender #0506',NULL,505.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(507,'Boston Fern #0507',NULL,1250.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(508,'Pothos Gold #0508',NULL,1355.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(509,'Chinese Money Plant #0509',NULL,424.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(510,'Fiddle Leaf Fig #0510',NULL,1434.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(511,'Fiddle Leaf Fig #0511',NULL,779.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(512,'Fiddle Leaf Fig #0512',NULL,724.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(513,'Pothos Gold #0513',NULL,384.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(514,'Monstera Deliciosa #0514',NULL,956.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(515,'Philodendron #0515',NULL,1129.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(516,'Rubber Plant #0516',NULL,1492.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(517,'Philodendron #0517',NULL,1508.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(518,'Aloe Vera #0518',NULL,308.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(519,'Chinese Money Plant #0519',NULL,322.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(520,'ZZ Plant #0520',NULL,865.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(521,'Rubber Plant #0521',NULL,662.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(522,'Fiddle Leaf Fig #0522',NULL,902.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(523,'Fiddle Leaf Fig #0523',NULL,630.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(524,'Spider Plant #0524',NULL,1005.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(525,'Spider Plant #0525',NULL,433.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(526,'Pothos Gold #0526',NULL,1478.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(527,'Lavender #0527',NULL,493.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(528,'Birds of Paradise #0528',NULL,1130.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(529,'Aloe Vera #0529',NULL,1614.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(530,'Calathea Orbifolia #0530',NULL,1623.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(531,'Philodendron #0531',NULL,298.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(532,'Peace Lily #0532',NULL,1033.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(533,'Philodendron #0533',NULL,828.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(534,'Birds of Paradise #0534',NULL,1082.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(535,'Chinese Money Plant #0535',NULL,1053.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(536,'Rubber Plant #0536',NULL,554.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(537,'Birds of Paradise #0537',NULL,1472.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(538,'Spider Plant #0538',NULL,696.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(539,'Peace Lily #0539',NULL,1129.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(540,'Philodendron #0540',NULL,954.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(541,'Boston Fern #0541',NULL,592.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(542,'Monstera Deliciosa #0542',NULL,846.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(543,'Pothos Gold #0543',NULL,1526.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(544,'Lavender #0544',NULL,935.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(545,'Boston Fern #0545',NULL,867.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(546,'Pothos Gold #0546',NULL,927.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(547,'Fiddle Leaf Fig #0547',NULL,1272.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(548,'Fiddle Leaf Fig #0548',NULL,1236.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(549,'Peace Lily #0549',NULL,329.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(550,'Chinese Money Plant #0550',NULL,1511.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(551,'Rubber Plant #0551',NULL,574.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(552,'Snake Plant #0552',NULL,1226.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(553,'Calathea Orbifolia #0553',NULL,524.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(554,'Spider Plant #0554',NULL,868.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(555,'Birds of Paradise #0555',NULL,1404.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(556,'Monstera Deliciosa #0556',NULL,552.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(557,'Fiddle Leaf Fig #0557',NULL,1462.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(558,'Chinese Money Plant #0558',NULL,965.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(559,'Monstera Deliciosa #0559',NULL,247.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(560,'Philodendron #0560',NULL,701.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(561,'Snake Plant #0561',NULL,646.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(562,'Spider Plant #0562',NULL,217.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(563,'Snake Plant #0563',NULL,1650.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(564,'Peace Lily #0564',NULL,1176.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(565,'Fiddle Leaf Fig #0565',NULL,481.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(566,'Lavender #0566',NULL,856.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(567,'Chinese Money Plant #0567',NULL,1577.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(568,'Peace Lily #0568',NULL,1651.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(569,'Aloe Vera #0569',NULL,659.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(570,'Peace Lily #0570',NULL,283.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(571,'ZZ Plant #0571',NULL,316.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(572,'Birds of Paradise #0572',NULL,1416.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(573,'Peace Lily #0573',NULL,367.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(574,'Spider Plant #0574',NULL,777.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(575,'Spider Plant #0575',NULL,220.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(576,'Philodendron #0576',NULL,1567.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(577,'Birds of Paradise #0577',NULL,824.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(578,'Aloe Vera #0578',NULL,1308.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(579,'Calathea Orbifolia #0579',NULL,511.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(580,'Boston Fern #0580',NULL,418.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(581,'Boston Fern #0581',NULL,337.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(582,'Fiddle Leaf Fig #0582',NULL,685.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(583,'Calathea Orbifolia #0583',NULL,446.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(584,'Aloe Vera #0584',NULL,1079.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(585,'Lavender #0585',NULL,434.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(586,'Aloe Vera #0586',NULL,1632.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(587,'Fiddle Leaf Fig #0587',NULL,1638.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(588,'Fiddle Leaf Fig #0588',NULL,614.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(589,'ZZ Plant #0589',NULL,404.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(590,'Fiddle Leaf Fig #0590',NULL,317.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(591,'Chinese Money Plant #0591',NULL,1000.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(592,'ZZ Plant #0592',NULL,1311.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(593,'Rubber Plant #0593',NULL,1641.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(594,'Fiddle Leaf Fig #0594',NULL,703.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(595,'Fiddle Leaf Fig #0595',NULL,378.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(596,'Spider Plant #0596',NULL,644.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(597,'Rubber Plant #0597',NULL,1343.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(598,'Chinese Money Plant #0598',NULL,724.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(599,'ZZ Plant #0599',NULL,1425.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(600,'Calathea Orbifolia #0600',NULL,490.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(601,'Calathea Orbifolia #0601',NULL,1174.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(602,'Boston Fern #0602',NULL,1401.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(603,'Calathea Orbifolia #0603',NULL,1192.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(604,'Chinese Money Plant #0604',NULL,307.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(605,'Spider Plant #0605',NULL,446.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(606,'Lavender #0606',NULL,516.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(607,'Peace Lily #0607',NULL,203.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(608,'Chinese Money Plant #0608',NULL,243.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(609,'Birds of Paradise #0609',NULL,1532.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(610,'Aloe Vera #0610',NULL,1459.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(611,'Pothos Gold #0611',NULL,875.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(612,'Spider Plant #0612',NULL,586.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(613,'Rubber Plant #0613',NULL,711.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(614,'Rubber Plant #0614',NULL,596.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(615,'ZZ Plant #0615',NULL,1101.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(616,'Snake Plant #0616',NULL,911.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(617,'Monstera Deliciosa #0617',NULL,811.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(618,'Snake Plant #0618',NULL,1328.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(619,'Calathea Orbifolia #0619',NULL,683.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(620,'Peace Lily #0620',NULL,1051.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(621,'Philodendron #0621',NULL,1318.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(622,'ZZ Plant #0622',NULL,1448.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(623,'Peace Lily #0623',NULL,1231.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(624,'Snake Plant #0624',NULL,676.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(625,'Lavender #0625',NULL,1019.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(626,'Rubber Plant #0626',NULL,1181.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(627,'Rubber Plant #0627',NULL,936.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(628,'Calathea Orbifolia #0628',NULL,229.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(629,'Rubber Plant #0629',NULL,1644.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(630,'Snake Plant #0630',NULL,848.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(631,'Snake Plant #0631',NULL,1462.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(632,'Boston Fern #0632',NULL,1633.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(633,'Boston Fern #0633',NULL,801.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(634,'Aloe Vera #0634',NULL,416.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(635,'Calathea Orbifolia #0635',NULL,1635.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(636,'Fiddle Leaf Fig #0636',NULL,1059.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(637,'Calathea Orbifolia #0637',NULL,806.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(638,'ZZ Plant #0638',NULL,727.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(639,'Calathea Orbifolia #0639',NULL,954.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(640,'Philodendron #0640',NULL,701.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(641,'Fiddle Leaf Fig #0641',NULL,1528.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(642,'Boston Fern #0642',NULL,1160.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(643,'Birds of Paradise #0643',NULL,1119.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(644,'Peace Lily #0644',NULL,446.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(645,'Fiddle Leaf Fig #0645',NULL,347.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(646,'ZZ Plant #0646',NULL,1128.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(647,'Birds of Paradise #0647',NULL,269.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(648,'Lavender #0648',NULL,1003.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(649,'Aloe Vera #0649',NULL,1364.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(650,'Boston Fern #0650',NULL,260.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(651,'Philodendron #0651',NULL,1436.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(652,'Snake Plant #0652',NULL,1401.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(653,'Philodendron #0653',NULL,1634.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(654,'Snake Plant #0654',NULL,229.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(655,'Chinese Money Plant #0655',NULL,713.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(656,'Snake Plant #0656',NULL,444.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(657,'Lavender #0657',NULL,1422.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(658,'Lavender #0658',NULL,526.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(659,'Boston Fern #0659',NULL,1451.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(660,'Spider Plant #0660',NULL,1548.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(661,'Snake Plant #0661',NULL,784.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(662,'Snake Plant #0662',NULL,1404.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(663,'Lavender #0663',NULL,950.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(664,'Lavender #0664',NULL,1101.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(665,'Pothos Gold #0665',NULL,1657.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(666,'Rubber Plant #0666',NULL,1149.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(667,'Rubber Plant #0667',NULL,1622.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(668,'ZZ Plant #0668',NULL,1326.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(669,'Fiddle Leaf Fig #0669',NULL,343.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(670,'Aloe Vera #0670',NULL,760.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(671,'Spider Plant #0671',NULL,228.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(672,'Birds of Paradise #0672',NULL,1474.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(673,'Monstera Deliciosa #0673',NULL,752.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(674,'Chinese Money Plant #0674',NULL,1683.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(675,'Birds of Paradise #0675',NULL,1696.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(676,'Peace Lily #0676',NULL,646.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(677,'Pothos Gold #0677',NULL,1668.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(678,'Spider Plant #0678',NULL,958.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(679,'Birds of Paradise #0679',NULL,1095.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(680,'Snake Plant #0680',NULL,954.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(681,'Snake Plant #0681',NULL,1585.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(682,'Monstera Deliciosa #0682',NULL,590.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(683,'ZZ Plant #0683',NULL,1573.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(684,'Peace Lily #0684',NULL,536.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(685,'Philodendron #0685',NULL,664.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(686,'Boston Fern #0686',NULL,348.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(687,'Peace Lily #0687',NULL,1514.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(688,'Pothos Gold #0688',NULL,977.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(689,'Aloe Vera #0689',NULL,1601.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(690,'Fiddle Leaf Fig #0690',NULL,366.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(691,'Birds of Paradise #0691',NULL,1015.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(692,'Snake Plant #0692',NULL,1666.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(693,'Calathea Orbifolia #0693',NULL,760.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(694,'Birds of Paradise #0694',NULL,510.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(695,'Lavender #0695',NULL,480.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(696,'Calathea Orbifolia #0696',NULL,1030.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(697,'Calathea Orbifolia #0697',NULL,850.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(698,'Aloe Vera #0698',NULL,737.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(699,'Lavender #0699',NULL,841.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(700,'Lavender #0700',NULL,451.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(701,'Aloe Vera #0701',NULL,1151.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(702,'Snake Plant #0702',NULL,940.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(703,'Birds of Paradise #0703',NULL,1381.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(704,'Chinese Money Plant #0704',NULL,1436.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(705,'Calathea Orbifolia #0705',NULL,827.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(706,'Fiddle Leaf Fig #0706',NULL,1249.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(707,'Philodendron #0707',NULL,400.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(708,'Philodendron #0708',NULL,769.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(709,'Philodendron #0709',NULL,901.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(710,'Lavender #0710',NULL,1692.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(711,'Peace Lily #0711',NULL,1146.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(712,'Calathea Orbifolia #0712',NULL,391.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(713,'Lavender #0713',NULL,1513.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(714,'Rubber Plant #0714',NULL,1526.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(715,'Chinese Money Plant #0715',NULL,808.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(716,'Birds of Paradise #0716',NULL,496.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(717,'Philodendron #0717',NULL,1330.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(718,'Lavender #0718',NULL,1567.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(719,'Boston Fern #0719',NULL,1501.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(720,'Chinese Money Plant #0720',NULL,373.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(721,'Rubber Plant #0721',NULL,1300.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(722,'Spider Plant #0722',NULL,1280.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(723,'Rubber Plant #0723',NULL,306.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(724,'Pothos Gold #0724',NULL,357.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(725,'Birds of Paradise #0725',NULL,863.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(726,'Monstera Deliciosa #0726',NULL,908.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(727,'Rubber Plant #0727',NULL,1146.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(728,'Pothos Gold #0728',NULL,1620.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(729,'Monstera Deliciosa #0729',NULL,469.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(730,'Birds of Paradise #0730',NULL,906.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(731,'Calathea Orbifolia #0731',NULL,530.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(732,'Calathea Orbifolia #0732',NULL,1245.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(733,'Monstera Deliciosa #0733',NULL,588.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(734,'Spider Plant #0734',NULL,775.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(735,'Rubber Plant #0735',NULL,373.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(736,'Rubber Plant #0736',NULL,609.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(737,'Snake Plant #0737',NULL,1158.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(738,'Calathea Orbifolia #0738',NULL,502.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(739,'Pothos Gold #0739',NULL,1380.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(740,'Fiddle Leaf Fig #0740',NULL,570.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(741,'ZZ Plant #0741',NULL,1135.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(742,'ZZ Plant #0742',NULL,1648.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(743,'Rubber Plant #0743',NULL,1534.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(744,'Fiddle Leaf Fig #0744',NULL,476.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(745,'Spider Plant #0745',NULL,525.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(746,'Rubber Plant #0746',NULL,683.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(747,'Philodendron #0747',NULL,1673.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(748,'Calathea Orbifolia #0748',NULL,1481.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(749,'Snake Plant #0749',NULL,452.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(750,'Philodendron #0750',NULL,1060.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(751,'Spider Plant #0751',NULL,867.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(752,'Calathea Orbifolia #0752',NULL,566.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(753,'Lavender #0753',NULL,1160.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(754,'Philodendron #0754',NULL,973.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(755,'Snake Plant #0755',NULL,934.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(756,'Lavender #0756',NULL,1073.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(757,'Boston Fern #0757',NULL,1213.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(758,'Lavender #0758',NULL,561.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(759,'Rubber Plant #0759',NULL,1013.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(760,'Peace Lily #0760',NULL,1676.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(761,'Philodendron #0761',NULL,1111.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(762,'Chinese Money Plant #0762',NULL,1461.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(763,'Peace Lily #0763',NULL,1432.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(764,'Chinese Money Plant #0764',NULL,382.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(765,'Pothos Gold #0765',NULL,658.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(766,'ZZ Plant #0766',NULL,214.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(767,'Boston Fern #0767',NULL,1114.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(768,'Calathea Orbifolia #0768',NULL,691.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(769,'Chinese Money Plant #0769',NULL,1279.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(770,'Aloe Vera #0770',NULL,858.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(771,'Chinese Money Plant #0771',NULL,812.00,NULL,50,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(772,'Spider Plant #0772',NULL,1596.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(773,'ZZ Plant #0773',NULL,595.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(774,'Chinese Money Plant #0774',NULL,582.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(775,'Calathea Orbifolia #0775',NULL,872.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(776,'Snake Plant #0776',NULL,855.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(777,'Snake Plant #0777',NULL,785.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(778,'Snake Plant #0778',NULL,1558.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(779,'ZZ Plant #0779',NULL,1044.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(780,'Rubber Plant #0780',NULL,356.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(781,'Boston Fern #0781',NULL,962.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(782,'Birds of Paradise #0782',NULL,1686.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(783,'Rubber Plant #0783',NULL,442.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(784,'Pothos Gold #0784',NULL,670.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(785,'Spider Plant #0785',NULL,689.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(786,'Monstera Deliciosa #0786',NULL,1409.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(787,'Peace Lily #0787',NULL,1054.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(788,'Rubber Plant #0788',NULL,1026.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(789,'Chinese Money Plant #0789',NULL,1189.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(790,'Chinese Money Plant #0790',NULL,966.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(791,'Calathea Orbifolia #0791',NULL,1303.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(792,'Rubber Plant #0792',NULL,1368.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(793,'Peace Lily #0793',NULL,1258.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(794,'Boston Fern #0794',NULL,278.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(795,'Snake Plant #0795',NULL,754.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(796,'Snake Plant #0796',NULL,1207.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(797,'Calathea Orbifolia #0797',NULL,860.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(798,'Aloe Vera #0798',NULL,857.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(799,'Rubber Plant #0799',NULL,1231.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(800,'Snake Plant #0800',NULL,1129.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(801,'Monstera Deliciosa #0801',NULL,932.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(802,'Birds of Paradise #0802',NULL,1363.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(803,'Lavender #0803',NULL,1603.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(804,'Birds of Paradise #0804',NULL,1036.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(805,'Philodendron #0805',NULL,1516.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(806,'Lavender #0806',NULL,1562.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(807,'Lavender #0807',NULL,793.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(808,'ZZ Plant #0808',NULL,746.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(809,'ZZ Plant #0809',NULL,850.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(810,'Boston Fern #0810',NULL,1637.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(811,'Snake Plant #0811',NULL,1067.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(812,'Calathea Orbifolia #0812',NULL,280.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(813,'Aloe Vera #0813',NULL,222.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(814,'Calathea Orbifolia #0814',NULL,621.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(815,'Boston Fern #0815',NULL,751.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(816,'Birds of Paradise #0816',NULL,1490.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(817,'Snake Plant #0817',NULL,1221.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(818,'ZZ Plant #0818',NULL,1600.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(819,'Fiddle Leaf Fig #0819',NULL,433.00,NULL,24,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(820,'Chinese Money Plant #0820',NULL,310.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(821,'Lavender #0821',NULL,1470.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(822,'Fiddle Leaf Fig #0822',NULL,311.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(823,'Spider Plant #0823',NULL,1608.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(824,'Lavender #0824',NULL,1239.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(825,'Peace Lily #0825',NULL,975.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(826,'Rubber Plant #0826',NULL,482.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(827,'ZZ Plant #0827',NULL,241.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(828,'Chinese Money Plant #0828',NULL,1204.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(829,'Aloe Vera #0829',NULL,661.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(830,'Boston Fern #0830',NULL,819.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(831,'Aloe Vera #0831',NULL,978.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(832,'Fiddle Leaf Fig #0832',NULL,728.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(833,'Lavender #0833',NULL,1409.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(834,'Chinese Money Plant #0834',NULL,263.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(835,'Birds of Paradise #0835',NULL,1617.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(836,'Rubber Plant #0836',NULL,371.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(837,'Monstera Deliciosa #0837',NULL,1227.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(838,'Monstera Deliciosa #0838',NULL,1337.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(839,'Aloe Vera #0839',NULL,1335.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(840,'Aloe Vera #0840',NULL,1048.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(841,'Rubber Plant #0841',NULL,627.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(842,'Monstera Deliciosa #0842',NULL,1320.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(843,'Birds of Paradise #0843',NULL,1121.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(844,'Philodendron #0844',NULL,1637.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(845,'Fiddle Leaf Fig #0845',NULL,401.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(846,'Fiddle Leaf Fig #0846',NULL,548.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(847,'Calathea Orbifolia #0847',NULL,307.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(848,'Philodendron #0848',NULL,1198.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(849,'Birds of Paradise #0849',NULL,1351.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(850,'Snake Plant #0850',NULL,749.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(851,'Birds of Paradise #0851',NULL,275.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(852,'Snake Plant #0852',NULL,631.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(853,'Spider Plant #0853',NULL,1599.00,NULL,33,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(854,'Aloe Vera #0854',NULL,772.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(855,'Rubber Plant #0855',NULL,221.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(856,'ZZ Plant #0856',NULL,719.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(857,'Calathea Orbifolia #0857',NULL,1177.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(858,'Snake Plant #0858',NULL,844.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(859,'Spider Plant #0859',NULL,793.00,NULL,40,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(860,'Fiddle Leaf Fig #0860',NULL,1407.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(861,'Calathea Orbifolia #0861',NULL,1686.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(862,'Peace Lily #0862',NULL,1258.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(863,'Aloe Vera #0863',NULL,546.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(864,'Chinese Money Plant #0864',NULL,505.00,NULL,23,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(865,'Rubber Plant #0865',NULL,1061.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(866,'Boston Fern #0866',NULL,897.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(867,'ZZ Plant #0867',NULL,1294.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(868,'Aloe Vera #0868',NULL,604.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(869,'Birds of Paradise #0869',NULL,732.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(870,'Snake Plant #0870',NULL,478.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(871,'Boston Fern #0871',NULL,792.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(872,'Birds of Paradise #0872',NULL,1014.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(873,'Lavender #0873',NULL,503.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(874,'Fiddle Leaf Fig #0874',NULL,1442.00,NULL,31,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(875,'Rubber Plant #0875',NULL,527.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(876,'Lavender #0876',NULL,1368.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(877,'Boston Fern #0877',NULL,1442.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(878,'Fiddle Leaf Fig #0878',NULL,545.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(879,'Boston Fern #0879',NULL,1249.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(880,'ZZ Plant #0880',NULL,1338.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(881,'Boston Fern #0881',NULL,1687.00,NULL,41,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(882,'Monstera Deliciosa #0882',NULL,1111.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(883,'Pothos Gold #0883',NULL,1157.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(884,'Monstera Deliciosa #0884',NULL,1608.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(885,'Fiddle Leaf Fig #0885',NULL,1691.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(886,'Chinese Money Plant #0886',NULL,1073.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(887,'Calathea Orbifolia #0887',NULL,824.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(888,'Rubber Plant #0888',NULL,928.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(889,'ZZ Plant #0889',NULL,840.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(890,'Aloe Vera #0890',NULL,1162.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(891,'Philodendron #0891',NULL,250.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(892,'Spider Plant #0892',NULL,1066.00,NULL,27,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(893,'Monstera Deliciosa #0893',NULL,1643.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(894,'Pothos Gold #0894',NULL,1104.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(895,'Monstera Deliciosa #0895',NULL,1119.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(896,'Snake Plant #0896',NULL,1631.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(897,'Fiddle Leaf Fig #0897',NULL,1028.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(898,'Monstera Deliciosa #0898',NULL,1380.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(899,'Calathea Orbifolia #0899',NULL,1000.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(900,'Lavender #0900',NULL,1324.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(901,'Birds of Paradise #0901',NULL,1410.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(902,'Pothos Gold #0902',NULL,1171.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(903,'Aloe Vera #0903',NULL,938.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(904,'Rubber Plant #0904',NULL,500.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(905,'Fiddle Leaf Fig #0905',NULL,1168.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(906,'Boston Fern #0906',NULL,1665.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(907,'ZZ Plant #0907',NULL,450.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(908,'Snake Plant #0908',NULL,1125.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(909,'Chinese Money Plant #0909',NULL,1151.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(910,'Pothos Gold #0910',NULL,942.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(911,'Snake Plant #0911',NULL,1252.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(912,'Snake Plant #0912',NULL,752.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(913,'Chinese Money Plant #0913',NULL,576.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(914,'Lavender #0914',NULL,859.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(915,'Rubber Plant #0915',NULL,542.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(916,'ZZ Plant #0916',NULL,1670.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(917,'Peace Lily #0917',NULL,537.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(918,'ZZ Plant #0918',NULL,617.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(919,'Spider Plant #0919',NULL,336.00,NULL,20,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(920,'Spider Plant #0920',NULL,1039.00,NULL,21,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(921,'Boston Fern #0921',NULL,1026.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(922,'Birds of Paradise #0922',NULL,503.00,NULL,22,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(923,'Birds of Paradise #0923',NULL,402.00,NULL,58,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(924,'Boston Fern #0924',NULL,1332.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(925,'Fiddle Leaf Fig #0925',NULL,730.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(926,'ZZ Plant #0926',NULL,458.00,NULL,34,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(927,'Rubber Plant #0927',NULL,1261.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(928,'Snake Plant #0928',NULL,882.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(929,'Rubber Plant #0929',NULL,417.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(930,'Snake Plant #0930',NULL,1377.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(931,'Boston Fern #0931',NULL,1183.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(932,'Fiddle Leaf Fig #0932',NULL,407.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(933,'Lavender #0933',NULL,1037.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(934,'Aloe Vera #0934',NULL,1029.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(935,'Aloe Vera #0935',NULL,335.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(936,'ZZ Plant #0936',NULL,280.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(937,'Spider Plant #0937',NULL,214.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(938,'Peace Lily #0938',NULL,231.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(939,'Monstera Deliciosa #0939',NULL,678.00,NULL,32,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(940,'Aloe Vera #0940',NULL,526.00,NULL,45,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(941,'Boston Fern #0941',NULL,934.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(942,'Spider Plant #0942',NULL,1001.00,NULL,52,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(943,'Pothos Gold #0943',NULL,593.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(944,'Boston Fern #0944',NULL,200.00,NULL,25,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(945,'Pothos Gold #0945',NULL,530.00,NULL,28,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(946,'Snake Plant #0946',NULL,764.00,NULL,13,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(947,'Fiddle Leaf Fig #0947',NULL,833.00,NULL,59,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(948,'Spider Plant #0948',NULL,1238.00,NULL,11,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(949,'Fiddle Leaf Fig #0949',NULL,923.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(950,'Calathea Orbifolia #0950',NULL,850.00,NULL,46,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(951,'ZZ Plant #0951',NULL,1410.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(952,'Chinese Money Plant #0952',NULL,701.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(953,'Rubber Plant #0953',NULL,1229.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(954,'Philodendron #0954',NULL,482.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(955,'Lavender #0955',NULL,1567.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(956,'Fiddle Leaf Fig #0956',NULL,1371.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(957,'Pothos Gold #0957',NULL,1156.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(958,'Lavender #0958',NULL,551.00,NULL,35,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(959,'Spider Plant #0959',NULL,922.00,NULL,10,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(960,'Pothos Gold #0960',NULL,291.00,NULL,48,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(961,'Calathea Orbifolia #0961',NULL,1411.00,NULL,14,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(962,'Monstera Deliciosa #0962',NULL,1448.00,NULL,30,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(963,'ZZ Plant #0963',NULL,1183.00,NULL,18,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(964,'Calathea Orbifolia #0964',NULL,867.00,NULL,26,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(965,'Fiddle Leaf Fig #0965',NULL,1384.00,NULL,47,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(966,'Philodendron #0966',NULL,1617.00,NULL,43,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(967,'Spider Plant #0967',NULL,400.00,NULL,53,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(968,'Pothos Gold #0968',NULL,288.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(969,'Birds of Paradise #0969',NULL,628.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(970,'Boston Fern #0970',NULL,1010.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(971,'Boston Fern #0971',NULL,965.00,NULL,38,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(972,'Philodendron #0972',NULL,869.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(973,'ZZ Plant #0973',NULL,1208.00,NULL,19,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(974,'Boston Fern #0974',NULL,1204.00,NULL,17,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(975,'Snake Plant #0975',NULL,718.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(976,'Lavender #0976',NULL,1526.00,NULL,37,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(977,'Philodendron #0977',NULL,1690.00,NULL,51,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(978,'Peace Lily #0978',NULL,1537.00,NULL,16,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(979,'Aloe Vera #0979',NULL,445.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(980,'Pothos Gold #0980',NULL,1166.00,NULL,57,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(981,'Aloe Vera #0981',NULL,772.00,NULL,12,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(982,'Monstera Deliciosa #0982',NULL,1264.00,NULL,39,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(983,'Lavender #0983',NULL,1440.00,NULL,29,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(984,'Calathea Orbifolia #0984',NULL,225.00,NULL,49,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(985,'Peace Lily #0985',NULL,431.00,NULL,15,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(986,'Aloe Vera #0986',NULL,1126.00,NULL,56,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(987,'Chinese Money Plant #0987',NULL,1009.00,NULL,36,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Succulent'),
(988,'Monstera Deliciosa #0988',NULL,361.00,NULL,44,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Indoor'),
(989,'Calathea Orbifolia #0989',NULL,1281.00,NULL,42,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Flowering'),
(990,'Monstera Deliciosa #0990',NULL,530.00,NULL,55,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Tropical'),
(991,'Peace Lily #0991',NULL,354.00,NULL,54,1,'2026-04-19 21:08:21','2026-04-19 21:08:21','Fern'),
(992,'Monstera Deliciosa #0992',NULL,799.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(993,'Pothos Gold #0993',NULL,254.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(994,'Philodendron #0994',NULL,204.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(995,'Fiddle Leaf Fig #0995',NULL,1644.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(996,'Spider Plant #0996',NULL,1264.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(997,'Snake Plant #0997',NULL,1118.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(998,'Philodendron #0998',NULL,484.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(999,'Boston Fern #0999',NULL,425.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1000,'ZZ Plant #1000',NULL,1649.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1001,'Philodendron #1001',NULL,633.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1002,'Snake Plant #1002',NULL,1298.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1003,'Aloe Vera #1003',NULL,1571.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1004,'Aloe Vera #1004',NULL,956.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1005,'Lavender #1005',NULL,994.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1006,'Snake Plant #1006',NULL,1169.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1007,'Birds of Paradise #1007',NULL,1421.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1008,'ZZ Plant #1008',NULL,233.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1009,'Pothos Gold #1009',NULL,394.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1010,'Birds of Paradise #1010',NULL,939.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1011,'Peace Lily #1011',NULL,825.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1012,'ZZ Plant #1012',NULL,1571.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1013,'Birds of Paradise #1013',NULL,1391.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1014,'Aloe Vera #1014',NULL,1053.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1015,'Snake Plant #1015',NULL,346.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1016,'Philodendron #1016',NULL,1066.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1017,'Rubber Plant #1017',NULL,1155.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1018,'Aloe Vera #1018',NULL,1175.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1019,'Spider Plant #1019',NULL,1445.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1020,'Birds of Paradise #1020',NULL,1315.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1021,'Aloe Vera #1021',NULL,268.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1022,'ZZ Plant #1022',NULL,1096.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1023,'Chinese Money Plant #1023',NULL,808.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1024,'Chinese Money Plant #1024',NULL,607.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1025,'Chinese Money Plant #1025',NULL,527.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1026,'Monstera Deliciosa #1026',NULL,503.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1027,'Spider Plant #1027',NULL,387.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1028,'Monstera Deliciosa #1028',NULL,420.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1029,'Aloe Vera #1029',NULL,1050.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1030,'Monstera Deliciosa #1030',NULL,1259.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1031,'Peace Lily #1031',NULL,1202.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1032,'Calathea Orbifolia #1032',NULL,1668.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1033,'Snake Plant #1033',NULL,677.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1034,'Boston Fern #1034',NULL,417.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1035,'Rubber Plant #1035',NULL,201.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1036,'Boston Fern #1036',NULL,912.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1037,'Chinese Money Plant #1037',NULL,233.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1038,'Pothos Gold #1038',NULL,723.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1039,'Snake Plant #1039',NULL,1646.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1040,'Pothos Gold #1040',NULL,1470.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1041,'Rubber Plant #1041',NULL,1589.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1042,'Birds of Paradise #1042',NULL,1302.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1043,'Fiddle Leaf Fig #1043',NULL,237.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1044,'Rubber Plant #1044',NULL,1431.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1045,'Fiddle Leaf Fig #1045',NULL,304.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1046,'Chinese Money Plant #1046',NULL,639.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1047,'ZZ Plant #1047',NULL,1204.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1048,'Snake Plant #1048',NULL,1659.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1049,'Fiddle Leaf Fig #1049',NULL,1173.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1050,'Fiddle Leaf Fig #1050',NULL,855.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1051,'Calathea Orbifolia #1051',NULL,1472.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1052,'Spider Plant #1052',NULL,855.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1053,'Chinese Money Plant #1053',NULL,806.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1054,'Rubber Plant #1054',NULL,610.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1055,'Chinese Money Plant #1055',NULL,887.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1056,'Monstera Deliciosa #1056',NULL,515.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1057,'Philodendron #1057',NULL,1013.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1058,'Monstera Deliciosa #1058',NULL,882.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1059,'Monstera Deliciosa #1059',NULL,945.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1060,'Philodendron #1060',NULL,239.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1061,'Peace Lily #1061',NULL,744.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1062,'Chinese Money Plant #1062',NULL,1039.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1063,'Peace Lily #1063',NULL,1445.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1064,'Pothos Gold #1064',NULL,570.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1065,'Birds of Paradise #1065',NULL,389.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1066,'Monstera Deliciosa #1066',NULL,912.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1067,'Lavender #1067',NULL,1255.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1068,'Aloe Vera #1068',NULL,1348.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1069,'Snake Plant #1069',NULL,1228.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1070,'Peace Lily #1070',NULL,1558.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1071,'Pothos Gold #1071',NULL,715.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1072,'Philodendron #1072',NULL,1644.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1073,'Philodendron #1073',NULL,1399.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1074,'Peace Lily #1074',NULL,253.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1075,'Boston Fern #1075',NULL,1073.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1076,'Lavender #1076',NULL,311.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1077,'Calathea Orbifolia #1077',NULL,308.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1078,'Peace Lily #1078',NULL,713.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1079,'Birds of Paradise #1079',NULL,1390.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1080,'Monstera Deliciosa #1080',NULL,450.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1081,'Pothos Gold #1081',NULL,650.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1082,'Fiddle Leaf Fig #1082',NULL,1559.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1083,'ZZ Plant #1083',NULL,309.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1084,'Peace Lily #1084',NULL,980.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1085,'Boston Fern #1085',NULL,1140.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1086,'Rubber Plant #1086',NULL,1493.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1087,'Boston Fern #1087',NULL,591.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1088,'Boston Fern #1088',NULL,1083.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1089,'Fiddle Leaf Fig #1089',NULL,1129.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1090,'Chinese Money Plant #1090',NULL,1286.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1091,'Spider Plant #1091',NULL,918.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1092,'Lavender #1092',NULL,374.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1093,'Lavender #1093',NULL,1583.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1094,'Fiddle Leaf Fig #1094',NULL,567.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1095,'Snake Plant #1095',NULL,1391.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1096,'Fiddle Leaf Fig #1096',NULL,622.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1097,'Rubber Plant #1097',NULL,1386.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1098,'Aloe Vera #1098',NULL,1595.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1099,'Pothos Gold #1099',NULL,631.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1100,'Chinese Money Plant #1100',NULL,640.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1101,'ZZ Plant #1101',NULL,1578.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1102,'Pothos Gold #1102',NULL,1266.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1103,'Peace Lily #1103',NULL,895.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1104,'Snake Plant #1104',NULL,1378.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1105,'Snake Plant #1105',NULL,369.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1106,'Philodendron #1106',NULL,1550.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1107,'Calathea Orbifolia #1107',NULL,625.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1108,'Chinese Money Plant #1108',NULL,832.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1109,'Lavender #1109',NULL,481.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1110,'Pothos Gold #1110',NULL,1088.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1111,'Aloe Vera #1111',NULL,586.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1112,'Snake Plant #1112',NULL,1070.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1113,'Calathea Orbifolia #1113',NULL,689.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1114,'Spider Plant #1114',NULL,958.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1115,'Lavender #1115',NULL,1327.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1116,'Lavender #1116',NULL,555.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1117,'Philodendron #1117',NULL,605.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1118,'Chinese Money Plant #1118',NULL,972.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1119,'Spider Plant #1119',NULL,1336.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1120,'Fiddle Leaf Fig #1120',NULL,1525.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1121,'Aloe Vera #1121',NULL,770.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1122,'Aloe Vera #1122',NULL,1427.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1123,'ZZ Plant #1123',NULL,317.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1124,'ZZ Plant #1124',NULL,205.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1125,'Fiddle Leaf Fig #1125',NULL,633.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1126,'Rubber Plant #1126',NULL,1699.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1127,'Boston Fern #1127',NULL,1046.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1128,'Lavender #1128',NULL,1105.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1129,'Peace Lily #1129',NULL,1012.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1130,'Monstera Deliciosa #1130',NULL,545.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1131,'Fiddle Leaf Fig #1131',NULL,920.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1132,'Aloe Vera #1132',NULL,604.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1133,'Rubber Plant #1133',NULL,503.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1134,'Birds of Paradise #1134',NULL,205.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1135,'Rubber Plant #1135',NULL,435.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1136,'Snake Plant #1136',NULL,721.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1137,'Calathea Orbifolia #1137',NULL,1047.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1138,'Snake Plant #1138',NULL,1004.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1139,'Philodendron #1139',NULL,812.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1140,'Aloe Vera #1140',NULL,739.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1141,'Peace Lily #1141',NULL,502.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1142,'Aloe Vera #1142',NULL,1621.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1143,'Boston Fern #1143',NULL,313.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1144,'Aloe Vera #1144',NULL,462.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1145,'Philodendron #1145',NULL,1233.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1146,'Aloe Vera #1146',NULL,1213.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1147,'Lavender #1147',NULL,931.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1148,'Monstera Deliciosa #1148',NULL,676.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1149,'Lavender #1149',NULL,1562.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1150,'Monstera Deliciosa #1150',NULL,1674.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1151,'Aloe Vera #1151',NULL,294.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1152,'Chinese Money Plant #1152',NULL,1562.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1153,'Monstera Deliciosa #1153',NULL,441.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1154,'Boston Fern #1154',NULL,1332.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1155,'Fiddle Leaf Fig #1155',NULL,729.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1156,'ZZ Plant #1156',NULL,664.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1157,'Aloe Vera #1157',NULL,1158.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1158,'Rubber Plant #1158',NULL,1477.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1159,'Lavender #1159',NULL,1685.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1160,'Calathea Orbifolia #1160',NULL,1651.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1161,'Snake Plant #1161',NULL,1439.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1162,'Aloe Vera #1162',NULL,1485.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1163,'Rubber Plant #1163',NULL,1354.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1164,'Philodendron #1164',NULL,1098.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1165,'Fiddle Leaf Fig #1165',NULL,1527.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1166,'Fiddle Leaf Fig #1166',NULL,220.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1167,'Lavender #1167',NULL,536.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1168,'Peace Lily #1168',NULL,1323.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1169,'Pothos Gold #1169',NULL,1445.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1170,'Aloe Vera #1170',NULL,328.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1171,'Chinese Money Plant #1171',NULL,1374.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1172,'Birds of Paradise #1172',NULL,1068.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1173,'Peace Lily #1173',NULL,502.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1174,'ZZ Plant #1174',NULL,863.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1175,'ZZ Plant #1175',NULL,686.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1176,'Aloe Vera #1176',NULL,271.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1177,'Snake Plant #1177',NULL,774.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1178,'Boston Fern #1178',NULL,345.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1179,'Monstera Deliciosa #1179',NULL,1155.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1180,'Monstera Deliciosa #1180',NULL,375.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1181,'Lavender #1181',NULL,1335.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1182,'Fiddle Leaf Fig #1182',NULL,1412.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1183,'Pothos Gold #1183',NULL,361.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1184,'Lavender #1184',NULL,888.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1185,'Philodendron #1185',NULL,1434.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1186,'Rubber Plant #1186',NULL,741.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1187,'Calathea Orbifolia #1187',NULL,210.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1188,'Fiddle Leaf Fig #1188',NULL,812.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1189,'Snake Plant #1189',NULL,1302.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1190,'Fiddle Leaf Fig #1190',NULL,1229.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1191,'Lavender #1191',NULL,430.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1192,'Lavender #1192',NULL,210.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1193,'Aloe Vera #1193',NULL,1597.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1194,'Spider Plant #1194',NULL,875.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1195,'ZZ Plant #1195',NULL,944.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1196,'Pothos Gold #1196',NULL,542.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1197,'Monstera Deliciosa #1197',NULL,1557.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1198,'Chinese Money Plant #1198',NULL,845.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1199,'Pothos Gold #1199',NULL,670.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1200,'Lavender #1200',NULL,313.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1201,'Aloe Vera #1201',NULL,1603.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1202,'Birds of Paradise #1202',NULL,730.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1203,'Chinese Money Plant #1203',NULL,1537.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1204,'Lavender #1204',NULL,281.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1205,'Calathea Orbifolia #1205',NULL,809.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1206,'Chinese Money Plant #1206',NULL,1222.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1207,'Philodendron #1207',NULL,1455.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1208,'Pothos Gold #1208',NULL,403.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1209,'ZZ Plant #1209',NULL,332.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1210,'Pothos Gold #1210',NULL,960.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1211,'Birds of Paradise #1211',NULL,1360.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1212,'Monstera Deliciosa #1212',NULL,1213.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1213,'Pothos Gold #1213',NULL,739.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1214,'Snake Plant #1214',NULL,468.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1215,'Birds of Paradise #1215',NULL,685.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1216,'Peace Lily #1216',NULL,974.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1217,'Peace Lily #1217',NULL,1307.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1218,'Lavender #1218',NULL,304.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1219,'Snake Plant #1219',NULL,730.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1220,'Rubber Plant #1220',NULL,892.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1221,'Peace Lily #1221',NULL,434.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1222,'Rubber Plant #1222',NULL,1370.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1223,'Calathea Orbifolia #1223',NULL,1471.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1224,'Pothos Gold #1224',NULL,523.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1225,'Fiddle Leaf Fig #1225',NULL,625.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1226,'Spider Plant #1226',NULL,1650.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1227,'ZZ Plant #1227',NULL,684.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1228,'Peace Lily #1228',NULL,759.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1229,'Calathea Orbifolia #1229',NULL,1241.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1230,'Aloe Vera #1230',NULL,877.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1231,'ZZ Plant #1231',NULL,471.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1232,'Peace Lily #1232',NULL,503.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1233,'Pothos Gold #1233',NULL,729.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1234,'Pothos Gold #1234',NULL,801.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1235,'Lavender #1235',NULL,344.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1236,'Monstera Deliciosa #1236',NULL,1549.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1237,'Boston Fern #1237',NULL,1278.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1238,'Spider Plant #1238',NULL,237.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1239,'Philodendron #1239',NULL,428.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1240,'Lavender #1240',NULL,1244.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1241,'Calathea Orbifolia #1241',NULL,516.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1242,'Aloe Vera #1242',NULL,878.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1243,'Monstera Deliciosa #1243',NULL,1315.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1244,'Pothos Gold #1244',NULL,320.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1245,'ZZ Plant #1245',NULL,1424.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1246,'Rubber Plant #1246',NULL,1602.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1247,'Lavender #1247',NULL,1288.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1248,'Spider Plant #1248',NULL,238.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1249,'Rubber Plant #1249',NULL,1530.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1250,'Aloe Vera #1250',NULL,402.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1251,'Birds of Paradise #1251',NULL,1082.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1252,'Calathea Orbifolia #1252',NULL,661.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1253,'Spider Plant #1253',NULL,1221.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1254,'Monstera Deliciosa #1254',NULL,1193.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1255,'Pothos Gold #1255',NULL,596.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1256,'Calathea Orbifolia #1256',NULL,295.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1257,'Boston Fern #1257',NULL,1414.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1258,'Pothos Gold #1258',NULL,1125.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1259,'Chinese Money Plant #1259',NULL,554.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1260,'Pothos Gold #1260',NULL,1635.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1261,'Chinese Money Plant #1261',NULL,1299.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1262,'Rubber Plant #1262',NULL,1606.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1263,'Fiddle Leaf Fig #1263',NULL,890.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1264,'Birds of Paradise #1264',NULL,327.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1265,'Snake Plant #1265',NULL,637.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1266,'Fiddle Leaf Fig #1266',NULL,1674.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1267,'Chinese Money Plant #1267',NULL,1375.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1268,'Lavender #1268',NULL,203.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1269,'Philodendron #1269',NULL,985.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1270,'Peace Lily #1270',NULL,585.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1271,'Calathea Orbifolia #1271',NULL,974.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1272,'Fiddle Leaf Fig #1272',NULL,1599.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1273,'Rubber Plant #1273',NULL,1468.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1274,'ZZ Plant #1274',NULL,1391.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1275,'Aloe Vera #1275',NULL,1407.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1276,'Calathea Orbifolia #1276',NULL,505.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1277,'Birds of Paradise #1277',NULL,1644.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1278,'Chinese Money Plant #1278',NULL,1327.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1279,'Birds of Paradise #1279',NULL,522.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1280,'Aloe Vera #1280',NULL,1021.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1281,'Fiddle Leaf Fig #1281',NULL,379.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1282,'Fiddle Leaf Fig #1282',NULL,806.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1283,'Philodendron #1283',NULL,1061.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1284,'Snake Plant #1284',NULL,1533.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1285,'ZZ Plant #1285',NULL,242.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1286,'Snake Plant #1286',NULL,1236.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1287,'Peace Lily #1287',NULL,1336.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1288,'Philodendron #1288',NULL,694.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1289,'Fiddle Leaf Fig #1289',NULL,1491.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1290,'Calathea Orbifolia #1290',NULL,1385.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1291,'Rubber Plant #1291',NULL,1365.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1292,'Lavender #1292',NULL,1387.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1293,'Rubber Plant #1293',NULL,1413.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1294,'Snake Plant #1294',NULL,1690.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1295,'Pothos Gold #1295',NULL,234.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1296,'Spider Plant #1296',NULL,1056.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1297,'Rubber Plant #1297',NULL,1040.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1298,'Birds of Paradise #1298',NULL,255.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1299,'Birds of Paradise #1299',NULL,619.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1300,'Aloe Vera #1300',NULL,1011.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1301,'Birds of Paradise #1301',NULL,839.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1302,'Aloe Vera #1302',NULL,520.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1303,'ZZ Plant #1303',NULL,405.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1304,'Pothos Gold #1304',NULL,640.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1305,'Fiddle Leaf Fig #1305',NULL,780.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1306,'Philodendron #1306',NULL,646.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1307,'ZZ Plant #1307',NULL,423.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1308,'Chinese Money Plant #1308',NULL,356.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1309,'Monstera Deliciosa #1309',NULL,1429.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1310,'Philodendron #1310',NULL,1239.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1311,'Spider Plant #1311',NULL,1560.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1312,'Calathea Orbifolia #1312',NULL,1006.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1313,'Chinese Money Plant #1313',NULL,735.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1314,'Snake Plant #1314',NULL,635.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1315,'Spider Plant #1315',NULL,1502.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1316,'Aloe Vera #1316',NULL,211.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1317,'Chinese Money Plant #1317',NULL,1319.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1318,'Lavender #1318',NULL,800.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1319,'Snake Plant #1319',NULL,873.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1320,'ZZ Plant #1320',NULL,1076.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1321,'Chinese Money Plant #1321',NULL,262.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1322,'Boston Fern #1322',NULL,1159.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1323,'Boston Fern #1323',NULL,928.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1324,'Philodendron #1324',NULL,1594.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1325,'Calathea Orbifolia #1325',NULL,1474.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1326,'Fiddle Leaf Fig #1326',NULL,1288.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1327,'Chinese Money Plant #1327',NULL,487.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1328,'Spider Plant #1328',NULL,863.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1329,'Snake Plant #1329',NULL,998.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1330,'Chinese Money Plant #1330',NULL,1545.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1331,'Boston Fern #1331',NULL,1276.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1332,'Spider Plant #1332',NULL,1635.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1333,'Fiddle Leaf Fig #1333',NULL,489.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1334,'Spider Plant #1334',NULL,1484.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1335,'ZZ Plant #1335',NULL,1107.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1336,'Chinese Money Plant #1336',NULL,739.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1337,'Spider Plant #1337',NULL,728.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1338,'Lavender #1338',NULL,682.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1339,'Calathea Orbifolia #1339',NULL,572.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1340,'Birds of Paradise #1340',NULL,1124.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1341,'Aloe Vera #1341',NULL,1298.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1342,'Peace Lily #1342',NULL,809.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1343,'Monstera Deliciosa #1343',NULL,1363.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1344,'Fiddle Leaf Fig #1344',NULL,540.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1345,'Boston Fern #1345',NULL,1116.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1346,'Monstera Deliciosa #1346',NULL,436.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1347,'Philodendron #1347',NULL,263.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1348,'Boston Fern #1348',NULL,1170.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1349,'Birds of Paradise #1349',NULL,1532.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1350,'Pothos Gold #1350',NULL,625.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1351,'Chinese Money Plant #1351',NULL,392.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1352,'Chinese Money Plant #1352',NULL,1636.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1353,'Birds of Paradise #1353',NULL,645.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1354,'Birds of Paradise #1354',NULL,1241.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1355,'Lavender #1355',NULL,863.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1356,'Snake Plant #1356',NULL,329.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1357,'Birds of Paradise #1357',NULL,674.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1358,'Lavender #1358',NULL,1572.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1359,'Monstera Deliciosa #1359',NULL,1406.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1360,'Spider Plant #1360',NULL,1598.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1361,'Pothos Gold #1361',NULL,1596.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1362,'Fiddle Leaf Fig #1362',NULL,342.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1363,'Spider Plant #1363',NULL,343.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1364,'Birds of Paradise #1364',NULL,725.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1365,'Birds of Paradise #1365',NULL,1213.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1366,'Boston Fern #1366',NULL,318.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1367,'Rubber Plant #1367',NULL,902.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1368,'Aloe Vera #1368',NULL,676.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1369,'Pothos Gold #1369',NULL,1078.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1370,'Birds of Paradise #1370',NULL,1628.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1371,'Pothos Gold #1371',NULL,734.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1372,'Aloe Vera #1372',NULL,643.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1373,'Aloe Vera #1373',NULL,1093.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1374,'Snake Plant #1374',NULL,1568.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1375,'Snake Plant #1375',NULL,811.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1376,'Lavender #1376',NULL,1328.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1377,'Pothos Gold #1377',NULL,1245.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1378,'Calathea Orbifolia #1378',NULL,543.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1379,'Snake Plant #1379',NULL,1070.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1380,'Spider Plant #1380',NULL,1212.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1381,'Fiddle Leaf Fig #1381',NULL,578.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1382,'Chinese Money Plant #1382',NULL,1535.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1383,'Snake Plant #1383',NULL,1050.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1384,'Snake Plant #1384',NULL,875.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1385,'Calathea Orbifolia #1385',NULL,589.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1386,'Rubber Plant #1386',NULL,1547.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1387,'Fiddle Leaf Fig #1387',NULL,576.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1388,'Boston Fern #1388',NULL,1640.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1389,'Rubber Plant #1389',NULL,1474.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1390,'Snake Plant #1390',NULL,1113.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1391,'Rubber Plant #1391',NULL,845.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1392,'Peace Lily #1392',NULL,1460.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1393,'Philodendron #1393',NULL,809.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1394,'Snake Plant #1394',NULL,1285.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1395,'Monstera Deliciosa #1395',NULL,900.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1396,'Calathea Orbifolia #1396',NULL,428.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1397,'Rubber Plant #1397',NULL,1573.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1398,'Rubber Plant #1398',NULL,1452.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1399,'Peace Lily #1399',NULL,1351.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1400,'Calathea Orbifolia #1400',NULL,291.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1401,'Philodendron #1401',NULL,344.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1402,'Lavender #1402',NULL,1254.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1403,'Calathea Orbifolia #1403',NULL,655.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1404,'Pothos Gold #1404',NULL,1568.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1405,'Peace Lily #1405',NULL,460.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1406,'Birds of Paradise #1406',NULL,459.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1407,'Lavender #1407',NULL,1250.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1408,'Rubber Plant #1408',NULL,1627.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1409,'Fiddle Leaf Fig #1409',NULL,233.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1410,'Calathea Orbifolia #1410',NULL,1157.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1411,'Peace Lily #1411',NULL,1172.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1412,'Snake Plant #1412',NULL,371.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1413,'Pothos Gold #1413',NULL,309.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1414,'Snake Plant #1414',NULL,879.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1415,'Philodendron #1415',NULL,1217.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1416,'Peace Lily #1416',NULL,426.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1417,'Lavender #1417',NULL,360.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1418,'Spider Plant #1418',NULL,487.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1419,'Philodendron #1419',NULL,207.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1420,'Fiddle Leaf Fig #1420',NULL,322.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1421,'ZZ Plant #1421',NULL,971.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1422,'Birds of Paradise #1422',NULL,1282.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1423,'Peace Lily #1423',NULL,1309.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1424,'Peace Lily #1424',NULL,301.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1425,'Calathea Orbifolia #1425',NULL,1328.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1426,'Monstera Deliciosa #1426',NULL,904.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1427,'Snake Plant #1427',NULL,1263.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1428,'Lavender #1428',NULL,1035.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1429,'Calathea Orbifolia #1429',NULL,1346.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1430,'Calathea Orbifolia #1430',NULL,834.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1431,'Lavender #1431',NULL,1575.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1432,'Calathea Orbifolia #1432',NULL,1613.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1433,'Snake Plant #1433',NULL,800.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1434,'Spider Plant #1434',NULL,1190.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1435,'Pothos Gold #1435',NULL,438.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1436,'Monstera Deliciosa #1436',NULL,1389.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1437,'Monstera Deliciosa #1437',NULL,1180.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1438,'Peace Lily #1438',NULL,310.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1439,'Fiddle Leaf Fig #1439',NULL,839.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1440,'Rubber Plant #1440',NULL,1430.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1441,'Rubber Plant #1441',NULL,399.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1442,'Spider Plant #1442',NULL,1629.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1443,'Calathea Orbifolia #1443',NULL,1482.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1444,'Peace Lily #1444',NULL,553.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1445,'Chinese Money Plant #1445',NULL,768.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1446,'Peace Lily #1446',NULL,1034.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1447,'Rubber Plant #1447',NULL,1180.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1448,'Aloe Vera #1448',NULL,700.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1449,'Rubber Plant #1449',NULL,1335.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1450,'Birds of Paradise #1450',NULL,1314.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1451,'Monstera Deliciosa #1451',NULL,1067.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1452,'ZZ Plant #1452',NULL,679.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1453,'Pothos Gold #1453',NULL,876.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1454,'Pothos Gold #1454',NULL,285.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1455,'Aloe Vera #1455',NULL,1029.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1456,'Monstera Deliciosa #1456',NULL,1393.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1457,'Pothos Gold #1457',NULL,414.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1458,'Lavender #1458',NULL,244.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1459,'Boston Fern #1459',NULL,1250.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1460,'Chinese Money Plant #1460',NULL,855.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1461,'Monstera Deliciosa #1461',NULL,1240.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1462,'Boston Fern #1462',NULL,368.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1463,'Snake Plant #1463',NULL,690.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1464,'Rubber Plant #1464',NULL,469.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1465,'Birds of Paradise #1465',NULL,363.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1466,'Spider Plant #1466',NULL,666.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1467,'Philodendron #1467',NULL,1539.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1468,'Birds of Paradise #1468',NULL,361.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1469,'Calathea Orbifolia #1469',NULL,1201.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1470,'Lavender #1470',NULL,790.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1471,'Peace Lily #1471',NULL,1422.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1472,'Fiddle Leaf Fig #1472',NULL,661.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1473,'Rubber Plant #1473',NULL,1545.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1474,'ZZ Plant #1474',NULL,373.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1475,'Aloe Vera #1475',NULL,1685.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1476,'Spider Plant #1476',NULL,1371.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1477,'Chinese Money Plant #1477',NULL,1303.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1478,'Monstera Deliciosa #1478',NULL,771.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1479,'Birds of Paradise #1479',NULL,635.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1480,'Snake Plant #1480',NULL,869.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1481,'Chinese Money Plant #1481',NULL,646.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1482,'Birds of Paradise #1482',NULL,1498.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1483,'Chinese Money Plant #1483',NULL,1379.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1484,'Calathea Orbifolia #1484',NULL,212.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1485,'Pothos Gold #1485',NULL,825.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1486,'ZZ Plant #1486',NULL,1175.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1487,'Rubber Plant #1487',NULL,1038.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1488,'Fiddle Leaf Fig #1488',NULL,907.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1489,'Peace Lily #1489',NULL,823.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1490,'Aloe Vera #1490',NULL,884.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1491,'Snake Plant #1491',NULL,1346.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1492,'Calathea Orbifolia #1492',NULL,217.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1493,'Rubber Plant #1493',NULL,1487.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1494,'ZZ Plant #1494',NULL,323.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1495,'Monstera Deliciosa #1495',NULL,762.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1496,'Spider Plant #1496',NULL,1352.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1497,'Fiddle Leaf Fig #1497',NULL,659.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1498,'Boston Fern #1498',NULL,804.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1499,'Pothos Gold #1499',NULL,562.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1500,'Pothos Gold #1500',NULL,1379.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1501,'Calathea Orbifolia #1501',NULL,1496.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1502,'ZZ Plant #1502',NULL,984.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1503,'Lavender #1503',NULL,1436.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1504,'Birds of Paradise #1504',NULL,281.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1505,'Spider Plant #1505',NULL,1628.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1506,'Fiddle Leaf Fig #1506',NULL,1384.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1507,'ZZ Plant #1507',NULL,545.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1508,'Calathea Orbifolia #1508',NULL,225.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1509,'ZZ Plant #1509',NULL,268.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1510,'Spider Plant #1510',NULL,399.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1511,'Calathea Orbifolia #1511',NULL,1471.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1512,'Chinese Money Plant #1512',NULL,776.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1513,'Fiddle Leaf Fig #1513',NULL,1044.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1514,'Monstera Deliciosa #1514',NULL,1122.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1515,'Rubber Plant #1515',NULL,762.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1516,'Chinese Money Plant #1516',NULL,1050.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1517,'Rubber Plant #1517',NULL,1343.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1518,'Aloe Vera #1518',NULL,1499.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1519,'Calathea Orbifolia #1519',NULL,1307.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1520,'Rubber Plant #1520',NULL,786.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1521,'Rubber Plant #1521',NULL,845.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1522,'Chinese Money Plant #1522',NULL,469.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1523,'Lavender #1523',NULL,703.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1524,'Pothos Gold #1524',NULL,837.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1525,'Birds of Paradise #1525',NULL,290.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1526,'Peace Lily #1526',NULL,720.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1527,'Pothos Gold #1527',NULL,797.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1528,'Peace Lily #1528',NULL,848.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1529,'Boston Fern #1529',NULL,1315.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1530,'Peace Lily #1530',NULL,454.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1531,'Snake Plant #1531',NULL,1212.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1532,'Lavender #1532',NULL,507.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1533,'Snake Plant #1533',NULL,372.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1534,'Birds of Paradise #1534',NULL,1674.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1535,'Spider Plant #1535',NULL,523.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1536,'Rubber Plant #1536',NULL,951.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1537,'ZZ Plant #1537',NULL,831.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1538,'Boston Fern #1538',NULL,614.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1539,'Aloe Vera #1539',NULL,406.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1540,'Philodendron #1540',NULL,1130.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1541,'Birds of Paradise #1541',NULL,344.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1542,'Calathea Orbifolia #1542',NULL,214.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1543,'Spider Plant #1543',NULL,821.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1544,'Spider Plant #1544',NULL,528.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1545,'Aloe Vera #1545',NULL,1588.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1546,'Lavender #1546',NULL,1355.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1547,'Chinese Money Plant #1547',NULL,1649.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1548,'Chinese Money Plant #1548',NULL,1617.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1549,'Boston Fern #1549',NULL,1056.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1550,'Spider Plant #1550',NULL,781.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1551,'Snake Plant #1551',NULL,1671.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1552,'Philodendron #1552',NULL,1274.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1553,'Peace Lily #1553',NULL,1364.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1554,'Spider Plant #1554',NULL,442.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1555,'Monstera Deliciosa #1555',NULL,714.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1556,'Pothos Gold #1556',NULL,931.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1557,'Philodendron #1557',NULL,1440.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1558,'Birds of Paradise #1558',NULL,822.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1559,'Birds of Paradise #1559',NULL,1335.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1560,'Pothos Gold #1560',NULL,1589.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1561,'Monstera Deliciosa #1561',NULL,830.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1562,'Spider Plant #1562',NULL,382.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1563,'ZZ Plant #1563',NULL,779.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1564,'Fiddle Leaf Fig #1564',NULL,1591.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1565,'Chinese Money Plant #1565',NULL,369.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1566,'Rubber Plant #1566',NULL,637.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1567,'Snake Plant #1567',NULL,425.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1568,'Boston Fern #1568',NULL,766.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1569,'Monstera Deliciosa #1569',NULL,212.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1570,'Spider Plant #1570',NULL,502.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1571,'Fiddle Leaf Fig #1571',NULL,756.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1572,'Philodendron #1572',NULL,1454.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1573,'Lavender #1573',NULL,1190.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1574,'Rubber Plant #1574',NULL,1240.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1575,'Chinese Money Plant #1575',NULL,558.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1576,'Rubber Plant #1576',NULL,1490.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1577,'Spider Plant #1577',NULL,508.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1578,'Fiddle Leaf Fig #1578',NULL,425.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1579,'Snake Plant #1579',NULL,1241.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1580,'ZZ Plant #1580',NULL,845.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1581,'Aloe Vera #1581',NULL,627.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1582,'Spider Plant #1582',NULL,741.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1583,'Calathea Orbifolia #1583',NULL,821.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1584,'Peace Lily #1584',NULL,1542.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1585,'Aloe Vera #1585',NULL,935.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1586,'Spider Plant #1586',NULL,1433.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1587,'Boston Fern #1587',NULL,1629.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1588,'Rubber Plant #1588',NULL,322.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1589,'Rubber Plant #1589',NULL,1187.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1590,'Aloe Vera #1590',NULL,610.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1591,'Boston Fern #1591',NULL,724.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1592,'Aloe Vera #1592',NULL,399.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1593,'Spider Plant #1593',NULL,799.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1594,'ZZ Plant #1594',NULL,1043.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1595,'Lavender #1595',NULL,401.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1596,'ZZ Plant #1596',NULL,658.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1597,'Rubber Plant #1597',NULL,522.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1598,'Philodendron #1598',NULL,1175.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1599,'Chinese Money Plant #1599',NULL,316.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1600,'Fiddle Leaf Fig #1600',NULL,1338.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1601,'Lavender #1601',NULL,1018.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1602,'Spider Plant #1602',NULL,681.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1603,'Calathea Orbifolia #1603',NULL,1477.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1604,'Boston Fern #1604',NULL,1282.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1605,'Chinese Money Plant #1605',NULL,204.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1606,'Snake Plant #1606',NULL,1102.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1607,'Aloe Vera #1607',NULL,502.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1608,'Monstera Deliciosa #1608',NULL,1164.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1609,'Aloe Vera #1609',NULL,1100.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1610,'Philodendron #1610',NULL,665.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1611,'Lavender #1611',NULL,1696.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1612,'Monstera Deliciosa #1612',NULL,511.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1613,'Lavender #1613',NULL,1237.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1614,'Philodendron #1614',NULL,1633.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1615,'Rubber Plant #1615',NULL,219.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1616,'Fiddle Leaf Fig #1616',NULL,306.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1617,'Boston Fern #1617',NULL,858.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1618,'Spider Plant #1618',NULL,339.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1619,'Peace Lily #1619',NULL,278.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1620,'Philodendron #1620',NULL,1127.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1621,'ZZ Plant #1621',NULL,705.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1622,'Philodendron #1622',NULL,1626.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1623,'Birds of Paradise #1623',NULL,221.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1624,'Philodendron #1624',NULL,495.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1625,'Spider Plant #1625',NULL,391.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1626,'Spider Plant #1626',NULL,471.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1627,'Monstera Deliciosa #1627',NULL,1414.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1628,'Pothos Gold #1628',NULL,623.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1629,'Monstera Deliciosa #1629',NULL,761.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1630,'Spider Plant #1630',NULL,1013.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1631,'Spider Plant #1631',NULL,1414.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1632,'Fiddle Leaf Fig #1632',NULL,1410.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1633,'Lavender #1633',NULL,1395.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1634,'Snake Plant #1634',NULL,1031.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1635,'Boston Fern #1635',NULL,441.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1636,'Philodendron #1636',NULL,814.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1637,'Fiddle Leaf Fig #1637',NULL,511.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1638,'Pothos Gold #1638',NULL,416.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1639,'Snake Plant #1639',NULL,874.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1640,'Chinese Money Plant #1640',NULL,1016.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1641,'ZZ Plant #1641',NULL,1491.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1642,'ZZ Plant #1642',NULL,1563.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1643,'Calathea Orbifolia #1643',NULL,966.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1644,'Fiddle Leaf Fig #1644',NULL,625.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1645,'Chinese Money Plant #1645',NULL,1556.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1646,'Birds of Paradise #1646',NULL,1047.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1647,'Rubber Plant #1647',NULL,1408.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1648,'Aloe Vera #1648',NULL,1245.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1649,'Pothos Gold #1649',NULL,466.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1650,'Pothos Gold #1650',NULL,1219.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1651,'Fiddle Leaf Fig #1651',NULL,697.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1652,'Pothos Gold #1652',NULL,1526.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1653,'Birds of Paradise #1653',NULL,463.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1654,'Fiddle Leaf Fig #1654',NULL,581.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1655,'Snake Plant #1655',NULL,373.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1656,'Philodendron #1656',NULL,817.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1657,'Lavender #1657',NULL,945.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1658,'Philodendron #1658',NULL,248.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1659,'ZZ Plant #1659',NULL,1278.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1660,'Monstera Deliciosa #1660',NULL,281.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1661,'Rubber Plant #1661',NULL,1083.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1662,'Snake Plant #1662',NULL,1040.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1663,'Spider Plant #1663',NULL,812.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1664,'Boston Fern #1664',NULL,934.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1665,'Snake Plant #1665',NULL,348.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1666,'Birds of Paradise #1666',NULL,1145.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1667,'Chinese Money Plant #1667',NULL,622.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1668,'Philodendron #1668',NULL,1543.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1669,'Calathea Orbifolia #1669',NULL,1417.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1670,'Pothos Gold #1670',NULL,1009.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1671,'Monstera Deliciosa #1671',NULL,417.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1672,'Fiddle Leaf Fig #1672',NULL,1624.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1673,'Monstera Deliciosa #1673',NULL,1393.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1674,'Fiddle Leaf Fig #1674',NULL,1358.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1675,'Chinese Money Plant #1675',NULL,568.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1676,'Peace Lily #1676',NULL,744.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1677,'Pothos Gold #1677',NULL,628.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1678,'Aloe Vera #1678',NULL,1239.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1679,'Peace Lily #1679',NULL,834.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1680,'Pothos Gold #1680',NULL,1680.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1681,'Fiddle Leaf Fig #1681',NULL,937.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1682,'Calathea Orbifolia #1682',NULL,757.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1683,'Birds of Paradise #1683',NULL,968.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1684,'ZZ Plant #1684',NULL,1081.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1685,'Fiddle Leaf Fig #1685',NULL,1354.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1686,'Snake Plant #1686',NULL,1495.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1687,'Rubber Plant #1687',NULL,1365.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1688,'Birds of Paradise #1688',NULL,1612.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1689,'Snake Plant #1689',NULL,418.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1690,'Philodendron #1690',NULL,705.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1691,'Rubber Plant #1691',NULL,951.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1692,'Chinese Money Plant #1692',NULL,560.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1693,'Pothos Gold #1693',NULL,341.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1694,'Boston Fern #1694',NULL,623.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1695,'Philodendron #1695',NULL,1401.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1696,'Rubber Plant #1696',NULL,452.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1697,'Rubber Plant #1697',NULL,1582.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1698,'Calathea Orbifolia #1698',NULL,1050.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1699,'Aloe Vera #1699',NULL,1182.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1700,'Monstera Deliciosa #1700',NULL,1391.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1701,'Aloe Vera #1701',NULL,743.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1702,'Aloe Vera #1702',NULL,317.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1703,'Rubber Plant #1703',NULL,1256.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1704,'Monstera Deliciosa #1704',NULL,258.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1705,'ZZ Plant #1705',NULL,333.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1706,'Peace Lily #1706',NULL,1695.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1707,'Calathea Orbifolia #1707',NULL,702.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1708,'Philodendron #1708',NULL,656.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1709,'ZZ Plant #1709',NULL,1266.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1710,'Fiddle Leaf Fig #1710',NULL,1053.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1711,'ZZ Plant #1711',NULL,464.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1712,'Boston Fern #1712',NULL,552.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1713,'Spider Plant #1713',NULL,1063.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1714,'Rubber Plant #1714',NULL,1355.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1715,'Lavender #1715',NULL,907.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1716,'Spider Plant #1716',NULL,1630.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1717,'Aloe Vera #1717',NULL,1494.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1718,'ZZ Plant #1718',NULL,338.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1719,'Aloe Vera #1719',NULL,1358.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1720,'Pothos Gold #1720',NULL,648.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1721,'Lavender #1721',NULL,202.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1722,'Rubber Plant #1722',NULL,1024.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1723,'Pothos Gold #1723',NULL,797.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1724,'Birds of Paradise #1724',NULL,1658.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1725,'Birds of Paradise #1725',NULL,1639.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1726,'Boston Fern #1726',NULL,617.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1727,'Fiddle Leaf Fig #1727',NULL,791.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1728,'Philodendron #1728',NULL,1041.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1729,'ZZ Plant #1729',NULL,345.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1730,'Spider Plant #1730',NULL,490.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1731,'Birds of Paradise #1731',NULL,855.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1732,'ZZ Plant #1732',NULL,1529.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1733,'Spider Plant #1733',NULL,1436.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1734,'Philodendron #1734',NULL,538.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1735,'Boston Fern #1735',NULL,1145.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1736,'Boston Fern #1736',NULL,672.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1737,'Birds of Paradise #1737',NULL,441.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1738,'Aloe Vera #1738',NULL,959.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1739,'Rubber Plant #1739',NULL,548.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1740,'Rubber Plant #1740',NULL,1173.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1741,'Aloe Vera #1741',NULL,1092.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1742,'Birds of Paradise #1742',NULL,1082.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1743,'Aloe Vera #1743',NULL,1457.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1744,'Spider Plant #1744',NULL,1384.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1745,'Peace Lily #1745',NULL,978.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1746,'Snake Plant #1746',NULL,1375.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1747,'Monstera Deliciosa #1747',NULL,1286.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1748,'Peace Lily #1748',NULL,664.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1749,'ZZ Plant #1749',NULL,678.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1750,'Birds of Paradise #1750',NULL,1236.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1751,'Fiddle Leaf Fig #1751',NULL,1246.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1752,'Pothos Gold #1752',NULL,1541.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1753,'ZZ Plant #1753',NULL,1028.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1754,'Philodendron #1754',NULL,1527.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1755,'Aloe Vera #1755',NULL,960.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1756,'Monstera Deliciosa #1756',NULL,1360.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1757,'Lavender #1757',NULL,758.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1758,'Peace Lily #1758',NULL,1497.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1759,'Lavender #1759',NULL,351.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1760,'Monstera Deliciosa #1760',NULL,401.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1761,'Fiddle Leaf Fig #1761',NULL,1328.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1762,'Chinese Money Plant #1762',NULL,1024.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1763,'Fiddle Leaf Fig #1763',NULL,680.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1764,'Monstera Deliciosa #1764',NULL,861.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1765,'Fiddle Leaf Fig #1765',NULL,417.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1766,'Lavender #1766',NULL,977.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1767,'Chinese Money Plant #1767',NULL,1012.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1768,'Spider Plant #1768',NULL,960.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1769,'Lavender #1769',NULL,512.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1770,'Fiddle Leaf Fig #1770',NULL,694.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1771,'Chinese Money Plant #1771',NULL,810.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1772,'ZZ Plant #1772',NULL,417.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1773,'Peace Lily #1773',NULL,1063.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1774,'Philodendron #1774',NULL,1636.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1775,'Birds of Paradise #1775',NULL,681.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1776,'Calathea Orbifolia #1776',NULL,1437.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1777,'Pothos Gold #1777',NULL,1250.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1778,'Calathea Orbifolia #1778',NULL,1242.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1779,'Snake Plant #1779',NULL,393.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1780,'Snake Plant #1780',NULL,477.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1781,'Lavender #1781',NULL,554.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1782,'Philodendron #1782',NULL,1012.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1783,'Pothos Gold #1783',NULL,1329.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1784,'Peace Lily #1784',NULL,1224.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1785,'Birds of Paradise #1785',NULL,1193.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1786,'Snake Plant #1786',NULL,1346.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1787,'Rubber Plant #1787',NULL,496.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1788,'Pothos Gold #1788',NULL,751.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1789,'Calathea Orbifolia #1789',NULL,1345.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1790,'Lavender #1790',NULL,1424.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1791,'Lavender #1791',NULL,434.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1792,'Chinese Money Plant #1792',NULL,834.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1793,'Snake Plant #1793',NULL,336.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1794,'Boston Fern #1794',NULL,963.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1795,'Philodendron #1795',NULL,1102.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1796,'ZZ Plant #1796',NULL,1276.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1797,'Peace Lily #1797',NULL,1584.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1798,'Calathea Orbifolia #1798',NULL,923.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1799,'Pothos Gold #1799',NULL,1458.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1800,'Rubber Plant #1800',NULL,1079.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1801,'Rubber Plant #1801',NULL,1698.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1802,'Peace Lily #1802',NULL,1546.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1803,'Birds of Paradise #1803',NULL,1466.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1804,'Chinese Money Plant #1804',NULL,658.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1805,'Aloe Vera #1805',NULL,352.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1806,'ZZ Plant #1806',NULL,232.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1807,'Monstera Deliciosa #1807',NULL,295.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1808,'Chinese Money Plant #1808',NULL,1525.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1809,'Chinese Money Plant #1809',NULL,345.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1810,'Boston Fern #1810',NULL,1243.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1811,'ZZ Plant #1811',NULL,524.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1812,'Rubber Plant #1812',NULL,1232.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1813,'ZZ Plant #1813',NULL,608.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1814,'ZZ Plant #1814',NULL,435.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1815,'Calathea Orbifolia #1815',NULL,523.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1816,'Lavender #1816',NULL,1610.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1817,'Chinese Money Plant #1817',NULL,667.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1818,'Snake Plant #1818',NULL,1042.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1819,'Fiddle Leaf Fig #1819',NULL,1566.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1820,'ZZ Plant #1820',NULL,676.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1821,'Monstera Deliciosa #1821',NULL,590.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1822,'Peace Lily #1822',NULL,1189.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1823,'Chinese Money Plant #1823',NULL,1335.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1824,'Chinese Money Plant #1824',NULL,936.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1825,'ZZ Plant #1825',NULL,999.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1826,'Fiddle Leaf Fig #1826',NULL,668.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1827,'Philodendron #1827',NULL,917.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1828,'Peace Lily #1828',NULL,727.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1829,'Peace Lily #1829',NULL,440.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1830,'ZZ Plant #1830',NULL,938.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1831,'Aloe Vera #1831',NULL,943.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1832,'ZZ Plant #1832',NULL,744.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1833,'Boston Fern #1833',NULL,1435.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1834,'Pothos Gold #1834',NULL,838.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1835,'ZZ Plant #1835',NULL,1367.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1836,'Pothos Gold #1836',NULL,1436.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1837,'Snake Plant #1837',NULL,1580.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1838,'ZZ Plant #1838',NULL,1227.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1839,'Monstera Deliciosa #1839',NULL,665.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1840,'Birds of Paradise #1840',NULL,1681.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1841,'Aloe Vera #1841',NULL,903.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1842,'Monstera Deliciosa #1842',NULL,1626.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1843,'Spider Plant #1843',NULL,1321.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1844,'ZZ Plant #1844',NULL,739.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1845,'Calathea Orbifolia #1845',NULL,392.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1846,'Fiddle Leaf Fig #1846',NULL,1399.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1847,'Philodendron #1847',NULL,1371.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1848,'ZZ Plant #1848',NULL,1103.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1849,'Monstera Deliciosa #1849',NULL,1608.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1850,'Monstera Deliciosa #1850',NULL,478.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1851,'Aloe Vera #1851',NULL,204.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1852,'Birds of Paradise #1852',NULL,1568.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1853,'Boston Fern #1853',NULL,1021.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1854,'Aloe Vera #1854',NULL,1240.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1855,'Rubber Plant #1855',NULL,300.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1856,'Birds of Paradise #1856',NULL,1049.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1857,'Boston Fern #1857',NULL,1419.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1858,'Spider Plant #1858',NULL,724.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1859,'Spider Plant #1859',NULL,1617.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1860,'Rubber Plant #1860',NULL,1126.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1861,'Pothos Gold #1861',NULL,1448.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1862,'Snake Plant #1862',NULL,236.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1863,'Birds of Paradise #1863',NULL,804.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1864,'Fiddle Leaf Fig #1864',NULL,1356.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1865,'ZZ Plant #1865',NULL,332.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1866,'Calathea Orbifolia #1866',NULL,1651.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1867,'Fiddle Leaf Fig #1867',NULL,661.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1868,'Snake Plant #1868',NULL,1634.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1869,'Calathea Orbifolia #1869',NULL,754.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1870,'Peace Lily #1870',NULL,376.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1871,'Peace Lily #1871',NULL,455.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1872,'Calathea Orbifolia #1872',NULL,1441.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1873,'Spider Plant #1873',NULL,873.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1874,'Pothos Gold #1874',NULL,1155.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1875,'Philodendron #1875',NULL,1411.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1876,'Snake Plant #1876',NULL,927.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1877,'Aloe Vera #1877',NULL,512.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1878,'Calathea Orbifolia #1878',NULL,1511.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1879,'Rubber Plant #1879',NULL,1343.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1880,'Spider Plant #1880',NULL,1204.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1881,'Lavender #1881',NULL,394.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1882,'Philodendron #1882',NULL,524.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1883,'Calathea Orbifolia #1883',NULL,1079.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1884,'Fiddle Leaf Fig #1884',NULL,841.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1885,'Boston Fern #1885',NULL,1386.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1886,'Philodendron #1886',NULL,804.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1887,'Boston Fern #1887',NULL,848.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1888,'Chinese Money Plant #1888',NULL,1052.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1889,'Rubber Plant #1889',NULL,1372.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1890,'Chinese Money Plant #1890',NULL,442.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1891,'Aloe Vera #1891',NULL,1106.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1892,'Peace Lily #1892',NULL,1018.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1893,'Pothos Gold #1893',NULL,673.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1894,'Lavender #1894',NULL,1070.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1895,'Lavender #1895',NULL,1408.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1896,'Calathea Orbifolia #1896',NULL,1182.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1897,'Lavender #1897',NULL,310.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1898,'Boston Fern #1898',NULL,629.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1899,'Spider Plant #1899',NULL,622.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1900,'Birds of Paradise #1900',NULL,935.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1901,'Monstera Deliciosa #1901',NULL,447.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1902,'Philodendron #1902',NULL,1445.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1903,'Monstera Deliciosa #1903',NULL,1479.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1904,'Lavender #1904',NULL,1246.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1905,'Aloe Vera #1905',NULL,1249.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1906,'Pothos Gold #1906',NULL,218.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1907,'ZZ Plant #1907',NULL,537.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1908,'Lavender #1908',NULL,1357.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1909,'Boston Fern #1909',NULL,282.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1910,'Lavender #1910',NULL,391.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1911,'Birds of Paradise #1911',NULL,1100.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1912,'Chinese Money Plant #1912',NULL,893.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1913,'Pothos Gold #1913',NULL,1403.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1914,'Spider Plant #1914',NULL,1322.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1915,'Birds of Paradise #1915',NULL,900.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1916,'Boston Fern #1916',NULL,991.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1917,'ZZ Plant #1917',NULL,1355.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1918,'Philodendron #1918',NULL,330.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1919,'Fiddle Leaf Fig #1919',NULL,1003.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1920,'Lavender #1920',NULL,578.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1921,'Spider Plant #1921',NULL,797.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1922,'Philodendron #1922',NULL,1600.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1923,'Peace Lily #1923',NULL,291.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1924,'Chinese Money Plant #1924',NULL,303.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1925,'Chinese Money Plant #1925',NULL,719.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1926,'ZZ Plant #1926',NULL,823.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1927,'Fiddle Leaf Fig #1927',NULL,1187.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1928,'Calathea Orbifolia #1928',NULL,1331.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1929,'ZZ Plant #1929',NULL,1533.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1930,'Pothos Gold #1930',NULL,1603.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1931,'Fiddle Leaf Fig #1931',NULL,1293.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1932,'Lavender #1932',NULL,423.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1933,'Monstera Deliciosa #1933',NULL,527.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1934,'Monstera Deliciosa #1934',NULL,508.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1935,'Snake Plant #1935',NULL,1632.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1936,'Chinese Money Plant #1936',NULL,1036.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1937,'Calathea Orbifolia #1937',NULL,713.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1938,'Boston Fern #1938',NULL,1250.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1939,'Philodendron #1939',NULL,831.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1940,'Lavender #1940',NULL,1216.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1941,'ZZ Plant #1941',NULL,1055.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1942,'Calathea Orbifolia #1942',NULL,1683.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1943,'Snake Plant #1943',NULL,1531.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1944,'Boston Fern #1944',NULL,1231.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1945,'Boston Fern #1945',NULL,1397.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1946,'Monstera Deliciosa #1946',NULL,227.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1947,'Pothos Gold #1947',NULL,635.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1948,'Aloe Vera #1948',NULL,827.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1949,'Snake Plant #1949',NULL,1021.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1950,'Rubber Plant #1950',NULL,1091.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1951,'Fiddle Leaf Fig #1951',NULL,1026.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1952,'Snake Plant #1952',NULL,1047.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1953,'Peace Lily #1953',NULL,631.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1954,'Lavender #1954',NULL,1418.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1955,'Aloe Vera #1955',NULL,1351.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1956,'ZZ Plant #1956',NULL,1229.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1957,'Peace Lily #1957',NULL,617.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1958,'Calathea Orbifolia #1958',NULL,1132.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1959,'Spider Plant #1959',NULL,877.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1960,'Peace Lily #1960',NULL,367.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1961,'Aloe Vera #1961',NULL,247.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1962,'Rubber Plant #1962',NULL,1305.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1963,'Snake Plant #1963',NULL,1177.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1964,'Birds of Paradise #1964',NULL,1369.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1965,'ZZ Plant #1965',NULL,1365.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1966,'Birds of Paradise #1966',NULL,1116.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1967,'Lavender #1967',NULL,1609.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1968,'Rubber Plant #1968',NULL,1058.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1969,'Aloe Vera #1969',NULL,1632.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1970,'Spider Plant #1970',NULL,591.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1971,'Monstera Deliciosa #1971',NULL,1173.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1972,'Pothos Gold #1972',NULL,499.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1973,'Lavender #1973',NULL,1379.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1974,'Chinese Money Plant #1974',NULL,1030.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1975,'Fiddle Leaf Fig #1975',NULL,1484.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1976,'Philodendron #1976',NULL,1438.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1977,'Peace Lily #1977',NULL,1451.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1978,'Chinese Money Plant #1978',NULL,1599.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1979,'Peace Lily #1979',NULL,1188.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1980,'Peace Lily #1980',NULL,894.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1981,'ZZ Plant #1981',NULL,1281.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1982,'Snake Plant #1982',NULL,905.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1983,'Boston Fern #1983',NULL,986.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1984,'Monstera Deliciosa #1984',NULL,566.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1985,'Peace Lily #1985',NULL,1618.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1986,'Fiddle Leaf Fig #1986',NULL,590.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1987,'Pothos Gold #1987',NULL,334.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1988,'Chinese Money Plant #1988',NULL,1010.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1989,'Fiddle Leaf Fig #1989',NULL,1204.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1990,'Rubber Plant #1990',NULL,1277.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1991,'Birds of Paradise #1991',NULL,827.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1992,'Snake Plant #1992',NULL,625.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1993,'Chinese Money Plant #1993',NULL,441.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1994,'Peace Lily #1994',NULL,739.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(1995,'Pothos Gold #1995',NULL,622.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(1996,'Philodendron #1996',NULL,253.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(1997,'ZZ Plant #1997',NULL,808.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(1998,'Philodendron #1998',NULL,1303.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(1999,'Calathea Orbifolia #1999',NULL,1393.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2000,'ZZ Plant #2000',NULL,213.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2001,'Aloe Vera #2001',NULL,565.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2002,'Chinese Money Plant #2002',NULL,913.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2003,'Peace Lily #2003',NULL,810.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2004,'Philodendron #2004',NULL,1522.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2005,'Pothos Gold #2005',NULL,1308.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2006,'Peace Lily #2006',NULL,227.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2007,'Lavender #2007',NULL,465.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2008,'Peace Lily #2008',NULL,962.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2009,'Monstera Deliciosa #2009',NULL,404.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2010,'Fiddle Leaf Fig #2010',NULL,399.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2011,'Peace Lily #2011',NULL,217.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2012,'Pothos Gold #2012',NULL,1668.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2013,'Birds of Paradise #2013',NULL,1428.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2014,'Peace Lily #2014',NULL,328.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2015,'Chinese Money Plant #2015',NULL,467.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2016,'Lavender #2016',NULL,1367.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2017,'Peace Lily #2017',NULL,307.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2018,'ZZ Plant #2018',NULL,986.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2019,'Peace Lily #2019',NULL,1214.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2020,'Spider Plant #2020',NULL,1033.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2021,'Calathea Orbifolia #2021',NULL,498.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2022,'Chinese Money Plant #2022',NULL,1424.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2023,'Fiddle Leaf Fig #2023',NULL,1417.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2024,'Calathea Orbifolia #2024',NULL,1346.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2025,'Peace Lily #2025',NULL,986.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2026,'Calathea Orbifolia #2026',NULL,1241.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2027,'Fiddle Leaf Fig #2027',NULL,1602.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2028,'Aloe Vera #2028',NULL,1463.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2029,'Boston Fern #2029',NULL,336.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2030,'Lavender #2030',NULL,1628.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2031,'Boston Fern #2031',NULL,1204.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2032,'Rubber Plant #2032',NULL,902.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2033,'Chinese Money Plant #2033',NULL,1464.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2034,'ZZ Plant #2034',NULL,485.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2035,'Snake Plant #2035',NULL,1056.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2036,'Chinese Money Plant #2036',NULL,1626.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2037,'Snake Plant #2037',NULL,1189.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2038,'Spider Plant #2038',NULL,1572.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2039,'Peace Lily #2039',NULL,1641.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2040,'Spider Plant #2040',NULL,1080.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2041,'Chinese Money Plant #2041',NULL,852.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2042,'Fiddle Leaf Fig #2042',NULL,1416.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2043,'Lavender #2043',NULL,683.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2044,'Aloe Vera #2044',NULL,399.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2045,'Snake Plant #2045',NULL,1254.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2046,'Monstera Deliciosa #2046',NULL,1288.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2047,'Lavender #2047',NULL,1293.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2048,'Aloe Vera #2048',NULL,1309.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2049,'Rubber Plant #2049',NULL,1592.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2050,'Aloe Vera #2050',NULL,1001.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2051,'Peace Lily #2051',NULL,670.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2052,'Aloe Vera #2052',NULL,1558.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2053,'Snake Plant #2053',NULL,780.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2054,'Peace Lily #2054',NULL,987.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2055,'Spider Plant #2055',NULL,845.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2056,'Philodendron #2056',NULL,1358.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2057,'Pothos Gold #2057',NULL,1561.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2058,'Philodendron #2058',NULL,766.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2059,'Aloe Vera #2059',NULL,1499.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2060,'Boston Fern #2060',NULL,1572.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2061,'Pothos Gold #2061',NULL,957.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2062,'Birds of Paradise #2062',NULL,417.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2063,'Boston Fern #2063',NULL,1435.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2064,'Pothos Gold #2064',NULL,746.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2065,'Calathea Orbifolia #2065',NULL,1596.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2066,'Pothos Gold #2066',NULL,235.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2067,'Spider Plant #2067',NULL,794.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2068,'Peace Lily #2068',NULL,911.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2069,'Birds of Paradise #2069',NULL,1479.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2070,'Fiddle Leaf Fig #2070',NULL,266.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2071,'Birds of Paradise #2071',NULL,396.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2072,'Philodendron #2072',NULL,1423.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2073,'Boston Fern #2073',NULL,667.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2074,'Pothos Gold #2074',NULL,1037.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2075,'Pothos Gold #2075',NULL,1337.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2076,'Peace Lily #2076',NULL,276.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2077,'Peace Lily #2077',NULL,1292.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2078,'Spider Plant #2078',NULL,1222.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2079,'Monstera Deliciosa #2079',NULL,781.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2080,'Snake Plant #2080',NULL,514.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2081,'Fiddle Leaf Fig #2081',NULL,385.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2082,'Fiddle Leaf Fig #2082',NULL,1631.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2083,'Aloe Vera #2083',NULL,474.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2084,'Lavender #2084',NULL,1591.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2085,'Monstera Deliciosa #2085',NULL,1270.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2086,'Rubber Plant #2086',NULL,516.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2087,'Boston Fern #2087',NULL,325.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2088,'Spider Plant #2088',NULL,673.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2089,'Boston Fern #2089',NULL,1506.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2090,'Pothos Gold #2090',NULL,735.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2091,'Pothos Gold #2091',NULL,1547.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2092,'Fiddle Leaf Fig #2092',NULL,893.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2093,'Snake Plant #2093',NULL,704.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2094,'Calathea Orbifolia #2094',NULL,1181.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2095,'Philodendron #2095',NULL,355.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2096,'Chinese Money Plant #2096',NULL,1063.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2097,'Snake Plant #2097',NULL,628.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2098,'Pothos Gold #2098',NULL,888.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2099,'Lavender #2099',NULL,1203.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2100,'Pothos Gold #2100',NULL,540.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2101,'Boston Fern #2101',NULL,1340.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2102,'Spider Plant #2102',NULL,251.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2103,'Boston Fern #2103',NULL,1183.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2104,'Aloe Vera #2104',NULL,630.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2105,'Birds of Paradise #2105',NULL,931.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2106,'Fiddle Leaf Fig #2106',NULL,271.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2107,'Calathea Orbifolia #2107',NULL,630.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2108,'Fiddle Leaf Fig #2108',NULL,875.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2109,'Snake Plant #2109',NULL,1510.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2110,'Pothos Gold #2110',NULL,1189.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2111,'Monstera Deliciosa #2111',NULL,1655.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2112,'Snake Plant #2112',NULL,598.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2113,'Lavender #2113',NULL,448.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2114,'ZZ Plant #2114',NULL,694.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2115,'Aloe Vera #2115',NULL,1513.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2116,'Rubber Plant #2116',NULL,1010.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2117,'Boston Fern #2117',NULL,1191.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2118,'Snake Plant #2118',NULL,1352.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2119,'Boston Fern #2119',NULL,1344.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2120,'Monstera Deliciosa #2120',NULL,679.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2121,'ZZ Plant #2121',NULL,1587.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2122,'ZZ Plant #2122',NULL,1615.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2123,'Pothos Gold #2123',NULL,796.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2124,'Lavender #2124',NULL,1470.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2125,'Pothos Gold #2125',NULL,1683.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2126,'Spider Plant #2126',NULL,419.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2127,'Boston Fern #2127',NULL,1520.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2128,'Birds of Paradise #2128',NULL,1463.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2129,'Lavender #2129',NULL,1503.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2130,'Monstera Deliciosa #2130',NULL,1210.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2131,'Philodendron #2131',NULL,613.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2132,'Lavender #2132',NULL,832.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2133,'Spider Plant #2133',NULL,461.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2134,'Pothos Gold #2134',NULL,1337.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2135,'Philodendron #2135',NULL,1490.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2136,'Snake Plant #2136',NULL,758.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2137,'Rubber Plant #2137',NULL,269.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2138,'Philodendron #2138',NULL,1027.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2139,'Aloe Vera #2139',NULL,1278.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2140,'Monstera Deliciosa #2140',NULL,316.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2141,'ZZ Plant #2141',NULL,1591.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2142,'Snake Plant #2142',NULL,1582.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2143,'Calathea Orbifolia #2143',NULL,1551.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2144,'Philodendron #2144',NULL,203.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2145,'Rubber Plant #2145',NULL,1256.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2146,'Chinese Money Plant #2146',NULL,1656.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2147,'ZZ Plant #2147',NULL,1187.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2148,'Spider Plant #2148',NULL,271.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2149,'Rubber Plant #2149',NULL,221.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2150,'Calathea Orbifolia #2150',NULL,815.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2151,'Monstera Deliciosa #2151',NULL,1469.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2152,'Peace Lily #2152',NULL,839.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2153,'Monstera Deliciosa #2153',NULL,994.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2154,'ZZ Plant #2154',NULL,1082.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2155,'Boston Fern #2155',NULL,236.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2156,'Snake Plant #2156',NULL,1296.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2157,'Aloe Vera #2157',NULL,943.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2158,'Spider Plant #2158',NULL,1536.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2159,'Birds of Paradise #2159',NULL,1224.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2160,'Snake Plant #2160',NULL,506.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2161,'Fiddle Leaf Fig #2161',NULL,1575.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2162,'Boston Fern #2162',NULL,574.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2163,'Monstera Deliciosa #2163',NULL,1038.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2164,'Chinese Money Plant #2164',NULL,807.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2165,'Aloe Vera #2165',NULL,973.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2166,'Snake Plant #2166',NULL,1271.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2167,'Birds of Paradise #2167',NULL,601.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2168,'Birds of Paradise #2168',NULL,1238.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2169,'Lavender #2169',NULL,1279.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2170,'Philodendron #2170',NULL,1244.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2171,'ZZ Plant #2171',NULL,1487.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2172,'Calathea Orbifolia #2172',NULL,1147.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2173,'Fiddle Leaf Fig #2173',NULL,1685.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2174,'Pothos Gold #2174',NULL,217.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2175,'ZZ Plant #2175',NULL,365.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2176,'Calathea Orbifolia #2176',NULL,1636.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2177,'Chinese Money Plant #2177',NULL,1155.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2178,'Monstera Deliciosa #2178',NULL,1661.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2179,'Boston Fern #2179',NULL,1436.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2180,'ZZ Plant #2180',NULL,538.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2181,'Fiddle Leaf Fig #2181',NULL,1460.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2182,'Fiddle Leaf Fig #2182',NULL,732.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2183,'Aloe Vera #2183',NULL,1262.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2184,'Pothos Gold #2184',NULL,1249.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2185,'Fiddle Leaf Fig #2185',NULL,1477.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2186,'Rubber Plant #2186',NULL,501.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2187,'Fiddle Leaf Fig #2187',NULL,881.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2188,'Fiddle Leaf Fig #2188',NULL,802.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2189,'Boston Fern #2189',NULL,982.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2190,'Boston Fern #2190',NULL,1396.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2191,'Birds of Paradise #2191',NULL,1272.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2192,'Rubber Plant #2192',NULL,421.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2193,'Lavender #2193',NULL,1345.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2194,'ZZ Plant #2194',NULL,1179.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2195,'Philodendron #2195',NULL,1368.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2196,'Chinese Money Plant #2196',NULL,1429.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2197,'Monstera Deliciosa #2197',NULL,559.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2198,'Aloe Vera #2198',NULL,288.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2199,'Rubber Plant #2199',NULL,361.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2200,'Philodendron #2200',NULL,1242.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2201,'Monstera Deliciosa #2201',NULL,1565.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2202,'Philodendron #2202',NULL,1052.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2203,'Boston Fern #2203',NULL,574.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2204,'Lavender #2204',NULL,352.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2205,'Chinese Money Plant #2205',NULL,761.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2206,'Spider Plant #2206',NULL,455.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2207,'Peace Lily #2207',NULL,1548.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2208,'Snake Plant #2208',NULL,1371.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2209,'Peace Lily #2209',NULL,1026.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2210,'Chinese Money Plant #2210',NULL,704.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2211,'Birds of Paradise #2211',NULL,870.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2212,'Philodendron #2212',NULL,784.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2213,'Lavender #2213',NULL,429.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2214,'Pothos Gold #2214',NULL,536.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2215,'Calathea Orbifolia #2215',NULL,890.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2216,'Snake Plant #2216',NULL,1410.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2217,'Monstera Deliciosa #2217',NULL,1360.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2218,'ZZ Plant #2218',NULL,462.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2219,'Pothos Gold #2219',NULL,959.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2220,'ZZ Plant #2220',NULL,301.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2221,'Calathea Orbifolia #2221',NULL,832.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2222,'Birds of Paradise #2222',NULL,634.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2223,'Boston Fern #2223',NULL,385.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2224,'Lavender #2224',NULL,1269.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2225,'Snake Plant #2225',NULL,654.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2226,'Birds of Paradise #2226',NULL,998.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2227,'Monstera Deliciosa #2227',NULL,1450.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2228,'Lavender #2228',NULL,1276.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2229,'Lavender #2229',NULL,978.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2230,'Chinese Money Plant #2230',NULL,623.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2231,'Monstera Deliciosa #2231',NULL,1419.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2232,'Monstera Deliciosa #2232',NULL,402.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2233,'Birds of Paradise #2233',NULL,1243.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2234,'Calathea Orbifolia #2234',NULL,1602.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2235,'Rubber Plant #2235',NULL,1574.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2236,'Philodendron #2236',NULL,459.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2237,'Chinese Money Plant #2237',NULL,1391.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2238,'Chinese Money Plant #2238',NULL,1349.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2239,'ZZ Plant #2239',NULL,727.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2240,'ZZ Plant #2240',NULL,1333.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2241,'Snake Plant #2241',NULL,1586.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2242,'Calathea Orbifolia #2242',NULL,1348.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2243,'Aloe Vera #2243',NULL,664.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2244,'Boston Fern #2244',NULL,892.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2245,'Rubber Plant #2245',NULL,763.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2246,'Spider Plant #2246',NULL,772.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2247,'Spider Plant #2247',NULL,1043.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2248,'Lavender #2248',NULL,1547.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2249,'Birds of Paradise #2249',NULL,983.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2250,'Fiddle Leaf Fig #2250',NULL,407.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2251,'Peace Lily #2251',NULL,974.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2252,'Peace Lily #2252',NULL,572.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2253,'Philodendron #2253',NULL,388.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2254,'Pothos Gold #2254',NULL,239.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2255,'Chinese Money Plant #2255',NULL,1593.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2256,'Lavender #2256',NULL,577.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2257,'Boston Fern #2257',NULL,579.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2258,'Boston Fern #2258',NULL,951.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2259,'Chinese Money Plant #2259',NULL,809.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2260,'Peace Lily #2260',NULL,410.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2261,'Chinese Money Plant #2261',NULL,897.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2262,'Birds of Paradise #2262',NULL,1478.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2263,'Peace Lily #2263',NULL,735.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2264,'Fiddle Leaf Fig #2264',NULL,275.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2265,'Pothos Gold #2265',NULL,1213.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2266,'Chinese Money Plant #2266',NULL,731.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2267,'Philodendron #2267',NULL,720.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2268,'Rubber Plant #2268',NULL,611.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2269,'Chinese Money Plant #2269',NULL,379.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2270,'ZZ Plant #2270',NULL,482.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2271,'Chinese Money Plant #2271',NULL,982.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2272,'Pothos Gold #2272',NULL,256.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2273,'Spider Plant #2273',NULL,226.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2274,'Spider Plant #2274',NULL,1390.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2275,'Rubber Plant #2275',NULL,1575.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2276,'Peace Lily #2276',NULL,1686.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2277,'Peace Lily #2277',NULL,1390.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2278,'Pothos Gold #2278',NULL,601.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2279,'Pothos Gold #2279',NULL,714.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2280,'Pothos Gold #2280',NULL,1697.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2281,'Birds of Paradise #2281',NULL,640.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2282,'Rubber Plant #2282',NULL,781.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2283,'Lavender #2283',NULL,544.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2284,'Calathea Orbifolia #2284',NULL,345.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2285,'Lavender #2285',NULL,1282.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2286,'Lavender #2286',NULL,1647.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2287,'ZZ Plant #2287',NULL,946.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2288,'Peace Lily #2288',NULL,1693.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2289,'Boston Fern #2289',NULL,1031.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2290,'Snake Plant #2290',NULL,621.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2291,'Boston Fern #2291',NULL,1435.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2292,'Rubber Plant #2292',NULL,1053.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2293,'Rubber Plant #2293',NULL,1111.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2294,'Pothos Gold #2294',NULL,1275.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2295,'Monstera Deliciosa #2295',NULL,317.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2296,'Rubber Plant #2296',NULL,1596.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2297,'Spider Plant #2297',NULL,1499.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2298,'Pothos Gold #2298',NULL,865.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2299,'Lavender #2299',NULL,290.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2300,'Calathea Orbifolia #2300',NULL,1406.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2301,'Boston Fern #2301',NULL,344.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2302,'Aloe Vera #2302',NULL,718.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2303,'Fiddle Leaf Fig #2303',NULL,1539.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2304,'Snake Plant #2304',NULL,742.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2305,'Peace Lily #2305',NULL,1603.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2306,'Aloe Vera #2306',NULL,789.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2307,'Peace Lily #2307',NULL,1652.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2308,'Rubber Plant #2308',NULL,1620.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2309,'Pothos Gold #2309',NULL,730.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2310,'Lavender #2310',NULL,824.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2311,'Snake Plant #2311',NULL,1556.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2312,'Boston Fern #2312',NULL,1433.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2313,'Philodendron #2313',NULL,989.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2314,'Boston Fern #2314',NULL,1363.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2315,'ZZ Plant #2315',NULL,788.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2316,'Spider Plant #2316',NULL,1265.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2317,'Snake Plant #2317',NULL,1283.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2318,'Calathea Orbifolia #2318',NULL,740.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2319,'Aloe Vera #2319',NULL,1516.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2320,'Calathea Orbifolia #2320',NULL,400.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2321,'Peace Lily #2321',NULL,656.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2322,'Birds of Paradise #2322',NULL,1183.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2323,'Fiddle Leaf Fig #2323',NULL,1565.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2324,'Fiddle Leaf Fig #2324',NULL,561.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2325,'Pothos Gold #2325',NULL,1011.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2326,'Pothos Gold #2326',NULL,752.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2327,'Aloe Vera #2327',NULL,950.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2328,'Calathea Orbifolia #2328',NULL,856.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2329,'Lavender #2329',NULL,590.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2330,'Fiddle Leaf Fig #2330',NULL,917.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2331,'Birds of Paradise #2331',NULL,1610.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2332,'Monstera Deliciosa #2332',NULL,1170.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2333,'Snake Plant #2333',NULL,491.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2334,'Fiddle Leaf Fig #2334',NULL,1078.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2335,'Rubber Plant #2335',NULL,1479.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2336,'Philodendron #2336',NULL,1669.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2337,'Boston Fern #2337',NULL,1649.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2338,'ZZ Plant #2338',NULL,846.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2339,'Snake Plant #2339',NULL,463.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2340,'Pothos Gold #2340',NULL,1343.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2341,'Snake Plant #2341',NULL,595.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2342,'Snake Plant #2342',NULL,458.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2343,'Birds of Paradise #2343',NULL,748.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2344,'Birds of Paradise #2344',NULL,1312.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2345,'Calathea Orbifolia #2345',NULL,660.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2346,'Birds of Paradise #2346',NULL,495.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2347,'Rubber Plant #2347',NULL,1628.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2348,'Chinese Money Plant #2348',NULL,597.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2349,'Chinese Money Plant #2349',NULL,1268.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2350,'Philodendron #2350',NULL,930.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2351,'ZZ Plant #2351',NULL,1214.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2352,'Boston Fern #2352',NULL,944.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2353,'Aloe Vera #2353',NULL,1623.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2354,'Pothos Gold #2354',NULL,605.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2355,'Boston Fern #2355',NULL,542.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2356,'Chinese Money Plant #2356',NULL,1318.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2357,'Spider Plant #2357',NULL,332.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2358,'Monstera Deliciosa #2358',NULL,1574.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2359,'Calathea Orbifolia #2359',NULL,1349.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2360,'Rubber Plant #2360',NULL,627.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2361,'Lavender #2361',NULL,1566.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2362,'Peace Lily #2362',NULL,1132.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2363,'Snake Plant #2363',NULL,934.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2364,'Philodendron #2364',NULL,773.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2365,'Pothos Gold #2365',NULL,362.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2366,'Philodendron #2366',NULL,360.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2367,'Spider Plant #2367',NULL,1680.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2368,'Chinese Money Plant #2368',NULL,1057.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2369,'Fiddle Leaf Fig #2369',NULL,1507.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2370,'Boston Fern #2370',NULL,378.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2371,'Calathea Orbifolia #2371',NULL,371.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2372,'Spider Plant #2372',NULL,1278.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2373,'Peace Lily #2373',NULL,883.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2374,'Birds of Paradise #2374',NULL,1085.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2375,'Spider Plant #2375',NULL,345.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2376,'Chinese Money Plant #2376',NULL,580.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2377,'Snake Plant #2377',NULL,544.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2378,'Boston Fern #2378',NULL,318.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2379,'Spider Plant #2379',NULL,684.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2380,'Boston Fern #2380',NULL,1210.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2381,'Rubber Plant #2381',NULL,752.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2382,'Rubber Plant #2382',NULL,659.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2383,'Philodendron #2383',NULL,646.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2384,'Rubber Plant #2384',NULL,1585.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2385,'Snake Plant #2385',NULL,1115.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2386,'ZZ Plant #2386',NULL,929.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2387,'Pothos Gold #2387',NULL,828.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2388,'Calathea Orbifolia #2388',NULL,579.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2389,'Rubber Plant #2389',NULL,418.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2390,'Aloe Vera #2390',NULL,1265.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2391,'Philodendron #2391',NULL,877.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2392,'Spider Plant #2392',NULL,1123.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2393,'Birds of Paradise #2393',NULL,728.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2394,'Boston Fern #2394',NULL,1116.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2395,'Boston Fern #2395',NULL,1231.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2396,'Boston Fern #2396',NULL,1147.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2397,'Birds of Paradise #2397',NULL,1555.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2398,'Philodendron #2398',NULL,345.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2399,'Chinese Money Plant #2399',NULL,767.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2400,'Peace Lily #2400',NULL,1087.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2401,'Snake Plant #2401',NULL,1163.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2402,'Boston Fern #2402',NULL,609.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2403,'Birds of Paradise #2403',NULL,1420.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2404,'Rubber Plant #2404',NULL,339.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2405,'Fiddle Leaf Fig #2405',NULL,1329.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2406,'ZZ Plant #2406',NULL,507.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2407,'Lavender #2407',NULL,695.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2408,'Snake Plant #2408',NULL,422.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2409,'Peace Lily #2409',NULL,1220.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2410,'ZZ Plant #2410',NULL,1079.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2411,'Calathea Orbifolia #2411',NULL,1605.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2412,'Birds of Paradise #2412',NULL,381.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2413,'Monstera Deliciosa #2413',NULL,929.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2414,'Chinese Money Plant #2414',NULL,1667.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2415,'Rubber Plant #2415',NULL,247.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2416,'Pothos Gold #2416',NULL,447.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2417,'Chinese Money Plant #2417',NULL,1085.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2418,'Rubber Plant #2418',NULL,1260.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2419,'Boston Fern #2419',NULL,1481.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2420,'Calathea Orbifolia #2420',NULL,382.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2421,'Lavender #2421',NULL,399.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2422,'Birds of Paradise #2422',NULL,326.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2423,'Boston Fern #2423',NULL,959.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2424,'Birds of Paradise #2424',NULL,1680.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2425,'Aloe Vera #2425',NULL,1642.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2426,'Lavender #2426',NULL,540.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2427,'Monstera Deliciosa #2427',NULL,978.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2428,'Philodendron #2428',NULL,1187.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2429,'Snake Plant #2429',NULL,423.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2430,'Peace Lily #2430',NULL,1624.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2431,'Fiddle Leaf Fig #2431',NULL,824.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2432,'Snake Plant #2432',NULL,827.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2433,'Monstera Deliciosa #2433',NULL,1402.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2434,'Monstera Deliciosa #2434',NULL,695.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2435,'Rubber Plant #2435',NULL,1005.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2436,'Monstera Deliciosa #2436',NULL,1637.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2437,'Peace Lily #2437',NULL,810.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2438,'ZZ Plant #2438',NULL,1649.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2439,'Pothos Gold #2439',NULL,1435.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2440,'ZZ Plant #2440',NULL,1240.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2441,'Boston Fern #2441',NULL,500.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2442,'Peace Lily #2442',NULL,743.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2443,'Peace Lily #2443',NULL,1210.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2444,'Snake Plant #2444',NULL,1099.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2445,'Spider Plant #2445',NULL,475.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2446,'Boston Fern #2446',NULL,664.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2447,'Aloe Vera #2447',NULL,241.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2448,'Spider Plant #2448',NULL,662.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2449,'Fiddle Leaf Fig #2449',NULL,1001.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2450,'Rubber Plant #2450',NULL,819.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2451,'Calathea Orbifolia #2451',NULL,366.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2452,'Birds of Paradise #2452',NULL,1064.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2453,'Spider Plant #2453',NULL,881.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2454,'Chinese Money Plant #2454',NULL,1067.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2455,'Peace Lily #2455',NULL,816.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2456,'Peace Lily #2456',NULL,1428.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2457,'Pothos Gold #2457',NULL,881.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2458,'Calathea Orbifolia #2458',NULL,726.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2459,'ZZ Plant #2459',NULL,620.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2460,'Peace Lily #2460',NULL,1379.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2461,'Peace Lily #2461',NULL,888.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2462,'Calathea Orbifolia #2462',NULL,1629.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2463,'Chinese Money Plant #2463',NULL,798.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2464,'Boston Fern #2464',NULL,1538.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2465,'Snake Plant #2465',NULL,417.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2466,'Lavender #2466',NULL,1590.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2467,'Monstera Deliciosa #2467',NULL,317.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2468,'Boston Fern #2468',NULL,1485.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2469,'ZZ Plant #2469',NULL,531.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2470,'Peace Lily #2470',NULL,1465.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2471,'ZZ Plant #2471',NULL,229.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2472,'Lavender #2472',NULL,1043.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2473,'Monstera Deliciosa #2473',NULL,562.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2474,'Birds of Paradise #2474',NULL,1441.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2475,'Fiddle Leaf Fig #2475',NULL,1392.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2476,'Spider Plant #2476',NULL,1515.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2477,'Boston Fern #2477',NULL,1658.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2478,'Birds of Paradise #2478',NULL,1454.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2479,'Pothos Gold #2479',NULL,262.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2480,'Fiddle Leaf Fig #2480',NULL,1088.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2481,'Spider Plant #2481',NULL,778.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2482,'Chinese Money Plant #2482',NULL,1379.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2483,'Spider Plant #2483',NULL,271.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2484,'Chinese Money Plant #2484',NULL,603.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2485,'Fiddle Leaf Fig #2485',NULL,1158.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2486,'Rubber Plant #2486',NULL,477.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2487,'Spider Plant #2487',NULL,1145.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2488,'Calathea Orbifolia #2488',NULL,1182.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2489,'Pothos Gold #2489',NULL,282.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2490,'Snake Plant #2490',NULL,1143.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2491,'Rubber Plant #2491',NULL,1543.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2492,'Chinese Money Plant #2492',NULL,1185.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2493,'Fiddle Leaf Fig #2493',NULL,810.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2494,'Calathea Orbifolia #2494',NULL,1111.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2495,'Lavender #2495',NULL,554.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2496,'Snake Plant #2496',NULL,1343.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2497,'Chinese Money Plant #2497',NULL,576.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2498,'Spider Plant #2498',NULL,555.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2499,'Peace Lily #2499',NULL,686.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2500,'Philodendron #2500',NULL,395.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2501,'Fiddle Leaf Fig #2501',NULL,850.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2502,'Calathea Orbifolia #2502',NULL,391.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2503,'ZZ Plant #2503',NULL,366.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2504,'Peace Lily #2504',NULL,318.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2505,'Calathea Orbifolia #2505',NULL,947.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2506,'Monstera Deliciosa #2506',NULL,1379.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2507,'Chinese Money Plant #2507',NULL,297.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2508,'Pothos Gold #2508',NULL,258.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2509,'Calathea Orbifolia #2509',NULL,617.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2510,'Spider Plant #2510',NULL,1007.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2511,'Snake Plant #2511',NULL,1103.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2512,'Rubber Plant #2512',NULL,1217.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2513,'Calathea Orbifolia #2513',NULL,1009.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2514,'ZZ Plant #2514',NULL,448.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2515,'Pothos Gold #2515',NULL,880.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2516,'Pothos Gold #2516',NULL,1344.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2517,'Lavender #2517',NULL,1345.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2518,'Chinese Money Plant #2518',NULL,528.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2519,'Monstera Deliciosa #2519',NULL,327.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2520,'Monstera Deliciosa #2520',NULL,730.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2521,'ZZ Plant #2521',NULL,599.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2522,'Monstera Deliciosa #2522',NULL,1203.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2523,'Calathea Orbifolia #2523',NULL,988.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2524,'Spider Plant #2524',NULL,1281.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2525,'Fiddle Leaf Fig #2525',NULL,1256.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2526,'Calathea Orbifolia #2526',NULL,1060.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2527,'Birds of Paradise #2527',NULL,780.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2528,'Chinese Money Plant #2528',NULL,679.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2529,'Boston Fern #2529',NULL,578.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2530,'Rubber Plant #2530',NULL,720.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2531,'Monstera Deliciosa #2531',NULL,1168.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2532,'Peace Lily #2532',NULL,499.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2533,'ZZ Plant #2533',NULL,241.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2534,'Rubber Plant #2534',NULL,1301.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2535,'Spider Plant #2535',NULL,1440.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2536,'Pothos Gold #2536',NULL,1178.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2537,'Snake Plant #2537',NULL,207.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2538,'Rubber Plant #2538',NULL,233.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2539,'Rubber Plant #2539',NULL,566.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2540,'Monstera Deliciosa #2540',NULL,1673.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2541,'Birds of Paradise #2541',NULL,354.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2542,'Birds of Paradise #2542',NULL,362.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2543,'Snake Plant #2543',NULL,724.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2544,'Snake Plant #2544',NULL,712.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2545,'Rubber Plant #2545',NULL,1166.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2546,'Spider Plant #2546',NULL,706.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2547,'Philodendron #2547',NULL,1639.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2548,'Aloe Vera #2548',NULL,1625.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2549,'Aloe Vera #2549',NULL,802.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2550,'Snake Plant #2550',NULL,369.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2551,'Peace Lily #2551',NULL,325.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2552,'Boston Fern #2552',NULL,1615.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2553,'Calathea Orbifolia #2553',NULL,1200.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2554,'Philodendron #2554',NULL,880.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2555,'Peace Lily #2555',NULL,432.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2556,'ZZ Plant #2556',NULL,495.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2557,'Calathea Orbifolia #2557',NULL,1261.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2558,'Boston Fern #2558',NULL,334.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2559,'Calathea Orbifolia #2559',NULL,1158.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2560,'Monstera Deliciosa #2560',NULL,760.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2561,'Fiddle Leaf Fig #2561',NULL,388.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2562,'ZZ Plant #2562',NULL,1530.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2563,'Spider Plant #2563',NULL,1668.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2564,'Peace Lily #2564',NULL,506.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2565,'Fiddle Leaf Fig #2565',NULL,1640.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2566,'Chinese Money Plant #2566',NULL,1382.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2567,'Boston Fern #2567',NULL,1045.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2568,'Aloe Vera #2568',NULL,474.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2569,'Lavender #2569',NULL,1072.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2570,'Birds of Paradise #2570',NULL,1181.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2571,'Snake Plant #2571',NULL,247.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2572,'Pothos Gold #2572',NULL,704.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2573,'Monstera Deliciosa #2573',NULL,1457.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2574,'Monstera Deliciosa #2574',NULL,461.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2575,'Chinese Money Plant #2575',NULL,229.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2576,'Peace Lily #2576',NULL,207.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2577,'Fiddle Leaf Fig #2577',NULL,1528.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2578,'Aloe Vera #2578',NULL,1367.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2579,'Snake Plant #2579',NULL,1237.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2580,'Monstera Deliciosa #2580',NULL,567.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2581,'Aloe Vera #2581',NULL,889.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2582,'Birds of Paradise #2582',NULL,200.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2583,'Spider Plant #2583',NULL,489.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2584,'Lavender #2584',NULL,417.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2585,'Boston Fern #2585',NULL,519.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2586,'Aloe Vera #2586',NULL,1177.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2587,'Peace Lily #2587',NULL,432.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2588,'Calathea Orbifolia #2588',NULL,994.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2589,'Rubber Plant #2589',NULL,746.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2590,'Pothos Gold #2590',NULL,1234.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2591,'Philodendron #2591',NULL,419.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2592,'Monstera Deliciosa #2592',NULL,956.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2593,'Pothos Gold #2593',NULL,997.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2594,'ZZ Plant #2594',NULL,810.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2595,'Calathea Orbifolia #2595',NULL,1616.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2596,'Philodendron #2596',NULL,1679.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2597,'Monstera Deliciosa #2597',NULL,1258.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2598,'Aloe Vera #2598',NULL,394.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2599,'Fiddle Leaf Fig #2599',NULL,793.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2600,'Philodendron #2600',NULL,388.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2601,'Calathea Orbifolia #2601',NULL,1162.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2602,'Rubber Plant #2602',NULL,997.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2603,'Birds of Paradise #2603',NULL,1197.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2604,'Rubber Plant #2604',NULL,299.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2605,'Birds of Paradise #2605',NULL,886.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2606,'Pothos Gold #2606',NULL,1675.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2607,'Monstera Deliciosa #2607',NULL,438.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2608,'Chinese Money Plant #2608',NULL,1374.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2609,'Lavender #2609',NULL,813.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2610,'Monstera Deliciosa #2610',NULL,490.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2611,'ZZ Plant #2611',NULL,1175.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2612,'Lavender #2612',NULL,221.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2613,'Lavender #2613',NULL,393.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2614,'Peace Lily #2614',NULL,237.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2615,'Peace Lily #2615',NULL,1622.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2616,'Fiddle Leaf Fig #2616',NULL,951.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2617,'Snake Plant #2617',NULL,903.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2618,'Pothos Gold #2618',NULL,206.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2619,'Spider Plant #2619',NULL,605.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2620,'Monstera Deliciosa #2620',NULL,426.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2621,'Philodendron #2621',NULL,964.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2622,'Monstera Deliciosa #2622',NULL,843.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2623,'Chinese Money Plant #2623',NULL,544.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2624,'Fiddle Leaf Fig #2624',NULL,254.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2625,'Chinese Money Plant #2625',NULL,629.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2626,'Peace Lily #2626',NULL,759.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2627,'Monstera Deliciosa #2627',NULL,354.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2628,'Pothos Gold #2628',NULL,1502.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2629,'Fiddle Leaf Fig #2629',NULL,1025.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2630,'Snake Plant #2630',NULL,999.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2631,'Snake Plant #2631',NULL,923.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2632,'Lavender #2632',NULL,317.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2633,'Chinese Money Plant #2633',NULL,715.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2634,'Snake Plant #2634',NULL,1281.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2635,'Chinese Money Plant #2635',NULL,284.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2636,'Philodendron #2636',NULL,1122.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2637,'Chinese Money Plant #2637',NULL,1470.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2638,'Spider Plant #2638',NULL,780.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2639,'Fiddle Leaf Fig #2639',NULL,656.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2640,'Rubber Plant #2640',NULL,687.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2641,'Spider Plant #2641',NULL,815.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2642,'Boston Fern #2642',NULL,1368.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2643,'Rubber Plant #2643',NULL,553.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2644,'Spider Plant #2644',NULL,457.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2645,'Pothos Gold #2645',NULL,1145.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2646,'Lavender #2646',NULL,773.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2647,'Monstera Deliciosa #2647',NULL,1239.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2648,'ZZ Plant #2648',NULL,1141.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2649,'Calathea Orbifolia #2649',NULL,665.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2650,'Philodendron #2650',NULL,614.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2651,'Lavender #2651',NULL,1222.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2652,'Fiddle Leaf Fig #2652',NULL,313.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2653,'Monstera Deliciosa #2653',NULL,1556.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2654,'Lavender #2654',NULL,1107.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2655,'Philodendron #2655',NULL,420.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2656,'Spider Plant #2656',NULL,307.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2657,'ZZ Plant #2657',NULL,1528.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2658,'Boston Fern #2658',NULL,715.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2659,'Peace Lily #2659',NULL,1687.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2660,'Pothos Gold #2660',NULL,380.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2661,'Philodendron #2661',NULL,1522.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2662,'ZZ Plant #2662',NULL,1232.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2663,'Monstera Deliciosa #2663',NULL,471.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2664,'Philodendron #2664',NULL,1122.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2665,'ZZ Plant #2665',NULL,647.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2666,'Peace Lily #2666',NULL,1261.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2667,'Snake Plant #2667',NULL,1010.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2668,'Birds of Paradise #2668',NULL,1484.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2669,'Calathea Orbifolia #2669',NULL,1549.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2670,'Spider Plant #2670',NULL,796.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2671,'Philodendron #2671',NULL,1326.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2672,'Birds of Paradise #2672',NULL,366.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2673,'Calathea Orbifolia #2673',NULL,925.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2674,'ZZ Plant #2674',NULL,1196.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2675,'Philodendron #2675',NULL,350.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2676,'Peace Lily #2676',NULL,931.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2677,'Philodendron #2677',NULL,533.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2678,'Fiddle Leaf Fig #2678',NULL,1610.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2679,'Monstera Deliciosa #2679',NULL,755.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2680,'Boston Fern #2680',NULL,242.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2681,'Rubber Plant #2681',NULL,581.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2682,'Rubber Plant #2682',NULL,1413.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2683,'Philodendron #2683',NULL,1238.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2684,'ZZ Plant #2684',NULL,462.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2685,'Aloe Vera #2685',NULL,1294.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2686,'Snake Plant #2686',NULL,1276.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2687,'Chinese Money Plant #2687',NULL,486.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2688,'Calathea Orbifolia #2688',NULL,916.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2689,'Birds of Paradise #2689',NULL,1083.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2690,'Calathea Orbifolia #2690',NULL,1410.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2691,'Spider Plant #2691',NULL,212.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2692,'Calathea Orbifolia #2692',NULL,1680.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2693,'Fiddle Leaf Fig #2693',NULL,275.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2694,'Philodendron #2694',NULL,905.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2695,'Pothos Gold #2695',NULL,1552.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2696,'Rubber Plant #2696',NULL,617.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2697,'Aloe Vera #2697',NULL,447.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2698,'Peace Lily #2698',NULL,1172.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2699,'Aloe Vera #2699',NULL,790.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2700,'Lavender #2700',NULL,582.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2701,'Calathea Orbifolia #2701',NULL,1567.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2702,'Monstera Deliciosa #2702',NULL,754.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2703,'Lavender #2703',NULL,1642.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2704,'Birds of Paradise #2704',NULL,242.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2705,'Chinese Money Plant #2705',NULL,1330.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2706,'Snake Plant #2706',NULL,796.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2707,'Snake Plant #2707',NULL,1220.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2708,'Fiddle Leaf Fig #2708',NULL,1555.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2709,'Birds of Paradise #2709',NULL,278.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2710,'Aloe Vera #2710',NULL,1563.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2711,'ZZ Plant #2711',NULL,364.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2712,'Birds of Paradise #2712',NULL,1401.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2713,'Spider Plant #2713',NULL,455.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2714,'Lavender #2714',NULL,1126.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2715,'Fiddle Leaf Fig #2715',NULL,406.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2716,'Aloe Vera #2716',NULL,1375.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2717,'Monstera Deliciosa #2717',NULL,628.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2718,'Spider Plant #2718',NULL,1685.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2719,'ZZ Plant #2719',NULL,1186.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2720,'Chinese Money Plant #2720',NULL,1137.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2721,'Monstera Deliciosa #2721',NULL,1524.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2722,'Snake Plant #2722',NULL,852.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2723,'Pothos Gold #2723',NULL,1068.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2724,'Philodendron #2724',NULL,1278.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2725,'Spider Plant #2725',NULL,1698.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2726,'Calathea Orbifolia #2726',NULL,1218.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2727,'Peace Lily #2727',NULL,1471.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2728,'Monstera Deliciosa #2728',NULL,455.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2729,'Lavender #2729',NULL,881.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2730,'Monstera Deliciosa #2730',NULL,771.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2731,'Birds of Paradise #2731',NULL,1344.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2732,'Boston Fern #2732',NULL,360.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2733,'Boston Fern #2733',NULL,1306.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2734,'Rubber Plant #2734',NULL,205.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2735,'Calathea Orbifolia #2735',NULL,1202.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2736,'Fiddle Leaf Fig #2736',NULL,681.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2737,'Pothos Gold #2737',NULL,517.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2738,'Calathea Orbifolia #2738',NULL,442.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2739,'Philodendron #2739',NULL,1465.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2740,'Philodendron #2740',NULL,832.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2741,'Aloe Vera #2741',NULL,1165.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2742,'Peace Lily #2742',NULL,1083.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2743,'Birds of Paradise #2743',NULL,1361.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2744,'ZZ Plant #2744',NULL,575.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2745,'Chinese Money Plant #2745',NULL,687.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2746,'ZZ Plant #2746',NULL,1304.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2747,'Monstera Deliciosa #2747',NULL,1679.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2748,'Philodendron #2748',NULL,361.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2749,'Peace Lily #2749',NULL,419.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2750,'Chinese Money Plant #2750',NULL,746.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2751,'Lavender #2751',NULL,393.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2752,'Chinese Money Plant #2752',NULL,641.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2753,'Rubber Plant #2753',NULL,1173.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2754,'Aloe Vera #2754',NULL,454.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2755,'Fiddle Leaf Fig #2755',NULL,645.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2756,'Chinese Money Plant #2756',NULL,1512.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2757,'Boston Fern #2757',NULL,1317.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2758,'Fiddle Leaf Fig #2758',NULL,1578.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2759,'Aloe Vera #2759',NULL,1018.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2760,'Fiddle Leaf Fig #2760',NULL,885.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2761,'Birds of Paradise #2761',NULL,1399.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2762,'Boston Fern #2762',NULL,236.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2763,'Boston Fern #2763',NULL,208.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2764,'Philodendron #2764',NULL,1304.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2765,'Fiddle Leaf Fig #2765',NULL,398.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2766,'Lavender #2766',NULL,1627.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2767,'Peace Lily #2767',NULL,783.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2768,'Peace Lily #2768',NULL,691.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2769,'Calathea Orbifolia #2769',NULL,878.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2770,'Calathea Orbifolia #2770',NULL,1536.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2771,'Monstera Deliciosa #2771',NULL,962.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2772,'Spider Plant #2772',NULL,939.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2773,'Fiddle Leaf Fig #2773',NULL,1555.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2774,'Spider Plant #2774',NULL,690.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2775,'Rubber Plant #2775',NULL,701.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2776,'Lavender #2776',NULL,686.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2777,'Peace Lily #2777',NULL,211.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2778,'Spider Plant #2778',NULL,970.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2779,'Birds of Paradise #2779',NULL,1615.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2780,'ZZ Plant #2780',NULL,1239.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2781,'Boston Fern #2781',NULL,1139.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2782,'ZZ Plant #2782',NULL,1267.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2783,'Fiddle Leaf Fig #2783',NULL,1214.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2784,'Monstera Deliciosa #2784',NULL,811.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2785,'Boston Fern #2785',NULL,1603.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2786,'Pothos Gold #2786',NULL,1585.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2787,'Philodendron #2787',NULL,1177.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2788,'Snake Plant #2788',NULL,540.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2789,'Calathea Orbifolia #2789',NULL,1245.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2790,'ZZ Plant #2790',NULL,913.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2791,'Pothos Gold #2791',NULL,1081.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2792,'Philodendron #2792',NULL,280.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2793,'Peace Lily #2793',NULL,654.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2794,'Monstera Deliciosa #2794',NULL,529.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2795,'Fiddle Leaf Fig #2795',NULL,1566.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2796,'Calathea Orbifolia #2796',NULL,838.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2797,'Lavender #2797',NULL,225.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2798,'Snake Plant #2798',NULL,1516.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2799,'Snake Plant #2799',NULL,1085.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2800,'Boston Fern #2800',NULL,1552.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2801,'Peace Lily #2801',NULL,1647.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2802,'ZZ Plant #2802',NULL,1525.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2803,'Aloe Vera #2803',NULL,275.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2804,'Philodendron #2804',NULL,1099.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2805,'Monstera Deliciosa #2805',NULL,517.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2806,'Lavender #2806',NULL,1673.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2807,'Lavender #2807',NULL,312.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2808,'Rubber Plant #2808',NULL,1674.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2809,'Calathea Orbifolia #2809',NULL,399.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2810,'Pothos Gold #2810',NULL,373.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2811,'Philodendron #2811',NULL,1279.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2812,'Chinese Money Plant #2812',NULL,1564.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2813,'Chinese Money Plant #2813',NULL,1140.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2814,'Pothos Gold #2814',NULL,1087.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2815,'Aloe Vera #2815',NULL,743.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2816,'Monstera Deliciosa #2816',NULL,1484.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2817,'Snake Plant #2817',NULL,558.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2818,'Lavender #2818',NULL,380.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2819,'Peace Lily #2819',NULL,1235.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2820,'Pothos Gold #2820',NULL,1237.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2821,'Peace Lily #2821',NULL,1140.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2822,'Aloe Vera #2822',NULL,1290.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2823,'Snake Plant #2823',NULL,873.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2824,'Lavender #2824',NULL,483.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2825,'Rubber Plant #2825',NULL,811.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2826,'Snake Plant #2826',NULL,746.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2827,'Pothos Gold #2827',NULL,618.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2828,'ZZ Plant #2828',NULL,1354.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2829,'Aloe Vera #2829',NULL,269.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2830,'Birds of Paradise #2830',NULL,1127.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2831,'Monstera Deliciosa #2831',NULL,433.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2832,'Monstera Deliciosa #2832',NULL,501.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2833,'Birds of Paradise #2833',NULL,1117.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2834,'Fiddle Leaf Fig #2834',NULL,982.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2835,'Spider Plant #2835',NULL,345.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2836,'Birds of Paradise #2836',NULL,935.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2837,'Philodendron #2837',NULL,858.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2838,'Peace Lily #2838',NULL,648.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2839,'Peace Lily #2839',NULL,1333.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2840,'Calathea Orbifolia #2840',NULL,501.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2841,'Calathea Orbifolia #2841',NULL,1531.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2842,'Monstera Deliciosa #2842',NULL,1551.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2843,'Fiddle Leaf Fig #2843',NULL,921.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2844,'Pothos Gold #2844',NULL,1086.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2845,'Fiddle Leaf Fig #2845',NULL,597.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2846,'Spider Plant #2846',NULL,1222.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2847,'Lavender #2847',NULL,525.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2848,'Birds of Paradise #2848',NULL,754.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2849,'Snake Plant #2849',NULL,316.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2850,'Calathea Orbifolia #2850',NULL,635.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2851,'Chinese Money Plant #2851',NULL,617.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2852,'Philodendron #2852',NULL,1664.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2853,'Aloe Vera #2853',NULL,1017.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2854,'Lavender #2854',NULL,335.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2855,'Rubber Plant #2855',NULL,757.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2856,'Monstera Deliciosa #2856',NULL,856.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2857,'Snake Plant #2857',NULL,1582.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2858,'Peace Lily #2858',NULL,272.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2859,'Philodendron #2859',NULL,690.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2860,'Philodendron #2860',NULL,1624.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2861,'ZZ Plant #2861',NULL,981.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2862,'Snake Plant #2862',NULL,1066.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2863,'Pothos Gold #2863',NULL,304.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2864,'Peace Lily #2864',NULL,1466.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2865,'Lavender #2865',NULL,753.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2866,'Philodendron #2866',NULL,1647.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2867,'Lavender #2867',NULL,674.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2868,'Spider Plant #2868',NULL,328.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2869,'ZZ Plant #2869',NULL,323.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2870,'ZZ Plant #2870',NULL,1051.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2871,'Monstera Deliciosa #2871',NULL,1587.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2872,'Calathea Orbifolia #2872',NULL,847.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2873,'Monstera Deliciosa #2873',NULL,377.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2874,'Aloe Vera #2874',NULL,1210.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2875,'Chinese Money Plant #2875',NULL,1192.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2876,'Monstera Deliciosa #2876',NULL,525.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2877,'Philodendron #2877',NULL,693.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2878,'Rubber Plant #2878',NULL,1318.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2879,'Lavender #2879',NULL,1679.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2880,'ZZ Plant #2880',NULL,888.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2881,'Calathea Orbifolia #2881',NULL,333.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2882,'Calathea Orbifolia #2882',NULL,707.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2883,'Calathea Orbifolia #2883',NULL,1242.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2884,'Pothos Gold #2884',NULL,1422.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2885,'Birds of Paradise #2885',NULL,251.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2886,'Spider Plant #2886',NULL,1139.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2887,'Spider Plant #2887',NULL,1549.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2888,'Philodendron #2888',NULL,1507.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2889,'Pothos Gold #2889',NULL,292.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2890,'Aloe Vera #2890',NULL,230.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2891,'Fiddle Leaf Fig #2891',NULL,1591.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2892,'Chinese Money Plant #2892',NULL,602.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2893,'Peace Lily #2893',NULL,1359.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2894,'Aloe Vera #2894',NULL,1534.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2895,'Rubber Plant #2895',NULL,300.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2896,'Boston Fern #2896',NULL,1241.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2897,'Snake Plant #2897',NULL,269.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2898,'Monstera Deliciosa #2898',NULL,1374.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2899,'Monstera Deliciosa #2899',NULL,1177.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2900,'Calathea Orbifolia #2900',NULL,1218.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2901,'Monstera Deliciosa #2901',NULL,1433.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2902,'Spider Plant #2902',NULL,1229.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2903,'Spider Plant #2903',NULL,1654.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2904,'Monstera Deliciosa #2904',NULL,1588.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2905,'Peace Lily #2905',NULL,202.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2906,'Aloe Vera #2906',NULL,373.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2907,'Boston Fern #2907',NULL,1245.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2908,'Philodendron #2908',NULL,1052.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2909,'Monstera Deliciosa #2909',NULL,1441.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2910,'ZZ Plant #2910',NULL,1116.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2911,'Pothos Gold #2911',NULL,380.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2912,'Aloe Vera #2912',NULL,610.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2913,'Chinese Money Plant #2913',NULL,336.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2914,'Boston Fern #2914',NULL,836.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2915,'Peace Lily #2915',NULL,761.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2916,'Calathea Orbifolia #2916',NULL,505.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2917,'Lavender #2917',NULL,1046.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2918,'Fiddle Leaf Fig #2918',NULL,1065.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2919,'Peace Lily #2919',NULL,1672.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2920,'Calathea Orbifolia #2920',NULL,934.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2921,'Snake Plant #2921',NULL,1410.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2922,'Pothos Gold #2922',NULL,858.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2923,'Monstera Deliciosa #2923',NULL,1260.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2924,'Calathea Orbifolia #2924',NULL,1270.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2925,'Peace Lily #2925',NULL,1050.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2926,'Pothos Gold #2926',NULL,601.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2927,'Spider Plant #2927',NULL,692.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2928,'Philodendron #2928',NULL,1057.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2929,'Chinese Money Plant #2929',NULL,561.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2930,'Snake Plant #2930',NULL,1049.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2931,'ZZ Plant #2931',NULL,1298.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2932,'Fiddle Leaf Fig #2932',NULL,699.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2933,'ZZ Plant #2933',NULL,440.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2934,'Spider Plant #2934',NULL,983.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2935,'Philodendron #2935',NULL,285.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2936,'Pothos Gold #2936',NULL,1228.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2937,'Fiddle Leaf Fig #2937',NULL,221.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2938,'ZZ Plant #2938',NULL,635.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2939,'Lavender #2939',NULL,1447.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2940,'Rubber Plant #2940',NULL,1178.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2941,'Lavender #2941',NULL,477.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2942,'Aloe Vera #2942',NULL,393.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2943,'Snake Plant #2943',NULL,1451.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2944,'Boston Fern #2944',NULL,469.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2945,'Chinese Money Plant #2945',NULL,1503.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2946,'Peace Lily #2946',NULL,1050.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2947,'Monstera Deliciosa #2947',NULL,1274.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2948,'Calathea Orbifolia #2948',NULL,218.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2949,'Spider Plant #2949',NULL,942.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2950,'Boston Fern #2950',NULL,614.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2951,'Boston Fern #2951',NULL,1030.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2952,'Monstera Deliciosa #2952',NULL,674.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2953,'ZZ Plant #2953',NULL,833.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2954,'Spider Plant #2954',NULL,877.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2955,'Peace Lily #2955',NULL,298.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2956,'Calathea Orbifolia #2956',NULL,232.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2957,'Snake Plant #2957',NULL,1327.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2958,'Pothos Gold #2958',NULL,1671.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2959,'Chinese Money Plant #2959',NULL,585.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2960,'Pothos Gold #2960',NULL,1450.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2961,'ZZ Plant #2961',NULL,1580.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2962,'Peace Lily #2962',NULL,1249.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2963,'Peace Lily #2963',NULL,656.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2964,'ZZ Plant #2964',NULL,834.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2965,'ZZ Plant #2965',NULL,1578.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2966,'Spider Plant #2966',NULL,736.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2967,'Monstera Deliciosa #2967',NULL,1131.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2968,'ZZ Plant #2968',NULL,570.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2969,'Boston Fern #2969',NULL,728.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2970,'Boston Fern #2970',NULL,1169.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2971,'Rubber Plant #2971',NULL,1368.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2972,'ZZ Plant #2972',NULL,1564.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2973,'Chinese Money Plant #2973',NULL,1201.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2974,'Rubber Plant #2974',NULL,442.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2975,'Lavender #2975',NULL,345.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2976,'Fiddle Leaf Fig #2976',NULL,1376.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2977,'Lavender #2977',NULL,709.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2978,'Aloe Vera #2978',NULL,1088.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2979,'Calathea Orbifolia #2979',NULL,620.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2980,'Aloe Vera #2980',NULL,862.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2981,'Peace Lily #2981',NULL,1515.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2982,'Monstera Deliciosa #2982',NULL,503.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2983,'Chinese Money Plant #2983',NULL,1272.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2984,'Pothos Gold #2984',NULL,703.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2985,'Boston Fern #2985',NULL,716.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2986,'Rubber Plant #2986',NULL,605.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2987,'Lavender #2987',NULL,476.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2988,'Snake Plant #2988',NULL,1530.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2989,'Philodendron #2989',NULL,200.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2990,'Peace Lily #2990',NULL,430.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2991,'Spider Plant #2991',NULL,864.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2992,'Chinese Money Plant #2992',NULL,1220.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2993,'Spider Plant #2993',NULL,499.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2994,'Boston Fern #2994',NULL,518.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(2995,'Peace Lily #2995',NULL,986.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(2996,'Calathea Orbifolia #2996',NULL,1235.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(2997,'Aloe Vera #2997',NULL,1255.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(2998,'Spider Plant #2998',NULL,804.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(2999,'Chinese Money Plant #2999',NULL,404.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3000,'Monstera Deliciosa #3000',NULL,892.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3001,'Calathea Orbifolia #3001',NULL,1187.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3002,'Birds of Paradise #3002',NULL,497.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3003,'Boston Fern #3003',NULL,413.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3004,'Aloe Vera #3004',NULL,809.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3005,'Lavender #3005',NULL,1225.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3006,'Rubber Plant #3006',NULL,773.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3007,'Spider Plant #3007',NULL,1610.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3008,'Aloe Vera #3008',NULL,219.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3009,'Philodendron #3009',NULL,300.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3010,'Boston Fern #3010',NULL,603.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3011,'Pothos Gold #3011',NULL,1542.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3012,'Aloe Vera #3012',NULL,1005.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3013,'Rubber Plant #3013',NULL,205.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3014,'Spider Plant #3014',NULL,1569.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3015,'ZZ Plant #3015',NULL,959.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3016,'Aloe Vera #3016',NULL,296.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3017,'Fiddle Leaf Fig #3017',NULL,285.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3018,'Chinese Money Plant #3018',NULL,284.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3019,'Pothos Gold #3019',NULL,504.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3020,'Chinese Money Plant #3020',NULL,1694.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3021,'Rubber Plant #3021',NULL,1594.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3022,'Spider Plant #3022',NULL,718.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3023,'Pothos Gold #3023',NULL,723.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3024,'Spider Plant #3024',NULL,463.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3025,'ZZ Plant #3025',NULL,1605.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3026,'Philodendron #3026',NULL,719.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3027,'Spider Plant #3027',NULL,507.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3028,'Pothos Gold #3028',NULL,866.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3029,'Aloe Vera #3029',NULL,972.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3030,'Peace Lily #3030',NULL,422.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3031,'Rubber Plant #3031',NULL,1554.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3032,'Spider Plant #3032',NULL,608.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3033,'Aloe Vera #3033',NULL,1234.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3034,'Lavender #3034',NULL,1443.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3035,'Fiddle Leaf Fig #3035',NULL,1537.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3036,'Peace Lily #3036',NULL,1255.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3037,'Monstera Deliciosa #3037',NULL,1299.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3038,'Lavender #3038',NULL,1327.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3039,'Snake Plant #3039',NULL,328.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3040,'Lavender #3040',NULL,1312.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3041,'Peace Lily #3041',NULL,1384.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3042,'ZZ Plant #3042',NULL,741.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3043,'Peace Lily #3043',NULL,1224.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3044,'Fiddle Leaf Fig #3044',NULL,1588.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3045,'Monstera Deliciosa #3045',NULL,361.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3046,'Spider Plant #3046',NULL,1378.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3047,'Pothos Gold #3047',NULL,1296.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3048,'Aloe Vera #3048',NULL,1545.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3049,'Spider Plant #3049',NULL,553.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3050,'Rubber Plant #3050',NULL,1479.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3051,'Chinese Money Plant #3051',NULL,1030.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3052,'Birds of Paradise #3052',NULL,697.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3053,'Boston Fern #3053',NULL,1199.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3054,'Calathea Orbifolia #3054',NULL,1587.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3055,'Birds of Paradise #3055',NULL,1563.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3056,'Boston Fern #3056',NULL,1671.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3057,'Rubber Plant #3057',NULL,771.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3058,'Peace Lily #3058',NULL,1612.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3059,'Calathea Orbifolia #3059',NULL,586.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3060,'Fiddle Leaf Fig #3060',NULL,599.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3061,'Peace Lily #3061',NULL,1412.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3062,'Calathea Orbifolia #3062',NULL,1268.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3063,'Chinese Money Plant #3063',NULL,506.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3064,'Chinese Money Plant #3064',NULL,1316.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3065,'Spider Plant #3065',NULL,245.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3066,'Spider Plant #3066',NULL,825.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3067,'Aloe Vera #3067',NULL,512.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3068,'Birds of Paradise #3068',NULL,241.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3069,'Spider Plant #3069',NULL,495.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3070,'Spider Plant #3070',NULL,1189.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3071,'Philodendron #3071',NULL,866.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3072,'Birds of Paradise #3072',NULL,418.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3073,'Aloe Vera #3073',NULL,412.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3074,'Peace Lily #3074',NULL,468.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3075,'Snake Plant #3075',NULL,536.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3076,'ZZ Plant #3076',NULL,1376.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3077,'Chinese Money Plant #3077',NULL,637.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3078,'Boston Fern #3078',NULL,774.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3079,'Peace Lily #3079',NULL,205.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3080,'Spider Plant #3080',NULL,745.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3081,'Fiddle Leaf Fig #3081',NULL,1371.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3082,'Chinese Money Plant #3082',NULL,384.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3083,'Birds of Paradise #3083',NULL,924.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3084,'Philodendron #3084',NULL,737.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3085,'Boston Fern #3085',NULL,1629.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3086,'Fiddle Leaf Fig #3086',NULL,219.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3087,'Aloe Vera #3087',NULL,469.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3088,'Lavender #3088',NULL,1696.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3089,'Chinese Money Plant #3089',NULL,1063.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3090,'ZZ Plant #3090',NULL,558.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3091,'Pothos Gold #3091',NULL,258.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3092,'Lavender #3092',NULL,1481.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3093,'Spider Plant #3093',NULL,1651.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3094,'Birds of Paradise #3094',NULL,604.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3095,'ZZ Plant #3095',NULL,703.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3096,'Philodendron #3096',NULL,439.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3097,'Pothos Gold #3097',NULL,606.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3098,'Spider Plant #3098',NULL,1022.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3099,'Aloe Vera #3099',NULL,707.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3100,'Snake Plant #3100',NULL,707.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3101,'Calathea Orbifolia #3101',NULL,239.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3102,'Rubber Plant #3102',NULL,1218.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3103,'Monstera Deliciosa #3103',NULL,1592.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3104,'Peace Lily #3104',NULL,1645.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3105,'Birds of Paradise #3105',NULL,990.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3106,'Fiddle Leaf Fig #3106',NULL,1020.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3107,'Spider Plant #3107',NULL,284.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3108,'Lavender #3108',NULL,820.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3109,'Pothos Gold #3109',NULL,900.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3110,'Rubber Plant #3110',NULL,671.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3111,'Rubber Plant #3111',NULL,357.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3112,'ZZ Plant #3112',NULL,576.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3113,'Peace Lily #3113',NULL,1149.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3114,'Lavender #3114',NULL,888.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3115,'Fiddle Leaf Fig #3115',NULL,414.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3116,'Fiddle Leaf Fig #3116',NULL,1522.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3117,'Pothos Gold #3117',NULL,1380.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3118,'Lavender #3118',NULL,1352.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3119,'Snake Plant #3119',NULL,337.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3120,'Spider Plant #3120',NULL,935.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3121,'Birds of Paradise #3121',NULL,589.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3122,'Fiddle Leaf Fig #3122',NULL,1375.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3123,'Fiddle Leaf Fig #3123',NULL,1153.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3124,'Chinese Money Plant #3124',NULL,1264.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3125,'Fiddle Leaf Fig #3125',NULL,421.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3126,'Aloe Vera #3126',NULL,636.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3127,'Boston Fern #3127',NULL,537.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3128,'Calathea Orbifolia #3128',NULL,1555.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3129,'Philodendron #3129',NULL,1684.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3130,'Lavender #3130',NULL,1118.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3131,'Philodendron #3131',NULL,651.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3132,'Aloe Vera #3132',NULL,773.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3133,'Philodendron #3133',NULL,800.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3134,'Rubber Plant #3134',NULL,428.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3135,'Pothos Gold #3135',NULL,490.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3136,'Monstera Deliciosa #3136',NULL,996.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3137,'Chinese Money Plant #3137',NULL,1056.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3138,'Fiddle Leaf Fig #3138',NULL,1436.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3139,'Monstera Deliciosa #3139',NULL,1517.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3140,'Snake Plant #3140',NULL,442.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3141,'Monstera Deliciosa #3141',NULL,1657.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3142,'Fiddle Leaf Fig #3142',NULL,886.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3143,'Snake Plant #3143',NULL,1292.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3144,'Lavender #3144',NULL,255.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3145,'Aloe Vera #3145',NULL,1098.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3146,'Spider Plant #3146',NULL,1414.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3147,'ZZ Plant #3147',NULL,1104.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3148,'Birds of Paradise #3148',NULL,834.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3149,'Rubber Plant #3149',NULL,1552.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3150,'Calathea Orbifolia #3150',NULL,623.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3151,'Calathea Orbifolia #3151',NULL,1129.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3152,'Spider Plant #3152',NULL,206.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3153,'Spider Plant #3153',NULL,387.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3154,'Boston Fern #3154',NULL,1602.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3155,'Aloe Vera #3155',NULL,730.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3156,'Aloe Vera #3156',NULL,741.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3157,'Snake Plant #3157',NULL,1625.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3158,'Rubber Plant #3158',NULL,434.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3159,'Aloe Vera #3159',NULL,1622.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3160,'Aloe Vera #3160',NULL,816.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3161,'Lavender #3161',NULL,1455.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3162,'Calathea Orbifolia #3162',NULL,735.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3163,'Peace Lily #3163',NULL,1148.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3164,'Peace Lily #3164',NULL,1672.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3165,'Peace Lily #3165',NULL,474.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3166,'Birds of Paradise #3166',NULL,969.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3167,'Aloe Vera #3167',NULL,454.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3168,'Rubber Plant #3168',NULL,636.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3169,'Snake Plant #3169',NULL,1582.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3170,'Pothos Gold #3170',NULL,1103.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3171,'Spider Plant #3171',NULL,1136.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3172,'Fiddle Leaf Fig #3172',NULL,1430.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3173,'Lavender #3173',NULL,852.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3174,'Pothos Gold #3174',NULL,301.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3175,'ZZ Plant #3175',NULL,563.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3176,'Spider Plant #3176',NULL,235.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3177,'Boston Fern #3177',NULL,348.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3178,'Peace Lily #3178',NULL,1263.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3179,'ZZ Plant #3179',NULL,610.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3180,'Peace Lily #3180',NULL,1345.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3181,'Spider Plant #3181',NULL,592.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3182,'Fiddle Leaf Fig #3182',NULL,1411.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3183,'Rubber Plant #3183',NULL,1681.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3184,'ZZ Plant #3184',NULL,659.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3185,'Snake Plant #3185',NULL,900.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3186,'Monstera Deliciosa #3186',NULL,1647.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3187,'Spider Plant #3187',NULL,375.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3188,'Philodendron #3188',NULL,1445.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3189,'Pothos Gold #3189',NULL,633.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3190,'Calathea Orbifolia #3190',NULL,1221.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3191,'Boston Fern #3191',NULL,1170.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3192,'Birds of Paradise #3192',NULL,620.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3193,'Rubber Plant #3193',NULL,377.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3194,'Birds of Paradise #3194',NULL,270.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3195,'Aloe Vera #3195',NULL,427.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3196,'Spider Plant #3196',NULL,1697.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3197,'Boston Fern #3197',NULL,1506.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3198,'Lavender #3198',NULL,1530.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3199,'Peace Lily #3199',NULL,446.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3200,'ZZ Plant #3200',NULL,1641.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3201,'Fiddle Leaf Fig #3201',NULL,1126.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3202,'Monstera Deliciosa #3202',NULL,1471.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3203,'Philodendron #3203',NULL,697.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3204,'Spider Plant #3204',NULL,783.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3205,'Rubber Plant #3205',NULL,1061.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3206,'Birds of Paradise #3206',NULL,1371.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3207,'Pothos Gold #3207',NULL,1017.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3208,'Birds of Paradise #3208',NULL,1669.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3209,'Calathea Orbifolia #3209',NULL,474.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3210,'Spider Plant #3210',NULL,775.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3211,'Monstera Deliciosa #3211',NULL,1186.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3212,'Aloe Vera #3212',NULL,1221.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3213,'Monstera Deliciosa #3213',NULL,1379.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3214,'ZZ Plant #3214',NULL,1179.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3215,'Rubber Plant #3215',NULL,964.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3216,'Boston Fern #3216',NULL,1562.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3217,'Spider Plant #3217',NULL,488.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3218,'Fiddle Leaf Fig #3218',NULL,1480.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3219,'Lavender #3219',NULL,1128.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3220,'Chinese Money Plant #3220',NULL,792.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3221,'Birds of Paradise #3221',NULL,399.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3222,'ZZ Plant #3222',NULL,1581.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3223,'Fiddle Leaf Fig #3223',NULL,282.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3224,'Fiddle Leaf Fig #3224',NULL,279.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3225,'Fiddle Leaf Fig #3225',NULL,446.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3226,'ZZ Plant #3226',NULL,1315.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3227,'Boston Fern #3227',NULL,1246.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3228,'Pothos Gold #3228',NULL,1275.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3229,'Fiddle Leaf Fig #3229',NULL,894.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3230,'Monstera Deliciosa #3230',NULL,903.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3231,'Peace Lily #3231',NULL,575.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3232,'Calathea Orbifolia #3232',NULL,842.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3233,'Peace Lily #3233',NULL,662.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3234,'Chinese Money Plant #3234',NULL,970.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3235,'Monstera Deliciosa #3235',NULL,471.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3236,'Spider Plant #3236',NULL,1144.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3237,'Calathea Orbifolia #3237',NULL,1473.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3238,'Lavender #3238',NULL,1194.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3239,'Philodendron #3239',NULL,1150.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3240,'ZZ Plant #3240',NULL,1364.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3241,'Philodendron #3241',NULL,388.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3242,'Calathea Orbifolia #3242',NULL,867.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3243,'ZZ Plant #3243',NULL,1516.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3244,'Pothos Gold #3244',NULL,1542.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3245,'Chinese Money Plant #3245',NULL,1343.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3246,'Peace Lily #3246',NULL,1065.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3247,'Boston Fern #3247',NULL,1472.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3248,'Pothos Gold #3248',NULL,336.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3249,'Philodendron #3249',NULL,600.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3250,'Birds of Paradise #3250',NULL,1143.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3251,'Aloe Vera #3251',NULL,247.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3252,'Snake Plant #3252',NULL,1146.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3253,'Snake Plant #3253',NULL,1156.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3254,'Lavender #3254',NULL,320.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3255,'Birds of Paradise #3255',NULL,787.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3256,'Snake Plant #3256',NULL,201.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3257,'Peace Lily #3257',NULL,486.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3258,'Aloe Vera #3258',NULL,1572.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3259,'Aloe Vera #3259',NULL,1511.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3260,'Philodendron #3260',NULL,503.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3261,'Birds of Paradise #3261',NULL,1675.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3262,'Peace Lily #3262',NULL,815.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3263,'Rubber Plant #3263',NULL,700.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3264,'Calathea Orbifolia #3264',NULL,716.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3265,'Peace Lily #3265',NULL,1370.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3266,'Pothos Gold #3266',NULL,471.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3267,'Birds of Paradise #3267',NULL,1555.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3268,'Aloe Vera #3268',NULL,1215.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3269,'Monstera Deliciosa #3269',NULL,1364.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3270,'Philodendron #3270',NULL,1674.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3271,'Peace Lily #3271',NULL,781.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3272,'Pothos Gold #3272',NULL,1040.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3273,'Spider Plant #3273',NULL,678.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3274,'Snake Plant #3274',NULL,920.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3275,'Philodendron #3275',NULL,571.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3276,'Lavender #3276',NULL,1502.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3277,'Monstera Deliciosa #3277',NULL,885.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3278,'Spider Plant #3278',NULL,1430.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3279,'Chinese Money Plant #3279',NULL,827.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3280,'Fiddle Leaf Fig #3280',NULL,623.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3281,'Rubber Plant #3281',NULL,1574.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3282,'Spider Plant #3282',NULL,1192.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3283,'Lavender #3283',NULL,231.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3284,'Rubber Plant #3284',NULL,1352.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3285,'Calathea Orbifolia #3285',NULL,1373.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3286,'Philodendron #3286',NULL,738.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3287,'Rubber Plant #3287',NULL,415.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3288,'Spider Plant #3288',NULL,1079.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3289,'Rubber Plant #3289',NULL,1372.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3290,'Boston Fern #3290',NULL,706.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3291,'Snake Plant #3291',NULL,859.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3292,'Rubber Plant #3292',NULL,499.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3293,'Calathea Orbifolia #3293',NULL,484.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3294,'Pothos Gold #3294',NULL,1326.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3295,'Chinese Money Plant #3295',NULL,578.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3296,'Peace Lily #3296',NULL,1491.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3297,'Rubber Plant #3297',NULL,1231.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3298,'Spider Plant #3298',NULL,412.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3299,'Philodendron #3299',NULL,847.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3300,'Snake Plant #3300',NULL,665.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3301,'Pothos Gold #3301',NULL,1609.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3302,'Peace Lily #3302',NULL,624.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3303,'ZZ Plant #3303',NULL,1549.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3304,'Boston Fern #3304',NULL,784.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3305,'Calathea Orbifolia #3305',NULL,717.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3306,'Philodendron #3306',NULL,1023.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3307,'Boston Fern #3307',NULL,1514.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3308,'Spider Plant #3308',NULL,979.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3309,'Snake Plant #3309',NULL,893.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3310,'Birds of Paradise #3310',NULL,1018.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3311,'Monstera Deliciosa #3311',NULL,1571.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3312,'Pothos Gold #3312',NULL,529.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3313,'Snake Plant #3313',NULL,1545.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3314,'Fiddle Leaf Fig #3314',NULL,1669.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3315,'Peace Lily #3315',NULL,1031.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3316,'Pothos Gold #3316',NULL,1605.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3317,'Chinese Money Plant #3317',NULL,354.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3318,'ZZ Plant #3318',NULL,879.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3319,'Chinese Money Plant #3319',NULL,1618.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3320,'Chinese Money Plant #3320',NULL,916.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3321,'Boston Fern #3321',NULL,1294.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3322,'ZZ Plant #3322',NULL,1364.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3323,'ZZ Plant #3323',NULL,822.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3324,'Birds of Paradise #3324',NULL,1148.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3325,'Fiddle Leaf Fig #3325',NULL,939.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3326,'Fiddle Leaf Fig #3326',NULL,359.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3327,'Fiddle Leaf Fig #3327',NULL,1619.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3328,'Spider Plant #3328',NULL,1512.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3329,'Boston Fern #3329',NULL,258.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3330,'Philodendron #3330',NULL,851.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3331,'Spider Plant #3331',NULL,1369.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3332,'Rubber Plant #3332',NULL,364.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3333,'Rubber Plant #3333',NULL,1243.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3334,'Monstera Deliciosa #3334',NULL,1661.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3335,'Birds of Paradise #3335',NULL,438.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3336,'Peace Lily #3336',NULL,787.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3337,'Snake Plant #3337',NULL,1196.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3338,'Pothos Gold #3338',NULL,1080.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3339,'Snake Plant #3339',NULL,1511.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3340,'Rubber Plant #3340',NULL,1355.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3341,'Birds of Paradise #3341',NULL,899.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3342,'Birds of Paradise #3342',NULL,1602.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3343,'Aloe Vera #3343',NULL,1095.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3344,'Chinese Money Plant #3344',NULL,1066.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3345,'Pothos Gold #3345',NULL,832.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3346,'Pothos Gold #3346',NULL,780.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3347,'Boston Fern #3347',NULL,942.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3348,'Philodendron #3348',NULL,1684.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3349,'Fiddle Leaf Fig #3349',NULL,1084.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3350,'Lavender #3350',NULL,893.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3351,'Birds of Paradise #3351',NULL,1010.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3352,'Birds of Paradise #3352',NULL,941.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3353,'Snake Plant #3353',NULL,330.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3354,'Pothos Gold #3354',NULL,842.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3355,'ZZ Plant #3355',NULL,359.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3356,'Calathea Orbifolia #3356',NULL,611.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3357,'Philodendron #3357',NULL,507.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3358,'Chinese Money Plant #3358',NULL,1660.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3359,'ZZ Plant #3359',NULL,635.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3360,'Philodendron #3360',NULL,838.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3361,'Lavender #3361',NULL,786.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3362,'Aloe Vera #3362',NULL,1611.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3363,'Pothos Gold #3363',NULL,1620.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3364,'Spider Plant #3364',NULL,1489.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3365,'Snake Plant #3365',NULL,484.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3366,'Pothos Gold #3366',NULL,641.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3367,'Chinese Money Plant #3367',NULL,317.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3368,'Pothos Gold #3368',NULL,252.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3369,'Rubber Plant #3369',NULL,364.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3370,'Rubber Plant #3370',NULL,387.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3371,'Aloe Vera #3371',NULL,873.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3372,'Philodendron #3372',NULL,258.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3373,'Aloe Vera #3373',NULL,384.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3374,'Boston Fern #3374',NULL,1316.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3375,'Pothos Gold #3375',NULL,646.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3376,'Rubber Plant #3376',NULL,254.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3377,'Calathea Orbifolia #3377',NULL,1544.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3378,'Birds of Paradise #3378',NULL,212.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3379,'Snake Plant #3379',NULL,259.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3380,'Snake Plant #3380',NULL,1699.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3381,'Spider Plant #3381',NULL,1167.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3382,'Birds of Paradise #3382',NULL,286.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3383,'Peace Lily #3383',NULL,513.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3384,'Calathea Orbifolia #3384',NULL,618.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3385,'Chinese Money Plant #3385',NULL,393.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3386,'Birds of Paradise #3386',NULL,691.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3387,'Rubber Plant #3387',NULL,1281.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3388,'Chinese Money Plant #3388',NULL,912.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3389,'Lavender #3389',NULL,474.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3390,'Peace Lily #3390',NULL,237.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3391,'Philodendron #3391',NULL,367.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3392,'Aloe Vera #3392',NULL,1571.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3393,'Birds of Paradise #3393',NULL,1283.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3394,'Spider Plant #3394',NULL,771.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3395,'Lavender #3395',NULL,394.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3396,'Fiddle Leaf Fig #3396',NULL,1425.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3397,'Peace Lily #3397',NULL,660.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3398,'Spider Plant #3398',NULL,1100.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3399,'Pothos Gold #3399',NULL,1257.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3400,'Lavender #3400',NULL,1086.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3401,'Rubber Plant #3401',NULL,346.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3402,'Spider Plant #3402',NULL,1172.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3403,'ZZ Plant #3403',NULL,432.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3404,'Pothos Gold #3404',NULL,1149.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3405,'Spider Plant #3405',NULL,1185.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3406,'Boston Fern #3406',NULL,1530.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3407,'Calathea Orbifolia #3407',NULL,1548.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3408,'Peace Lily #3408',NULL,437.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3409,'Peace Lily #3409',NULL,1212.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3410,'Birds of Paradise #3410',NULL,709.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3411,'Fiddle Leaf Fig #3411',NULL,1360.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3412,'Monstera Deliciosa #3412',NULL,520.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3413,'Birds of Paradise #3413',NULL,1442.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3414,'Lavender #3414',NULL,975.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3415,'Peace Lily #3415',NULL,294.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3416,'Boston Fern #3416',NULL,292.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3417,'Philodendron #3417',NULL,1472.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3418,'Calathea Orbifolia #3418',NULL,393.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3419,'Lavender #3419',NULL,512.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3420,'Philodendron #3420',NULL,1132.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3421,'Monstera Deliciosa #3421',NULL,1016.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3422,'Pothos Gold #3422',NULL,1454.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3423,'Philodendron #3423',NULL,519.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3424,'Peace Lily #3424',NULL,610.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3425,'Philodendron #3425',NULL,1081.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3426,'Aloe Vera #3426',NULL,1020.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3427,'Chinese Money Plant #3427',NULL,1080.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3428,'ZZ Plant #3428',NULL,817.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3429,'Aloe Vera #3429',NULL,1691.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3430,'Birds of Paradise #3430',NULL,1450.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3431,'Philodendron #3431',NULL,1252.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3432,'Chinese Money Plant #3432',NULL,1633.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3433,'Spider Plant #3433',NULL,305.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3434,'Lavender #3434',NULL,1506.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3435,'Monstera Deliciosa #3435',NULL,489.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3436,'Philodendron #3436',NULL,1609.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3437,'ZZ Plant #3437',NULL,1607.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3438,'Chinese Money Plant #3438',NULL,209.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3439,'Monstera Deliciosa #3439',NULL,739.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3440,'Fiddle Leaf Fig #3440',NULL,220.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3441,'Snake Plant #3441',NULL,1241.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3442,'Calathea Orbifolia #3442',NULL,1650.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3443,'Spider Plant #3443',NULL,1601.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3444,'Boston Fern #3444',NULL,645.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3445,'Peace Lily #3445',NULL,1486.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3446,'Chinese Money Plant #3446',NULL,517.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3447,'Birds of Paradise #3447',NULL,1315.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3448,'Peace Lily #3448',NULL,1147.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3449,'Birds of Paradise #3449',NULL,481.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3450,'Fiddle Leaf Fig #3450',NULL,937.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3451,'Boston Fern #3451',NULL,1558.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3452,'Pothos Gold #3452',NULL,1096.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3453,'Philodendron #3453',NULL,657.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3454,'Spider Plant #3454',NULL,503.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3455,'Rubber Plant #3455',NULL,1533.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3456,'Pothos Gold #3456',NULL,1104.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3457,'Fiddle Leaf Fig #3457',NULL,225.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3458,'Chinese Money Plant #3458',NULL,1543.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3459,'Lavender #3459',NULL,383.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3460,'Aloe Vera #3460',NULL,305.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3461,'Chinese Money Plant #3461',NULL,1547.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3462,'Calathea Orbifolia #3462',NULL,855.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3463,'Peace Lily #3463',NULL,1576.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3464,'Philodendron #3464',NULL,1460.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3465,'Chinese Money Plant #3465',NULL,798.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3466,'Peace Lily #3466',NULL,1489.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3467,'Chinese Money Plant #3467',NULL,1090.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3468,'Spider Plant #3468',NULL,1344.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3469,'Philodendron #3469',NULL,228.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3470,'ZZ Plant #3470',NULL,1546.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3471,'Lavender #3471',NULL,457.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3472,'Boston Fern #3472',NULL,931.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3473,'Lavender #3473',NULL,1022.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3474,'Spider Plant #3474',NULL,443.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3475,'Pothos Gold #3475',NULL,1446.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3476,'Snake Plant #3476',NULL,541.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3477,'Pothos Gold #3477',NULL,985.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3478,'Peace Lily #3478',NULL,922.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3479,'Aloe Vera #3479',NULL,1457.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3480,'Pothos Gold #3480',NULL,1176.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3481,'Snake Plant #3481',NULL,1474.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3482,'Birds of Paradise #3482',NULL,1699.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3483,'Birds of Paradise #3483',NULL,870.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3484,'Chinese Money Plant #3484',NULL,1073.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3485,'Lavender #3485',NULL,909.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3486,'Snake Plant #3486',NULL,939.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3487,'Lavender #3487',NULL,498.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3488,'Peace Lily #3488',NULL,354.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3489,'Birds of Paradise #3489',NULL,1621.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3490,'Boston Fern #3490',NULL,306.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3491,'Spider Plant #3491',NULL,1432.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3492,'Chinese Money Plant #3492',NULL,437.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3493,'Philodendron #3493',NULL,1298.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3494,'Lavender #3494',NULL,270.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3495,'Birds of Paradise #3495',NULL,792.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3496,'Snake Plant #3496',NULL,1464.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3497,'Birds of Paradise #3497',NULL,310.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3498,'Rubber Plant #3498',NULL,1112.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3499,'Spider Plant #3499',NULL,1387.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3500,'Spider Plant #3500',NULL,930.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3501,'Spider Plant #3501',NULL,662.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3502,'ZZ Plant #3502',NULL,1595.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3503,'Philodendron #3503',NULL,1667.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3504,'Snake Plant #3504',NULL,521.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3505,'Chinese Money Plant #3505',NULL,441.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3506,'Lavender #3506',NULL,278.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3507,'Aloe Vera #3507',NULL,604.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3508,'Calathea Orbifolia #3508',NULL,755.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3509,'Aloe Vera #3509',NULL,643.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3510,'Peace Lily #3510',NULL,1598.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3511,'Calathea Orbifolia #3511',NULL,1473.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3512,'Boston Fern #3512',NULL,1500.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3513,'Spider Plant #3513',NULL,1009.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3514,'ZZ Plant #3514',NULL,951.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3515,'Boston Fern #3515',NULL,236.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3516,'Birds of Paradise #3516',NULL,628.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3517,'Calathea Orbifolia #3517',NULL,770.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3518,'ZZ Plant #3518',NULL,1262.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3519,'Birds of Paradise #3519',NULL,687.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3520,'Chinese Money Plant #3520',NULL,1675.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3521,'Boston Fern #3521',NULL,861.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3522,'Boston Fern #3522',NULL,623.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3523,'ZZ Plant #3523',NULL,1405.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3524,'Birds of Paradise #3524',NULL,579.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3525,'Rubber Plant #3525',NULL,1077.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3526,'Monstera Deliciosa #3526',NULL,206.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3527,'Philodendron #3527',NULL,921.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3528,'Chinese Money Plant #3528',NULL,1276.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3529,'Philodendron #3529',NULL,376.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3530,'Monstera Deliciosa #3530',NULL,728.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3531,'Snake Plant #3531',NULL,860.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3532,'Peace Lily #3532',NULL,1540.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3533,'ZZ Plant #3533',NULL,1467.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3534,'Aloe Vera #3534',NULL,590.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3535,'Rubber Plant #3535',NULL,290.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3536,'Boston Fern #3536',NULL,1399.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3537,'Fiddle Leaf Fig #3537',NULL,1400.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3538,'Philodendron #3538',NULL,1370.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3539,'Snake Plant #3539',NULL,942.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3540,'Boston Fern #3540',NULL,208.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3541,'Pothos Gold #3541',NULL,427.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3542,'Spider Plant #3542',NULL,857.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3543,'Pothos Gold #3543',NULL,1683.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3544,'Rubber Plant #3544',NULL,894.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3545,'Chinese Money Plant #3545',NULL,984.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3546,'Peace Lily #3546',NULL,322.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3547,'Fiddle Leaf Fig #3547',NULL,1057.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3548,'Pothos Gold #3548',NULL,311.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3549,'Pothos Gold #3549',NULL,1126.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3550,'ZZ Plant #3550',NULL,613.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3551,'Aloe Vera #3551',NULL,328.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3552,'Boston Fern #3552',NULL,1277.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3553,'Pothos Gold #3553',NULL,540.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3554,'Lavender #3554',NULL,1672.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3555,'ZZ Plant #3555',NULL,525.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3556,'Birds of Paradise #3556',NULL,1454.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3557,'Calathea Orbifolia #3557',NULL,1671.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3558,'ZZ Plant #3558',NULL,1194.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3559,'Peace Lily #3559',NULL,1404.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3560,'Peace Lily #3560',NULL,962.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3561,'Fiddle Leaf Fig #3561',NULL,256.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3562,'Aloe Vera #3562',NULL,907.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3563,'Calathea Orbifolia #3563',NULL,932.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3564,'Lavender #3564',NULL,1103.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3565,'Philodendron #3565',NULL,1183.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3566,'Peace Lily #3566',NULL,1625.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3567,'Rubber Plant #3567',NULL,464.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3568,'Calathea Orbifolia #3568',NULL,1295.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3569,'Spider Plant #3569',NULL,232.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3570,'ZZ Plant #3570',NULL,565.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3571,'Monstera Deliciosa #3571',NULL,1371.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3572,'ZZ Plant #3572',NULL,821.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3573,'Aloe Vera #3573',NULL,1430.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3574,'Snake Plant #3574',NULL,720.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3575,'ZZ Plant #3575',NULL,604.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3576,'Chinese Money Plant #3576',NULL,1252.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3577,'Chinese Money Plant #3577',NULL,386.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3578,'ZZ Plant #3578',NULL,234.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3579,'Rubber Plant #3579',NULL,570.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3580,'Calathea Orbifolia #3580',NULL,897.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3581,'Philodendron #3581',NULL,862.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3582,'Chinese Money Plant #3582',NULL,365.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3583,'Snake Plant #3583',NULL,891.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3584,'Philodendron #3584',NULL,810.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3585,'ZZ Plant #3585',NULL,1414.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3586,'ZZ Plant #3586',NULL,323.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3587,'Fiddle Leaf Fig #3587',NULL,1335.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3588,'Snake Plant #3588',NULL,279.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3589,'Fiddle Leaf Fig #3589',NULL,332.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3590,'Fiddle Leaf Fig #3590',NULL,1059.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3591,'Birds of Paradise #3591',NULL,1230.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3592,'Rubber Plant #3592',NULL,1645.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3593,'Aloe Vera #3593',NULL,445.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3594,'Spider Plant #3594',NULL,642.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3595,'Monstera Deliciosa #3595',NULL,1611.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3596,'Chinese Money Plant #3596',NULL,622.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3597,'Pothos Gold #3597',NULL,316.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3598,'Rubber Plant #3598',NULL,415.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3599,'Peace Lily #3599',NULL,685.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3600,'Monstera Deliciosa #3600',NULL,950.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3601,'Philodendron #3601',NULL,488.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3602,'Pothos Gold #3602',NULL,967.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3603,'Chinese Money Plant #3603',NULL,1027.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3604,'Fiddle Leaf Fig #3604',NULL,263.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3605,'Chinese Money Plant #3605',NULL,564.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3606,'Monstera Deliciosa #3606',NULL,674.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3607,'Rubber Plant #3607',NULL,386.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3608,'Birds of Paradise #3608',NULL,1175.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3609,'Fiddle Leaf Fig #3609',NULL,465.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3610,'Fiddle Leaf Fig #3610',NULL,882.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3611,'Chinese Money Plant #3611',NULL,1001.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3612,'Philodendron #3612',NULL,882.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3613,'ZZ Plant #3613',NULL,1406.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3614,'Peace Lily #3614',NULL,732.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3615,'Peace Lily #3615',NULL,812.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3616,'Monstera Deliciosa #3616',NULL,447.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3617,'Spider Plant #3617',NULL,434.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3618,'Rubber Plant #3618',NULL,1377.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3619,'Aloe Vera #3619',NULL,955.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3620,'Pothos Gold #3620',NULL,1265.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3621,'Snake Plant #3621',NULL,736.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3622,'Rubber Plant #3622',NULL,358.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3623,'Calathea Orbifolia #3623',NULL,1568.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3624,'Lavender #3624',NULL,226.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3625,'Chinese Money Plant #3625',NULL,791.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3626,'Chinese Money Plant #3626',NULL,1264.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3627,'Peace Lily #3627',NULL,951.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3628,'Rubber Plant #3628',NULL,774.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3629,'Calathea Orbifolia #3629',NULL,384.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3630,'Boston Fern #3630',NULL,567.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3631,'Chinese Money Plant #3631',NULL,229.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3632,'Spider Plant #3632',NULL,514.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3633,'Calathea Orbifolia #3633',NULL,1170.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3634,'Aloe Vera #3634',NULL,654.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3635,'Peace Lily #3635',NULL,1463.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3636,'Pothos Gold #3636',NULL,368.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3637,'Snake Plant #3637',NULL,1227.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3638,'Rubber Plant #3638',NULL,870.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3639,'Birds of Paradise #3639',NULL,749.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3640,'Snake Plant #3640',NULL,515.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3641,'Chinese Money Plant #3641',NULL,641.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3642,'Calathea Orbifolia #3642',NULL,694.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3643,'Boston Fern #3643',NULL,1649.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3644,'Spider Plant #3644',NULL,1241.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3645,'Birds of Paradise #3645',NULL,1278.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3646,'Spider Plant #3646',NULL,1538.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3647,'Pothos Gold #3647',NULL,699.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3648,'Lavender #3648',NULL,1433.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3649,'Calathea Orbifolia #3649',NULL,1638.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3650,'Fiddle Leaf Fig #3650',NULL,916.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3651,'Monstera Deliciosa #3651',NULL,1605.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3652,'Spider Plant #3652',NULL,761.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3653,'Rubber Plant #3653',NULL,1159.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3654,'Peace Lily #3654',NULL,1276.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3655,'Boston Fern #3655',NULL,1035.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3656,'Peace Lily #3656',NULL,1667.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3657,'Aloe Vera #3657',NULL,544.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3658,'Lavender #3658',NULL,1114.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3659,'Calathea Orbifolia #3659',NULL,1263.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3660,'Spider Plant #3660',NULL,301.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3661,'Philodendron #3661',NULL,1172.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3662,'Chinese Money Plant #3662',NULL,860.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3663,'Snake Plant #3663',NULL,1332.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3664,'Peace Lily #3664',NULL,360.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3665,'Pothos Gold #3665',NULL,210.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3666,'Philodendron #3666',NULL,747.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3667,'Pothos Gold #3667',NULL,678.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3668,'Snake Plant #3668',NULL,539.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3669,'Rubber Plant #3669',NULL,221.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3670,'Spider Plant #3670',NULL,388.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3671,'Aloe Vera #3671',NULL,303.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3672,'Monstera Deliciosa #3672',NULL,1592.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3673,'Chinese Money Plant #3673',NULL,253.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3674,'Peace Lily #3674',NULL,387.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3675,'Monstera Deliciosa #3675',NULL,572.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3676,'Birds of Paradise #3676',NULL,997.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3677,'ZZ Plant #3677',NULL,1136.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3678,'Birds of Paradise #3678',NULL,1496.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3679,'Philodendron #3679',NULL,466.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3680,'Lavender #3680',NULL,747.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3681,'ZZ Plant #3681',NULL,513.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3682,'Peace Lily #3682',NULL,451.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3683,'Spider Plant #3683',NULL,1016.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3684,'Birds of Paradise #3684',NULL,611.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3685,'Lavender #3685',NULL,647.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3686,'Rubber Plant #3686',NULL,1540.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3687,'Calathea Orbifolia #3687',NULL,1022.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3688,'Spider Plant #3688',NULL,1565.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3689,'ZZ Plant #3689',NULL,1474.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3690,'Birds of Paradise #3690',NULL,950.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3691,'Spider Plant #3691',NULL,981.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3692,'Pothos Gold #3692',NULL,225.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3693,'Peace Lily #3693',NULL,495.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3694,'Lavender #3694',NULL,1580.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3695,'Snake Plant #3695',NULL,1093.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3696,'Peace Lily #3696',NULL,782.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3697,'Boston Fern #3697',NULL,1068.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3698,'Calathea Orbifolia #3698',NULL,923.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3699,'Snake Plant #3699',NULL,1603.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3700,'Calathea Orbifolia #3700',NULL,766.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3701,'Lavender #3701',NULL,297.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3702,'Snake Plant #3702',NULL,1008.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3703,'Lavender #3703',NULL,1313.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3704,'Boston Fern #3704',NULL,301.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3705,'Lavender #3705',NULL,685.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3706,'Birds of Paradise #3706',NULL,1152.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3707,'Pothos Gold #3707',NULL,1366.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3708,'Fiddle Leaf Fig #3708',NULL,886.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3709,'Monstera Deliciosa #3709',NULL,781.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3710,'Philodendron #3710',NULL,1169.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3711,'Monstera Deliciosa #3711',NULL,749.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3712,'Rubber Plant #3712',NULL,576.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3713,'ZZ Plant #3713',NULL,897.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3714,'Spider Plant #3714',NULL,402.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3715,'Fiddle Leaf Fig #3715',NULL,294.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3716,'Pothos Gold #3716',NULL,806.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3717,'Chinese Money Plant #3717',NULL,937.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3718,'Boston Fern #3718',NULL,1181.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3719,'Spider Plant #3719',NULL,304.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3720,'Boston Fern #3720',NULL,624.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3721,'Calathea Orbifolia #3721',NULL,780.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3722,'Chinese Money Plant #3722',NULL,469.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3723,'Pothos Gold #3723',NULL,1485.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3724,'Peace Lily #3724',NULL,995.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3725,'Lavender #3725',NULL,1220.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3726,'Philodendron #3726',NULL,1403.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3727,'Rubber Plant #3727',NULL,1079.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3728,'Snake Plant #3728',NULL,690.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3729,'ZZ Plant #3729',NULL,507.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3730,'Pothos Gold #3730',NULL,1508.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3731,'Aloe Vera #3731',NULL,615.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3732,'Aloe Vera #3732',NULL,895.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3733,'Birds of Paradise #3733',NULL,501.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3734,'Pothos Gold #3734',NULL,558.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3735,'Monstera Deliciosa #3735',NULL,764.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3736,'Spider Plant #3736',NULL,933.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3737,'Birds of Paradise #3737',NULL,641.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3738,'Calathea Orbifolia #3738',NULL,1602.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3739,'Peace Lily #3739',NULL,1628.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3740,'Snake Plant #3740',NULL,483.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3741,'Chinese Money Plant #3741',NULL,549.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3742,'Peace Lily #3742',NULL,1550.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3743,'Monstera Deliciosa #3743',NULL,564.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3744,'Aloe Vera #3744',NULL,1054.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3745,'Philodendron #3745',NULL,998.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3746,'Philodendron #3746',NULL,710.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3747,'Pothos Gold #3747',NULL,330.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3748,'Fiddle Leaf Fig #3748',NULL,345.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3749,'Peace Lily #3749',NULL,1195.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3750,'Pothos Gold #3750',NULL,524.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3751,'Pothos Gold #3751',NULL,1210.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3752,'Chinese Money Plant #3752',NULL,479.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3753,'Peace Lily #3753',NULL,1683.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3754,'Calathea Orbifolia #3754',NULL,1110.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3755,'Calathea Orbifolia #3755',NULL,1183.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3756,'Aloe Vera #3756',NULL,666.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3757,'Snake Plant #3757',NULL,1182.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3758,'Birds of Paradise #3758',NULL,959.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3759,'Birds of Paradise #3759',NULL,396.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3760,'Spider Plant #3760',NULL,811.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3761,'Chinese Money Plant #3761',NULL,674.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3762,'Rubber Plant #3762',NULL,951.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3763,'Philodendron #3763',NULL,1140.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3764,'Aloe Vera #3764',NULL,1017.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3765,'Chinese Money Plant #3765',NULL,1491.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3766,'Boston Fern #3766',NULL,225.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3767,'Birds of Paradise #3767',NULL,890.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3768,'Chinese Money Plant #3768',NULL,1448.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3769,'Rubber Plant #3769',NULL,1518.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3770,'Aloe Vera #3770',NULL,864.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3771,'Lavender #3771',NULL,524.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3772,'Lavender #3772',NULL,422.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3773,'Philodendron #3773',NULL,467.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3774,'Philodendron #3774',NULL,1215.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3775,'Philodendron #3775',NULL,488.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3776,'Spider Plant #3776',NULL,483.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3777,'Monstera Deliciosa #3777',NULL,1356.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3778,'Aloe Vera #3778',NULL,1045.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3779,'ZZ Plant #3779',NULL,312.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3780,'Calathea Orbifolia #3780',NULL,1063.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3781,'Pothos Gold #3781',NULL,692.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3782,'Chinese Money Plant #3782',NULL,1526.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3783,'Aloe Vera #3783',NULL,1429.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3784,'Aloe Vera #3784',NULL,968.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3785,'Snake Plant #3785',NULL,233.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3786,'Aloe Vera #3786',NULL,1630.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3787,'Spider Plant #3787',NULL,753.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3788,'Snake Plant #3788',NULL,998.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3789,'Snake Plant #3789',NULL,740.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3790,'Philodendron #3790',NULL,1617.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3791,'Calathea Orbifolia #3791',NULL,1587.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3792,'Fiddle Leaf Fig #3792',NULL,1115.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3793,'Monstera Deliciosa #3793',NULL,257.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3794,'Rubber Plant #3794',NULL,1144.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3795,'Pothos Gold #3795',NULL,336.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3796,'Birds of Paradise #3796',NULL,699.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3797,'Calathea Orbifolia #3797',NULL,1263.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3798,'Boston Fern #3798',NULL,1010.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3799,'Boston Fern #3799',NULL,1120.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3800,'Boston Fern #3800',NULL,758.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3801,'Peace Lily #3801',NULL,990.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3802,'Fiddle Leaf Fig #3802',NULL,714.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3803,'Monstera Deliciosa #3803',NULL,1461.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3804,'Monstera Deliciosa #3804',NULL,1255.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3805,'Lavender #3805',NULL,678.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3806,'Calathea Orbifolia #3806',NULL,1383.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3807,'Philodendron #3807',NULL,1047.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3808,'Philodendron #3808',NULL,416.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3809,'Spider Plant #3809',NULL,1411.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3810,'Pothos Gold #3810',NULL,437.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3811,'Birds of Paradise #3811',NULL,1663.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3812,'Peace Lily #3812',NULL,442.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3813,'Boston Fern #3813',NULL,607.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3814,'Boston Fern #3814',NULL,1253.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3815,'Aloe Vera #3815',NULL,623.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3816,'Birds of Paradise #3816',NULL,411.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3817,'Birds of Paradise #3817',NULL,1067.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3818,'Rubber Plant #3818',NULL,1061.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3819,'Calathea Orbifolia #3819',NULL,1553.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3820,'Birds of Paradise #3820',NULL,1066.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3821,'Snake Plant #3821',NULL,356.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3822,'Aloe Vera #3822',NULL,1550.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3823,'Chinese Money Plant #3823',NULL,1139.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3824,'Chinese Money Plant #3824',NULL,955.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3825,'Birds of Paradise #3825',NULL,235.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3826,'Fiddle Leaf Fig #3826',NULL,611.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3827,'Pothos Gold #3827',NULL,467.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3828,'Peace Lily #3828',NULL,440.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3829,'Lavender #3829',NULL,1159.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3830,'Aloe Vera #3830',NULL,796.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3831,'Boston Fern #3831',NULL,981.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3832,'Pothos Gold #3832',NULL,1654.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3833,'Boston Fern #3833',NULL,851.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3834,'Lavender #3834',NULL,458.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3835,'Rubber Plant #3835',NULL,249.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3836,'Pothos Gold #3836',NULL,939.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3837,'ZZ Plant #3837',NULL,1467.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3838,'Peace Lily #3838',NULL,1556.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3839,'Calathea Orbifolia #3839',NULL,1365.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3840,'Aloe Vera #3840',NULL,566.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3841,'Aloe Vera #3841',NULL,1693.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3842,'Lavender #3842',NULL,1309.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3843,'Boston Fern #3843',NULL,325.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3844,'Snake Plant #3844',NULL,1594.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3845,'Lavender #3845',NULL,1410.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3846,'Chinese Money Plant #3846',NULL,1285.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3847,'Birds of Paradise #3847',NULL,1221.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3848,'Fiddle Leaf Fig #3848',NULL,1492.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3849,'Boston Fern #3849',NULL,269.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3850,'Pothos Gold #3850',NULL,1464.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3851,'Rubber Plant #3851',NULL,1480.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3852,'Pothos Gold #3852',NULL,621.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3853,'Lavender #3853',NULL,634.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3854,'Calathea Orbifolia #3854',NULL,239.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3855,'Lavender #3855',NULL,1262.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3856,'Snake Plant #3856',NULL,380.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3857,'Philodendron #3857',NULL,283.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3858,'Boston Fern #3858',NULL,1220.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3859,'Pothos Gold #3859',NULL,604.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3860,'Birds of Paradise #3860',NULL,1001.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3861,'Chinese Money Plant #3861',NULL,1344.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3862,'ZZ Plant #3862',NULL,1566.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3863,'Spider Plant #3863',NULL,1048.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3864,'Birds of Paradise #3864',NULL,1076.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3865,'Boston Fern #3865',NULL,675.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3866,'Lavender #3866',NULL,1524.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3867,'Calathea Orbifolia #3867',NULL,828.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3868,'Birds of Paradise #3868',NULL,871.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3869,'Rubber Plant #3869',NULL,473.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3870,'Boston Fern #3870',NULL,1029.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3871,'ZZ Plant #3871',NULL,1097.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3872,'Philodendron #3872',NULL,561.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3873,'Spider Plant #3873',NULL,1672.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3874,'Birds of Paradise #3874',NULL,300.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3875,'Monstera Deliciosa #3875',NULL,893.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3876,'Birds of Paradise #3876',NULL,1350.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3877,'Pothos Gold #3877',NULL,892.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3878,'ZZ Plant #3878',NULL,1458.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3879,'Birds of Paradise #3879',NULL,976.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3880,'Pothos Gold #3880',NULL,1282.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3881,'ZZ Plant #3881',NULL,261.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3882,'Calathea Orbifolia #3882',NULL,1167.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3883,'Peace Lily #3883',NULL,1262.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3884,'Boston Fern #3884',NULL,852.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3885,'Peace Lily #3885',NULL,1301.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3886,'Calathea Orbifolia #3886',NULL,1563.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3887,'Aloe Vera #3887',NULL,1255.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3888,'Monstera Deliciosa #3888',NULL,1472.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3889,'ZZ Plant #3889',NULL,1518.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3890,'Peace Lily #3890',NULL,1674.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3891,'Birds of Paradise #3891',NULL,663.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3892,'Aloe Vera #3892',NULL,568.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3893,'Lavender #3893',NULL,1493.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3894,'Spider Plant #3894',NULL,985.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3895,'Philodendron #3895',NULL,1593.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3896,'Fiddle Leaf Fig #3896',NULL,1217.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3897,'Spider Plant #3897',NULL,1399.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3898,'Fiddle Leaf Fig #3898',NULL,1055.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3899,'Pothos Gold #3899',NULL,919.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3900,'Chinese Money Plant #3900',NULL,293.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3901,'Peace Lily #3901',NULL,1439.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3902,'Monstera Deliciosa #3902',NULL,1605.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3903,'Birds of Paradise #3903',NULL,1602.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3904,'Birds of Paradise #3904',NULL,1344.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3905,'ZZ Plant #3905',NULL,614.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3906,'Boston Fern #3906',NULL,982.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3907,'Spider Plant #3907',NULL,1387.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3908,'Calathea Orbifolia #3908',NULL,1648.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3909,'Snake Plant #3909',NULL,1035.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3910,'Snake Plant #3910',NULL,1610.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3911,'Aloe Vera #3911',NULL,686.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3912,'ZZ Plant #3912',NULL,827.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3913,'Birds of Paradise #3913',NULL,676.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3914,'ZZ Plant #3914',NULL,1144.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3915,'Calathea Orbifolia #3915',NULL,1538.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3916,'Monstera Deliciosa #3916',NULL,207.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3917,'Chinese Money Plant #3917',NULL,1566.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3918,'Pothos Gold #3918',NULL,1340.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3919,'Fiddle Leaf Fig #3919',NULL,292.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3920,'Chinese Money Plant #3920',NULL,231.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3921,'Pothos Gold #3921',NULL,1259.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3922,'ZZ Plant #3922',NULL,334.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3923,'Pothos Gold #3923',NULL,1163.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3924,'ZZ Plant #3924',NULL,1455.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3925,'Fiddle Leaf Fig #3925',NULL,860.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3926,'ZZ Plant #3926',NULL,1452.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3927,'Birds of Paradise #3927',NULL,1314.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3928,'Philodendron #3928',NULL,1447.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3929,'ZZ Plant #3929',NULL,1230.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3930,'Fiddle Leaf Fig #3930',NULL,1046.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3931,'Aloe Vera #3931',NULL,1344.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3932,'Pothos Gold #3932',NULL,1693.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3933,'Aloe Vera #3933',NULL,754.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3934,'Fiddle Leaf Fig #3934',NULL,1557.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3935,'Peace Lily #3935',NULL,1270.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3936,'ZZ Plant #3936',NULL,930.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3937,'Aloe Vera #3937',NULL,825.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3938,'Peace Lily #3938',NULL,217.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3939,'Snake Plant #3939',NULL,1562.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3940,'Lavender #3940',NULL,956.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3941,'ZZ Plant #3941',NULL,1090.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3942,'Peace Lily #3942',NULL,867.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3943,'Spider Plant #3943',NULL,1390.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3944,'Spider Plant #3944',NULL,420.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3945,'Lavender #3945',NULL,339.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3946,'Rubber Plant #3946',NULL,228.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3947,'ZZ Plant #3947',NULL,838.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3948,'Fiddle Leaf Fig #3948',NULL,1499.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3949,'Peace Lily #3949',NULL,483.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3950,'Fiddle Leaf Fig #3950',NULL,1456.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3951,'Lavender #3951',NULL,1217.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3952,'Boston Fern #3952',NULL,1557.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3953,'Aloe Vera #3953',NULL,503.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3954,'Spider Plant #3954',NULL,1549.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3955,'Boston Fern #3955',NULL,678.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3956,'Rubber Plant #3956',NULL,366.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3957,'ZZ Plant #3957',NULL,1054.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3958,'Monstera Deliciosa #3958',NULL,585.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3959,'Monstera Deliciosa #3959',NULL,350.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3960,'ZZ Plant #3960',NULL,1652.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3961,'Birds of Paradise #3961',NULL,1609.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3962,'Aloe Vera #3962',NULL,315.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3963,'Spider Plant #3963',NULL,1365.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3964,'Boston Fern #3964',NULL,266.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3965,'Birds of Paradise #3965',NULL,884.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3966,'Boston Fern #3966',NULL,856.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3967,'Lavender #3967',NULL,971.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3968,'Lavender #3968',NULL,1181.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3969,'Pothos Gold #3969',NULL,555.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3970,'Pothos Gold #3970',NULL,1119.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3971,'Birds of Paradise #3971',NULL,475.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3972,'Pothos Gold #3972',NULL,1600.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3973,'Calathea Orbifolia #3973',NULL,1015.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3974,'Calathea Orbifolia #3974',NULL,886.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3975,'Chinese Money Plant #3975',NULL,1016.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3976,'Monstera Deliciosa #3976',NULL,1529.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3977,'Philodendron #3977',NULL,1279.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3978,'Spider Plant #3978',NULL,791.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3979,'Peace Lily #3979',NULL,566.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3980,'Fiddle Leaf Fig #3980',NULL,1170.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3981,'Boston Fern #3981',NULL,948.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3982,'Peace Lily #3982',NULL,240.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3983,'Rubber Plant #3983',NULL,1383.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3984,'Chinese Money Plant #3984',NULL,1451.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3985,'Rubber Plant #3985',NULL,1666.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3986,'Pothos Gold #3986',NULL,1018.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3987,'Peace Lily #3987',NULL,229.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3988,'Pothos Gold #3988',NULL,968.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3989,'Lavender #3989',NULL,1376.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3990,'Pothos Gold #3990',NULL,1278.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3991,'Rubber Plant #3991',NULL,1192.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3992,'Philodendron #3992',NULL,433.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3993,'Snake Plant #3993',NULL,1289.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3994,'Birds of Paradise #3994',NULL,1311.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(3995,'Aloe Vera #3995',NULL,588.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(3996,'Spider Plant #3996',NULL,1316.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(3997,'Aloe Vera #3997',NULL,644.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(3998,'Birds of Paradise #3998',NULL,1479.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(3999,'Philodendron #3999',NULL,970.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4000,'Philodendron #4000',NULL,342.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4001,'Boston Fern #4001',NULL,831.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4002,'Boston Fern #4002',NULL,1225.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4003,'Calathea Orbifolia #4003',NULL,984.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4004,'Monstera Deliciosa #4004',NULL,428.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4005,'Pothos Gold #4005',NULL,1197.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4006,'Aloe Vera #4006',NULL,907.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4007,'ZZ Plant #4007',NULL,689.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4008,'Monstera Deliciosa #4008',NULL,1384.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4009,'Chinese Money Plant #4009',NULL,730.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4010,'Snake Plant #4010',NULL,340.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4011,'Fiddle Leaf Fig #4011',NULL,1549.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4012,'Monstera Deliciosa #4012',NULL,1618.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4013,'Philodendron #4013',NULL,498.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4014,'Monstera Deliciosa #4014',NULL,719.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4015,'Rubber Plant #4015',NULL,478.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4016,'ZZ Plant #4016',NULL,752.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4017,'Aloe Vera #4017',NULL,957.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4018,'Rubber Plant #4018',NULL,790.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4019,'Rubber Plant #4019',NULL,503.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4020,'Boston Fern #4020',NULL,567.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4021,'Monstera Deliciosa #4021',NULL,988.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4022,'Philodendron #4022',NULL,897.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4023,'Birds of Paradise #4023',NULL,513.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4024,'Birds of Paradise #4024',NULL,929.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4025,'Spider Plant #4025',NULL,506.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4026,'Snake Plant #4026',NULL,1144.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4027,'Chinese Money Plant #4027',NULL,948.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4028,'Pothos Gold #4028',NULL,1461.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4029,'Snake Plant #4029',NULL,1140.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4030,'Calathea Orbifolia #4030',NULL,1052.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4031,'Monstera Deliciosa #4031',NULL,726.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4032,'Spider Plant #4032',NULL,228.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4033,'Boston Fern #4033',NULL,1015.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4034,'Monstera Deliciosa #4034',NULL,393.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4035,'Calathea Orbifolia #4035',NULL,1338.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4036,'Fiddle Leaf Fig #4036',NULL,951.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4037,'Philodendron #4037',NULL,1392.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4038,'Fiddle Leaf Fig #4038',NULL,251.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4039,'Monstera Deliciosa #4039',NULL,1609.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4040,'Pothos Gold #4040',NULL,452.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4041,'Rubber Plant #4041',NULL,1463.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4042,'Snake Plant #4042',NULL,1537.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4043,'Spider Plant #4043',NULL,1521.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4044,'Boston Fern #4044',NULL,1287.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4045,'Calathea Orbifolia #4045',NULL,1662.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4046,'Boston Fern #4046',NULL,506.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4047,'Spider Plant #4047',NULL,1139.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4048,'Pothos Gold #4048',NULL,1230.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4049,'Spider Plant #4049',NULL,846.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4050,'Fiddle Leaf Fig #4050',NULL,774.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4051,'Pothos Gold #4051',NULL,999.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4052,'Philodendron #4052',NULL,1490.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4053,'Lavender #4053',NULL,1036.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4054,'Aloe Vera #4054',NULL,1100.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4055,'Calathea Orbifolia #4055',NULL,1161.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4056,'Peace Lily #4056',NULL,1181.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4057,'Philodendron #4057',NULL,1329.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4058,'Snake Plant #4058',NULL,557.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4059,'Monstera Deliciosa #4059',NULL,351.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4060,'Aloe Vera #4060',NULL,1565.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4061,'Snake Plant #4061',NULL,267.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4062,'Peace Lily #4062',NULL,633.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4063,'ZZ Plant #4063',NULL,293.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4064,'Philodendron #4064',NULL,511.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4065,'ZZ Plant #4065',NULL,456.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4066,'ZZ Plant #4066',NULL,1484.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4067,'Lavender #4067',NULL,263.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4068,'ZZ Plant #4068',NULL,823.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4069,'Monstera Deliciosa #4069',NULL,341.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4070,'Philodendron #4070',NULL,567.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4071,'Pothos Gold #4071',NULL,284.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4072,'Calathea Orbifolia #4072',NULL,1078.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4073,'Philodendron #4073',NULL,201.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4074,'Calathea Orbifolia #4074',NULL,757.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4075,'Pothos Gold #4075',NULL,422.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4076,'ZZ Plant #4076',NULL,1646.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4077,'Lavender #4077',NULL,592.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4078,'Snake Plant #4078',NULL,1517.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4079,'Lavender #4079',NULL,1308.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4080,'Calathea Orbifolia #4080',NULL,484.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4081,'Spider Plant #4081',NULL,570.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4082,'Boston Fern #4082',NULL,690.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4083,'Philodendron #4083',NULL,459.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4084,'Spider Plant #4084',NULL,748.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4085,'Boston Fern #4085',NULL,1613.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4086,'Spider Plant #4086',NULL,1053.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4087,'Fiddle Leaf Fig #4087',NULL,1148.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4088,'Monstera Deliciosa #4088',NULL,483.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4089,'Spider Plant #4089',NULL,1023.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4090,'Lavender #4090',NULL,819.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4091,'Lavender #4091',NULL,995.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4092,'Aloe Vera #4092',NULL,992.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4093,'Boston Fern #4093',NULL,541.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4094,'ZZ Plant #4094',NULL,1617.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4095,'Spider Plant #4095',NULL,861.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4096,'Calathea Orbifolia #4096',NULL,301.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4097,'Lavender #4097',NULL,606.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4098,'Monstera Deliciosa #4098',NULL,1015.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4099,'Calathea Orbifolia #4099',NULL,1349.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4100,'Snake Plant #4100',NULL,855.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4101,'Fiddle Leaf Fig #4101',NULL,716.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4102,'Lavender #4102',NULL,607.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4103,'Snake Plant #4103',NULL,1292.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4104,'Lavender #4104',NULL,258.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4105,'Fiddle Leaf Fig #4105',NULL,327.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4106,'Monstera Deliciosa #4106',NULL,1244.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4107,'Boston Fern #4107',NULL,1289.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4108,'Peace Lily #4108',NULL,272.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4109,'Philodendron #4109',NULL,821.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4110,'Philodendron #4110',NULL,460.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4111,'Calathea Orbifolia #4111',NULL,1182.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4112,'Rubber Plant #4112',NULL,647.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4113,'Spider Plant #4113',NULL,1463.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4114,'Rubber Plant #4114',NULL,1639.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4115,'Birds of Paradise #4115',NULL,1586.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4116,'Snake Plant #4116',NULL,390.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4117,'Snake Plant #4117',NULL,955.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4118,'Lavender #4118',NULL,927.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4119,'Pothos Gold #4119',NULL,762.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4120,'ZZ Plant #4120',NULL,1498.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4121,'Snake Plant #4121',NULL,1575.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4122,'Birds of Paradise #4122',NULL,424.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4123,'Snake Plant #4123',NULL,1203.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4124,'Rubber Plant #4124',NULL,1473.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4125,'ZZ Plant #4125',NULL,1121.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4126,'Lavender #4126',NULL,625.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4127,'Birds of Paradise #4127',NULL,470.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4128,'ZZ Plant #4128',NULL,643.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4129,'Fiddle Leaf Fig #4129',NULL,379.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4130,'Birds of Paradise #4130',NULL,209.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4131,'Peace Lily #4131',NULL,1411.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4132,'Birds of Paradise #4132',NULL,206.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4133,'Spider Plant #4133',NULL,1461.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4134,'Pothos Gold #4134',NULL,806.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4135,'Calathea Orbifolia #4135',NULL,1694.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4136,'Birds of Paradise #4136',NULL,1173.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4137,'ZZ Plant #4137',NULL,938.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4138,'Aloe Vera #4138',NULL,1647.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4139,'Chinese Money Plant #4139',NULL,223.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4140,'Philodendron #4140',NULL,1282.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4141,'Chinese Money Plant #4141',NULL,1447.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4142,'ZZ Plant #4142',NULL,695.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4143,'Boston Fern #4143',NULL,753.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4144,'Lavender #4144',NULL,595.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4145,'Boston Fern #4145',NULL,515.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4146,'Boston Fern #4146',NULL,234.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4147,'Chinese Money Plant #4147',NULL,623.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4148,'Lavender #4148',NULL,801.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4149,'Monstera Deliciosa #4149',NULL,869.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4150,'Snake Plant #4150',NULL,207.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4151,'Lavender #4151',NULL,679.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4152,'Rubber Plant #4152',NULL,821.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4153,'Snake Plant #4153',NULL,1259.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4154,'Monstera Deliciosa #4154',NULL,1557.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4155,'Monstera Deliciosa #4155',NULL,292.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4156,'Pothos Gold #4156',NULL,1499.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4157,'Rubber Plant #4157',NULL,1202.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4158,'Monstera Deliciosa #4158',NULL,504.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4159,'Boston Fern #4159',NULL,877.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4160,'Peace Lily #4160',NULL,1247.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4161,'Boston Fern #4161',NULL,621.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4162,'Snake Plant #4162',NULL,676.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4163,'Peace Lily #4163',NULL,1496.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4164,'ZZ Plant #4164',NULL,1238.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4165,'Spider Plant #4165',NULL,1517.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4166,'ZZ Plant #4166',NULL,1620.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4167,'Monstera Deliciosa #4167',NULL,1274.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4168,'Peace Lily #4168',NULL,1651.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4169,'Pothos Gold #4169',NULL,1373.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4170,'Philodendron #4170',NULL,1276.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4171,'Philodendron #4171',NULL,533.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4172,'Monstera Deliciosa #4172',NULL,1361.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4173,'Fiddle Leaf Fig #4173',NULL,1258.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4174,'ZZ Plant #4174',NULL,206.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4175,'Fiddle Leaf Fig #4175',NULL,938.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4176,'ZZ Plant #4176',NULL,731.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4177,'Snake Plant #4177',NULL,229.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4178,'Pothos Gold #4178',NULL,1214.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4179,'Birds of Paradise #4179',NULL,1157.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4180,'Birds of Paradise #4180',NULL,276.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4181,'ZZ Plant #4181',NULL,900.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4182,'Birds of Paradise #4182',NULL,1010.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4183,'Snake Plant #4183',NULL,1084.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4184,'Pothos Gold #4184',NULL,1367.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4185,'Pothos Gold #4185',NULL,1522.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4186,'Calathea Orbifolia #4186',NULL,1064.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4187,'Aloe Vera #4187',NULL,880.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4188,'Lavender #4188',NULL,565.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4189,'Peace Lily #4189',NULL,334.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4190,'Philodendron #4190',NULL,730.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4191,'Rubber Plant #4191',NULL,599.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4192,'Boston Fern #4192',NULL,778.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4193,'Peace Lily #4193',NULL,1311.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4194,'Rubber Plant #4194',NULL,804.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4195,'Calathea Orbifolia #4195',NULL,1563.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4196,'Calathea Orbifolia #4196',NULL,1568.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4197,'Spider Plant #4197',NULL,837.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4198,'Peace Lily #4198',NULL,244.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4199,'Peace Lily #4199',NULL,1618.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4200,'Lavender #4200',NULL,521.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4201,'Monstera Deliciosa #4201',NULL,580.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4202,'Fiddle Leaf Fig #4202',NULL,1382.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4203,'Pothos Gold #4203',NULL,659.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4204,'Chinese Money Plant #4204',NULL,1614.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4205,'Peace Lily #4205',NULL,1516.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4206,'Monstera Deliciosa #4206',NULL,1524.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4207,'Monstera Deliciosa #4207',NULL,1160.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4208,'Monstera Deliciosa #4208',NULL,1606.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4209,'Calathea Orbifolia #4209',NULL,1539.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4210,'Calathea Orbifolia #4210',NULL,815.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4211,'Boston Fern #4211',NULL,666.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4212,'Lavender #4212',NULL,548.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4213,'Calathea Orbifolia #4213',NULL,959.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4214,'Spider Plant #4214',NULL,497.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4215,'ZZ Plant #4215',NULL,711.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4216,'Aloe Vera #4216',NULL,1651.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4217,'Pothos Gold #4217',NULL,1330.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4218,'Lavender #4218',NULL,1450.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4219,'Philodendron #4219',NULL,1006.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4220,'Boston Fern #4220',NULL,1150.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4221,'Birds of Paradise #4221',NULL,835.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4222,'Fiddle Leaf Fig #4222',NULL,1324.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4223,'Snake Plant #4223',NULL,682.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4224,'Spider Plant #4224',NULL,1484.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4225,'Boston Fern #4225',NULL,617.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4226,'Pothos Gold #4226',NULL,556.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4227,'Chinese Money Plant #4227',NULL,1021.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4228,'Snake Plant #4228',NULL,1558.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4229,'Monstera Deliciosa #4229',NULL,1081.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4230,'Calathea Orbifolia #4230',NULL,804.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4231,'Birds of Paradise #4231',NULL,1217.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4232,'Spider Plant #4232',NULL,1613.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4233,'Aloe Vera #4233',NULL,447.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4234,'Birds of Paradise #4234',NULL,686.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4235,'Lavender #4235',NULL,1647.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4236,'Calathea Orbifolia #4236',NULL,631.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4237,'Lavender #4237',NULL,515.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4238,'Calathea Orbifolia #4238',NULL,1438.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4239,'Fiddle Leaf Fig #4239',NULL,1365.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4240,'Spider Plant #4240',NULL,867.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4241,'Monstera Deliciosa #4241',NULL,1462.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4242,'Rubber Plant #4242',NULL,853.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4243,'Lavender #4243',NULL,500.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4244,'Aloe Vera #4244',NULL,1139.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4245,'Fiddle Leaf Fig #4245',NULL,1090.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4246,'Philodendron #4246',NULL,469.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4247,'Fiddle Leaf Fig #4247',NULL,319.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4248,'Boston Fern #4248',NULL,958.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4249,'Peace Lily #4249',NULL,461.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4250,'Boston Fern #4250',NULL,1277.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4251,'ZZ Plant #4251',NULL,580.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4252,'Pothos Gold #4252',NULL,399.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4253,'Snake Plant #4253',NULL,792.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4254,'Lavender #4254',NULL,598.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4255,'Birds of Paradise #4255',NULL,1307.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4256,'Peace Lily #4256',NULL,743.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4257,'Spider Plant #4257',NULL,259.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4258,'Birds of Paradise #4258',NULL,269.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4259,'Birds of Paradise #4259',NULL,1461.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4260,'Lavender #4260',NULL,560.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4261,'Birds of Paradise #4261',NULL,476.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4262,'Pothos Gold #4262',NULL,813.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4263,'Pothos Gold #4263',NULL,201.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4264,'Fiddle Leaf Fig #4264',NULL,1145.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4265,'Pothos Gold #4265',NULL,969.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4266,'Boston Fern #4266',NULL,1559.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4267,'Birds of Paradise #4267',NULL,1476.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4268,'Boston Fern #4268',NULL,853.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4269,'ZZ Plant #4269',NULL,239.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4270,'ZZ Plant #4270',NULL,1563.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4271,'Rubber Plant #4271',NULL,1555.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4272,'Monstera Deliciosa #4272',NULL,508.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4273,'Pothos Gold #4273',NULL,1170.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4274,'Birds of Paradise #4274',NULL,998.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4275,'Birds of Paradise #4275',NULL,795.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4276,'Philodendron #4276',NULL,1621.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4277,'Chinese Money Plant #4277',NULL,603.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4278,'Fiddle Leaf Fig #4278',NULL,863.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4279,'Aloe Vera #4279',NULL,766.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4280,'Pothos Gold #4280',NULL,426.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4281,'Chinese Money Plant #4281',NULL,857.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4282,'Peace Lily #4282',NULL,976.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4283,'Pothos Gold #4283',NULL,1359.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4284,'Lavender #4284',NULL,1135.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4285,'Pothos Gold #4285',NULL,686.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4286,'Aloe Vera #4286',NULL,1624.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4287,'Chinese Money Plant #4287',NULL,1363.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4288,'Pothos Gold #4288',NULL,866.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4289,'ZZ Plant #4289',NULL,1137.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4290,'Calathea Orbifolia #4290',NULL,1489.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4291,'Fiddle Leaf Fig #4291',NULL,483.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4292,'Snake Plant #4292',NULL,1091.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4293,'Spider Plant #4293',NULL,658.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4294,'Monstera Deliciosa #4294',NULL,293.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4295,'Fiddle Leaf Fig #4295',NULL,1169.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4296,'Lavender #4296',NULL,918.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4297,'Boston Fern #4297',NULL,1519.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4298,'Philodendron #4298',NULL,1189.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4299,'Philodendron #4299',NULL,1140.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4300,'Aloe Vera #4300',NULL,228.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4301,'Pothos Gold #4301',NULL,810.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4302,'Monstera Deliciosa #4302',NULL,301.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4303,'Aloe Vera #4303',NULL,1183.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4304,'Fiddle Leaf Fig #4304',NULL,485.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4305,'Aloe Vera #4305',NULL,950.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4306,'Birds of Paradise #4306',NULL,529.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4307,'Spider Plant #4307',NULL,837.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4308,'Monstera Deliciosa #4308',NULL,767.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4309,'Chinese Money Plant #4309',NULL,880.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4310,'Snake Plant #4310',NULL,749.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4311,'ZZ Plant #4311',NULL,1453.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4312,'Snake Plant #4312',NULL,1096.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4313,'Chinese Money Plant #4313',NULL,1071.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4314,'Pothos Gold #4314',NULL,453.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4315,'Boston Fern #4315',NULL,689.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4316,'Boston Fern #4316',NULL,1308.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4317,'Philodendron #4317',NULL,1183.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4318,'Chinese Money Plant #4318',NULL,1538.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4319,'Boston Fern #4319',NULL,647.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4320,'ZZ Plant #4320',NULL,848.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4321,'Spider Plant #4321',NULL,1661.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4322,'Snake Plant #4322',NULL,842.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4323,'Boston Fern #4323',NULL,394.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4324,'Peace Lily #4324',NULL,534.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4325,'Aloe Vera #4325',NULL,1085.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4326,'ZZ Plant #4326',NULL,312.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4327,'Calathea Orbifolia #4327',NULL,1420.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4328,'Pothos Gold #4328',NULL,1624.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4329,'Fiddle Leaf Fig #4329',NULL,660.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4330,'Aloe Vera #4330',NULL,1045.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4331,'Lavender #4331',NULL,1492.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4332,'ZZ Plant #4332',NULL,663.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4333,'Snake Plant #4333',NULL,769.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4334,'Peace Lily #4334',NULL,1069.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4335,'Lavender #4335',NULL,390.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4336,'Boston Fern #4336',NULL,952.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4337,'Lavender #4337',NULL,1336.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4338,'Aloe Vera #4338',NULL,843.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4339,'Birds of Paradise #4339',NULL,732.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4340,'Calathea Orbifolia #4340',NULL,1401.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4341,'Boston Fern #4341',NULL,494.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4342,'Peace Lily #4342',NULL,208.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4343,'Spider Plant #4343',NULL,1037.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4344,'Monstera Deliciosa #4344',NULL,1182.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4345,'Boston Fern #4345',NULL,1259.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4346,'Calathea Orbifolia #4346',NULL,404.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4347,'Birds of Paradise #4347',NULL,722.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4348,'Birds of Paradise #4348',NULL,1176.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4349,'Aloe Vera #4349',NULL,1313.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4350,'Snake Plant #4350',NULL,1619.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4351,'Spider Plant #4351',NULL,280.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4352,'Pothos Gold #4352',NULL,984.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4353,'Snake Plant #4353',NULL,1133.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4354,'Lavender #4354',NULL,617.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4355,'Monstera Deliciosa #4355',NULL,614.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4356,'Spider Plant #4356',NULL,1553.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4357,'Calathea Orbifolia #4357',NULL,594.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4358,'Rubber Plant #4358',NULL,1056.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4359,'Spider Plant #4359',NULL,669.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4360,'Pothos Gold #4360',NULL,1640.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4361,'Monstera Deliciosa #4361',NULL,503.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4362,'Calathea Orbifolia #4362',NULL,298.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4363,'Chinese Money Plant #4363',NULL,1600.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4364,'Peace Lily #4364',NULL,1671.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4365,'Peace Lily #4365',NULL,231.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4366,'Peace Lily #4366',NULL,1150.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4367,'Aloe Vera #4367',NULL,468.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4368,'Chinese Money Plant #4368',NULL,538.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4369,'Philodendron #4369',NULL,238.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4370,'Boston Fern #4370',NULL,790.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4371,'Calathea Orbifolia #4371',NULL,561.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4372,'Pothos Gold #4372',NULL,319.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4373,'ZZ Plant #4373',NULL,1597.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4374,'Aloe Vera #4374',NULL,834.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4375,'Snake Plant #4375',NULL,1182.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4376,'Chinese Money Plant #4376',NULL,1002.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4377,'Lavender #4377',NULL,852.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4378,'Spider Plant #4378',NULL,940.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4379,'ZZ Plant #4379',NULL,1671.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4380,'Philodendron #4380',NULL,1566.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4381,'Chinese Money Plant #4381',NULL,407.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4382,'Fiddle Leaf Fig #4382',NULL,570.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4383,'Monstera Deliciosa #4383',NULL,857.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4384,'Philodendron #4384',NULL,390.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4385,'Philodendron #4385',NULL,1542.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4386,'Peace Lily #4386',NULL,647.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4387,'Pothos Gold #4387',NULL,1142.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4388,'Lavender #4388',NULL,455.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4389,'Boston Fern #4389',NULL,1464.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4390,'Birds of Paradise #4390',NULL,1234.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4391,'Aloe Vera #4391',NULL,892.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4392,'Pothos Gold #4392',NULL,1572.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4393,'Philodendron #4393',NULL,639.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4394,'Calathea Orbifolia #4394',NULL,1607.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4395,'Aloe Vera #4395',NULL,1602.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4396,'Pothos Gold #4396',NULL,228.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4397,'Philodendron #4397',NULL,705.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4398,'Monstera Deliciosa #4398',NULL,942.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4399,'Peace Lily #4399',NULL,1211.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4400,'Pothos Gold #4400',NULL,1258.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4401,'Birds of Paradise #4401',NULL,1314.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4402,'Pothos Gold #4402',NULL,1594.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4403,'Monstera Deliciosa #4403',NULL,1551.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4404,'Monstera Deliciosa #4404',NULL,398.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4405,'Birds of Paradise #4405',NULL,1093.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4406,'ZZ Plant #4406',NULL,925.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4407,'Lavender #4407',NULL,1215.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4408,'Philodendron #4408',NULL,935.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4409,'Snake Plant #4409',NULL,1691.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4410,'Lavender #4410',NULL,1265.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4411,'Spider Plant #4411',NULL,1353.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4412,'Spider Plant #4412',NULL,1600.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4413,'Spider Plant #4413',NULL,900.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4414,'Boston Fern #4414',NULL,1156.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4415,'Peace Lily #4415',NULL,348.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4416,'Chinese Money Plant #4416',NULL,1504.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4417,'Boston Fern #4417',NULL,806.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4418,'Boston Fern #4418',NULL,1241.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4419,'Monstera Deliciosa #4419',NULL,869.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4420,'Snake Plant #4420',NULL,1379.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4421,'Rubber Plant #4421',NULL,1494.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4422,'Monstera Deliciosa #4422',NULL,1261.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4423,'Spider Plant #4423',NULL,483.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4424,'Spider Plant #4424',NULL,577.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4425,'Philodendron #4425',NULL,1153.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4426,'Boston Fern #4426',NULL,768.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4427,'Fiddle Leaf Fig #4427',NULL,1321.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4428,'Spider Plant #4428',NULL,654.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4429,'Lavender #4429',NULL,517.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4430,'Rubber Plant #4430',NULL,387.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4431,'Spider Plant #4431',NULL,774.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4432,'ZZ Plant #4432',NULL,599.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4433,'Rubber Plant #4433',NULL,523.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4434,'Aloe Vera #4434',NULL,1642.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4435,'Monstera Deliciosa #4435',NULL,840.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4436,'Aloe Vera #4436',NULL,396.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4437,'ZZ Plant #4437',NULL,819.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4438,'Snake Plant #4438',NULL,1671.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4439,'ZZ Plant #4439',NULL,487.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4440,'Fiddle Leaf Fig #4440',NULL,1332.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4441,'Spider Plant #4441',NULL,1377.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4442,'Chinese Money Plant #4442',NULL,336.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4443,'Rubber Plant #4443',NULL,1004.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4444,'Boston Fern #4444',NULL,1663.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4445,'Lavender #4445',NULL,805.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4446,'Pothos Gold #4446',NULL,274.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4447,'Rubber Plant #4447',NULL,639.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4448,'Snake Plant #4448',NULL,1230.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4449,'Snake Plant #4449',NULL,1311.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4450,'Boston Fern #4450',NULL,577.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4451,'Lavender #4451',NULL,456.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4452,'Monstera Deliciosa #4452',NULL,829.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4453,'Snake Plant #4453',NULL,1256.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4454,'ZZ Plant #4454',NULL,1035.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4455,'Pothos Gold #4455',NULL,1209.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4456,'Pothos Gold #4456',NULL,1335.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4457,'Aloe Vera #4457',NULL,1609.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4458,'Birds of Paradise #4458',NULL,1056.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4459,'Aloe Vera #4459',NULL,957.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4460,'Chinese Money Plant #4460',NULL,850.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4461,'Snake Plant #4461',NULL,802.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4462,'Birds of Paradise #4462',NULL,1013.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4463,'Philodendron #4463',NULL,1433.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4464,'Snake Plant #4464',NULL,1545.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4465,'Philodendron #4465',NULL,870.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4466,'Monstera Deliciosa #4466',NULL,1008.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4467,'Spider Plant #4467',NULL,946.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4468,'Birds of Paradise #4468',NULL,1538.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4469,'Chinese Money Plant #4469',NULL,534.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4470,'Fiddle Leaf Fig #4470',NULL,1164.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4471,'Lavender #4471',NULL,1157.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4472,'Lavender #4472',NULL,745.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4473,'Aloe Vera #4473',NULL,990.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4474,'Philodendron #4474',NULL,1495.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4475,'Calathea Orbifolia #4475',NULL,867.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4476,'Birds of Paradise #4476',NULL,778.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4477,'Peace Lily #4477',NULL,579.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4478,'Aloe Vera #4478',NULL,998.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4479,'Birds of Paradise #4479',NULL,1016.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4480,'Fiddle Leaf Fig #4480',NULL,301.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4481,'Monstera Deliciosa #4481',NULL,1434.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4482,'Chinese Money Plant #4482',NULL,788.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4483,'Boston Fern #4483',NULL,1522.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4484,'Philodendron #4484',NULL,1096.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4485,'Monstera Deliciosa #4485',NULL,800.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4486,'Birds of Paradise #4486',NULL,252.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4487,'Snake Plant #4487',NULL,1202.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4488,'Philodendron #4488',NULL,707.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4489,'Calathea Orbifolia #4489',NULL,344.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4490,'Calathea Orbifolia #4490',NULL,1520.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4491,'Boston Fern #4491',NULL,1512.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4492,'Peace Lily #4492',NULL,1294.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4493,'Monstera Deliciosa #4493',NULL,1508.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4494,'Chinese Money Plant #4494',NULL,1662.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4495,'Rubber Plant #4495',NULL,213.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4496,'Rubber Plant #4496',NULL,803.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4497,'Boston Fern #4497',NULL,1033.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4498,'Calathea Orbifolia #4498',NULL,754.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4499,'Fiddle Leaf Fig #4499',NULL,598.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4500,'Lavender #4500',NULL,1023.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4501,'Aloe Vera #4501',NULL,1265.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4502,'Rubber Plant #4502',NULL,1311.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4503,'Fiddle Leaf Fig #4503',NULL,1274.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4504,'Chinese Money Plant #4504',NULL,734.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4505,'Chinese Money Plant #4505',NULL,1407.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4506,'Calathea Orbifolia #4506',NULL,1558.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4507,'Chinese Money Plant #4507',NULL,1448.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4508,'Birds of Paradise #4508',NULL,267.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4509,'Snake Plant #4509',NULL,927.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4510,'Monstera Deliciosa #4510',NULL,422.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4511,'Chinese Money Plant #4511',NULL,1217.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4512,'Philodendron #4512',NULL,555.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4513,'Fiddle Leaf Fig #4513',NULL,255.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4514,'Calathea Orbifolia #4514',NULL,423.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4515,'Lavender #4515',NULL,284.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4516,'Spider Plant #4516',NULL,298.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4517,'Calathea Orbifolia #4517',NULL,1119.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4518,'Philodendron #4518',NULL,420.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4519,'Peace Lily #4519',NULL,399.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4520,'Birds of Paradise #4520',NULL,1489.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4521,'Pothos Gold #4521',NULL,1074.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4522,'Snake Plant #4522',NULL,713.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4523,'Aloe Vera #4523',NULL,1179.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4524,'Peace Lily #4524',NULL,1302.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4525,'Lavender #4525',NULL,212.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4526,'Snake Plant #4526',NULL,1042.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4527,'Boston Fern #4527',NULL,1092.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4528,'ZZ Plant #4528',NULL,717.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4529,'Philodendron #4529',NULL,1081.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4530,'Calathea Orbifolia #4530',NULL,1237.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4531,'Fiddle Leaf Fig #4531',NULL,822.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4532,'Fiddle Leaf Fig #4532',NULL,1498.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4533,'Monstera Deliciosa #4533',NULL,1443.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4534,'ZZ Plant #4534',NULL,1282.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4535,'Calathea Orbifolia #4535',NULL,1332.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4536,'Philodendron #4536',NULL,989.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4537,'Peace Lily #4537',NULL,390.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4538,'Spider Plant #4538',NULL,275.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4539,'Rubber Plant #4539',NULL,472.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4540,'Chinese Money Plant #4540',NULL,1416.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4541,'Spider Plant #4541',NULL,495.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4542,'Boston Fern #4542',NULL,1195.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4543,'Birds of Paradise #4543',NULL,1595.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4544,'Peace Lily #4544',NULL,748.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4545,'ZZ Plant #4545',NULL,558.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4546,'Pothos Gold #4546',NULL,1434.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4547,'Birds of Paradise #4547',NULL,1443.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4548,'Boston Fern #4548',NULL,1505.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4549,'Fiddle Leaf Fig #4549',NULL,1616.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4550,'Boston Fern #4550',NULL,271.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4551,'Peace Lily #4551',NULL,698.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4552,'Monstera Deliciosa #4552',NULL,1541.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4553,'Peace Lily #4553',NULL,1533.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4554,'Birds of Paradise #4554',NULL,713.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4555,'Rubber Plant #4555',NULL,1419.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4556,'ZZ Plant #4556',NULL,964.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4557,'Calathea Orbifolia #4557',NULL,925.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4558,'Aloe Vera #4558',NULL,699.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4559,'Rubber Plant #4559',NULL,749.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4560,'Philodendron #4560',NULL,1670.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4561,'Pothos Gold #4561',NULL,563.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4562,'Snake Plant #4562',NULL,1495.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4563,'Pothos Gold #4563',NULL,1145.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4564,'Spider Plant #4564',NULL,1324.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4565,'Peace Lily #4565',NULL,828.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4566,'Pothos Gold #4566',NULL,898.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4567,'Spider Plant #4567',NULL,955.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4568,'Birds of Paradise #4568',NULL,489.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4569,'Aloe Vera #4569',NULL,1018.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4570,'Fiddle Leaf Fig #4570',NULL,654.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4571,'Lavender #4571',NULL,703.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4572,'Pothos Gold #4572',NULL,1616.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4573,'Spider Plant #4573',NULL,665.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4574,'Aloe Vera #4574',NULL,862.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4575,'Pothos Gold #4575',NULL,490.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4576,'Philodendron #4576',NULL,876.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4577,'Aloe Vera #4577',NULL,1329.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4578,'Boston Fern #4578',NULL,232.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4579,'Monstera Deliciosa #4579',NULL,1673.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4580,'ZZ Plant #4580',NULL,539.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4581,'Peace Lily #4581',NULL,1692.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4582,'Spider Plant #4582',NULL,1497.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4583,'Philodendron #4583',NULL,428.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4584,'Fiddle Leaf Fig #4584',NULL,1265.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4585,'Pothos Gold #4585',NULL,228.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4586,'Monstera Deliciosa #4586',NULL,1673.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4587,'Peace Lily #4587',NULL,358.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4588,'Rubber Plant #4588',NULL,1302.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4589,'Boston Fern #4589',NULL,981.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4590,'Monstera Deliciosa #4590',NULL,1438.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4591,'Peace Lily #4591',NULL,520.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4592,'Lavender #4592',NULL,1482.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4593,'Philodendron #4593',NULL,534.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4594,'Boston Fern #4594',NULL,697.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4595,'Aloe Vera #4595',NULL,974.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4596,'Peace Lily #4596',NULL,1087.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4597,'Philodendron #4597',NULL,1018.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4598,'Chinese Money Plant #4598',NULL,1590.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4599,'Calathea Orbifolia #4599',NULL,300.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4600,'Aloe Vera #4600',NULL,971.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4601,'Peace Lily #4601',NULL,733.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4602,'Chinese Money Plant #4602',NULL,1292.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4603,'Lavender #4603',NULL,499.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4604,'Spider Plant #4604',NULL,1494.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4605,'Chinese Money Plant #4605',NULL,277.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4606,'Boston Fern #4606',NULL,896.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4607,'Birds of Paradise #4607',NULL,1392.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4608,'Peace Lily #4608',NULL,679.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4609,'Monstera Deliciosa #4609',NULL,1103.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4610,'Lavender #4610',NULL,1552.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4611,'Peace Lily #4611',NULL,1371.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4612,'Spider Plant #4612',NULL,865.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4613,'Philodendron #4613',NULL,1466.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4614,'Monstera Deliciosa #4614',NULL,1062.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4615,'Snake Plant #4615',NULL,469.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4616,'Philodendron #4616',NULL,1476.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4617,'Boston Fern #4617',NULL,743.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4618,'Rubber Plant #4618',NULL,726.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4619,'Pothos Gold #4619',NULL,209.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4620,'Boston Fern #4620',NULL,1294.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4621,'Snake Plant #4621',NULL,1067.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4622,'Aloe Vera #4622',NULL,637.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4623,'Snake Plant #4623',NULL,432.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4624,'Boston Fern #4624',NULL,782.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4625,'ZZ Plant #4625',NULL,727.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4626,'Philodendron #4626',NULL,1678.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4627,'Snake Plant #4627',NULL,1560.00,NULL,26,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4628,'Aloe Vera #4628',NULL,1052.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4629,'Lavender #4629',NULL,1622.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4630,'Monstera Deliciosa #4630',NULL,1003.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4631,'Fiddle Leaf Fig #4631',NULL,1232.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4632,'Pothos Gold #4632',NULL,531.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4633,'Chinese Money Plant #4633',NULL,1381.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4634,'Pothos Gold #4634',NULL,877.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4635,'Monstera Deliciosa #4635',NULL,1130.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4636,'Aloe Vera #4636',NULL,1126.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4637,'Calathea Orbifolia #4637',NULL,455.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4638,'Peace Lily #4638',NULL,579.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4639,'Chinese Money Plant #4639',NULL,613.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4640,'Chinese Money Plant #4640',NULL,685.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4641,'Peace Lily #4641',NULL,1017.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4642,'Lavender #4642',NULL,637.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4643,'ZZ Plant #4643',NULL,864.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4644,'Monstera Deliciosa #4644',NULL,1642.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4645,'Birds of Paradise #4645',NULL,1482.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4646,'ZZ Plant #4646',NULL,717.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4647,'Spider Plant #4647',NULL,391.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4648,'Peace Lily #4648',NULL,329.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4649,'Spider Plant #4649',NULL,974.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4650,'Lavender #4650',NULL,1260.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4651,'Fiddle Leaf Fig #4651',NULL,1466.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4652,'Lavender #4652',NULL,743.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4653,'Boston Fern #4653',NULL,1614.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4654,'Peace Lily #4654',NULL,1042.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4655,'Philodendron #4655',NULL,1445.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4656,'Spider Plant #4656',NULL,1199.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4657,'Monstera Deliciosa #4657',NULL,1694.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4658,'Calathea Orbifolia #4658',NULL,598.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4659,'Monstera Deliciosa #4659',NULL,510.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4660,'Spider Plant #4660',NULL,1281.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4661,'ZZ Plant #4661',NULL,324.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4662,'Birds of Paradise #4662',NULL,773.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4663,'Monstera Deliciosa #4663',NULL,290.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4664,'Philodendron #4664',NULL,466.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4665,'Aloe Vera #4665',NULL,237.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4666,'Pothos Gold #4666',NULL,1364.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4667,'Fiddle Leaf Fig #4667',NULL,1332.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4668,'Fiddle Leaf Fig #4668',NULL,909.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4669,'Philodendron #4669',NULL,405.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4670,'Spider Plant #4670',NULL,588.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4671,'ZZ Plant #4671',NULL,1474.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4672,'Chinese Money Plant #4672',NULL,451.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4673,'Monstera Deliciosa #4673',NULL,1626.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4674,'Lavender #4674',NULL,634.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4675,'Monstera Deliciosa #4675',NULL,1311.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4676,'ZZ Plant #4676',NULL,529.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4677,'Monstera Deliciosa #4677',NULL,1368.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4678,'Aloe Vera #4678',NULL,792.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4679,'Monstera Deliciosa #4679',NULL,708.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4680,'Calathea Orbifolia #4680',NULL,1022.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4681,'Fiddle Leaf Fig #4681',NULL,737.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4682,'Chinese Money Plant #4682',NULL,953.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4683,'Calathea Orbifolia #4683',NULL,459.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4684,'Rubber Plant #4684',NULL,404.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4685,'Snake Plant #4685',NULL,331.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4686,'Lavender #4686',NULL,964.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4687,'Peace Lily #4687',NULL,644.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4688,'Lavender #4688',NULL,319.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4689,'Pothos Gold #4689',NULL,1387.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4690,'Chinese Money Plant #4690',NULL,1589.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4691,'Chinese Money Plant #4691',NULL,1644.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4692,'Rubber Plant #4692',NULL,860.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4693,'Fiddle Leaf Fig #4693',NULL,225.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4694,'Peace Lily #4694',NULL,1515.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4695,'Pothos Gold #4695',NULL,312.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4696,'Philodendron #4696',NULL,955.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4697,'Monstera Deliciosa #4697',NULL,968.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4698,'Aloe Vera #4698',NULL,1281.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4699,'Snake Plant #4699',NULL,1686.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4700,'Spider Plant #4700',NULL,686.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4701,'Snake Plant #4701',NULL,1149.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4702,'Fiddle Leaf Fig #4702',NULL,1605.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4703,'Birds of Paradise #4703',NULL,1474.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4704,'Spider Plant #4704',NULL,1595.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4705,'Snake Plant #4705',NULL,994.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4706,'Spider Plant #4706',NULL,1480.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4707,'Pothos Gold #4707',NULL,1655.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4708,'Aloe Vera #4708',NULL,800.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4709,'Aloe Vera #4709',NULL,302.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4710,'Philodendron #4710',NULL,950.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4711,'Chinese Money Plant #4711',NULL,417.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4712,'Snake Plant #4712',NULL,931.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4713,'Rubber Plant #4713',NULL,1017.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4714,'Pothos Gold #4714',NULL,909.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4715,'Monstera Deliciosa #4715',NULL,260.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4716,'ZZ Plant #4716',NULL,567.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4717,'Chinese Money Plant #4717',NULL,1588.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4718,'Chinese Money Plant #4718',NULL,701.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4719,'Chinese Money Plant #4719',NULL,771.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4720,'Lavender #4720',NULL,807.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4721,'Monstera Deliciosa #4721',NULL,327.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4722,'Aloe Vera #4722',NULL,787.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4723,'Pothos Gold #4723',NULL,282.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4724,'Chinese Money Plant #4724',NULL,725.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4725,'ZZ Plant #4725',NULL,1555.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4726,'Pothos Gold #4726',NULL,900.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4727,'Birds of Paradise #4727',NULL,1078.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4728,'Pothos Gold #4728',NULL,1693.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4729,'Lavender #4729',NULL,526.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4730,'Aloe Vera #4730',NULL,1193.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4731,'Chinese Money Plant #4731',NULL,261.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4732,'Pothos Gold #4732',NULL,1577.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4733,'Lavender #4733',NULL,1605.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4734,'ZZ Plant #4734',NULL,1639.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4735,'Rubber Plant #4735',NULL,917.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4736,'Boston Fern #4736',NULL,973.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4737,'Fiddle Leaf Fig #4737',NULL,558.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4738,'Fiddle Leaf Fig #4738',NULL,1589.00,NULL,11,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4739,'Birds of Paradise #4739',NULL,783.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4740,'Peace Lily #4740',NULL,334.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4741,'Spider Plant #4741',NULL,1675.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4742,'ZZ Plant #4742',NULL,210.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4743,'Fiddle Leaf Fig #4743',NULL,477.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4744,'Calathea Orbifolia #4744',NULL,1651.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4745,'Calathea Orbifolia #4745',NULL,1104.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4746,'Calathea Orbifolia #4746',NULL,405.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4747,'Boston Fern #4747',NULL,698.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4748,'Rubber Plant #4748',NULL,1396.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4749,'Peace Lily #4749',NULL,445.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4750,'Lavender #4750',NULL,1552.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4751,'Fiddle Leaf Fig #4751',NULL,1422.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4752,'Peace Lily #4752',NULL,1071.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4753,'Rubber Plant #4753',NULL,728.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4754,'Boston Fern #4754',NULL,336.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4755,'Snake Plant #4755',NULL,833.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4756,'ZZ Plant #4756',NULL,1107.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4757,'Philodendron #4757',NULL,265.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4758,'Boston Fern #4758',NULL,896.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4759,'Calathea Orbifolia #4759',NULL,239.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4760,'Pothos Gold #4760',NULL,1687.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4761,'Philodendron #4761',NULL,1226.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4762,'Peace Lily #4762',NULL,1116.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4763,'Peace Lily #4763',NULL,538.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4764,'Peace Lily #4764',NULL,282.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4765,'Fiddle Leaf Fig #4765',NULL,1141.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4766,'Spider Plant #4766',NULL,892.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4767,'ZZ Plant #4767',NULL,541.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4768,'Calathea Orbifolia #4768',NULL,1183.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4769,'Rubber Plant #4769',NULL,619.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4770,'Peace Lily #4770',NULL,811.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4771,'Spider Plant #4771',NULL,1224.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4772,'Chinese Money Plant #4772',NULL,1172.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4773,'Monstera Deliciosa #4773',NULL,999.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4774,'Monstera Deliciosa #4774',NULL,325.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4775,'Chinese Money Plant #4775',NULL,1660.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4776,'Aloe Vera #4776',NULL,1403.00,NULL,58,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4777,'Birds of Paradise #4777',NULL,1507.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4778,'Peace Lily #4778',NULL,864.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4779,'Pothos Gold #4779',NULL,888.00,NULL,21,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4780,'Rubber Plant #4780',NULL,1057.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4781,'Pothos Gold #4781',NULL,1055.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4782,'Spider Plant #4782',NULL,305.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4783,'ZZ Plant #4783',NULL,1579.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4784,'Monstera Deliciosa #4784',NULL,1012.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4785,'Fiddle Leaf Fig #4785',NULL,651.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4786,'Fiddle Leaf Fig #4786',NULL,1670.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4787,'Philodendron #4787',NULL,676.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4788,'Boston Fern #4788',NULL,1065.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4789,'Chinese Money Plant #4789',NULL,889.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4790,'Fiddle Leaf Fig #4790',NULL,1405.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4791,'Snake Plant #4791',NULL,496.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4792,'Fiddle Leaf Fig #4792',NULL,654.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4793,'Calathea Orbifolia #4793',NULL,870.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4794,'Spider Plant #4794',NULL,1111.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4795,'Spider Plant #4795',NULL,838.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4796,'Monstera Deliciosa #4796',NULL,871.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4797,'Spider Plant #4797',NULL,1477.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4798,'Lavender #4798',NULL,1492.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4799,'Birds of Paradise #4799',NULL,896.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4800,'Aloe Vera #4800',NULL,332.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4801,'Peace Lily #4801',NULL,1191.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4802,'Pothos Gold #4802',NULL,1016.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4803,'Fiddle Leaf Fig #4803',NULL,601.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4804,'Birds of Paradise #4804',NULL,935.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4805,'Rubber Plant #4805',NULL,1181.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4806,'Lavender #4806',NULL,1081.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4807,'Rubber Plant #4807',NULL,468.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4808,'Boston Fern #4808',NULL,768.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4809,'Rubber Plant #4809',NULL,441.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4810,'Spider Plant #4810',NULL,736.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4811,'Aloe Vera #4811',NULL,1225.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4812,'ZZ Plant #4812',NULL,1243.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4813,'Calathea Orbifolia #4813',NULL,1496.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4814,'Snake Plant #4814',NULL,1274.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4815,'Boston Fern #4815',NULL,1584.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4816,'Lavender #4816',NULL,1149.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4817,'Chinese Money Plant #4817',NULL,265.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4818,'Pothos Gold #4818',NULL,900.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4819,'Fiddle Leaf Fig #4819',NULL,1448.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4820,'Calathea Orbifolia #4820',NULL,1067.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4821,'ZZ Plant #4821',NULL,1124.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4822,'Philodendron #4822',NULL,673.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4823,'Philodendron #4823',NULL,1120.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4824,'Lavender #4824',NULL,1105.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4825,'Calathea Orbifolia #4825',NULL,791.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4826,'Calathea Orbifolia #4826',NULL,1111.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4827,'Birds of Paradise #4827',NULL,1196.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4828,'Calathea Orbifolia #4828',NULL,403.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4829,'Aloe Vera #4829',NULL,820.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4830,'Peace Lily #4830',NULL,1636.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4831,'Spider Plant #4831',NULL,794.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4832,'Spider Plant #4832',NULL,931.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4833,'Boston Fern #4833',NULL,750.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4834,'Aloe Vera #4834',NULL,1211.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4835,'Lavender #4835',NULL,441.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4836,'Peace Lily #4836',NULL,1315.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4837,'Spider Plant #4837',NULL,1036.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4838,'Aloe Vera #4838',NULL,1027.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4839,'Pothos Gold #4839',NULL,280.00,NULL,55,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4840,'Calathea Orbifolia #4840',NULL,925.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4841,'Rubber Plant #4841',NULL,1038.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4842,'Peace Lily #4842',NULL,882.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4843,'Birds of Paradise #4843',NULL,1696.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4844,'Chinese Money Plant #4844',NULL,663.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4845,'Monstera Deliciosa #4845',NULL,1420.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4846,'Fiddle Leaf Fig #4846',NULL,307.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4847,'Chinese Money Plant #4847',NULL,1110.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4848,'Rubber Plant #4848',NULL,501.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4849,'Boston Fern #4849',NULL,1052.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4850,'Rubber Plant #4850',NULL,952.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4851,'Spider Plant #4851',NULL,709.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4852,'Chinese Money Plant #4852',NULL,504.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4853,'Birds of Paradise #4853',NULL,1215.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4854,'Pothos Gold #4854',NULL,1012.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4855,'ZZ Plant #4855',NULL,592.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4856,'Chinese Money Plant #4856',NULL,1473.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4857,'Chinese Money Plant #4857',NULL,1284.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4858,'Philodendron #4858',NULL,901.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4859,'Boston Fern #4859',NULL,500.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4860,'Rubber Plant #4860',NULL,1158.00,NULL,15,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4861,'Rubber Plant #4861',NULL,448.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4862,'ZZ Plant #4862',NULL,1652.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4863,'Philodendron #4863',NULL,882.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4864,'Fiddle Leaf Fig #4864',NULL,468.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4865,'Rubber Plant #4865',NULL,1425.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4866,'Rubber Plant #4866',NULL,836.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4867,'Rubber Plant #4867',NULL,729.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4868,'ZZ Plant #4868',NULL,932.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4869,'Boston Fern #4869',NULL,487.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4870,'Rubber Plant #4870',NULL,616.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4871,'Spider Plant #4871',NULL,1381.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4872,'Boston Fern #4872',NULL,1624.00,NULL,24,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4873,'Peace Lily #4873',NULL,366.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4874,'Lavender #4874',NULL,1535.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4875,'Peace Lily #4875',NULL,1626.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4876,'Calathea Orbifolia #4876',NULL,1471.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4877,'Fiddle Leaf Fig #4877',NULL,1275.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4878,'Snake Plant #4878',NULL,435.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4879,'Birds of Paradise #4879',NULL,1259.00,NULL,38,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4880,'ZZ Plant #4880',NULL,1679.00,NULL,29,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4881,'Philodendron #4881',NULL,1096.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4882,'Chinese Money Plant #4882',NULL,562.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4883,'Pothos Gold #4883',NULL,962.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4884,'Rubber Plant #4884',NULL,1311.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4885,'Calathea Orbifolia #4885',NULL,1452.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4886,'Calathea Orbifolia #4886',NULL,460.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4887,'Spider Plant #4887',NULL,675.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4888,'Boston Fern #4888',NULL,648.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4889,'Rubber Plant #4889',NULL,1585.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4890,'Spider Plant #4890',NULL,1362.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4891,'Snake Plant #4891',NULL,573.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4892,'Philodendron #4892',NULL,248.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4893,'Philodendron #4893',NULL,1415.00,NULL,45,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4894,'Monstera Deliciosa #4894',NULL,678.00,NULL,50,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4895,'Birds of Paradise #4895',NULL,1681.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4896,'Snake Plant #4896',NULL,211.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4897,'Fiddle Leaf Fig #4897',NULL,560.00,NULL,14,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4898,'ZZ Plant #4898',NULL,1117.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4899,'Chinese Money Plant #4899',NULL,1193.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4900,'Snake Plant #4900',NULL,351.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4901,'Birds of Paradise #4901',NULL,1662.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4902,'Snake Plant #4902',NULL,1512.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4903,'Aloe Vera #4903',NULL,231.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4904,'Chinese Money Plant #4904',NULL,1010.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4905,'Chinese Money Plant #4905',NULL,843.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4906,'Snake Plant #4906',NULL,1257.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4907,'ZZ Plant #4907',NULL,648.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4908,'Rubber Plant #4908',NULL,731.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4909,'Pothos Gold #4909',NULL,1683.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4910,'Chinese Money Plant #4910',NULL,988.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4911,'Birds of Paradise #4911',NULL,1090.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4912,'Calathea Orbifolia #4912',NULL,578.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4913,'Fiddle Leaf Fig #4913',NULL,924.00,NULL,41,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4914,'ZZ Plant #4914',NULL,448.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4915,'Fiddle Leaf Fig #4915',NULL,800.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4916,'Fiddle Leaf Fig #4916',NULL,1202.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4917,'ZZ Plant #4917',NULL,720.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4918,'ZZ Plant #4918',NULL,338.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4919,'Philodendron #4919',NULL,993.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4920,'ZZ Plant #4920',NULL,1287.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4921,'Calathea Orbifolia #4921',NULL,557.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4922,'Birds of Paradise #4922',NULL,886.00,NULL,40,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4923,'Spider Plant #4923',NULL,745.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4924,'Birds of Paradise #4924',NULL,1431.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4925,'Rubber Plant #4925',NULL,603.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4926,'Calathea Orbifolia #4926',NULL,1486.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4927,'Snake Plant #4927',NULL,590.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4928,'Pothos Gold #4928',NULL,372.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4929,'Lavender #4929',NULL,1238.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4930,'ZZ Plant #4930',NULL,1333.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4931,'Pothos Gold #4931',NULL,1125.00,NULL,17,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4932,'Spider Plant #4932',NULL,1491.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4933,'Pothos Gold #4933',NULL,757.00,NULL,52,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4934,'Monstera Deliciosa #4934',NULL,1127.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4935,'ZZ Plant #4935',NULL,746.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4936,'Pothos Gold #4936',NULL,446.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4937,'Monstera Deliciosa #4937',NULL,1059.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4938,'Lavender #4938',NULL,414.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4939,'Peace Lily #4939',NULL,657.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4940,'Chinese Money Plant #4940',NULL,1290.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4941,'Spider Plant #4941',NULL,1628.00,NULL,27,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4942,'Pothos Gold #4942',NULL,1139.00,NULL,43,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4943,'Peace Lily #4943',NULL,1242.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4944,'Snake Plant #4944',NULL,757.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4945,'Lavender #4945',NULL,1434.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4946,'Snake Plant #4946',NULL,1152.00,NULL,34,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4947,'Calathea Orbifolia #4947',NULL,1529.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4948,'Boston Fern #4948',NULL,855.00,NULL,56,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4949,'Philodendron #4949',NULL,1265.00,NULL,35,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4950,'Pothos Gold #4950',NULL,719.00,NULL,25,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4951,'Peace Lily #4951',NULL,984.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4952,'Birds of Paradise #4952',NULL,1512.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4953,'Philodendron #4953',NULL,637.00,NULL,19,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4954,'Lavender #4954',NULL,1460.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4955,'Pothos Gold #4955',NULL,1212.00,NULL,33,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4956,'Pothos Gold #4956',NULL,362.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4957,'Aloe Vera #4957',NULL,942.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4958,'Aloe Vera #4958',NULL,919.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4959,'Snake Plant #4959',NULL,875.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4960,'Boston Fern #4960',NULL,680.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4961,'Peace Lily #4961',NULL,437.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4962,'ZZ Plant #4962',NULL,255.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4963,'Monstera Deliciosa #4963',NULL,756.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4964,'Calathea Orbifolia #4964',NULL,1424.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4965,'Chinese Money Plant #4965',NULL,505.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4966,'Fiddle Leaf Fig #4966',NULL,571.00,NULL,51,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4967,'Lavender #4967',NULL,630.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4968,'Aloe Vera #4968',NULL,1384.00,NULL,49,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4969,'Spider Plant #4969',NULL,1335.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4970,'Monstera Deliciosa #4970',NULL,753.00,NULL,18,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4971,'Chinese Money Plant #4971',NULL,266.00,NULL,10,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4972,'Calathea Orbifolia #4972',NULL,266.00,NULL,46,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4973,'Birds of Paradise #4973',NULL,1153.00,NULL,37,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4974,'Chinese Money Plant #4974',NULL,1126.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4975,'Lavender #4975',NULL,340.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4976,'Spider Plant #4976',NULL,522.00,NULL,48,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4977,'Pothos Gold #4977',NULL,661.00,NULL,44,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4978,'Boston Fern #4978',NULL,449.00,NULL,57,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4979,'Philodendron #4979',NULL,904.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4980,'Chinese Money Plant #4980',NULL,468.00,NULL,12,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4981,'ZZ Plant #4981',NULL,1196.00,NULL,30,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4982,'Aloe Vera #4982',NULL,458.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4983,'Snake Plant #4983',NULL,1336.00,NULL,42,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4984,'Pothos Gold #4984',NULL,283.00,NULL,13,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4985,'Boston Fern #4985',NULL,503.00,NULL,23,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4986,'Fiddle Leaf Fig #4986',NULL,796.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4987,'Monstera Deliciosa #4987',NULL,1453.00,NULL,28,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4988,'Fiddle Leaf Fig #4988',NULL,1095.00,NULL,32,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4989,'Snake Plant #4989',NULL,1251.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4990,'Chinese Money Plant #4990',NULL,1109.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4991,'Fiddle Leaf Fig #4991',NULL,285.00,NULL,59,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4992,'Aloe Vera #4992',NULL,1375.00,NULL,39,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4993,'Snake Plant #4993',NULL,451.00,NULL,22,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4994,'Rubber Plant #4994',NULL,896.00,NULL,20,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(4995,'Spider Plant #4995',NULL,373.00,NULL,47,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Tropical'),
(4996,'Calathea Orbifolia #4996',NULL,888.00,NULL,31,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Fern'),
(4997,'Philodendron #4997',NULL,1129.00,NULL,53,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Succulent'),
(4998,'Snake Plant #4998',NULL,1479.00,NULL,54,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Indoor'),
(4999,'Boston Fern #4999',NULL,1159.00,NULL,36,1,'2026-04-19 21:08:22','2026-04-19 21:08:22','Flowering'),
(5000,'Boston Fern #5000',NULL,999.00,NULL,16,1,'2026-04-19 21:08:22','2026-04-27 13:56:26','Tropical'),
(5001,'Narra',NULL,299.00,NULL,48,9,'2026-04-27 08:25:00','2026-04-27 13:31:12','Tropical'),
(5002,'Sampaguita',NULL,20.00,NULL,99,13,'2026-05-06 17:05:08','2026-05-06 17:10:39','Flowering'),
(5003,'isda',NULL,10000.00,NULL,5,5,'2026-05-13 08:30:46','2026-05-13 08:31:41','Flowering');

/*Table structure for table `suppliers` */

DROP TABLE IF EXISTS `suppliers`;

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `suppliers` */

insert  into `suppliers`(`supplier_id`,`name`,`contact_number`,`email`,`address`,`created_at`,`updated_at`) values 
(1,'Supplier 1','09463508794','supplier1@mail.com','Address 1','2026-04-19 10:28:04','2026-04-19 10:28:04'),
(2,'Supplier 2','09205917700','supplier2@mail.com','Address 2','2026-04-19 10:28:04','2026-04-19 10:28:04'),
(3,'Supplier 3','09639062149','supplier3@mail.com','Address 3','2026-04-19 10:28:04','2026-04-19 10:28:04'),
(4,'Supplier 4','09577557675','supplier4@mail.com','Address 4','2026-04-19 10:28:04','2026-04-19 10:28:04'),
(5,'Supplier 5','09970601959','supplier5@mail.com','Address 5','2026-04-19 10:28:04','2026-04-19 10:28:04'),
(8,'Supplier 1','09123456789','s1@mail.com','Address 1','2026-04-19 10:29:34','2026-04-19 10:29:34'),
(9,'Supplier 2','09123456788','s2@mail.com','Address 2','2026-04-19 10:29:34','2026-04-19 10:29:34'),
(10,'Supplier 3','09123456787','s3@mail.com','Address 3','2026-04-19 10:29:34','2026-04-19 10:29:34'),
(11,'Supplier 4','09123456786','s4@mail.com','Address 4','2026-04-19 10:29:34','2026-04-19 10:29:34'),
(12,'Supplier 5','09123456785','s5@mail.com','Address 5','2026-04-19 10:29:34','2026-04-19 10:29:34'),
(13,'Gerald Paul Suriaga','09463508794','suriagageraldpaul@gmail.com','Koronadal City','2026-04-27 08:25:35','2026-04-27 08:25:35'),
(14,'KING JAY','09463508794','KING@gmail.com','Koronadal City','2026-04-27 11:20:39','2026-04-27 11:20:39');

/*Table structure for table `supplies` */

DROP TABLE IF EXISTS `supplies`;

CREATE TABLE `supplies` (
  `supply_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `supplier_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`supply_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `supplies_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `supplies` */

/*Table structure for table `users` */

DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `UserId` int(11) NOT NULL AUTO_INCREMENT,
  `Username` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `Role` varchar(50) DEFAULT 'Admin',
  `EmployeeId` int(11) NOT NULL,
  PRIMARY KEY (`UserId`),
  KEY `FK_User_Employee` (`EmployeeId`),
  CONSTRAINT `FK_User_Employee` FOREIGN KEY (`EmployeeId`) REFERENCES `employees` (`employee_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `users` */

insert  into `users`(`UserId`,`Username`,`Password`,`Role`,`EmployeeId`) values 
(1,'admin','admin123','Admin',7),
(2,'agapay','pass123','Admin',2),
(3,'gomez','pass123','Staff',4),
(4,'suriaga','pass123','Admin',1),
(5,'pareja','pass123','Staff',5),
(7,'benez','pass123','Staff',3),
(15,'sultan','pass123','Staff',11),
(17,'Firewolf','123456','Staff',13);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
