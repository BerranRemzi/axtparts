-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql205.epizy.com
-- Generation Time: Jul 05, 2026 at 03:46 PM
-- Server version: 11.4.12-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `epiz_32751203_axtparts`
--

-- --------------------------------------------------------

--
-- Table structure for table `assemblies`
--

CREATE TABLE `assemblies` (
  `assyid` int(10) UNSIGNED NOT NULL,
  `partid` int(10) UNSIGNED DEFAULT NULL,
  `assydescr` varchar(100) DEFAULT NULL,
  `assyrev` tinyint(3) UNSIGNED DEFAULT NULL,
  `assyaw` varchar(2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `assemblies`
--

INSERT INTO `assemblies` (`assyid`, `partid`, `assydescr`, `assyrev`, `assyaw`) VALUES
(3, 263, 'Arduino ISP Programmer', 0, ''),
(4, 281, 'PIC Pro Mini Development Board', 0, ''),
(5, 286, 'Led Clock and Temp Sensor', 0, ''),
(6, 300, 'AVR Fuse Reseter', 0, ''),
(7, 306, 'Timer Board ATMEGA328', 0, ''),
(8, 318, 'InoBundle 8x8', 0, '0');

-- --------------------------------------------------------

--
-- Table structure for table `boms`
--

CREATE TABLE `boms` (
  `bomid` int(10) UNSIGNED NOT NULL,
  `partid` int(10) UNSIGNED DEFAULT NULL,
  `assyid` int(10) UNSIGNED DEFAULT NULL,
  `qty` decimal(8,2) DEFAULT NULL,
  `ref` text DEFAULT NULL,
  `um` varchar(10) DEFAULT NULL,
  `alt` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `boms`
--

INSERT INTO `boms` (`bomid`, `partid`, `assyid`, `qty`, `ref`, `um`, `alt`) VALUES
(1, 48, 3, '1.00', '', 'pcs', 0),
(2, 264, 3, '4.00', '', 'pcs', 0),
(3, 265, 3, '1.00', '', 'pcs', 0),
(4, 266, 3, '4.00', '', 'pcs', 0),
(5, 267, 3, '1.00', '', 'pcs', 0),
(6, 268, 3, '1.00', '', 'pcs', 0),
(7, 269, 3, '2.00', '', 'pcs', 0),
(8, 270, 3, '2.00', '', 'pcs', 0),
(9, 271, 3, '1.00', '', 'pcs', 0),
(10, 272, 3, '1.00', '', 'pcs', 0),
(11, 51, 3, '6.00', '', 'pcs', 0),
(12, 273, 3, '1.00', '', 'pcs', 0),
(13, 274, 3, '1.00', '', 'pcs', 0),
(14, 119, 3, '5.00', '', 'pcs', 0),
(15, 121, 3, '1.00', '', 'pcs', 0),
(16, 126, 3, '2.00', '', 'pcs', 0),
(17, 275, 3, '2.00', '', 'pcs', 0),
(18, 276, 3, '1.00', '', 'pcs', 0),
(19, 277, 3, '1.00', '', 'pcs', 0),
(20, 280, 3, '1.00', '', 'pcs', 0),
(21, 282, 4, '1.00', '', 'pcs', 0),
(22, 264, 4, '2.00', '', 'pcs', 0),
(23, 270, 4, '1.00', '', 'pcs', 0),
(24, 269, 4, '1.00', '', 'pcs', 0),
(25, 110, 4, '3.00', '', 'pcs', 0),
(26, 283, 4, '1.00', '', 'pcs', 0),
(27, 284, 4, '2.00', '', 'pcs', 0),
(28, 285, 4, '2.00', '', 'pcs', 0),
(30, 282, 5, '1.00', '', 'pcs', 0),
(31, 264, 5, '3.00', '', 'pcs', 0),
(32, 108, 5, '3.00', '', 'pcs', 0),
(33, 125, 5, '3.00', '', 'pcs', 0),
(34, 138, 5, '4.00', '', 'pcs', 0),
(35, 119, 5, '1.00', '', 'pcs', 0),
(36, 126, 5, '2.00', '', 'pcs', 0),
(37, 110, 5, '4.00', '', 'pcs', 0),
(38, 117, 5, '1.00', '', 'pcs', 0),
(39, 287, 5, '8.00', '', 'pcs', 0),
(40, 289, 5, '1.00', '', 'pcs', 0),
(41, 290, 5, '4.00', '', 'pcs', 0),
(42, 79, 5, '1.00', '', 'pcs', 0),
(43, 266, 5, '2.00', '', 'pcs', 0),
(44, 164, 5, '1.00', '', 'pcs', 0),
(45, 240, 5, '1.00', '', 'pcs', 0),
(46, 291, 5, '1.00', '', 'pcs', 0),
(47, 292, 5, '1.00', '', 'pcs', 0),
(48, 293, 5, '1.00', '', 'pcs', 0),
(49, 294, 5, '1.00', '', 'pcs', 0),
(50, 295, 5, '1.00', '', 'pcs', 0),
(51, 296, 5, '4.00', '', 'pcs', 0),
(52, 297, 5, '4.00', '', 'pcs', 0),
(53, 298, 5, '1.00', '', 'pcs', 0),
(54, 49, 5, '5.00', '', 'pcs', 0),
(55, 50, 5, '5.00', '', 'pcs', 0),
(56, 51, 5, '8.00', '', 'pcs', 0),
(57, 62, 5, '3.00', '', 'pcs', 0),
(59, 299, 5, '3.00', '', 'pcs', 0),
(60, 152, 6, '1.00', '', 'pcs', 0),
(61, 301, 6, '1.00', '', 'pcs', 0),
(62, 285, 6, '1.00', '', 'pcs', 0),
(63, 108, 6, '1.00', '', 'pcs', 0),
(64, 265, 6, '5.00', '', 'pcs', 0),
(65, 79, 6, '1.00', '', 'pcs', 0),
(66, 293, 6, '4.00', '', 'pcs', 0),
(67, 51, 6, '8.00', '', 'pcs', 0),
(68, 125, 6, '1.00', '', 'pcs', 0),
(69, 121, 6, '5.00', '', 'pcs', 0),
(70, 119, 6, '5.00', '', 'pcs', 0),
(71, 167, 6, '1.00', '', 'pcs', 0),
(72, 302, 6, '1.00', '', 'pcs', 0),
(73, 303, 6, '1.00', '', 'pcs', 0),
(74, 304, 4, '1.00', '', 'pcs', 0),
(148, 291, 7, '2.00', '', 'pcs', 0),
(149, 108, 7, '5.00', '', 'pcs', 0),
(150, 107, 7, '2.00', '', 'pcs', 0),
(151, 168, 7, '4.00', '', 'pcs', 0),
(152, 79, 7, '2.00', '', 'pcs', 0),
(153, 81, 7, '1.00', '', 'pcs', 0),
(154, 48, 7, '1.00', '', 'pcs', 0),
(155, 171, 7, '2.00', '', 'pcs', 0),
(156, 167, 7, '3.00', '', 'pcs', 0),
(157, 106, 7, '5.00', '', 'pcs', 0),
(158, 103, 7, '1.00', '', 'pcs', 0),
(159, 99, 7, '1.00', '', 'pcs', 0),
(160, 277, 7, '1.00', '', 'pcs', 0),
(161, 42, 7, '1.00', '', 'pcs', 0),
(162, 85, 7, '1.00', '', 'pcs', 0),
(163, 307, 7, '1.00', '', 'pcs', 0),
(164, 308, 7, '1.00', '', 'pcs', 0),
(165, 309, 7, '3.00', '', 'pcs', 0),
(166, 310, 7, '3.00', '', 'pcs', 0),
(167, 311, 7, '3.00', '', 'pcs', 0),
(168, 312, 7, '1.00', '', 'pcs', 0),
(169, 313, 7, '2.00', '', 'pcs', 0),
(170, 314, 7, '1.00', '', 'pcb', 0),
(171, 315, 5, '1.00', '', 'pcs', 0),
(172, 316, 4, '1.00', '', 'pcs', 0),
(173, 265, 8, '2.00', '', 'pcs', 0),
(174, 264, 8, '1.00', '', 'pcs', 0),
(175, 284, 8, '1.00', '', 'pcs', 0),
(176, 270, 8, '1.00', '', 'pcs', 269),
(177, 122, 8, '2.00', '', 'pcs', 0),
(178, 112, 8, '4.00', '', 'pcs', 0),
(179, 126, 8, '2.00', '', 'pcs', 0),
(180, 121, 8, '2.00', '', 'pcs', 0),
(181, 129, 8, '2.00', '', 'pcs', 0),
(182, 110, 8, '3.00', '', 'pcs', 0),
(183, 124, 8, '1.00', '', 'pcs', 0),
(184, 119, 8, '10.00', '', 'pcs', 0),
(185, 319, 8, '1.00', '', 'pcs', 0),
(186, 266, 8, '2.00', '', 'pcs', 0),
(187, 320, 8, '1.00', '', 'pcs', 0),
(188, 268, 8, '1.00', '', 'pcs', 0),
(189, 321, 8, '1.00', '', 'pcs', 0),
(190, 322, 8, '1.00', '', 'pcs', 0);

-- --------------------------------------------------------

--
-- Table structure for table `bomvariants`
--

CREATE TABLE `bomvariants` (
  `bomvid` int(10) UNSIGNED NOT NULL,
  `variantid` int(10) UNSIGNED DEFAULT NULL,
  `bomid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `bomvariants`
--

INSERT INTO `bomvariants` (`bomvid`, `variantid`, `bomid`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 1, 6),
(7, 1, 7),
(8, 1, 8),
(9, 1, 9),
(10, 1, 10),
(11, 1, 11),
(12, 1, 12),
(13, 1, 13),
(14, 1, 14),
(15, 1, 15),
(16, 1, 16),
(17, 1, 17),
(18, 1, 18),
(19, 1, 19),
(20, 1, 20),
(21, 1, 21),
(22, 1, 22),
(23, 1, 23),
(24, 1, 24),
(25, 1, 25),
(26, 1, 26),
(27, 1, 27),
(28, 1, 28),
(30, 1, 30),
(31, 1, 31),
(32, 1, 32),
(33, 1, 33),
(34, 1, 34),
(35, 1, 35),
(36, 1, 36),
(37, 1, 37),
(38, 1, 38),
(39, 1, 39),
(40, 1, 40),
(41, 1, 41),
(42, 1, 42),
(43, 1, 43),
(44, 1, 44),
(45, 1, 45),
(46, 1, 46),
(47, 1, 47),
(48, 1, 48),
(49, 1, 49),
(50, 1, 50),
(51, 1, 51),
(52, 1, 52),
(53, 1, 53),
(54, 1, 54),
(55, 1, 55),
(56, 1, 56),
(57, 1, 57),
(59, 1, 59),
(60, 1, 60),
(61, 1, 61),
(62, 1, 62),
(63, 1, 63),
(64, 1, 64),
(65, 1, 65),
(66, 1, 66),
(67, 1, 67),
(68, 1, 68),
(69, 1, 69),
(70, 1, 70),
(71, 1, 71),
(72, 1, 72),
(73, 1, 73),
(74, 1, 74),
(148, 1, 148),
(149, 1, 149),
(150, 1, 150),
(151, 1, 151),
(152, 1, 152),
(153, 1, 153),
(154, 1, 154),
(155, 1, 155),
(156, 1, 156),
(157, 1, 157),
(158, 1, 158),
(159, 1, 159),
(160, 1, 160),
(161, 1, 161),
(162, 1, 162),
(163, 1, 163),
(164, 1, 164),
(165, 1, 165),
(166, 1, 166),
(167, 1, 167),
(168, 1, 168),
(169, 1, 169),
(170, 1, 170),
(171, 1, 171),
(172, 1, 172),
(173, 1, 173),
(174, 1, 174),
(175, 1, 175),
(176, 1, 176),
(177, 1, 177),
(178, 1, 178),
(179, 1, 179),
(180, 1, 180),
(181, 1, 181),
(182, 1, 182),
(183, 1, 183),
(184, 1, 184),
(185, 1, 185),
(186, 1, 186),
(187, 1, 187),
(188, 1, 188),
(189, 1, 189),
(190, 1, 190);

-- --------------------------------------------------------

--
-- Table structure for table `components`
--

CREATE TABLE `components` (
  `compid` int(10) UNSIGNED NOT NULL,
  `partid` int(10) UNSIGNED DEFAULT NULL,
  `mfgname` varchar(50) DEFAULT NULL,
  `mfgcode` varchar(25) DEFAULT NULL,
  `datasheet` int(10) UNSIGNED DEFAULT NULL,
  `compstateid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `compstates`
--

CREATE TABLE `compstates` (
  `compstateid` int(10) UNSIGNED NOT NULL,
  `statedescr` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `compstates`
--

INSERT INTO `compstates` (`compstateid`, `statedescr`) VALUES
(1, 'Not approved'),
(2, 'Approved - production'),
(3, 'Obsolete - pending'),
(4, 'Obsolete');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `contid` int(10) UNSIGNED NOT NULL,
  `cvid` int(10) UNSIGNED DEFAULT NULL,
  `contname` varchar(100) DEFAULT NULL,
  `contposn` varchar(50) DEFAULT NULL,
  `conttel` varchar(30) DEFAULT NULL,
  `contmob` varchar(30) DEFAULT NULL,
  `contemail` varchar(40) DEFAULT NULL,
  `contcomment` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custvend`
--

CREATE TABLE `custvend` (
  `cvid` int(10) UNSIGNED NOT NULL,
  `cvname` varchar(50) DEFAULT NULL,
  `cvaddr1` varchar(80) DEFAULT NULL,
  `cvaddr2` varchar(80) DEFAULT NULL,
  `cvcity` varchar(50) DEFAULT NULL,
  `cvstate` varchar(20) DEFAULT NULL,
  `cvpcode` varchar(20) DEFAULT NULL,
  `cvcountry` varchar(30) DEFAULT NULL,
  `cvweb` varchar(80) DEFAULT NULL,
  `cvabn` varchar(20) DEFAULT NULL,
  `cvtel` varchar(40) DEFAULT NULL,
  `cvfax` varchar(40) DEFAULT NULL,
  `cvcomment` varchar(255) DEFAULT NULL,
  `cvtype` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `datasheets`
--

CREATE TABLE `datasheets` (
  `dataid` int(10) UNSIGNED NOT NULL,
  `datasheetpath` varchar(120) DEFAULT NULL,
  `datadescr` varchar(250) DEFAULT NULL,
  `partcatid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `engdocs`
--

CREATE TABLE `engdocs` (
  `engdocid` int(10) UNSIGNED NOT NULL,
  `assyid` int(10) UNSIGNED DEFAULT NULL,
  `engdocpath` varchar(120) DEFAULT NULL,
  `engdocdescr` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fault`
--

CREATE TABLE `fault` (
  `faultid` int(10) UNSIGNED NOT NULL,
  `unitid` int(10) UNSIGNED DEFAULT NULL,
  `faultdescr` text DEFAULT NULL,
  `unitin` date DEFAULT NULL,
  `unitout` date DEFAULT NULL,
  `repairdescr` text DEFAULT NULL,
  `repairer` varchar(50) DEFAULT NULL,
  `fldrtnid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fldrtn`
--

CREATE TABLE `fldrtn` (
  `fldrtnid` int(10) UNSIGNED NOT NULL,
  `unitid` int(10) UNSIGNED DEFAULT NULL,
  `custdescr` text DEFAULT NULL,
  `allocdate` date DEFAULT NULL,
  `uranum` varchar(10) DEFAULT NULL,
  `custref` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `footprint`
--

CREATE TABLE `footprint` (
  `fprintid` int(10) UNSIGNED NOT NULL,
  `fprintdescr` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `footprint`
--

INSERT INTO `footprint` (`fprintid`, `fprintdescr`) VALUES
(1, 'DIP-4 300mil'),
(2, 'DIP-6 300mil'),
(3, 'DIP-8 300mil'),
(4, 'DIP-14 300mil'),
(5, 'DIP-14 300mil'),
(6, 'DIP-16 300mil'),
(7, 'DIP-18 300mil'),
(8, 'DIP-20 300mil'),
(9, 'DIP-24 300mil'),
(10, 'DIP-24 400mil'),
(11, 'DIP-24 600mil'),
(12, 'DIP-22 300mil'),
(13, 'DIP-28 300mil'),
(14, 'DIP-28 600mil'),
(15, 'DIP-32 600mil'),
(16, 'DIP-40 600mil'),
(17, 'SMD 0805'),
(18, 'SMD 0603'),
(19, 'SMD 1206'),
(20, 'SMD custom'),
(21, 'thru-hole custom'),
(22, 'SOIC-16'),
(23, 'SOIC-20'),
(24, 'SOIC-8'),
(25, 'SOT-223'),
(26, 'SOIC-14'),
(27, 'SOIC-18'),
(28, 'TO-92'),
(29, 'SOT-323'),
(30, 'SSOP-28'),
(31, 'SOT-23'),
(32, 'TO220');

-- --------------------------------------------------------

--
-- Table structure for table `locn`
--

CREATE TABLE `locn` (
  `locid` int(10) UNSIGNED NOT NULL,
  `locref` varchar(50) DEFAULT NULL,
  `locdescr` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `locn`
--

INSERT INTO `locn` (`locid`, `locref`, `locdescr`) VALUES
(1, 'Box-DevBoard', 'Dev board modules (legacy Arduino box)'),
(2, 'Bag-Metal', 'Metal bag (cables and loose parts)'),
(3, 'Box-Mini-1', 'Small plastic box 1'),
(4, 'Virtual-OnUse', 'Virtual: parts currently in use on a project'),
(5, 'Box-Big-1', 'Large plastic box 1 (mixed components)'),
(6, 'Tape-1206-1', 'SMD tape 1: 1206 resistors'),
(7, 'Tape-1206-2', 'SMD tape 2: 1206 resistors'),
(8, 'Tape-1206-3', 'SMD tape 3: 1206 resistors'),
(9, 'Tape-1206-Cap', 'SMD tape 4: 1206 capacitors'),
(10, 'Tape-0805-1', 'SMD tape 5: 0805 resistors'),
(11, 'Tape-0805-2', 'SMD tape 6: 0805 resistors'),
(12, 'Tape-0805-3', 'SMD tape 7: 0805 resistors'),
(13, 'Box-IC-1', 'IC box 1 (DIP packages)'),
(14, 'Box-Mini-2', 'Small plastic box 2'),
(15, 'Box-Parts-1', 'Parts box 1 (mixed thru-hole)'),
(16, 'Box-Parts-2', 'Parts box 2 (mixed thru-hole)'),
(17, 'Box-Robot', 'Robot project parts box'),
(18, 'Box-PCB-JLC', 'PCB box (JLC orders)'),
(19, 'Box-Clear-A', 'Clear plastic box A (large)'),
(20, 'Box-Clear-B', 'Clear plastic box B (large)'),
(21, 'Grid-1', 'Grid storage box 1 (dev boards)');

-- --------------------------------------------------------

--
-- Table structure for table `log`
--

CREATE TABLE `log` (
  `logid` int(10) UNSIGNED NOT NULL,
  `logtype` int(11) DEFAULT NULL,
  `logdate` datetime DEFAULT NULL,
  `uid` int(10) UNSIGNED DEFAULT NULL,
  `logmsg` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `log`
--

INSERT INTO `log` (`logid`, `logtype`, `logdate`, `uid`, `logmsg`) VALUES
(1, 1, '2018-12-10 15:10:18', 1, 'Logged in.'),
(2, 75, '2018-12-10 15:11:09', 1, 'User created: 2: berran'),
(3, 74, '2018-12-10 15:11:33', 1, 'User updated: superuser: berran'),
(4, 54, '2018-12-10 15:25:50', 1, 'Part created: NE555'),
(5, 55, '2018-12-10 15:26:04', 1, 'Part deleted: '),
(6, 54, '2018-12-10 15:26:15', 1, 'Part created: NE5552'),
(7, 55, '2018-12-10 15:26:30', 1, 'Part deleted: '),
(8, 83, '2018-12-10 15:31:59', 1, 'Location created: ÐšÐ°Ñ€Ñ‚Ð¾Ð½ÐµÐ½Ð° ÐºÑƒÑ‚Ð¸Ñ'),
(9, 54, '2018-12-10 15:32:48', 1, 'Part created: Arduino Nano'),
(10, 86, '2018-12-10 15:33:30', 1, 'Stock location 1 assigned to 3'),
(11, 54, '2018-12-10 15:35:06', 1, 'Part created: MB102 Breadboard Power Supply Module 3.3V/5V'),
(12, 86, '2018-12-10 15:35:20', 1, 'Stock location 1 assigned to 4'),
(13, 54, '2018-12-10 15:35:50', 1, 'Part created: Tiny RTC I2C Module'),
(14, 86, '2018-12-10 15:36:03', 1, 'Stock location 1 assigned to 5'),
(15, 54, '2018-12-10 15:37:19', 1, 'Part created: MT3608 2A DC-DC Step Up'),
(16, 86, '2018-12-10 15:37:31', 1, 'Stock location 1 assigned to 6'),
(17, 86, '2018-12-10 15:38:04', 1, 'Stock location 1 updated for 5'),
(18, 86, '2018-12-10 15:40:47', 1, 'Stock location 1 updated for 4'),
(19, 54, '2018-12-10 15:44:34', 1, 'Part created: STM32F103C8T6 ARM STM32 Minimum System Development'),
(20, 86, '2018-12-10 15:44:45', 1, 'Stock location 1 assigned to 7'),
(21, 54, '2018-12-10 15:45:55', 1, 'Part created: MAX6675 K-Type SPI Thermocouple Sensor Module'),
(22, 86, '2018-12-10 15:46:09', 1, 'Stock location 1 assigned to 8'),
(23, 54, '2018-12-10 15:49:08', 1, 'Part created: Nodemcu v3.2 AMICA ESP8266 WiFi Module'),
(24, 86, '2018-12-10 15:49:24', 1, 'Stock location 1 assigned to 9'),
(25, 54, '2018-12-10 15:51:36', 1, 'Part created: 433 Mhz HC-12 Arduino Board Wireless'),
(26, 86, '2018-12-10 15:51:46', 1, 'Stock location 1 assigned to 10'),
(27, 54, '2018-12-10 15:53:25', 1, 'Part created: Ultrasonic Module HC-SR04'),
(28, 86, '2018-12-10 15:53:32', 1, 'Stock location 1 assigned to 11'),
(29, 54, '2018-12-10 15:54:32', 1, 'Part created: Ultrasonic Module HC-SR04 + Bracket'),
(30, 86, '2018-12-10 15:54:43', 1, 'Stock location 1 assigned to 12'),
(31, 54, '2018-12-10 15:55:28', 1, 'Part created: Ultrasonic Module VS-015 + Bracket'),
(32, 86, '2018-12-10 15:55:50', 1, 'Stock location 1 assigned to 13'),
(33, 53, '2018-12-10 15:55:57', 1, 'Part updated: Ultrasonic Module US-015 + Bracket'),
(34, 54, '2018-12-10 15:57:16', 1, 'Part created: 5A DC-DC Adjustable Step-down Module XL4005'),
(35, 86, '2018-12-10 15:57:24', 1, 'Stock location 1 assigned to 14'),
(36, 54, '2018-12-10 15:59:51', 1, 'Part created: 0BF9 433Mhz Wireless RF Transmitter + Receiver'),
(37, 86, '2018-12-10 15:59:57', 1, 'Stock location 1 assigned to 15'),
(38, 54, '2018-12-10 16:01:30', 1, 'Part created: Bluetooth Module HC-05 SMT'),
(39, 86, '2018-12-10 16:01:40', 1, 'Stock location 1 assigned to 16'),
(40, 54, '2018-12-10 16:02:30', 1, 'Part created: ESP8266 WiFi Module SMD'),
(41, 86, '2018-12-10 16:02:38', 1, 'Stock location 1 assigned to 17'),
(42, 54, '2018-12-10 16:03:02', 1, 'Part created: ESP8266 WiFi Module THT'),
(43, 86, '2018-12-10 16:03:08', 1, 'Stock location 1 assigned to 18'),
(44, 54, '2018-12-10 16:06:55', 1, 'Part created: 0.96\'\' OLED Module 128X64 LCD Display I2C'),
(45, 86, '2018-12-10 16:07:10', 1, 'Stock location 1 assigned to 19'),
(46, 54, '2018-12-10 16:07:49', 1, 'Part created: USB to TTL Converter PL2303'),
(47, 86, '2018-12-10 16:07:56', 1, 'Stock location 1 assigned to 20'),
(48, 54, '2018-12-10 16:08:51', 1, 'Part created: MAX7219 8x8 LED Matrix Module'),
(49, 86, '2018-12-10 16:08:59', 1, 'Stock location 1 assigned to 21'),
(50, 54, '2018-12-10 16:09:50', 1, 'Part created: ULN2003 Stepper Driver'),
(51, 86, '2018-12-10 16:09:57', 1, 'Stock location 1 assigned to 22'),
(52, 54, '2018-12-10 16:10:43', 1, 'Part created: Arduino Uno Clone'),
(53, 86, '2018-12-10 16:10:51', 1, 'Stock location 1 assigned to 23'),
(54, 54, '2018-12-10 16:12:19', 1, 'Part created: Arduino Uno Ethernet Shield V1.1 No SD'),
(55, 86, '2018-12-10 16:12:25', 1, 'Stock location 1 assigned to 24'),
(56, 54, '2018-12-10 16:13:15', 1, 'Part created: Motor Drive Shield L293D For Arduino Uno'),
(57, 86, '2018-12-10 16:13:22', 1, 'Stock location 1 assigned to 25'),
(58, 54, '2018-12-10 16:13:50', 1, 'Part created: PicKit3 Programmer'),
(59, 83, '2018-12-10 16:14:22', 1, 'Location created: ÐœÐµÑ‚Ð°Ð»Ð½Ð° ÐºÑƒÑ‚Ð¸Ñ'),
(60, 86, '2018-12-10 16:14:30', 1, 'Stock location 2 assigned to 26'),
(61, 54, '2018-12-10 16:16:08', 1, 'Part created: 5V 7-12V Mini MP3 Player Module with USB+IR Remote Controller'),
(62, 86, '2018-12-10 16:16:16', 1, 'Stock location 1 assigned to 27'),
(63, 54, '2018-12-10 16:17:12', 1, 'Part created: MiNi ENC28J60 Ethernet LAN Network Module SPI'),
(64, 86, '2018-12-10 16:17:18', 1, 'Stock location 1 assigned to 28'),
(65, 54, '2018-12-10 16:19:03', 1, 'Part created: 5-12V LED 3528 5050 Strip String Light Dimmer'),
(66, 86, '2018-12-10 16:19:10', 1, 'Stock location 1 assigned to 29'),
(67, 54, '2018-12-10 16:20:18', 1, 'Part created: 100K ohm 3950 1% NTC Thermistor With Cable'),
(68, 86, '2018-12-10 16:20:26', 1, 'Stock location 1 assigned to 30'),
(69, 54, '2018-12-10 16:21:43', 1, 'Part created: IDC10 Male to Male Cable 15cm'),
(70, 86, '2018-12-10 16:21:52', 1, 'Stock location 2 assigned to 31'),
(71, 54, '2018-12-10 16:23:36', 1, 'Part created: TCRT5000 Optocoupler'),
(72, 53, '2018-12-10 16:24:43', 1, 'Part updated: TCRT5000 Optocoupler'),
(73, 86, '2018-12-10 16:25:00', 1, 'Stock location 1 assigned to 32'),
(74, 86, '2018-12-10 16:39:47', 1, 'Stock location 1 updated for 14'),
(75, 1, '2018-12-11 05:41:44', 1, 'Logged in.'),
(76, 1, '2018-12-11 12:50:37', 1, 'Logged in.'),
(77, 86, '2018-12-11 12:51:54', 1, 'Stock location 1 updated for 3'),
(78, 54, '2018-12-11 12:53:04', 1, 'Part created: Arduino Nano PCB'),
(79, 86, '2018-12-11 12:53:27', 1, 'Stock location 1 assigned to 33'),
(80, 54, '2018-12-11 12:54:39', 1, 'Part created: Arduino Pro Mini'),
(81, 86, '2018-12-11 12:54:47', 1, 'Stock location 1 assigned to 34'),
(82, 54, '2018-12-11 12:56:17', 1, 'Part created: MT8870 DTMF Decoder Module'),
(83, 86, '2018-12-11 12:56:25', 1, 'Stock location 1 assigned to 35'),
(84, 54, '2018-12-11 12:57:40', 1, 'Part created: A4988 Stepper Motor Driver Module'),
(85, 86, '2018-12-11 12:57:52', 1, 'Stock location 1 assigned to 36'),
(86, 54, '2018-12-11 13:01:05', 1, 'Part created: ACS712 Current Sensor Module'),
(87, 86, '2018-12-11 13:01:20', 1, 'Stock location 1 assigned to 37'),
(88, 54, '2018-12-11 13:07:37', 1, 'Part created: HS02 Connector'),
(89, 86, '2018-12-11 13:07:53', 1, 'Stock location 1 assigned to 38'),
(90, 54, '2018-12-11 13:08:50', 1, 'Part created: WS02S 2.5mm 2P'),
(91, 86, '2018-12-11 13:09:04', 1, 'Stock location 1 assigned to 39'),
(92, 53, '2018-12-11 13:09:29', 1, 'Part updated: WS02S 2.5mm 2P'),
(93, 1, '2018-12-11 13:14:22', 1, 'Logged in.'),
(94, 53, '2018-12-11 13:14:56', 1, 'Part updated: IDC10 Male to Male Cable 15-25cm'),
(95, 86, '2018-12-11 13:15:02', 1, 'Stock location 2 updated for 31'),
(96, 86, '2018-12-11 13:15:58', 1, 'Stock location 1 updated for 36'),
(97, 54, '2018-12-11 13:17:09', 1, 'Part created: Arduino Uno LCD Keypad Shield'),
(98, 86, '2018-12-11 13:17:17', 1, 'Stock location 1 assigned to 40'),
(99, 54, '2018-12-11 13:21:53', 1, 'Part created: L9110 Dual-Channel H-Bridge Motor Driver Module'),
(100, 86, '2018-12-11 13:22:04', 1, 'Stock location 1 assigned to 41'),
(101, 54, '2018-12-11 13:29:45', 1, 'Part created: Isolated Power Supply AC-DC 12V 0.35A'),
(102, 86, '2018-12-11 13:29:57', 1, 'Stock location 1 assigned to 42'),
(103, 54, '2018-12-11 13:30:29', 1, 'Part created: USB to RS485 CH340G Chinese'),
(104, 86, '2018-12-11 13:30:37', 1, 'Stock location 1 assigned to 43'),
(105, 54, '2018-12-11 13:32:31', 1, 'Part created: LCD 20x4 Character HD44780'),
(106, 86, '2018-12-11 13:32:39', 1, 'Stock location 1 assigned to 44'),
(107, 54, '2018-12-11 13:33:19', 1, 'Part created: Serial I2C LCD Display Adapter'),
(108, 86, '2018-12-11 13:33:25', 1, 'Stock location 1 assigned to 45'),
(109, 54, '2018-12-11 13:35:33', 1, 'Part created: Battery 18650 3.7V'),
(110, 86, '2018-12-11 13:35:51', 1, 'Stock location 1 assigned to 46'),
(111, 83, '2018-12-11 13:38:04', 1, 'Location created: ÐŸÐ»Ð°ÑÑ‚Ð¼Ð°ÑÐ¾Ð²Ð° ÐºÑƒÑ‚Ð¸Ñ'),
(112, 86, '2018-12-11 13:38:24', 1, 'Stock location 3 assigned to 46'),
(113, 86, '2018-12-11 13:38:31', 1, 'Stock location 1 updated for 46'),
(114, 86, '2018-12-11 13:39:22', 1, 'Stock location 3 updated for 46'),
(115, 86, '2018-12-11 13:39:28', 1, 'Stock location 3 updated for 46'),
(116, 83, '2018-12-11 13:40:22', 1, 'Location created: Ð˜Ð·Ð¿Ð¾Ð»Ð·Ð²Ð° ÑÐµ Ð·Ð° Ð°ÐºÑ‚ÑƒÐ°Ð»ÐµÐ½ Ð¿Ñ€Ð¾ÐµÐºÑ‚'),
(117, 86, '2018-12-11 13:40:32', 1, 'Stock location 4 assigned to 46'),
(118, 54, '2018-12-11 13:41:34', 1, 'Part created: Buzzer 12mm Internal Oscilator'),
(119, 83, '2018-12-11 13:42:44', 1, 'Location created: ÐŸÐ»Ð°ÑÑ‚Ð¼Ð°ÑÐ¾Ð²Ð° ÐºÑƒÑ‚Ð¸Ñ'),
(120, 86, '2018-12-11 13:43:20', 1, 'Stock location 5 assigned to 47'),
(121, 54, '2018-12-11 13:44:22', 1, 'Part created: IDC10 Conenctor'),
(122, 86, '2018-12-11 13:44:32', 1, 'Stock location 5 assigned to 48'),
(123, 86, '2018-12-11 13:45:17', 1, 'Stock location 5 updated for 39'),
(124, 86, '2018-12-11 13:45:29', 1, 'Stock location 5 updated for 38'),
(125, 54, '2018-12-11 13:48:16', 1, 'Part created: WF2S 2.54mm 2P 3A/250V'),
(126, 86, '2018-12-11 13:48:31', 1, 'Stock location 5 assigned to 49'),
(127, 84, '2018-12-11 13:49:00', 1, 'Location updated: ÐŸÐ»Ð°ÑÑ‚Ð¼Ð°ÑÐ¾Ð²Ð° ÐºÑƒÑ‚Ð¸Ñ Ð‘Ð°Ñ‚ÐµÑ€Ð¸Ð¸'),
(128, 54, '2018-12-11 13:52:15', 1, 'Part created: HU2 2.54mm 2P 3A/250V'),
(129, 86, '2018-12-11 13:52:38', 1, 'Stock location 5 assigned to 50'),
(130, 86, '2018-12-11 13:54:18', 1, 'Stock location 5 updated for 50'),
(131, 86, '2018-12-11 13:54:49', 1, 'Stock location 5 updated for 49'),
(132, 53, '2018-12-11 13:55:19', 1, 'Part updated: WF2S 2.54mm 2P Male'),
(133, 53, '2018-12-11 13:55:33', 1, 'Part updated: HU2 2.54mm 2P Female'),
(134, 53, '2018-12-11 13:55:43', 1, 'Part updated: IDC10 Conenctor Male'),
(135, 54, '2018-12-11 13:58:43', 1, 'Part created: 1x40 Pin Header 2.54mm'),
(136, 53, '2018-12-11 13:59:07', 1, 'Part updated: 1xPin Header 2.54mm'),
(137, 54, '2018-12-11 14:00:20', 1, 'Part created: WF2S 2.54mm 10P Male'),
(138, 53, '2018-12-11 14:00:34', 1, 'Part updated: WF10S 2.54mm 10P Male'),
(139, 86, '2018-12-11 14:00:46', 1, 'Stock location 5 assigned to 52'),
(140, 54, '2018-12-11 14:01:18', 1, 'Part created: HU10 2.54mm 10P Female'),
(141, 86, '2018-12-11 14:01:31', 1, 'Stock location 5 assigned to 53'),
(142, 86, '2018-12-11 14:02:40', 1, 'Stock location 5 assigned to 51'),
(143, 86, '2018-12-11 14:03:12', 1, 'Stock location 5 assigned to 51'),
(144, 86, '2018-12-11 14:03:45', 1, 'Stock location 5 assigned to 51'),
(145, 86, '2018-12-11 14:04:21', 1, 'Stock location 5 assigned to 51'),
(146, 86, '2018-12-11 14:04:37', 1, 'Stock location 5 assigned to 51'),
(147, 54, '2018-12-11 14:05:43', 1, 'Part created: 1xPin Header 2.54mm Right Angle'),
(148, 86, '2018-12-11 14:06:16', 1, 'Stock location 5 assigned to 54'),
(149, 86, '2018-12-11 14:06:36', 1, 'Stock location 5 assigned to 54'),
(150, 86, '2018-12-11 14:06:52', 1, 'Stock location 1 assigned to 54'),
(151, 86, '2018-12-11 14:07:15', 1, 'Stock location 5 assigned to 54'),
(152, 54, '2018-12-11 14:07:40', 1, 'Part created: 2xPin Header 2.54mm'),
(153, 86, '2018-12-11 14:07:53', 1, 'Stock location 5 assigned to 55'),
(154, 86, '2018-12-11 14:12:08', 1, 'Stock location 5 updated for 48'),
(155, 54, '2018-12-11 14:13:13', 1, 'Part created: IDC10 Conenctor Female'),
(156, 86, '2018-12-11 14:13:43', 1, 'Stock location 1 assigned to 56'),
(157, 86, '2018-12-11 14:13:59', 1, 'Stock location 5 updated for 56'),
(158, 54, '2018-12-11 14:18:06', 1, 'Part created: DU06 2.00mm 6P Female'),
(159, 54, '2018-12-11 14:19:20', 1, 'Part created: DW06S 2.00mm 6P Male'),
(160, 86, '2018-12-11 14:19:40', 1, 'Stock location 5 assigned to 58'),
(161, 86, '2018-12-11 14:21:26', 1, 'Stock location 5 assigned to 57'),
(162, 86, '2018-12-11 14:22:17', 1, 'Stock location 5 updated for 57'),
(163, 54, '2018-12-11 14:23:21', 1, 'Part created: 40W 3D Printer Heater'),
(164, 86, '2018-12-11 14:23:30', 1, 'Stock location 1 assigned to 59'),
(165, 54, '2018-12-11 14:31:28', 1, 'Part created: PNB Connector 14mm Metal'),
(166, 86, '2018-12-11 14:32:59', 1, 'Stock location 5 assigned to 60'),
(167, 86, '2018-12-11 14:56:21', 1, 'Stock location 5 updated for 53'),
(168, 86, '2018-12-11 14:59:33', 1, 'Stock location 5 updated for 49'),
(169, 54, '2018-12-11 15:03:39', 1, 'Part created: WF6S 2.54mm 6P Male'),
(170, 86, '2018-12-11 15:04:21', 1, 'Stock location 1 assigned to 61'),
(171, 53, '2018-12-11 15:04:47', 1, 'Part updated: WF5S 2.54mm 5P Male'),
(172, 53, '2018-12-11 15:05:16', 1, 'Part updated: HU5 2.54mm 5P Female'),
(173, 54, '2018-12-11 15:06:11', 1, 'Part created: WF3S 2.54mm 3P Male'),
(174, 86, '2018-12-11 15:06:24', 1, 'Stock location 1 assigned to 62'),
(175, 86, '2018-12-11 15:06:31', 1, 'Stock location 5 updated for 62'),
(176, 86, '2018-12-11 15:06:41', 1, 'Stock location 5 updated for 61'),
(177, 54, '2018-12-11 15:07:28', 1, 'Part created: WF4S 2.54mm 4P Male'),
(178, 86, '2018-12-11 15:07:42', 1, 'Stock location 5 assigned to 63'),
(179, 54, '2018-12-11 15:11:36', 1, 'Part created: 1xPin Header 2.54mm Female'),
(180, 86, '2018-12-11 15:11:50', 1, 'Stock location 5 assigned to 64'),
(181, 86, '2018-12-11 15:18:44', 1, 'Stock location 5 updated for 64'),
(182, 54, '2018-12-11 15:21:08', 1, 'Part created: 7805 TO220'),
(183, 86, '2018-12-11 15:21:23', 1, 'Stock location 5 assigned to 65'),
(184, 54, '2018-12-11 15:23:24', 1, 'Part created: 5mm RED Led'),
(185, 53, '2018-12-11 15:23:49', 1, 'Part updated: LED 5mm Red'),
(186, 86, '2018-12-11 15:26:01', 1, 'Stock location 5 assigned to 66'),
(187, 86, '2018-12-11 15:27:40', 1, 'Stock location 5 updated for 65'),
(188, 54, '2018-12-11 15:28:33', 1, 'Part created: LM317 TO220'),
(189, 86, '2018-12-11 15:28:43', 1, 'Stock location 5 assigned to 67'),
(190, 54, '2018-12-11 15:32:45', 1, 'Part created: L297 DIP20'),
(191, 86, '2018-12-11 15:32:55', 1, 'Stock location 5 assigned to 68'),
(192, 54, '2018-12-11 15:34:50', 1, 'Part created: 2P4M THYRISTOR 400V 2A TO202'),
(193, 86, '2018-12-11 15:35:07', 1, 'Stock location 5 assigned to 69'),
(194, 54, '2018-12-11 15:38:26', 1, 'Part created: BC557 TO92'),
(195, 53, '2018-12-11 15:38:47', 1, 'Part updated: BC557 TO92 45V 100mA'),
(196, 86, '2018-12-11 15:40:55', 1, 'Stock location 5 assigned to 70'),
(197, 53, '2018-12-11 15:41:20', 1, 'Part updated: BC557 TO92 PNP 45V 100mA'),
(198, 54, '2018-12-11 15:42:26', 1, 'Part created: BC337 NPN'),
(199, 86, '2018-12-11 15:42:37', 1, 'Stock location 5 assigned to 71'),
(200, 53, '2018-12-11 15:43:28', 1, 'Part updated: BC337 TO92 NPN 45V 500mA'),
(201, 54, '2018-12-11 15:43:42', 1, 'Part created: M3 Bolt'),
(202, 53, '2018-12-11 15:44:02', 1, 'Part updated: M3 Nut'),
(203, 86, '2018-12-11 15:44:11', 1, 'Stock location 5 assigned to 72'),
(204, 54, '2018-12-11 15:47:57', 1, 'Part created: WB-102 Solderless Breadboard'),
(205, 86, '2018-12-11 15:48:11', 1, 'Stock location 2 assigned to 73'),
(206, 54, '2018-12-11 15:49:37', 1, 'Part created: Solderless Breadboard Jumpers'),
(207, 86, '2018-12-11 15:49:45', 1, 'Stock location 2 assigned to 74'),
(208, 54, '2018-12-11 16:05:51', 1, 'Part created: BC546 NPN 80V 100mA'),
(209, 86, '2018-12-11 16:06:18', 1, 'Stock location 5 assigned to 75'),
(210, 54, '2018-12-11 16:06:59', 1, 'Part created: LED 5mm White'),
(211, 86, '2018-12-11 16:07:09', 1, 'Stock location 5 assigned to 76'),
(212, 54, '2018-12-11 16:08:48', 1, 'Part created: BC547 NPN 50V 100mA'),
(213, 86, '2018-12-11 16:09:21', 1, 'Stock location 5 assigned to 77'),
(214, 54, '2018-12-11 16:10:37', 1, 'Part created: LED 5x5mm Piranha White'),
(215, 86, '2018-12-11 16:10:47', 1, 'Stock location 5 assigned to 78'),
(216, 54, '2018-12-11 16:11:46', 1, 'Part created: LED 3mm Red'),
(217, 86, '2018-12-11 16:11:57', 1, 'Stock location 5 assigned to 79'),
(218, 86, '2018-12-11 16:13:28', 1, 'Stock location 5 updated for 77'),
(219, 54, '2018-12-11 16:14:00', 1, 'Part created: LED 3mm White'),
(220, 86, '2018-12-11 16:14:10', 1, 'Stock location 5 assigned to 80'),
(221, 54, '2018-12-11 16:14:31', 1, 'Part created: LED 3mm Yellow'),
(222, 86, '2018-12-11 16:14:40', 1, 'Stock location 5 assigned to 81'),
(223, 86, '2018-12-11 16:17:52', 1, 'Stock location 5 assigned to 71'),
(224, 54, '2018-12-11 16:20:30', 1, 'Part created: Jumper 2P 2.54mm'),
(225, 86, '2018-12-11 16:20:40', 1, 'Stock location 5 assigned to 82'),
(226, 86, '2018-12-11 16:23:04', 1, 'Stock location 5 assigned to 55'),
(227, 54, '2018-12-11 16:24:30', 1, 'Part created: LM35 TO35'),
(228, 53, '2018-12-11 16:24:40', 1, 'Part updated: LM35 TO92'),
(229, 86, '2018-12-11 16:24:50', 1, 'Stock location 5 assigned to 83'),
(230, 86, '2018-12-11 16:25:19', 1, 'Stock location 2 updated for 72'),
(231, 54, '2018-12-11 16:26:47', 1, 'Part created: HGTG12N60A4D TO247 IGBT 600V 54A 167W'),
(232, 86, '2018-12-11 16:27:11', 1, 'Stock location 5 assigned to 84'),
(233, 54, '2018-12-11 16:30:23', 1, 'Part created: 16MHz Oscilator'),
(234, 54, '2018-12-11 16:30:40', 1, 'Part created: 4MHz Oscillator'),
(235, 86, '2018-12-11 16:30:58', 1, 'Stock location 5 assigned to 85'),
(236, 86, '2018-12-11 16:31:08', 1, 'Stock location 5 assigned to 86'),
(237, 54, '2018-12-11 16:31:45', 1, 'Part created: 3.58MHz Oscillator'),
(238, 86, '2018-12-11 16:32:11', 1, 'Stock location 5 assigned to 87'),
(239, 54, '2018-12-11 16:34:18', 1, 'Part created: IRFZ44N N-MOS 55V 49A 94W 0.0175R'),
(240, 86, '2018-12-11 16:34:31', 1, 'Stock location 5 assigned to 88'),
(241, 54, '2018-12-11 16:36:07', 1, 'Part created: Universal PCB 130x60mm'),
(242, 86, '2018-12-11 16:36:16', 1, 'Stock location 5 assigned to 89'),
(243, 54, '2018-12-11 16:36:43', 1, 'Part created: Universal PCB 90x60mm'),
(244, 86, '2018-12-11 16:36:53', 1, 'Stock location 5 assigned to 90'),
(245, 86, '2018-12-11 16:37:05', 1, 'Stock location 2 updated for 90'),
(246, 86, '2018-12-11 16:37:14', 1, 'Stock location 2 updated for 89'),
(247, 54, '2018-12-11 16:38:04', 1, 'Part created: M3x20 Bolt'),
(248, 86, '2018-12-11 16:41:33', 1, 'Stock location 2 assigned to 91'),
(249, 54, '2018-12-11 16:43:25', 1, 'Part created: M3x10 Bolt'),
(250, 86, '2018-12-11 16:43:54', 1, 'Stock location 5 assigned to 92'),
(251, 86, '2018-12-11 16:56:58', 1, 'Stock location 5 updated for 66'),
(252, 86, '2018-12-11 16:57:35', 1, 'Stock location 5 assigned to 55'),
(253, 54, '2018-12-11 17:03:40', 1, 'Part created: 330uF 200V Electrolytic Cap'),
(254, 86, '2018-12-11 17:03:57', 1, 'Stock location 2 assigned to 93'),
(255, 54, '2018-12-11 17:04:12', 1, 'Part created: 470uF 200V Electrolytic Cap'),
(256, 86, '2018-12-11 17:04:21', 1, 'Stock location 2 assigned to 94'),
(257, 54, '2018-12-11 17:05:40', 1, 'Part created: 2200uF 35V Electrolytic Cap'),
(258, 86, '2018-12-11 17:05:53', 1, 'Stock location 1 assigned to 95'),
(259, 86, '2018-12-11 17:05:58', 1, 'Stock location 2 updated for 95'),
(260, 54, '2018-12-11 17:06:24', 1, 'Part created: 3300uF 35V Electrolytic Cap'),
(261, 86, '2018-12-11 17:06:32', 1, 'Stock location 2 assigned to 96'),
(262, 53, '2018-12-11 17:06:38', 1, 'Part updated: 3300uF 35V Electrolytic Cap'),
(263, 53, '2018-12-11 17:06:46', 1, 'Part updated: 2200uF 35V Electrolytic Cap'),
(264, 54, '2018-12-11 17:07:53', 1, 'Part created: 2200uF 16V Electrolytic Cap'),
(265, 86, '2018-12-11 17:08:02', 1, 'Stock location 2 assigned to 97'),
(266, 54, '2018-12-11 17:12:14', 1, 'Part created: BTB16-800BW 16A 800V Triac'),
(267, 86, '2018-12-11 17:12:25', 1, 'Stock location 5 assigned to 98'),
(268, 1, '2018-12-14 11:31:02', 1, 'Logged in.'),
(269, 74, '2018-12-14 11:31:57', 1, 'User updated: berranremzi: berran'),
(270, 75, '2018-12-14 11:34:02', 1, 'User created: Gulcan: Gulcan'),
(271, 74, '2018-12-14 11:37:28', 1, 'User updated: Gul: Gulcan'),
(272, 88, '2018-12-14 11:40:11', 1, 'Role created: Modernator'),
(273, 1, '2018-12-14 11:41:56', 1, 'Logged in.'),
(274, 86, '2018-12-14 11:43:45', 1, 'Stock location 1 assigned to 92'),
(275, 86, '2018-12-14 11:45:45', 1, 'Stock location 5 updated for 92'),
(276, 86, '2018-12-14 11:46:17', 1, 'Stock location 5 updated for 92'),
(277, 87, '2018-12-14 11:46:28', 1, 'Stock deleted: 109'),
(278, 2, '2018-12-14 11:47:23', 1, 'Logged out.'),
(279, 1, '2018-12-14 11:49:32', 1, 'Logged in.'),
(280, 74, '2018-12-14 11:52:05', 1, 'User updated: berranremzi: berran'),
(281, 2, '2018-12-14 11:52:09', 1, 'Logged out.'),
(282, 1, '2018-12-15 14:23:49', 1, 'Logged in.'),
(283, 54, '2018-12-15 14:24:43', 1, 'Part created: 330R 1206'),
(284, 83, '2018-12-15 14:26:43', 1, 'Location created: 1206 Footprint'),
(285, 86, '2018-12-15 14:27:06', 1, 'Stock location 6 assigned to 99'),
(286, 54, '2018-12-15 14:28:27', 1, 'Part created: 220R 1206'),
(287, 86, '2018-12-15 14:28:38', 1, 'Stock location 6 assigned to 100'),
(288, 54, '2018-12-15 14:29:41', 1, 'Part created: 100R 1206'),
(289, 86, '2018-12-15 14:30:17', 1, 'Stock location 6 assigned to 101'),
(290, 54, '2018-12-15 14:31:56', 1, 'Part created: 100K 1206'),
(291, 86, '2018-12-15 14:32:04', 1, 'Stock location 6 assigned to 102'),
(292, 54, '2018-12-15 14:40:17', 1, 'Part created: 10K 1206'),
(293, 83, '2018-12-15 14:40:50', 1, 'Location created: 1206'),
(294, 86, '2018-12-15 14:41:05', 1, 'Stock location 7 assigned to 103'),
(295, 54, '2018-12-15 14:44:31', 1, 'Part created: 5.6K 1206'),
(296, 86, '2018-12-15 14:44:59', 1, 'Stock location 7 assigned to 104'),
(297, 54, '2018-12-15 14:47:28', 1, 'Part created: 1K 1206'),
(298, 86, '2018-12-15 14:47:39', 1, 'Stock location 7 assigned to 105'),
(299, 54, '2018-12-15 14:52:19', 1, 'Part created: 2K 1206'),
(300, 83, '2018-12-15 14:52:49', 1, 'Location created: 1206 Footprint'),
(301, 86, '2018-12-15 14:53:03', 1, 'Stock location 8 assigned to 106'),
(302, 54, '2018-12-15 14:56:17', 1, 'Part created: 22p 1206'),
(303, 83, '2018-12-15 14:57:34', 1, 'Location created: 1206 Capacitor'),
(304, 86, '2018-12-15 14:57:44', 1, 'Stock location 9 assigned to 107'),
(305, 86, '2018-12-15 14:59:08', 1, 'Stock location 9 updated for 107'),
(306, 54, '2018-12-15 15:06:24', 1, 'Part created: 100n 1206'),
(307, 86, '2018-12-15 15:07:19', 1, 'Stock location 9 assigned to 108'),
(308, 54, '2018-12-15 15:15:58', 1, 'Part created: RFID RC522 Module 13.56Mhz + Key + Card'),
(309, 86, '2018-12-15 15:16:19', 1, 'Stock location 1 assigned to 109'),
(310, 54, '2018-12-15 15:20:22', 1, 'Part created: 10K 0805'),
(311, 83, '2018-12-15 15:21:16', 1, 'Location created: '),
(312, 86, '2018-12-15 15:21:25', 1, 'Stock location 10 assigned to 110'),
(313, 54, '2018-12-15 15:21:46', 1, 'Part created: 1M 0805'),
(314, 86, '2018-12-15 15:21:59', 1, 'Stock location 10 assigned to 111'),
(315, 54, '2018-12-15 15:37:41', 1, 'Part created: 2.2K 0805'),
(316, 86, '2018-12-15 15:37:52', 1, 'Stock location 10 assigned to 112'),
(317, 54, '2018-12-15 15:38:57', 1, 'Part created: 750K 0805'),
(318, 86, '2018-12-15 15:40:51', 1, 'Stock location 10 assigned to 113'),
(319, 54, '2018-12-15 15:41:17', 1, 'Part created: 75K 0805'),
(320, 86, '2018-12-15 15:41:27', 1, 'Stock location 10 assigned to 114'),
(321, 54, '2018-12-15 15:42:59', 1, 'Part created: 750R 0805'),
(322, 86, '2018-12-15 15:43:09', 1, 'Stock location 10 assigned to 115'),
(323, 54, '2018-12-15 16:07:25', 1, 'Part created: 10R 0805'),
(324, 86, '2018-12-15 16:07:37', 1, 'Stock location 10 assigned to 116'),
(325, 87, '2018-12-15 16:08:04', 1, 'Stock deleted: 127'),
(326, 55, '2018-12-15 16:10:27', 1, 'Part deleted: '),
(327, 54, '2018-12-15 16:10:46', 1, 'Part created: 47R 0805'),
(328, 83, '2018-12-15 16:11:07', 1, 'Location created: '),
(329, 86, '2018-12-15 16:11:34', 1, 'Stock location 11 assigned to 117'),
(330, 54, '2018-12-15 16:11:50', 1, 'Part created: 47K 0805'),
(331, 86, '2018-12-15 16:12:00', 1, 'Stock location 11 assigned to 118'),
(332, 54, '2018-12-15 16:12:56', 1, 'Part created: 470R'),
(333, 53, '2018-12-15 16:13:05', 1, 'Part updated: 470R'),
(334, 86, '2018-12-15 16:13:12', 1, 'Stock location 11 assigned to 119'),
(335, 53, '2018-12-15 16:13:24', 1, 'Part updated: 470R 0805'),
(336, 54, '2018-12-15 16:13:50', 1, 'Part created: 470K 0805'),
(337, 86, '2018-12-15 16:14:19', 1, 'Stock location 11 assigned to 120'),
(338, 54, '2018-12-15 16:14:47', 1, 'Part created: 4.7K 0805'),
(339, 86, '2018-12-15 16:15:00', 1, 'Stock location 11 assigned to 121'),
(340, 53, '2018-12-15 16:15:11', 1, 'Part updated: 47K 0805'),
(341, 54, '2018-12-15 16:15:51', 1, 'Part created: 22R 0805'),
(342, 86, '2018-12-15 16:15:59', 1, 'Stock location 11 assigned to 122'),
(343, 54, '2018-12-15 16:16:25', 1, 'Part created: 220R 0805'),
(344, 86, '2018-12-15 16:16:36', 1, 'Stock location 11 assigned to 123'),
(345, 54, '2018-12-15 16:17:24', 1, 'Part created: 22K 0805'),
(346, 86, '2018-12-15 16:18:12', 1, 'Stock location 11 assigned to 124'),
(347, 54, '2018-12-15 18:24:25', 1, 'Part created: 0R 0805'),
(348, 83, '2018-12-15 18:24:36', 1, 'Location created: '),
(349, 86, '2018-12-15 18:24:47', 1, 'Stock location 12 assigned to 125'),
(350, 54, '2018-12-15 18:25:11', 1, 'Part created: 1K 0805'),
(351, 86, '2018-12-15 18:25:19', 1, 'Stock location 12 assigned to 126'),
(352, 54, '2018-12-15 18:25:39', 1, 'Part created: 100K'),
(353, 86, '2018-12-15 18:25:52', 1, 'Stock location 12 assigned to 127'),
(354, 53, '2018-12-15 18:26:01', 1, 'Part updated: 100K 0805'),
(355, 54, '2018-12-15 18:26:29', 1, 'Part created: 220K 0805'),
(356, 86, '2018-12-15 18:26:37', 1, 'Stock location 12 assigned to 128'),
(357, 54, '2018-12-15 18:26:56', 1, 'Part created: 6.8K 0805'),
(358, 86, '2018-12-15 18:27:06', 1, 'Stock location 12 assigned to 129'),
(359, 54, '2018-12-16 04:39:56', 1, 'Part created: ULN2003'),
(360, 83, '2018-12-16 04:41:03', 1, 'Location created: '),
(361, 86, '2018-12-16 04:41:14', 1, 'Stock location 13 assigned to 130'),
(362, 54, '2018-12-16 04:43:36', 1, 'Part created: SN74HCT245N'),
(363, 86, '2018-12-16 04:43:45', 1, 'Stock location 13 assigned to 131'),
(364, 54, '2018-12-16 04:44:41', 1, 'Part created: CD4066BE'),
(365, 86, '2018-12-16 04:44:52', 1, 'Stock location 13 assigned to 132'),
(366, 54, '2018-12-16 04:45:51', 1, 'Part created: SN74HC74N'),
(367, 86, '2018-12-16 04:45:59', 1, 'Stock location 13 assigned to 133'),
(368, 54, '2018-12-16 04:46:48', 1, 'Part created: LM358'),
(369, 86, '2018-12-16 04:46:56', 1, 'Stock location 13 assigned to 134'),
(370, 54, '2018-12-16 04:47:45', 1, 'Part created: CD74HCT08'),
(371, 86, '2018-12-16 04:47:55', 1, 'Stock location 13 assigned to 135'),
(372, 54, '2018-12-16 04:48:53', 1, 'Part created: CD4017BE'),
(373, 86, '2018-12-16 04:49:03', 1, 'Stock location 13 assigned to 136'),
(374, 54, '2018-12-16 04:49:51', 1, 'Part created: SN74HC595N'),
(375, 86, '2018-12-16 04:54:34', 1, 'Stock location 13 assigned to 137'),
(376, 54, '2018-12-16 04:55:21', 1, 'Part created: SN74HC595N'),
(377, 86, '2018-12-16 04:55:30', 1, 'Stock location 13 assigned to 138'),
(378, 45, '2018-12-16 04:56:22', 1, 'Part footprint created: SOIC-16'),
(379, 53, '2018-12-16 04:56:55', 1, 'Part updated: SN74HC595N'),
(380, 54, '2018-12-16 04:57:38', 1, 'Part created: IR2101'),
(381, 86, '2018-12-16 04:57:47', 1, 'Stock location 13 assigned to 139'),
(382, 54, '2018-12-16 04:59:40', 1, 'Part created: L293DD'),
(383, 86, '2018-12-16 04:59:47', 1, 'Stock location 13 assigned to 140'),
(384, 45, '2018-12-16 05:00:30', 1, 'Part footprint created: SOIC-20'),
(385, 53, '2018-12-16 05:00:43', 1, 'Part updated: L293DD'),
(386, 54, '2018-12-16 05:01:46', 1, 'Part created: IR2112'),
(387, 86, '2018-12-16 05:01:54', 1, 'Stock location 13 assigned to 141'),
(388, 54, '2018-12-16 05:04:00', 1, 'Part created: CD74HC154E'),
(389, 86, '2018-12-16 05:04:13', 1, 'Stock location 13 assigned to 142'),
(390, 54, '2018-12-16 07:57:27', 1, 'Part created: ATMEGA32A'),
(391, 84, '2018-12-16 07:59:55', 1, 'Location updated: ÐŸÐ»Ð°ÑÑ‚Ð¼Ð°ÑÐ¾Ð²Ð° ÐºÑƒÑ‚Ð¸Ñ'),
(392, 84, '2018-12-16 08:00:45', 1, 'Location updated: ÐŸÐ»Ð°ÑÑ‚Ð¼Ð°ÑÐ¾Ð²Ð° ÐºÑƒÑ‚Ð¸Ñ Ð‘Ð°Ñ‚ÐµÑ€Ð¸Ð¸'),
(393, 83, '2018-12-16 08:01:29', 1, 'Location created: ÐœÐ¸ÐºÑ€Ð¾ÐºÐ¾Ð½Ñ‚Ñ€Ð¾Ð»ÐµÑ€Ð¸'),
(394, 86, '2018-12-16 08:01:39', 1, 'Stock location 14 assigned to 143'),
(395, 54, '2018-12-16 08:02:13', 1, 'Part created: PIC18F4520'),
(396, 86, '2018-12-16 08:02:21', 1, 'Stock location 14 assigned to 144'),
(397, 54, '2018-12-16 08:02:46', 1, 'Part created: PIC18F4550'),
(398, 86, '2018-12-16 08:02:57', 1, 'Stock location 14 assigned to 145'),
(399, 54, '2018-12-16 08:03:40', 1, 'Part created: MT8870BE'),
(400, 86, '2018-12-16 08:04:21', 1, 'Stock location 13 assigned to 146'),
(401, 54, '2018-12-16 08:07:08', 1, 'Part created: PIC16F73'),
(402, 86, '2018-12-16 08:07:23', 1, 'Stock location 14 assigned to 147'),
(403, 54, '2018-12-16 08:08:49', 1, 'Part created: ATMEGA328P'),
(404, 86, '2018-12-16 08:09:13', 1, 'Stock location 14 assigned to 148'),
(405, 86, '2018-12-16 08:09:19', 1, 'Stock location 14 updated for 148'),
(406, 54, '2018-12-16 08:09:55', 1, 'Part created: MAX6675'),
(407, 86, '2018-12-16 08:10:12', 1, 'Stock location 13 assigned to 149'),
(408, 54, '2018-12-16 08:10:49', 1, 'Part created: MAX485'),
(409, 86, '2018-12-16 08:11:06', 1, 'Stock location 13 assigned to 150'),
(410, 45, '2018-12-16 08:11:25', 1, 'Part footprint created: SOIC-8'),
(411, 53, '2018-12-16 08:11:34', 1, 'Part updated: MAX6675'),
(412, 53, '2018-12-16 08:11:42', 1, 'Part updated: MAX485'),
(413, 45, '2018-12-16 08:14:05', 1, 'Part footprint created: SOT-223'),
(414, 54, '2018-12-16 08:14:21', 1, 'Part created: ACS108-6S'),
(415, 86, '2018-12-16 08:15:29', 1, 'Stock location 4 assigned to 151'),
(416, 53, '2018-12-16 08:15:37', 1, 'Part updated: ACS108-6S'),
(417, 54, '2018-12-16 08:16:35', 1, 'Part created: ATTINY44A'),
(418, 86, '2018-12-16 08:16:50', 1, 'Stock location 14 assigned to 152'),
(419, 45, '2018-12-16 08:17:24', 1, 'Part footprint created: SOIC-14'),
(420, 53, '2018-12-16 08:17:43', 1, 'Part updated: ATTINY44A'),
(421, 54, '2018-12-16 08:18:19', 1, 'Part created: PIC16F628A'),
(422, 86, '2018-12-16 08:18:44', 1, 'Stock location 14 assigned to 153'),
(423, 45, '2018-12-16 08:18:56', 1, 'Part footprint created: SOIC-18'),
(424, 53, '2018-12-16 08:19:08', 1, 'Part updated: PIC16F628A'),
(425, 53, '2018-12-16 08:19:13', 1, 'Part updated: PIC16F628A'),
(426, 54, '2018-12-16 08:21:11', 1, 'Part created: ATTINY13A-SU'),
(427, 86, '2018-12-16 08:21:26', 1, 'Stock location 14 assigned to 154'),
(428, 54, '2018-12-16 08:22:26', 1, 'Part created: PIC12F675'),
(429, 86, '2018-12-16 08:22:34', 1, 'Stock location 14 assigned to 155'),
(430, 54, '2018-12-16 08:26:32', 1, 'Part created: ML4425CS'),
(431, 86, '2018-12-16 08:26:57', 1, 'Stock location 13 assigned to 156'),
(432, 54, '2018-12-16 08:28:10', 1, 'Part created: PIC16F819'),
(433, 86, '2018-12-16 08:28:30', 1, 'Stock location 14 assigned to 157'),
(434, 54, '2018-12-16 08:31:00', 1, 'Part created: DS18B20'),
(435, 86, '2018-12-16 08:31:08', 1, 'Stock location 4 assigned to 158'),
(436, 45, '2018-12-16 08:31:38', 1, 'Part footprint created: TO-92'),
(437, 53, '2018-12-16 08:31:50', 1, 'Part updated: DS18B20'),
(438, 87, '2018-12-16 08:34:07', 1, 'Stock deleted: 44'),
(439, 86, '2018-12-16 08:34:18', 1, 'Stock location 2 updated for 46'),
(440, 86, '2018-12-16 08:34:38', 1, 'Stock location 3 updated for 158'),
(441, 54, '2018-12-16 08:36:18', 1, 'Part created: NO Thermal Switch 50C'),
(442, 86, '2018-12-16 08:36:27', 1, 'Stock location 3 assigned to 159'),
(443, 54, '2018-12-16 08:37:01', 1, 'Part created: TL072'),
(444, 86, '2018-12-16 08:37:20', 1, 'Stock location 13 assigned to 160'),
(445, 54, '2018-12-16 08:41:37', 1, 'Part created: NTC 100K'),
(446, 86, '2018-12-16 08:42:28', 1, 'Stock location 3 assigned to 161'),
(447, 86, '2018-12-16 08:46:08', 1, 'Stock location 3 updated for 151'),
(448, 45, '2018-12-16 08:48:42', 1, 'Part footprint created: SOT-323'),
(449, 54, '2018-12-16 08:50:18', 1, 'Part created: BCR108S'),
(450, 86, '2018-12-16 08:50:32', 1, 'Stock location 3 assigned to 162'),
(451, 54, '2018-12-16 08:51:38', 1, 'Part created: BT131-600'),
(452, 86, '2018-12-16 08:51:46', 1, 'Stock location 3 assigned to 163'),
(453, 54, '2018-12-16 08:52:33', 1, 'Part created: SS34A'),
(454, 86, '2018-12-16 08:52:47', 1, 'Stock location 3 assigned to 164'),
(455, 54, '2018-12-16 08:53:47', 1, 'Part created: IRFL9014'),
(456, 86, '2018-12-16 08:54:12', 1, 'Stock location 3 assigned to 165'),
(457, 54, '2018-12-16 08:56:10', 1, 'Part created: MCP23S17-E/SS'),
(458, 86, '2018-12-16 08:56:36', 1, 'Stock location 14 assigned to 166'),
(459, 45, '2018-12-16 08:56:56', 1, 'Part footprint created: SSOP-28'),
(460, 53, '2018-12-16 08:57:10', 1, 'Part updated: MCP23S17-E/SS'),
(461, 54, '2018-12-16 08:58:05', 1, 'Part created: BC817-40'),
(462, 86, '2018-12-16 08:58:18', 1, 'Stock location 3 assigned to 167'),
(463, 45, '2018-12-16 08:58:37', 1, 'Part footprint created: SOT-23'),
(464, 53, '2018-12-16 08:58:49', 1, 'Part updated: BC817-40'),
(465, 54, '2018-12-16 09:00:18', 1, 'Part created: SS14 40V 1A'),
(466, 86, '2018-12-16 09:00:31', 1, 'Stock location 3 assigned to 168'),
(467, 54, '2018-12-16 09:01:14', 1, 'Part created: SS310A 100V 3A'),
(468, 86, '2018-12-16 09:01:23', 1, 'Stock location 3 assigned to 169'),
(469, 54, '2018-12-16 09:06:19', 1, 'Part created: IRLML6344 NMOS 30V 5A'),
(470, 86, '2018-12-16 09:06:39', 1, 'Stock location 3 assigned to 170'),
(471, 86, '2018-12-16 09:07:49', 1, 'Stock location 5 assigned to 70'),
(472, 54, '2018-12-16 10:02:25', 1, 'Part created: LEG-12F'),
(473, 83, '2018-12-16 10:02:40', 1, 'Location created: '),
(474, 86, '2018-12-16 10:02:50', 1, 'Stock location 15 assigned to 171'),
(475, 54, '2018-12-16 10:04:39', 1, 'Part created: 3.7V 950mA Li-ion'),
(476, 54, '2018-12-16 10:04:39', 1, 'Part created: 3.7V 950mA Li-ion'),
(477, 55, '2018-12-16 10:04:47', 1, 'Part deleted: '),
(478, 86, '2018-12-16 10:04:59', 1, 'Stock location 2 assigned to 172'),
(479, 54, '2018-12-16 10:06:29', 1, 'Part created: RJ45'),
(480, 86, '2018-12-16 10:06:39', 1, 'Stock location 15 assigned to 174'),
(481, 54, '2018-12-16 10:07:50', 1, 'Part created: RJ45 Cover'),
(482, 86, '2018-12-16 10:08:07', 1, 'Stock location 15 assigned to 175'),
(483, 54, '2018-12-16 10:09:31', 1, 'Part created: USB Female Type B Connector'),
(484, 86, '2018-12-16 10:09:40', 1, 'Stock location 15 assigned to 176'),
(485, 54, '2018-12-16 10:11:11', 1, 'Part created: BULA20k Banana Plug Red 4mm'),
(486, 53, '2018-12-16 10:11:21', 1, 'Part updated: BULA20k Banana Plug 4mm'),
(487, 86, '2018-12-16 10:11:27', 1, 'Stock location 15 assigned to 177'),
(488, 54, '2018-12-16 10:13:38', 1, 'Part created: Binding Post For 4mm Banana'),
(489, 86, '2018-12-16 10:13:46', 1, 'Stock location 15 assigned to 178'),
(490, 54, '2018-12-16 10:18:02', 1, 'Part created: 470K Mono'),
(491, 86, '2018-12-16 10:18:10', 1, 'Stock location 15 assigned to 179'),
(492, 54, '2018-12-16 10:18:34', 1, 'Part created: 50K Stereo'),
(493, 86, '2018-12-16 10:18:42', 1, 'Stock location 15 assigned to 180'),
(494, 54, '2018-12-16 10:19:06', 1, 'Part created: 22K Stereo'),
(495, 86, '2018-12-16 10:19:20', 1, 'Stock location 15 assigned to 181'),
(496, 54, '2018-12-16 10:20:47', 1, 'Part created: TO-220 Bushing Nippel'),
(497, 86, '2018-12-16 10:21:22', 1, 'Stock location 15 assigned to 182'),
(498, 54, '2018-12-16 10:25:03', 1, 'Part created: TS-502 3P'),
(499, 54, '2018-12-16 10:25:17', 1, 'Part created: TS-502 2P'),
(500, 53, '2018-12-16 10:25:39', 1, 'Part updated: TS-502 3P 5.0mm'),
(501, 53, '2018-12-16 10:25:50', 1, 'Part updated: TS-502 2P 5.0mm'),
(502, 86, '2018-12-16 10:26:01', 1, 'Stock location 15 assigned to 183'),
(503, 86, '2018-12-16 10:26:12', 1, 'Stock location 15 assigned to 184'),
(504, 54, '2018-12-16 10:30:08', 1, 'Part created: TBG-5-KB-2P-GN'),
(505, 53, '2018-12-16 10:30:57', 1, 'Part updated: TBG-5-KB-2P-GN Male PCB'),
(506, 86, '2018-12-16 10:31:08', 1, 'Stock location 15 assigned to 185'),
(507, 54, '2018-12-16 10:31:40', 1, 'Part created: TBW-5-2P-GN'),
(508, 53, '2018-12-16 10:31:52', 1, 'Part updated: TBW-5-2P-GN Female Cable'),
(509, 86, '2018-12-16 10:32:00', 1, 'Stock location 15 assigned to 186'),
(510, 54, '2018-12-16 12:29:08', 1, 'Part created: TS6P4C-PCB-UH RJ45'),
(511, 86, '2018-12-16 12:29:17', 1, 'Stock location 15 assigned to 187'),
(512, 54, '2018-12-16 12:39:03', 1, 'Part created: DG58C-B 2P 10mm'),
(513, 86, '2018-12-16 12:39:11', 1, 'Stock location 15 assigned to 188'),
(514, 54, '2018-12-16 12:44:10', 1, 'Part created: BD681 NPN 100 V 4 A'),
(515, 86, '2018-12-16 12:44:25', 1, 'Stock location 15 assigned to 189'),
(516, 54, '2018-12-16 12:46:15', 1, 'Part created: Phototransistor 5mm'),
(517, 86, '2018-12-16 12:46:27', 1, 'Stock location 15 assigned to 190'),
(518, 54, '2018-12-16 12:46:44', 1, 'Part created: IR LED 5mm'),
(519, 86, '2018-12-16 12:46:52', 1, 'Stock location 15 assigned to 191'),
(520, 54, '2018-12-16 12:51:11', 1, 'Part created: F581B 2x8P8C 2xRJ45'),
(521, 86, '2018-12-16 12:51:19', 1, 'Stock location 15 assigned to 192'),
(522, 54, '2018-12-16 12:54:50', 1, 'Part created: TS-06 6.0Ñ…6.0x4.3mm Button'),
(523, 54, '2018-12-16 12:55:17', 1, 'Part created: TS-06 6.0Ñ…6.0x70mm Button'),
(524, 86, '2018-12-16 12:55:33', 1, 'Stock location 15 assigned to 194'),
(525, 86, '2018-12-16 12:55:43', 1, 'Stock location 15 assigned to 193'),
(526, 54, '2018-12-16 12:56:53', 1, 'Part created: Green LED 5mm'),
(527, 86, '2018-12-16 12:57:00', 1, 'Stock location 15 assigned to 195'),
(528, 54, '2018-12-16 12:59:56', 1, 'Part created: RGB LED 3.5W 25x25mm'),
(529, 86, '2018-12-16 13:00:05', 1, 'Stock location 15 assigned to 196'),
(530, 54, '2018-12-16 13:06:47', 1, 'Part created: KBU810 Single Ph Rectifier 1000V 8A'),
(531, 86, '2018-12-16 13:06:56', 1, 'Stock location 15 assigned to 197'),
(532, 54, '2018-12-16 13:08:21', 1, 'Part created: BR32 Single Ph Rectifier 200V 3A'),
(533, 86, '2018-12-16 13:08:30', 1, 'Stock location 15 assigned to 198'),
(534, 54, '2018-12-16 13:10:12', 1, 'Part created: W10M Single Ph Rectifier 1000V 1.5A'),
(535, 86, '2018-12-16 13:10:21', 1, 'Stock location 15 assigned to 199'),
(536, 86, '2018-12-16 13:11:27', 1, 'Stock location 15 updated for 199'),
(537, 54, '2018-12-16 13:17:38', 1, 'Part created: PNB2x10-2.0'),
(538, 54, '2018-12-16 13:18:01', 1, 'Part created: PNB1x8-2.0'),
(539, 86, '2018-12-16 13:18:20', 1, 'Stock location 5 assigned to 200'),
(540, 86, '2018-12-16 13:18:28', 1, 'Stock location 5 assigned to 201'),
(541, 54, '2018-12-16 14:28:21', 1, 'Part created: 670R 0.125W'),
(542, 83, '2018-12-16 14:28:52', 1, 'Location created: '),
(543, 86, '2018-12-16 14:29:06', 1, 'Stock location 16 assigned to 202'),
(544, 54, '2018-12-16 14:33:40', 1, 'Part created: 0.68R 1W'),
(545, 86, '2018-12-16 14:33:50', 1, 'Stock location 16 assigned to 203'),
(546, 54, '2018-12-16 14:34:30', 1, 'Part created: 2K 0.25W'),
(547, 86, '2018-12-16 14:34:46', 1, 'Stock location 16 assigned to 204'),
(548, 54, '2018-12-16 14:35:19', 1, 'Part created: 330R 0.25W'),
(549, 86, '2018-12-16 14:35:33', 1, 'Stock location 16 assigned to 205'),
(550, 54, '2018-12-16 14:35:56', 1, 'Part created: 220R 0.25W'),
(551, 86, '2018-12-16 14:36:10', 1, 'Stock location 16 assigned to 206'),
(552, 54, '2018-12-16 14:36:35', 1, 'Part created: 22K 0.25w'),
(553, 86, '2018-12-16 14:36:50', 1, 'Stock location 16 assigned to 207'),
(554, 54, '2018-12-16 14:37:11', 1, 'Part created: 47K 0.25W'),
(555, 86, '2018-12-16 14:37:25', 1, 'Stock location 16 assigned to 208'),
(556, 54, '2018-12-16 14:37:45', 1, 'Part created: 3.3K 0.25'),
(557, 86, '2018-12-16 14:37:56', 1, 'Stock location 16 assigned to 209'),
(558, 54, '2018-12-16 14:38:22', 1, 'Part created: 1.5R 1W'),
(559, 86, '2018-12-16 14:38:38', 1, 'Stock location 16 assigned to 210'),
(560, 54, '2018-12-16 14:39:16', 1, 'Part created: 68K 0.25W'),
(561, 86, '2018-12-16 14:39:35', 1, 'Stock location 16 assigned to 211'),
(562, 54, '2018-12-16 14:41:58', 1, 'Part created: UF4007 Ultra Fast 1000V 1A'),
(563, 86, '2018-12-16 14:42:29', 1, 'Stock location 16 assigned to 212'),
(564, 54, '2018-12-16 14:46:38', 1, 'Part created: 1N4007 1000V 1A'),
(565, 86, '2018-12-16 14:46:50', 1, 'Stock location 16 assigned to 213'),
(566, 54, '2018-12-16 15:22:30', 1, 'Part created: 1K 0.25W'),
(567, 86, '2018-12-16 15:22:40', 1, 'Stock location 16 assigned to 214'),
(568, 54, '2018-12-16 15:26:14', 1, 'Part created: 470R 0.25W'),
(569, 86, '2018-12-16 15:26:41', 1, 'Stock location 16 assigned to 215'),
(570, 54, '2018-12-16 15:29:16', 1, 'Part created: 100R 0.25'),
(571, 86, '2018-12-16 15:29:47', 1, 'Stock location 16 assigned to 216'),
(572, 54, '2018-12-16 15:32:19', 1, 'Part created: 10K 0.25W'),
(573, 86, '2018-12-16 15:32:35', 1, 'Stock location 16 assigned to 217'),
(574, 54, '2018-12-16 15:34:39', 1, 'Part created: 100K 0.25W'),
(575, 86, '2018-12-16 15:35:08', 1, 'Stock location 16 assigned to 218'),
(576, 86, '2018-12-16 15:38:16', 1, 'Stock location 16 updated for 204'),
(577, 54, '2018-12-16 15:41:15', 1, 'Part created: 270R 0.25W'),
(578, 86, '2018-12-16 15:41:30', 1, 'Stock location 16 assigned to 219'),
(579, 54, '2018-12-16 15:44:55', 1, 'Part created: 160R 0.25W'),
(580, 86, '2018-12-16 15:45:10', 1, 'Stock location 16 assigned to 220'),
(581, 54, '2018-12-16 15:50:21', 1, 'Part created: 3.3M 0.25W'),
(582, 86, '2018-12-16 15:50:33', 1, 'Stock location 16 assigned to 221'),
(583, 54, '2018-12-16 15:52:17', 1, 'Part created: 10R 0.25W'),
(584, 86, '2018-12-16 15:52:25', 1, 'Stock location 16 assigned to 222'),
(585, 54, '2018-12-16 15:57:19', 1, 'Part created: 56K 0.25W'),
(586, 86, '2018-12-16 15:57:28', 1, 'Stock location 16 assigned to 223'),
(587, 1, '2018-12-19 06:45:04', 1, 'Logged in.'),
(588, 1, '2018-12-19 13:29:57', 1, 'Logged in.'),
(589, 54, '2018-12-19 13:30:33', 1, 'Part created: Arduino UNO CNC Shield'),
(590, 86, '2018-12-19 13:30:51', 1, 'Stock location 1 assigned to 224'),
(591, 86, '2018-12-19 13:31:39', 1, 'Stock location 1 assigned to 36'),
(592, 86, '2018-12-19 13:36:30', 1, 'Stock location 1 updated for 36'),
(593, 86, '2018-12-19 13:36:48', 1, 'Stock location 1 updated for 23'),
(594, 86, '2018-12-19 13:36:58', 1, 'Stock location 1 updated for 224'),
(595, 54, '2018-12-19 13:38:42', 1, 'Part created: Mini MP3 Player'),
(596, 86, '2018-12-19 13:38:52', 1, 'Stock location 2 assigned to 225'),
(597, 86, '2018-12-19 13:40:23', 1, 'Stock location 1 updated for 36'),
(598, 86, '2018-12-19 13:41:07', 1, 'Stock location 15 updated for 198'),
(599, 86, '2018-12-19 13:44:46', 1, 'Stock location 15 updated for 191'),
(600, 54, '2018-12-19 13:47:11', 1, 'Part created: Switch SPDT Round Hole 20mm 6.5A'),
(601, 54, '2018-12-19 14:04:16', 1, 'Part created: Switch SPDT Round Hole 14.5mm 3A'),
(602, 53, '2018-12-19 14:04:51', 1, 'Part updated: Switch SPDT Round Hole 14.5mm 3A'),
(603, 86, '2018-12-19 14:05:39', 1, 'Stock location 16 assigned to 226'),
(604, 86, '2018-12-19 14:06:20', 1, 'Stock location 16 assigned to 227'),
(605, 54, '2018-12-19 14:07:48', 1, 'Part created: MUR160 1A 600V SuperFast'),
(606, 86, '2018-12-19 14:08:00', 1, 'Stock location 16 assigned to 228'),
(607, 54, '2018-12-19 14:11:16', 1, 'Part created: TLE4905L Hall Sensor'),
(608, 86, '2018-12-19 14:11:25', 1, 'Stock location 16 assigned to 229'),
(609, 54, '2018-12-19 14:15:06', 1, 'Part created: 5mm Slotted Opto-Coupler'),
(610, 86, '2018-12-19 14:15:19', 1, 'Stock location 16 assigned to 230'),
(611, 54, '2018-12-19 14:22:10', 1, 'Part created: Z0103 Triac 1A 600V'),
(612, 86, '2018-12-19 14:22:24', 1, 'Stock location 16 assigned to 231'),
(613, 54, '2018-12-19 14:40:39', 1, 'Part created: PCB SOIC-16 to DIP16 Adapter'),
(614, 86, '2018-12-19 14:41:09', 1, 'Stock location 14 assigned to 232'),
(615, 84, '2018-12-19 14:42:11', 1, 'Location updated: ÐœÐ¸ÐºÑ€Ð¾ÐºÐ¾Ð½Ñ‚Ñ€Ð¾Ð»ÐµÑ€Ð¸'),
(616, 84, '2018-12-19 14:43:08', 1, 'Location updated: Ð¡ÐµÐ½Ð·Ð¾Ñ€Ð¸'),
(617, 84, '2018-12-19 14:43:22', 1, 'Location updated: ÐŸÐ»Ð°ÑÑ‚Ð¼Ð°ÑÐ¾Ð²Ð° ÐºÑƒÑ‚Ð¸Ñ'),
(618, 54, '2018-12-19 14:44:46', 1, 'Part created: GY-521 MPU6050 Gyroscope Module'),
(619, 86, '2018-12-19 14:44:59', 1, 'Stock location 3 assigned to 233'),
(620, 86, '2018-12-19 14:45:49', 1, 'Stock location 5 updated for 233'),
(621, 54, '2018-12-19 14:48:18', 1, 'Part created: Pig tail 3x100'),
(622, 86, '2018-12-19 14:48:29', 1, 'Stock location 2 assigned to 234'),
(623, 54, '2018-12-20 14:32:59', 1, 'Part created: 0.5mm2 Red 1m'),
(624, 86, '2018-12-20 14:33:09', 1, 'Stock location 2 assigned to 235'),
(625, 54, '2018-12-20 14:33:24', 1, 'Part created: 0.5mm2 Bue 1m'),
(626, 86, '2018-12-20 14:33:34', 1, 'Stock location 2 assigned to 236'),
(627, 54, '2018-12-20 14:59:21', 1, 'Part created: BAT46 100V 150mA DO35'),
(628, 86, '2018-12-20 14:59:45', 1, 'Stock location 16 assigned to 237'),
(629, 54, '2018-12-20 15:46:43', 1, 'Part created: USBasp USBISP 3.3V/5V AVR Programmer'),
(630, 86, '2018-12-20 15:47:17', 1, 'Stock location 2 assigned to 238'),
(631, 54, '2018-12-20 16:15:24', 1, 'Part created: Nucleo-64 STM32F446 Development Board'),
(632, 86, '2018-12-20 16:15:39', 1, 'Stock location 1 assigned to 239'),
(633, 54, '2018-12-20 16:23:57', 1, 'Part created: 330uF 25V'),
(634, 86, '2018-12-20 16:24:06', 1, 'Stock location 16 assigned to 240'),
(635, 54, '2018-12-20 16:25:04', 1, 'Part created: 1uF 50V'),
(636, 86, '2018-12-20 16:25:15', 1, 'Stock location 16 assigned to 241'),
(637, 54, '2018-12-20 16:25:50', 1, 'Part created: 330nF 100V'),
(638, 86, '2018-12-20 16:26:01', 1, 'Stock location 16 assigned to 242'),
(639, 54, '2018-12-20 16:28:15', 1, 'Part created: 3386 Potentiometer 10K'),
(640, 86, '2018-12-20 16:28:24', 1, 'Stock location 16 assigned to 243'),
(641, 54, '2018-12-20 16:29:55', 1, 'Part created: TIP122 5A 100V NPN Darlington'),
(642, 86, '2018-12-20 16:30:23', 1, 'Stock location 16 assigned to 244'),
(643, 86, '2018-12-20 16:31:15', 1, 'Stock location 5 updated for 235'),
(644, 86, '2018-12-20 16:31:35', 1, 'Stock location 5 updated for 236'),
(645, 54, '2018-12-20 16:39:20', 1, 'Part created: Dupont 1x6Pin 2.54mm Header Connector'),
(646, 86, '2018-12-20 16:39:54', 1, 'Stock location 16 assigned to 245'),
(647, 54, '2018-12-20 16:42:11', 1, 'Part created: 1N4744/BZX85C15 15V 1.3W DO41'),
(648, 86, '2018-12-20 16:42:26', 1, 'Stock location 1 assigned to 246'),
(649, 86, '2018-12-20 16:42:32', 1, 'Stock location 16 updated for 246'),
(650, 86, '2018-12-20 16:51:31', 1, 'Stock location 5 updated for 245'),
(651, 54, '2018-12-20 16:58:30', 1, 'Part created: QTR-8RC Line Sensor'),
(652, 83, '2018-12-20 16:59:02', 1, 'Location created: Ð§Ð°ÑÑ‚Ð¸ Ð·Ð° Ñ€Ð¾Ð±Ð¾Ñ‚'),
(653, 86, '2018-12-20 16:59:13', 1, 'Stock location 17 assigned to 247'),
(654, 54, '2018-12-20 17:01:58', 1, 'Part created: Micro Gear Motor Metal Gearbox 12V 1000RPM'),
(655, 86, '2018-12-20 17:02:09', 1, 'Stock location 17 assigned to 248'),
(656, 54, '2018-12-20 17:02:40', 1, 'Part created: Pololu Wheel 40x7mm'),
(657, 86, '2018-12-20 17:02:49', 1, 'Stock location 17 assigned to 249'),
(658, 54, '2018-12-20 17:03:50', 1, 'Part created: Motor Holder For N20 Micro Gear Motor'),
(659, 86, '2018-12-20 17:03:59', 1, 'Stock location 17 assigned to 250'),
(660, 54, '2018-12-20 17:05:27', 1, 'Part created: Pololu Ball Caster Mini'),
(661, 86, '2018-12-20 17:05:37', 1, 'Stock location 17 assigned to 251'),
(662, 86, '2018-12-20 17:10:12', 1, 'Stock location 5 updated for 66'),
(663, 54, '2018-12-20 17:13:15', 1, 'Part created: USB to USB Mini 1.8m'),
(664, 86, '2018-12-20 17:13:28', 1, 'Stock location 2 assigned to 252'),
(665, 54, '2018-12-20 17:14:22', 1, 'Part created: USB to USB Micro 1m'),
(666, 86, '2018-12-20 17:14:47', 1, 'Stock location 2 assigned to 253'),
(667, 54, '2018-12-20 17:16:07', 1, 'Part created: USB to USB Micro 0.5m'),
(668, 86, '2018-12-20 17:16:16', 1, 'Stock location 2 assigned to 254'),
(669, 54, '2018-12-20 17:17:11', 1, 'Part created: USB to USB Micro 1.2m'),
(670, 86, '2018-12-20 17:17:20', 1, 'Stock location 2 assigned to 255'),
(671, 54, '2018-12-20 17:19:47', 1, 'Part created: Micro USB to USB Female'),
(672, 86, '2018-12-20 17:19:56', 1, 'Stock location 2 assigned to 256'),
(673, 53, '2018-12-20 17:20:07', 1, 'Part updated: Micro USB to USB Female 0.2m'),
(674, 54, '2018-12-20 17:21:13', 1, 'Part created: 18650 Battery Holder with Cable'),
(675, 86, '2018-12-20 17:21:28', 1, 'Stock location 2 assigned to 257'),
(676, 54, '2018-12-20 17:22:13', 1, 'Part created: 47uF 400V'),
(677, 86, '2018-12-20 17:22:31', 1, 'Stock location 2 assigned to 258'),
(678, 54, '2018-12-20 17:23:12', 1, 'Part created: 100uF 400V'),
(679, 86, '2018-12-20 17:23:22', 1, 'Stock location 2 assigned to 259'),
(680, 54, '2018-12-20 17:23:42', 1, 'Part created: 22uF 400V'),
(681, 86, '2018-12-20 17:23:55', 1, 'Stock location 2 assigned to 260'),
(682, 54, '2018-12-20 17:27:28', 1, 'Part created: Distance Sensor for Robot'),
(683, 86, '2018-12-20 17:27:40', 1, 'Stock location 1 assigned to 261'),
(684, 54, '2018-12-20 17:28:37', 1, 'Part created: 2200uF 25V'),
(685, 86, '2018-12-20 17:28:53', 1, 'Stock location 2 assigned to 262'),
(686, 1, '2018-12-27 08:32:42', 1, 'Logged in.'),
(687, 1, '2019-01-04 11:06:43', 1, 'Logged in.'),
(688, 86, '2019-01-05 08:35:04', 1, 'Stock location 6 updated for 99'),
(689, 86, '2019-01-05 08:36:37', 1, 'Stock location 8 updated for 106'),
(690, 86, '2019-01-05 08:52:55', 1, 'Stock location 3 updated for 168'),
(691, 86, '2019-01-05 09:16:08', 1, 'Stock location 11 updated for 121'),
(692, 86, '2019-01-05 09:17:48', 1, 'Stock location 14 updated for 152'),
(693, 86, '2019-01-05 09:23:20', 1, 'Stock location 5 updated for 79'),
(694, 53, '2019-01-05 09:28:38', 1, 'Part updated: TS-06 6.0Ñ…6.0x7.0mm Button'),
(695, 86, '2019-01-05 09:28:44', 1, 'Stock location 15 updated for 194'),
(696, 86, '2019-01-05 10:03:35', 1, 'Stock location 5 updated for 77'),
(697, 86, '2019-01-05 10:10:36', 1, 'Stock location 15 updated for 185'),
(698, 86, '2019-01-05 10:41:17', 1, 'Stock location 5 updated for 82'),
(699, 86, '2019-01-05 12:46:00', 1, 'Stock location 5 updated for 56'),
(700, 86, '2019-01-05 12:46:08', 1, 'Stock location 5 updated for 56'),
(701, 86, '2019-01-05 13:09:56', 1, 'Stock location 5 updated for 64'),
(702, 86, '2019-01-05 14:28:52', 1, 'Stock location 6 updated for 102'),
(703, 1, '2019-01-13 13:17:03', 1, 'Logged in.'),
(704, 86, '2019-01-13 13:28:50', 1, 'Stock location 5 updated for 245'),
(705, 86, '2019-01-13 13:29:14', 1, 'Stock location 2 updated for 234'),
(706, 1, '2019-02-17 07:46:21', 1, 'Logged in.'),
(707, 86, '2019-02-17 07:53:13', 1, 'Stock location 1 updated for 3'),
(708, 1, '2019-03-03 04:27:28', 1, 'Logged in.'),
(709, 86, '2019-03-05 17:30:45', 1, 'Stock location 5 updated for 79'),
(710, 86, '2019-03-05 18:23:25', 1, 'Stock location 11 updated for 119'),
(711, 86, '2019-03-05 18:23:57', 1, 'Stock location 5 updated for 79'),
(712, 86, '2019-03-05 18:29:58', 1, 'Stock location 5 updated for 64');
INSERT INTO `log` (`logid`, `logtype`, `logdate`, `uid`, `logmsg`) VALUES
(713, 86, '2019-03-05 18:30:41', 1, 'Stock location 5 updated for 48'),
(714, 86, '2019-03-05 18:32:09', 1, 'Stock location 5 updated for 82'),
(715, 86, '2019-03-07 11:14:53', 1, 'Stock location 11 updated for 119'),
(716, 86, '2019-03-07 11:15:09', 1, 'Stock location 5 updated for 79'),
(717, 86, '2019-03-07 11:17:27', 1, 'Stock location 5 updated for 49'),
(718, 86, '2019-03-07 11:23:14', 1, 'Stock location 12 updated for 126'),
(719, 86, '2019-03-07 11:47:44', 1, 'Stock location 10 updated for 110'),
(720, 1, '2019-04-02 16:13:55', 1, 'Logged in.'),
(721, 1, '2019-04-03 10:54:28', 1, 'Logged in.'),
(722, 1, '2019-04-11 11:52:37', 1, 'Logged in.'),
(723, 1, '2019-05-05 15:06:06', 1, 'Logged in.'),
(724, 1, '2019-06-07 18:37:49', 1, 'Logged in.'),
(725, 1, '2019-06-13 04:40:13', 1, 'Logged in.'),
(726, 1, '2019-07-05 18:45:12', 1, 'Logged in.'),
(727, 74, '2019-07-05 18:46:41', 1, 'User updated: berranremzi: berran'),
(728, 2, '2019-07-05 18:46:53', 1, 'Logged out.'),
(729, 1, '2019-07-05 18:47:17', 1, 'Logged in.'),
(730, 1, '2019-07-06 04:43:40', 1, 'Logged in.'),
(731, 1, '2019-07-06 09:00:34', 1, 'Logged in.'),
(732, 1, '2019-07-06 10:28:08', 1, 'Logged in.'),
(733, 1, '2019-07-08 12:18:05', 1, 'Logged in.'),
(734, 2, '2019-07-08 12:22:44', 1, 'Logged out.'),
(735, 1, '2019-07-08 12:32:04', 1, 'Logged in.'),
(736, 74, '2019-07-08 12:32:35', 1, 'User updated: Gul: Gulcan'),
(737, 2, '2019-07-08 12:32:42', 1, 'Logged out.'),
(738, 1, '2019-07-08 12:32:48', 3, 'Logged in.'),
(739, 74, '2019-07-08 12:33:46', 3, 'User updated: berranremzi: berran'),
(740, 2, '2019-07-08 12:33:57', 3, 'Logged out.'),
(741, 1, '2019-07-08 12:34:09', 2, 'Logged in.'),
(742, 54, '2019-07-08 12:57:38', 2, 'Part created: Arduino ISP Programmer'),
(743, 12, '2019-07-08 12:58:18', 2, 'Assembly created: '),
(744, 12, '2019-07-08 12:58:44', 2, 'Assembly created: '),
(745, 12, '2019-07-08 12:59:33', 2, 'Assembly created: '),
(746, 78, '2019-07-08 13:01:08', 2, 'Variant created: v1.0: '),
(747, 15, '2019-07-08 13:05:54', 2, 'BOM:  line IDC10 Conenctor Male added.'),
(748, 54, '2019-07-08 13:24:12', 2, 'Part created: 100n 0805'),
(749, 15, '2019-07-08 13:25:05', 2, 'BOM:  line 100n 0805 added.'),
(750, 54, '2019-07-08 13:26:54', 2, 'Part created: 10u/16V 1206'),
(751, 15, '2019-07-08 13:27:39', 2, 'BOM:  line 10u/16V 1206 added.'),
(752, 54, '2019-07-08 13:28:11', 2, 'Part created: 22p 0805'),
(753, 15, '2019-07-08 13:29:05', 2, 'BOM:  line 22p 1206 added.'),
(754, 14, '2019-07-08 13:30:37', 2, 'BOM:  line 100n 0805 updated.'),
(755, 14, '2019-07-08 13:32:11', 2, 'BOM:  line IDC10 Conenctor Male updated.'),
(756, 14, '2019-07-08 13:33:48', 2, 'BOM:  line 22p 0805 updated.'),
(757, 54, '2019-07-08 14:16:52', 2, 'Part created: Q12.000 MHz 3225 SMD'),
(758, 54, '2019-07-08 14:17:08', 2, 'Part created: Q16.000 MHz 3225 SMD'),
(759, 15, '2019-07-08 14:17:36', 2, 'BOM:  line Q12.000 MHz 3225 SMD added.'),
(760, 15, '2019-07-08 14:17:56', 2, 'BOM:  line Q16.000 MHz 3225 SMD added.'),
(761, 54, '2019-07-08 14:21:12', 2, 'Part created: Red 1206'),
(762, 54, '2019-07-08 14:21:31', 2, 'Part created: Green 1206'),
(763, 54, '2019-07-08 14:21:50', 2, 'Part created: Yellow'),
(764, 53, '2019-07-08 14:22:10', 2, 'Part updated: Yellow 1206'),
(765, 15, '2019-07-08 14:23:09', 2, 'BOM:  line Red 1206 added.'),
(766, 15, '2019-07-08 14:23:30', 2, 'BOM:  line Green 1206 added.'),
(767, 15, '2019-07-08 14:23:42', 2, 'BOM:  line Yellow 1206 added.'),
(768, 56, '2019-07-08 14:29:36', 2, 'Category updated: Connector USB'),
(769, 54, '2019-07-08 14:31:10', 2, 'Part created: USB 5 Mini SMD'),
(770, 15, '2019-07-08 14:31:35', 2, 'BOM:  line USB 5 Mini SMD added.'),
(771, 15, '2019-07-08 14:32:43', 2, 'BOM:  line 1xPin Header 2.54mm added.'),
(772, 54, '2019-07-08 14:35:14', 2, 'Part created: IRML6402 PMOS 20V 3.7A'),
(773, 15, '2019-07-08 14:35:50', 2, 'BOM:  line IRML6402 PMOS 20V 3.7A added.'),
(774, 54, '2019-07-08 14:37:02', 2, 'Part created: IDC6 Conenctor Male'),
(775, 15, '2019-07-08 14:37:21', 2, 'BOM:  line IDC6 Conenctor Male added.'),
(776, 15, '2019-07-08 14:38:05', 2, 'BOM:  line 470R 0805 added.'),
(777, 15, '2019-07-08 14:38:28', 2, 'BOM:  line 4.7K 0805 added.'),
(778, 15, '2019-07-08 14:38:42', 2, 'BOM:  line 1K 0805 added.'),
(779, 54, '2019-07-08 14:40:55', 2, 'Part created: Mini Slide Switch On-OFF'),
(780, 15, '2019-07-08 14:41:15', 2, 'BOM:  line Mini Slide Switch On-OFF added.'),
(781, 54, '2019-07-08 14:41:52', 2, 'Part created: CH340G'),
(782, 15, '2019-07-08 14:42:12', 2, 'BOM:  line CH340G added.'),
(783, 54, '2019-07-08 14:44:33', 2, 'Part created: ATMEGA328P-AU'),
(784, 15, '2019-07-08 14:44:58', 2, 'BOM:  line ATMEGA328P-AU added.'),
(785, 86, '2019-07-08 14:47:50', 2, 'Stock location 1 assigned to 263'),
(786, 58, '2019-07-08 14:48:43', 2, 'Category deleted: 1'),
(787, 57, '2019-07-08 14:50:14', 2, 'Category created: Assembly (internal)'),
(788, 54, '2019-07-08 14:50:36', 2, 'Part created: Arduino ISP Programmer'),
(789, 53, '2019-07-08 14:51:29', 2, 'Part updated: Arduino ISP Programmer'),
(790, 11, '2019-07-08 14:51:46', 2, 'Assembly updated: '),
(791, 11, '2019-07-08 14:52:03', 2, 'Assembly updated: '),
(792, 11, '2019-07-08 14:52:09', 2, 'Assembly updated: '),
(793, 11, '2019-07-08 14:52:12', 2, 'Assembly updated: '),
(794, 87, '2019-07-08 14:53:43', 2, 'Stock deleted: 275'),
(795, 11, '2019-07-08 14:54:20', 2, 'Assembly updated: '),
(796, 54, '2019-07-08 14:54:55', 2, 'Part created: Test'),
(797, 53, '2019-07-08 15:05:02', 2, 'Part updated: Arduino ISP Programmer'),
(798, 53, '2019-07-08 15:05:27', 2, 'Part updated: Arduino ISP Programmer'),
(799, 53, '2019-07-08 15:05:37', 2, 'Part updated: Arduino ISP Programmer2'),
(800, 53, '2019-07-08 15:05:58', 2, 'Part updated: Arduino ISP Programmer'),
(801, 54, '2019-07-08 15:06:59', 2, 'Part created: Arduino ISP Programmer PCB'),
(802, 15, '2019-07-08 15:07:45', 2, 'BOM:  line Arduino ISP Programmer PCB added.'),
(803, 58, '2019-07-08 15:14:24', 2, 'Category deleted: 15'),
(804, 58, '2019-07-08 15:14:36', 2, 'Category deleted: 19'),
(805, 58, '2019-07-08 15:14:43', 2, 'Category deleted: 20'),
(806, 58, '2019-07-08 15:14:57', 2, 'Category deleted: 23'),
(807, 58, '2019-07-08 15:15:04', 2, 'Category deleted: 17'),
(808, 58, '2019-07-08 15:15:20', 2, 'Category deleted: 116'),
(809, 58, '2019-07-08 15:15:29', 2, 'Category deleted: 18'),
(810, 58, '2019-07-08 15:15:41', 2, 'Category deleted: 7'),
(811, 58, '2019-07-08 15:15:51', 2, 'Category deleted: 13'),
(812, 58, '2019-07-08 15:16:01', 2, 'Category deleted: 27'),
(813, 58, '2019-07-08 15:16:11', 2, 'Category deleted: 117'),
(814, 58, '2019-07-08 15:16:20', 2, 'Category deleted: 118'),
(815, 58, '2019-07-08 15:17:06', 2, 'Category deleted: 98'),
(816, 58, '2019-07-08 15:17:12', 2, 'Category deleted: 47'),
(817, 58, '2019-07-08 15:17:19', 2, 'Category deleted: 122'),
(818, 58, '2019-07-08 15:17:40', 2, 'Category deleted: 85'),
(819, 58, '2019-07-08 15:17:56', 2, 'Category deleted: 50'),
(820, 58, '2019-07-08 15:18:26', 2, 'Category deleted: 111'),
(821, 58, '2019-07-08 15:18:38', 2, 'Category deleted: 71'),
(822, 58, '2019-07-08 15:18:46', 2, 'Category deleted: 72'),
(823, 58, '2019-07-08 15:18:53', 2, 'Category deleted: 70'),
(824, 58, '2019-07-08 15:19:18', 2, 'Category deleted: 92'),
(825, 58, '2019-07-08 15:19:31', 2, 'Category deleted: 115'),
(826, 58, '2019-07-08 15:20:03', 2, 'Category deleted: 112'),
(827, 58, '2019-07-08 15:20:09', 2, 'Category deleted: 54'),
(828, 58, '2019-07-08 15:20:22', 2, 'Category deleted: 114'),
(829, 11, '2019-07-08 15:23:01', 2, 'Assembly updated: '),
(830, 54, '2019-07-08 15:24:11', 2, 'Part created: PIC PRO Mini'),
(831, 12, '2019-07-08 15:25:04', 2, 'Assembly created: PIC Pro Mini Development Board'),
(832, 15, '2019-07-08 15:26:34', 2, 'BOM: PIC Pro Mini Development Board line PIC16F819 added.'),
(833, 1, '2019-07-09 02:14:12', 2, 'Logged in.'),
(834, 11, '2019-07-09 02:29:05', 2, 'Assembly updated: '),
(835, 54, '2019-07-09 02:31:19', 2, 'Part created: PIC16F1619 SOIC20W'),
(836, 14, '2019-07-09 02:32:21', 2, 'BOM: PIC Pro Mini Development Board line PIC16F1619 SOIC20W updated.'),
(837, 1, '2019-07-09 13:15:33', 2, 'Logged in.'),
(838, 74, '2019-07-09 13:17:50', 2, 'User updated: Gul: Gulcan'),
(839, 1, '2019-07-09 13:17:58', 3, 'Logged in.'),
(840, 15, '2019-07-09 13:28:28', 3, 'BOM: PIC Pro Mini Development Board line 100n 0805 added.'),
(841, 15, '2019-07-09 13:28:59', 3, 'BOM: PIC Pro Mini Development Board line Green 1206 added.'),
(842, 15, '2019-07-09 13:29:20', 3, 'BOM: PIC Pro Mini Development Board line Red 1206 added.'),
(843, 15, '2019-07-09 13:29:45', 3, 'BOM: PIC Pro Mini Development Board line 10K 0805 added.'),
(844, 54, '2019-07-09 13:31:36', 2, 'Part created: MCP1703T-5002E/CB'),
(845, 15, '2019-07-09 13:32:25', 3, 'BOM: PIC Pro Mini Development Board line MCP1703T-5002E/CB added.'),
(846, 54, '2019-07-09 13:38:20', 2, 'Part created: 1u/50V 0805'),
(847, 15, '2019-07-09 13:39:03', 3, 'BOM: PIC Pro Mini Development Board line 1u/50V 0805 added.'),
(848, 54, '2019-07-09 13:40:40', 2, 'Part created: 10u/25V 0805'),
(849, 15, '2019-07-09 13:41:24', 3, 'BOM: PIC Pro Mini Development Board line 10u/25V 0805 added.'),
(850, 53, '2019-07-09 13:42:14', 2, 'Part updated: PIC PRO Mini'),
(851, 15, '2019-07-09 13:42:38', 3, 'BOM: PIC Pro Mini Development Board line PIC PRO Mini added.'),
(852, 54, '2019-07-09 13:46:47', 2, 'Part created: LED Clock and Temp'),
(853, 53, '2019-07-09 13:47:39', 2, 'Part updated: LED Clock and Temp'),
(854, 12, '2019-07-09 13:48:19', 2, 'Assembly created: Led Clock and Temp Sensor'),
(855, 15, '2019-07-09 13:49:20', 2, 'BOM: Led Clock and Temp Sensor line PIC16F1619 SOIC20W added.'),
(856, 15, '2019-07-09 13:51:21', 3, 'BOM: Led Clock and Temp Sensor line 100n 0805 added.'),
(857, 15, '2019-07-09 13:52:30', 3, 'BOM: Led Clock and Temp Sensor line 100n 1206 added.'),
(858, 15, '2019-07-09 13:53:04', 3, 'BOM: Led Clock and Temp Sensor line 0R 0805 added.'),
(859, 15, '2019-07-09 13:53:52', 3, 'BOM: Led Clock and Temp Sensor line SN74HC595N added.'),
(860, 15, '2019-07-09 13:54:26', 3, 'BOM: Led Clock and Temp Sensor line 470R 0805 added.'),
(861, 15, '2019-07-09 13:54:46', 3, 'BOM: Led Clock and Temp Sensor line 1K 0805 added.'),
(862, 15, '2019-07-09 13:55:16', 3, 'BOM: Led Clock and Temp Sensor line 10K 0805 added.'),
(863, 14, '2019-07-09 13:55:35', 3, 'BOM: Led Clock and Temp Sensor line 1K 0805 updated.'),
(864, 54, '2019-07-09 13:56:17', 2, 'Part created: 0R 1206'),
(865, 54, '2019-07-09 13:56:43', 2, 'Part created: 47R 0805'),
(866, 15, '2019-07-09 13:57:22', 3, 'BOM: Led Clock and Temp Sensor line 47R 0805 added.'),
(867, 15, '2019-07-09 13:57:47', 3, 'BOM: Led Clock and Temp Sensor line 0R 1206 added.'),
(868, 14, '2019-07-09 13:58:02', 3, 'BOM: Led Clock and Temp Sensor line 0R 1206 updated.'),
(869, 54, '2019-07-09 13:58:37', 2, 'Part created: MCP7940N'),
(870, 15, '2019-07-09 13:59:20', 3, 'BOM: Led Clock and Temp Sensor line MCP7940N added.'),
(871, 54, '2019-07-09 14:00:30', 2, 'Part created: ULN2803'),
(872, 15, '2019-07-09 14:01:05', 3, 'BOM: Led Clock and Temp Sensor line ULN2803 added.'),
(873, 15, '2019-07-09 14:01:39', 3, 'BOM: Led Clock and Temp Sensor line LED 3mm Red added.'),
(874, 15, '2019-07-09 14:02:07', 3, 'BOM: Led Clock and Temp Sensor line 22p 0805 added.'),
(875, 15, '2019-07-09 14:05:12', 3, 'BOM: Led Clock and Temp Sensor line SS34A added.'),
(876, 15, '2019-07-09 14:07:01', 3, 'BOM: Led Clock and Temp Sensor line 330uF 25V added.'),
(877, 54, '2019-07-09 14:09:19', 2, 'Part created: 220uF 25V Electrolytic Cap'),
(878, 15, '2019-07-09 14:10:03', 3, 'BOM: Led Clock and Temp Sensor line 220uF 25V Electrolytic Cap added.'),
(879, 54, '2019-07-09 14:13:08', 2, 'Part created: QCT32768 (3x8)'),
(880, 15, '2019-07-09 14:13:40', 3, 'BOM: Led Clock and Temp Sensor line QCT32768 (3x8) added.'),
(881, 54, '2019-07-09 14:16:33', 2, 'Part created: MBR0520L'),
(882, 15, '2019-07-09 14:17:13', 3, 'BOM: Led Clock and Temp Sensor line MBR0520L added.'),
(883, 53, '2019-07-09 14:19:09', 2, 'Part updated: 7805 TO220'),
(884, 54, '2019-07-09 14:21:28', 2, 'Part created: 78L05ABUTR SOT89'),
(885, 15, '2019-07-09 14:22:03', 3, 'BOM: Led Clock and Temp Sensor line 78L05ABUTR SOT89 added.'),
(886, 54, '2019-07-09 14:25:24', 2, 'Part created: KEYSTONE 1066 Battery Holder CR2032'),
(887, 15, '2019-07-09 14:26:05', 3, 'BOM: Led Clock and Temp Sensor line KEYSTONE 1066 Battery Holder CR2032 added.'),
(888, 54, '2019-07-09 14:28:34', 2, 'Part created: HU8 2.54mm 8P Female'),
(889, 15, '2019-07-09 14:29:25', 3, 'BOM: Led Clock and Temp Sensor line HU8 2.54mm 8P Female added.'),
(890, 54, '2019-07-09 14:30:50', 2, 'Part created: WF8R 2.54mm 8P Male'),
(891, 15, '2019-07-09 14:32:06', 3, 'BOM: Led Clock and Temp Sensor line WF8R 2.54mm 8P Male added.'),
(892, 54, '2019-07-09 14:34:05', 2, 'Part created: EG128V-7.5-02P-14'),
(893, 15, '2019-07-09 14:35:28', 3, 'BOM: Led Clock and Temp Sensor line EG128V-7.5-02P-14 added.'),
(894, 15, '2019-07-09 14:36:39', 3, 'BOM: Led Clock and Temp Sensor line WF2S 2.54mm 2P Male added.'),
(895, 15, '2019-07-09 14:37:21', 3, 'BOM: Led Clock and Temp Sensor line HU2 2.54mm 2P Female added.'),
(896, 15, '2019-07-09 14:39:14', 3, 'BOM: Led Clock and Temp Sensor line 1xPin Header 2.54mm added.'),
(897, 15, '2019-07-09 14:40:15', 3, 'BOM: Led Clock and Temp Sensor line WF3S 2.54mm 3P Male added.'),
(898, 54, '2019-07-09 14:41:08', 2, 'Part created: HU3 2.54mm 3P Female'),
(899, 15, '2019-07-09 14:41:35', 3, 'BOM: Led Clock and Temp Sensor line HU2 2.54mm 2P Female added.'),
(900, 15, '2019-07-09 14:41:59', 3, 'BOM: Led Clock and Temp Sensor line HU3 2.54mm 3P Female added.'),
(901, 14, '2019-07-09 14:43:18', 3, 'BOM: Led Clock and Temp Sensor line HU2 2.54mm 2P Female updated.'),
(902, 16, '2019-07-09 14:43:29', 3, 'BOM: Led Clock and Temp Sensor line HU2 2.54mm 2P Female deleted.'),
(903, 14, '2019-07-09 14:44:09', 3, 'BOM: Led Clock and Temp Sensor line WF2S 2.54mm 2P Male updated.'),
(904, 14, '2019-07-09 14:48:12', 3, 'BOM: Led Clock and Temp Sensor line 1xPin Header 2.54mm updated.'),
(905, 54, '2019-07-09 14:50:49', 2, 'Part created: AVR Fuse Reseter'),
(906, 54, '2019-07-09 14:51:20', 2, 'Part created: AVR Fuse Reseter PCB'),
(907, 12, '2019-07-09 14:51:55', 2, 'Assembly created: AVR Fuse Reseter'),
(908, 15, '2019-07-09 14:52:27', 2, 'BOM: AVR Fuse Reseter line ATTINY44A added.'),
(909, 15, '2019-07-09 14:52:39', 2, 'BOM: AVR Fuse Reseter line AVR Fuse Reseter PCB added.'),
(910, 15, '2019-07-09 15:01:54', 3, 'BOM: AVR Fuse Reseter line 10u/25V 0805 added.'),
(911, 15, '2019-07-09 15:02:13', 3, 'BOM: AVR Fuse Reseter line 100n 1206 added.'),
(912, 15, '2019-07-09 15:02:50', 3, 'BOM: AVR Fuse Reseter line 10u/16V 1206 added.'),
(913, 15, '2019-07-09 15:03:12', 3, 'BOM: AVR Fuse Reseter line LED 3mm Red added.'),
(914, 15, '2019-07-09 15:03:35', 3, 'BOM: AVR Fuse Reseter line MBR0520L added.'),
(915, 15, '2019-07-09 15:04:20', 3, 'BOM: AVR Fuse Reseter line 1xPin Header 2.54mm added.'),
(916, 15, '2019-07-09 15:04:40', 3, 'BOM: AVR Fuse Reseter line 0R 0805 added.'),
(917, 15, '2019-07-09 15:05:05', 3, 'BOM: AVR Fuse Reseter line 4.7K 0805 added.'),
(918, 15, '2019-07-09 15:05:23', 3, 'BOM: AVR Fuse Reseter line 470R 0805 added.'),
(919, 15, '2019-07-09 15:05:48', 3, 'BOM: AVR Fuse Reseter line BC817-40 added.'),
(920, 54, '2019-07-09 15:09:09', 2, 'Part created: BZV55C12'),
(921, 15, '2019-07-09 15:09:46', 3, 'BOM: AVR Fuse Reseter line BZV55C12 added.'),
(922, 54, '2019-07-09 15:11:00', 2, 'Part created: USB-B Mini'),
(923, 15, '2019-07-09 15:11:37', 3, 'BOM: AVR Fuse Reseter line USB-B Mini added.'),
(924, 11, '2019-07-09 15:35:01', 3, 'Assembly updated: oko'),
(925, 1, '2019-07-10 13:52:30', 2, 'Logged in.'),
(926, 54, '2019-07-10 14:38:51', 2, 'Part created: 6.0Ñ…3.8x2.5mm Button'),
(927, 15, '2019-07-10 14:40:13', 2, 'BOM: PIC Pro Mini Development Board line 6.0Ñ…3.8x2.5mm Button added.'),
(928, 1, '2019-08-09 19:52:09', 2, 'Logged in.'),
(929, 1, '2019-10-02 18:39:27', 1, 'Logged in.'),
(930, 1, '2019-10-02 20:16:27', 1, 'Logged in.'),
(931, 1, '2019-10-02 20:52:11', 1, 'Logged in.'),
(932, 1, '2019-10-22 20:49:12', 2, 'Logged in.'),
(933, 78, '2019-10-22 20:56:23', 2, 'Variant created: V1.0: '),
(934, 54, '2019-10-22 21:00:08', 2, 'Part created: PIC PRO Mini'),
(935, 53, '2019-10-22 21:01:49', 2, 'Part updated: PIC PRO Mini'),
(936, 53, '2019-10-22 21:02:24', 2, 'Part updated: Arduino ISP Programmer'),
(937, 53, '2019-10-22 21:02:45', 2, 'Part updated: PIC PRO Mini'),
(938, 11, '2019-10-22 21:21:19', 2, 'Assembly updated: Arduino ISP Programmer'),
(939, 78, '2019-10-22 21:22:46', 2, 'Variant created: 0: '),
(940, 16, '2019-10-22 21:28:09', 2, 'BOM: Arduino ISP Programmer line PIC PRO Mini deleted.'),
(941, 16, '2019-10-22 21:28:20', 2, 'BOM: Arduino ISP Programmer line BC817-40 deleted.'),
(942, 16, '2019-10-22 21:34:36', 2, 'BOM: Arduino ISP Programmer line 100n 0805 deleted.'),
(943, 16, '2019-10-22 21:34:42', 2, 'BOM: Arduino ISP Programmer line QCT32768 (3x8) deleted.'),
(944, 16, '2019-10-22 21:34:48', 2, 'BOM: Arduino ISP Programmer line 78L05ABUTR SOT89 deleted.'),
(945, 78, '2019-10-22 21:40:19', 2, 'Variant created: 3: '),
(946, 16, '2019-10-22 21:43:23', 2, 'BOM: Arduino ISP Programmer line Mini Slide Switch On-OFF deleted.'),
(947, 1, '2019-10-23 05:58:12', 2, 'Logged in.'),
(948, 1, '2019-10-31 11:14:56', 2, 'Logged in.'),
(949, 84, '2019-10-31 11:18:40', 2, 'Location updated: Arduino Module Box'),
(950, 1, '2019-10-31 12:10:04', 2, 'Logged in.'),
(951, 2, '2019-10-31 12:10:13', 2, 'Logged out.'),
(952, 1, '2019-11-12 20:42:39', 1, 'Logged in.'),
(953, 84, '2019-11-12 20:52:29', 1, 'Location updated: '),
(954, 84, '2019-11-12 20:52:49', 1, 'Location updated: '),
(955, 84, '2019-11-12 20:53:10', 1, 'Location updated: '),
(956, 84, '2019-11-12 20:53:23', 1, 'Location updated: '),
(957, 1, '2019-12-16 19:51:18', 2, 'Logged in.'),
(958, 1, '2019-12-18 17:25:38', 2, 'Logged in.'),
(959, 54, '2019-12-18 18:01:17', 2, 'Part created: Timer Board ATMEGA328'),
(960, 12, '2019-12-18 18:02:40', 2, 'Assembly created: Timer Board ATMEGA328'),
(961, 15, '2019-12-18 18:06:14', 2, 'BOM: Timer Board ATMEGA328 line 220uF 25V Electrolytic Cap added.'),
(962, 15, '2019-12-18 18:07:35', 2, 'BOM: Timer Board ATMEGA328 line 100n 1206 added.'),
(963, 15, '2019-12-18 18:15:06', 2, 'BOM: Timer Board ATMEGA328 line 22p 1206 added.'),
(964, 15, '2019-12-18 18:17:47', 2, 'BOM: Timer Board ATMEGA328 line SS14 40V 1A added.'),
(965, 15, '2019-12-18 18:18:55', 2, 'BOM: Timer Board ATMEGA328 line LED 3mm Red added.'),
(966, 15, '2019-12-18 18:20:39', 2, 'BOM: Timer Board ATMEGA328 line LED 3mm Yellow added.'),
(967, 15, '2019-12-18 18:22:09', 2, 'BOM: Timer Board ATMEGA328 line IDC10 Conenctor Male added.'),
(968, 15, '2019-12-18 18:22:35', 2, 'BOM: Timer Board ATMEGA328 line LEG-12F added.'),
(969, 15, '2019-12-18 18:23:53', 2, 'BOM: Timer Board ATMEGA328 line BC817-40 added.'),
(970, 15, '2019-12-18 18:24:22', 2, 'BOM: Timer Board ATMEGA328 line 2K 1206 added.'),
(971, 15, '2019-12-18 18:24:38', 2, 'BOM: Timer Board ATMEGA328 line 10K 1206 added.'),
(972, 15, '2019-12-18 18:25:27', 2, 'BOM: Timer Board ATMEGA328 line 330R 1206 added.'),
(973, 15, '2019-12-18 18:27:06', 2, 'BOM: Timer Board ATMEGA328 line ATMEGA328P-AU added.'),
(974, 15, '2019-12-18 18:27:50', 2, 'BOM: Timer Board ATMEGA328 line Isolated Power Supply AC-DC 12V 0.35A added.'),
(975, 15, '2019-12-18 18:29:13', 2, 'BOM: Timer Board ATMEGA328 line 16MHz Oscilator added.'),
(976, 54, '2019-12-18 18:34:03', 2, 'Part created: BZV55C5V1'),
(977, 15, '2019-12-18 18:34:36', 2, 'BOM: Timer Board ATMEGA328 line BZV55C5V1 added.'),
(978, 54, '2019-12-18 18:37:04', 2, 'Part created: 150pF 1000V'),
(979, 15, '2019-12-18 18:37:31', 2, 'BOM: Timer Board ATMEGA328 line 150pF 1000V added.'),
(980, 54, '2019-12-18 18:39:27', 2, 'Part created: TS-501 2P'),
(981, 54, '2019-12-18 18:39:36', 2, 'Part created: TS-501 3P'),
(982, 15, '2019-12-18 18:40:24', 2, 'BOM: Timer Board ATMEGA328 line TS-501 2P added.'),
(983, 15, '2019-12-18 18:40:40', 2, 'BOM: Timer Board ATMEGA328 line TS-501 3P added.'),
(984, 54, '2019-12-18 18:41:40', 2, 'Part created: 4.7k 1206'),
(985, 15, '2019-12-18 18:42:12', 2, 'BOM: Timer Board ATMEGA328 line 4.7k 1206 added.'),
(986, 54, '2019-12-18 18:43:19', 2, 'Part created: 78M05 TO252'),
(987, 15, '2019-12-18 18:43:47', 2, 'BOM: Timer Board ATMEGA328 line 78M05 TO252 added.'),
(988, 54, '2019-12-18 18:52:49', 2, 'Part created: WF3R 2.54mm 3P Male'),
(989, 15, '2019-12-18 18:55:45', 2, 'BOM: Timer Board ATMEGA328 line WF3R 2.54mm 3P Male added.'),
(990, 54, '2019-12-18 19:09:04', 2, 'Part created: Timer Board ATMEGA328 PCB'),
(991, 15, '2019-12-18 19:09:33', 2, 'BOM: Timer Board ATMEGA328 line Timer Board ATMEGA328 PCB added.'),
(992, 83, '2019-12-18 19:12:08', 2, 'Location created: '),
(993, 86, '2019-12-18 19:12:20', 2, 'Stock location 18 assigned to 314'),
(994, 86, '2019-12-18 19:13:23', 2, 'Stock location 18 assigned to 301'),
(995, 86, '2019-12-18 19:14:50', 2, 'Stock location 18 assigned to 280'),
(996, 54, '2019-12-18 19:15:33', 2, 'Part created: Led Clock and Temp Sensor'),
(997, 86, '2019-12-18 19:15:52', 2, 'Stock location 18 assigned to 315'),
(998, 54, '2019-12-18 19:17:24', 2, 'Part created: PIC Pro Mini Development Board PCB'),
(999, 86, '2019-12-18 19:17:44', 2, 'Stock location 18 assigned to 316'),
(1000, 54, '2019-12-18 19:25:16', 2, 'Part created: BH33MA3WHFV HVSOF6'),
(1001, 15, '2019-12-18 19:36:43', 2, 'BOM: Led Clock and Temp Sensor line Led Clock and Temp Sensor added.'),
(1002, 1, '2019-12-18 19:48:55', 3, 'Logged in.'),
(1003, 15, '2019-12-18 20:52:28', 2, 'BOM: PIC Pro Mini Development Board line PIC Pro Mini Development Board PCB added.'),
(1004, 16, '2019-12-18 20:53:43', 2, 'BOM: PIC Pro Mini Development Board line PIC PRO Mini deleted.'),
(1005, 53, '2019-12-18 21:47:57', 2, 'Part updated: IDC10 BH10 Conenctor Male'),
(1006, 53, '2019-12-18 21:48:18', 2, 'Part updated: IDC6 BH6 Conenctor Male'),
(1007, 1, '2019-12-19 13:13:20', 2, 'Logged in.'),
(1008, 1, '2019-12-21 12:21:13', 3, 'Logged in.'),
(1009, 1, '2019-12-22 08:27:43', 3, 'Logged in.'),
(1010, 86, '2019-12-22 08:50:12', 3, 'Stock location 16 updated for 222'),
(1011, 84, '2019-12-22 10:19:36', 3, 'Location updated: '),
(1012, 86, '2019-12-22 10:19:59', 3, 'Stock location 3 updated for 158'),
(1013, 86, '2019-12-22 10:28:31', 3, 'Stock location 5 updated for 49'),
(1014, 1, '2020-01-02 21:16:06', 3, 'Logged in.'),
(1015, 1, '2020-01-25 21:04:09', 3, 'Logged in.'),
(1016, 84, '2020-01-25 22:28:10', 3, 'Location updated: Metal Bag'),
(1017, 84, '2020-01-25 22:28:20', 3, 'Location updated: Plastic Box 2 Mini'),
(1018, 84, '2020-01-25 22:28:29', 3, 'Location updated: On Use'),
(1019, 86, '2020-01-25 22:30:25', 3, 'Stock location 14 updated for 152'),
(1020, 1, '2020-02-01 09:44:38', 3, 'Logged in.'),
(1021, 1, '2020-03-04 19:43:24', 3, 'Logged in.'),
(1022, 1, '2020-03-05 19:21:25', 3, 'Logged in.'),
(1023, 1, '2020-03-08 10:14:11', 3, 'Logged in.'),
(1024, 86, '2020-03-08 10:27:51', 3, 'Stock location 2 updated for 97'),
(1025, 1, '2020-03-17 17:22:43', 3, 'Logged in.'),
(1026, 1, '2020-03-18 16:32:37', 3, 'Logged in.'),
(1027, 1, '2020-03-30 20:03:08', 3, 'Logged in.'),
(1028, 1, '2020-04-01 16:19:10', 3, 'Logged in.'),
(1029, 1, '2020-04-01 16:19:10', 3, 'Logged in.'),
(1030, 86, '2020-04-01 20:12:06', 3, 'Stock location 5 updated for 64'),
(1031, 1, '2020-04-02 21:06:07', 3, 'Logged in.'),
(1032, 86, '2020-04-02 21:06:33', 3, 'Stock location 16 updated for 214'),
(1033, 86, '2020-04-02 21:06:52', 3, 'Stock location 16 updated for 217'),
(1034, 86, '2020-04-02 22:17:47', 3, 'Stock location 9 updated for 108'),
(1035, 1, '2020-04-05 20:48:50', 3, 'Logged in.'),
(1036, 86, '2020-04-05 21:06:58', 3, 'Stock location 9 updated for 108'),
(1037, 1, '2020-04-05 21:20:51', 3, 'Logged in.'),
(1038, 86, '2020-04-05 21:21:07', 3, 'Stock location 9 updated for 107'),
(1039, 1, '2020-04-09 16:51:07', 3, 'Logged in.'),
(1040, 1, '2020-04-09 20:48:26', 3, 'Logged in.'),
(1041, 86, '2020-04-09 21:18:44', 3, 'Stock location 5 updated for 79'),
(1042, 1, '2020-04-23 14:37:17', 3, 'Logged in.'),
(1043, 1, '2020-04-23 16:41:47', 3, 'Logged in.'),
(1044, 1, '2020-04-28 17:03:44', 3, 'Logged in.'),
(1045, 1, '2020-05-31 10:34:35', 3, 'Logged in.'),
(1046, 86, '2020-05-31 10:51:06', 3, 'Stock location 11 updated for 122'),
(1047, 86, '2020-05-31 12:02:59', 3, 'Stock location 5 updated for 82'),
(1048, 86, '2020-05-31 12:04:24', 3, 'Stock location 5 updated for 51'),
(1049, 1, '2020-06-06 09:04:09', 3, 'Logged in.'),
(1050, 1, '2020-06-07 19:39:50', 3, 'Logged in.'),
(1051, 86, '2020-06-07 19:47:51', 3, 'Stock location 16 updated for 205'),
(1052, 86, '2020-06-07 19:55:57', 3, 'Stock location 15 updated for 184'),
(1053, 86, '2020-06-07 20:07:56', 3, 'Stock location 16 updated for 215'),
(1054, 86, '2020-06-08 16:44:17', 3, 'Stock location 16 updated for 213'),
(1055, 86, '2020-06-08 16:44:59', 3, 'Stock location 16 updated for 240'),
(1056, 1, '2020-06-08 19:51:43', 3, 'Logged in.'),
(1057, 86, '2020-06-08 19:53:08', 3, 'Stock location 16 updated for 215'),
(1058, 1, '2020-06-21 10:21:38', 3, 'Logged in.'),
(1059, 1, '2020-06-21 19:05:27', 3, 'Logged in.'),
(1060, 1, '2020-06-21 19:34:57', 3, 'Logged in.'),
(1061, 86, '2020-06-21 20:03:42', 3, 'Stock location 16 updated for 213'),
(1062, 1, '2020-06-22 17:28:05', 3, 'Logged in.'),
(1063, 1, '2020-06-25 21:08:47', 3, 'Logged in.'),
(1064, 1, '2020-07-05 16:47:12', 3, 'Logged in.'),
(1065, 86, '2020-07-05 16:47:38', 3, 'Stock location 5 updated for 65'),
(1066, 1, '2020-07-06 17:41:18', 3, 'Logged in.'),
(1067, 86, '2020-07-06 17:59:54', 3, 'Stock location 16 updated for 214'),
(1068, 86, '2020-07-06 18:01:17', 3, 'Stock location 16 updated for 217'),
(1069, 86, '2020-07-06 18:07:13', 3, 'Stock location 16 updated for 212'),
(1070, 86, '2020-07-06 18:09:14', 3, 'Stock location 16 updated for 214'),
(1071, 86, '2020-07-06 18:14:10', 3, 'Stock location 16 updated for 217'),
(1072, 86, '2020-07-06 18:18:10', 3, 'Stock location 9 updated for 108'),
(1073, 86, '2020-07-06 18:26:55', 3, 'Stock location 16 updated for 217'),
(1074, 86, '2020-07-06 21:04:25', 3, 'Stock location 16 updated for 217'),
(1075, 86, '2020-07-06 21:04:39', 3, 'Stock location 16 updated for 214'),
(1076, 86, '2020-07-06 21:04:53', 3, 'Stock location 16 updated for 211'),
(1077, 1, '2020-07-23 13:13:03', 2, 'Logged in.'),
(1078, 1, '2020-07-24 05:20:35', 3, 'Logged in.'),
(1079, 86, '2020-07-24 05:21:23', 3, 'Stock location 13 updated for 134'),
(1080, 1, '2020-08-19 21:00:27', 3, 'Logged in.'),
(1081, 1, '2020-08-21 23:11:08', 3, 'Logged in.'),
(1082, 86, '2020-08-21 23:11:34', 3, 'Stock location 5 updated for 82'),
(1083, 1, '2020-08-22 20:14:09', 3, 'Logged in.'),
(1084, 86, '2020-08-22 20:17:33', 3, 'Stock location 3 updated for 168'),
(1085, 1, '2020-08-25 10:38:17', 3, 'Logged in.'),
(1086, 86, '2020-08-25 10:41:41', 3, 'Stock location 16 updated for 242'),
(1087, 1, '2020-08-25 12:17:23', 2, 'Logged in.'),
(1088, 54, '2020-08-25 12:18:51', 2, 'Part created: InoBundle 8x8'),
(1089, 12, '2020-08-25 12:20:04', 2, 'Assembly created: InoBundle 8x8'),
(1090, 15, '2020-08-25 12:22:00', 2, 'BOM: InoBundle 8x8 line 10u/16V 1206 added.'),
(1091, 15, '2020-08-25 12:22:27', 2, 'BOM: InoBundle 8x8 line 100n 0805 added.'),
(1092, 15, '2020-08-25 12:23:05', 2, 'BOM: InoBundle 8x8 line 1u/50V 0805 added.'),
(1093, 15, '2020-08-25 12:24:02', 2, 'BOM: InoBundle 8x8 line Green 1206 added.'),
(1094, 15, '2020-08-25 12:25:35', 2, 'BOM: InoBundle 8x8 line 22R 0805 added.'),
(1095, 15, '2020-08-25 12:25:59', 2, 'BOM: InoBundle 8x8 line 2.2K 0805 added.'),
(1096, 15, '2020-08-25 12:26:13', 2, 'BOM: InoBundle 8x8 line 1K 0805 added.'),
(1097, 15, '2020-08-25 12:26:39', 2, 'BOM: InoBundle 8x8 line 4.7K 0805 added.'),
(1098, 15, '2020-08-25 12:27:00', 2, 'BOM: InoBundle 8x8 line 6.8K 0805 added.'),
(1099, 15, '2020-08-25 12:27:30', 2, 'BOM: InoBundle 8x8 line 10K 0805 added.'),
(1100, 15, '2020-08-25 12:28:33', 2, 'BOM: InoBundle 8x8 line 22K 0805 added.'),
(1101, 15, '2020-08-25 12:34:13', 2, 'BOM: InoBundle 8x8 line 47R 0805 added.'),
(1102, 14, '2020-08-25 12:34:57', 2, 'BOM: InoBundle 8x8 line 470R 0805 updated.'),
(1103, 54, '2020-08-25 12:38:02', 2, 'Part created: ATMEGA32U4-AU TQFP44'),
(1104, 15, '2020-08-25 12:38:31', 2, 'BOM: InoBundle 8x8 line ATMEGA32U4-AU TQFP44 added.'),
(1105, 15, '2020-08-25 12:39:04', 2, 'BOM: InoBundle 8x8 line 22p 0805 added.'),
(1106, 54, '2020-08-25 12:41:21', 2, 'Part created: MCP73832T-2ACI/OT Charger'),
(1107, 15, '2020-08-25 12:41:52', 2, 'BOM: InoBundle 8x8 line MCP73832T-2ACI/OT Charger added.'),
(1108, 15, '2020-08-25 12:46:39', 2, 'BOM: InoBundle 8x8 line Q16.000 MHz 3225 SMD added.'),
(1109, 54, '2020-08-25 12:56:16', 2, 'Part created: USB B MICRO R/A SMD 2'),
(1110, 15, '2020-08-25 12:56:40', 2, 'BOM: InoBundle 8x8 line USB B MICRO R/A SMD 2 added.'),
(1111, 54, '2020-08-25 13:01:03', 2, 'Part created: Matrix 8x8 32x32mm Red'),
(1112, 15, '2020-08-25 13:01:36', 2, 'BOM: InoBundle 8x8 line Matrix 8x8 32x32mm Red added.'),
(1113, 1, '2020-08-29 11:30:43', 2, 'Logged in.'),
(1114, 86, '2020-08-29 14:29:51', 2, 'Stock location 10 updated for 110'),
(1115, 86, '2020-08-29 14:45:52', 2, 'Stock location 11 updated for 124'),
(1116, 86, '2020-08-29 14:49:42', 2, 'Stock location 12 updated for 126'),
(1117, 86, '2020-08-29 14:53:41', 2, 'Stock location 10 updated for 112'),
(1118, 86, '2020-08-29 14:55:20', 2, 'Stock location 11 updated for 121'),
(1119, 86, '2020-08-29 14:57:12', 2, 'Stock location 12 updated for 129'),
(1120, 86, '2020-08-29 16:59:13', 2, 'Stock location 10 updated for 110'),
(1121, 86, '2020-08-29 17:02:16', 2, 'Stock location 11 updated for 119'),
(1122, 1, '2020-08-30 08:31:44', 3, 'Logged in.'),
(1123, 1, '2020-09-04 17:50:29', 3, 'Logged in.'),
(1124, 86, '2020-09-04 18:09:44', 3, 'Stock location 5 updated for 82'),
(1125, 1, '2020-10-10 20:30:03', 3, 'Logged in.'),
(1126, 1, '2020-11-15 06:40:37', 3, 'Logged in.'),
(1127, 86, '2020-11-15 08:03:06', 3, 'Stock location 5 updated for 54'),
(1128, 1, '2020-11-22 12:13:49', 2, 'Logged in.'),
(1129, 1, '2020-11-22 14:29:29', 2, 'Logged in.'),
(1130, 86, '2020-11-22 14:42:55', 2, 'Stock location 13 updated for 134'),
(1131, 86, '2020-11-22 15:20:40', 2, 'Stock location 9 updated for 108'),
(1132, 86, '2020-11-22 21:24:45', 2, 'Stock location 15 updated for 181'),
(1133, 1, '2020-12-09 09:50:15', 2, 'Logged in.'),
(1134, 1, '2020-12-09 11:01:13', 2, 'Logged in.'),
(1135, 1, '2020-12-14 16:29:10', 2, 'Logged in.'),
(1136, 86, '2020-12-14 17:55:50', 2, 'Stock location 5 updated for 51'),
(1137, 1, '2020-12-22 08:55:43', 2, 'Logged in.'),
(1138, 1, '2020-12-23 21:34:04', 2, 'Logged in.'),
(1139, 1, '2020-12-23 23:51:03', 2, 'Logged in.'),
(1140, 86, '2020-12-24 12:43:06', 2, 'Stock location 3 updated for 168'),
(1141, 1, '2021-01-16 15:55:40', 2, 'Logged in.'),
(1142, 1, '2021-01-16 16:01:50', 2, 'Logged in.'),
(1143, 86, '2021-01-16 16:13:39', 2, 'Stock location 5 updated for 65'),
(1144, 86, '2021-01-16 16:16:56', 2, 'Stock location 15 updated for 189'),
(1145, 1, '2021-01-16 16:43:21', 2, 'Logged in.'),
(1146, 86, '2021-01-16 16:43:58', 2, 'Stock location 1 updated for 8'),
(1147, 1, '2021-01-16 18:26:09', 2, 'Logged in.'),
(1148, 86, '2021-01-16 18:28:14', 2, 'Stock location 16 updated for 205'),
(1149, 86, '2021-01-16 18:29:07', 2, 'Stock location 16 updated for 220'),
(1150, 1, '2021-01-27 06:44:52', 2, 'Logged in.'),
(1151, 86, '2021-01-27 06:46:44', 2, 'Stock location 5 updated for 83'),
(1152, 1, '2021-02-02 21:25:10', 2, 'Logged in.'),
(1153, 86, '2021-02-02 21:38:20', 2, 'Stock location 13 updated for 137'),
(1154, 86, '2021-02-02 21:51:46', 2, 'Stock location 10 updated for 111'),
(1155, 86, '2021-02-02 21:52:01', 2, 'Stock location 12 updated for 126'),
(1156, 1, '2021-02-10 12:46:44', 2, 'Logged in.'),
(1157, 1, '2021-02-15 15:52:05', 2, 'Logged in.'),
(1158, 1, '2021-03-11 22:19:40', 2, 'Logged in.'),
(1159, 1, '2021-04-05 14:35:06', 2, 'Logged in.'),
(1160, 1, '2021-06-01 14:28:31', 2, 'Logged in.'),
(1161, 1, '2021-06-17 07:08:44', 2, 'Logged in.'),
(1162, 1, '2021-08-03 06:04:13', 2, 'Logged in.'),
(1163, 86, '2021-08-03 06:05:51', 2, 'Stock location 3 updated for 168'),
(1164, 1, '2021-11-22 19:29:08', 3, 'Logged in.'),
(1165, 1, '2021-11-22 19:29:21', 3, 'Logged in.'),
(1166, 1, '2021-11-22 19:30:02', 3, 'Logged in.'),
(1167, 1, '2021-11-22 19:46:05', 1, 'Logged in.'),
(1168, 1, '2021-11-22 19:46:12', 3, 'Logged in.'),
(1169, 1, '2021-11-22 19:46:16', 2, 'Logged in.'),
(1170, 1, '2021-11-22 19:50:19', 3, 'Logged in.'),
(1171, 1, '2021-11-22 19:55:22', 3, 'Logged in.'),
(1172, 1, '2021-11-22 20:06:30', 3, 'Logged in.'),
(1173, 1, '2021-11-22 20:09:55', 3, 'Logged in.'),
(1174, 1, '2021-11-22 20:11:55', 3, 'Logged in.'),
(1175, 1, '2021-11-22 20:16:49', 3, 'Logged in.'),
(1176, 1, '2021-11-22 21:25:30', 3, 'Logged in.'),
(1177, 1, '2021-11-22 21:45:08', 3, 'Logged in.'),
(1178, 1, '2021-11-23 08:02:14', 3, 'Logged in.'),
(1179, 1, '2021-12-13 13:56:47', 3, 'Logged in.'),
(1180, 1, '2021-12-13 13:57:02', 3, 'Logged in.'),
(1181, 1, '2021-12-13 13:57:17', 3, 'Logged in.'),
(1182, 1, '2021-12-13 14:15:31', 3, 'Logged in.'),
(1183, 1, '2021-12-13 14:27:20', 3, 'Logged in.'),
(1184, 1, '2021-12-13 14:29:49', 3, 'Logged in.'),
(1185, 1, '2022-01-04 11:44:09', 3, 'Logged in.'),
(1186, 1, '2022-01-05 19:55:47', 3, 'Logged in.'),
(1187, 1, '2022-01-05 20:42:17', 3, 'Logged in.'),
(1188, 54, '2022-01-05 20:45:28', 3, 'Part created: LM337'),
(1189, 86, '2022-01-05 20:47:35', 3, 'Stock location 5 assigned to 323'),
(1190, 53, '2022-01-05 20:48:18', 3, 'Part updated: LM317 TO220'),
(1191, 86, '2022-01-05 20:48:58', 3, 'Stock location 5 updated for 67'),
(1192, 45, '2022-01-05 20:50:11', 3, 'Part footprint created: TO220'),
(1193, 53, '2022-01-05 20:50:38', 3, 'Part updated: LM337'),
(1194, 53, '2022-01-05 20:50:56', 3, 'Part updated: 7805 TO220'),
(1195, 53, '2022-01-05 20:51:14', 3, 'Part updated: LM317 TO220'),
(1196, 53, '2022-01-05 20:51:15', 3, 'Part updated: LM317 TO220'),
(1197, 1, '2022-01-07 21:55:13', 3, 'Logged in.'),
(1198, 86, '2022-01-07 21:56:50', 3, 'Stock location 10 updated for 110'),
(1199, 1, '2022-02-02 08:10:00', 3, 'Logged in.'),
(1200, 1, '2022-04-26 19:13:58', 3, 'Logged in.'),
(1201, 1, '2022-04-28 06:05:01', 3, 'Logged in.'),
(1202, 1, '2022-06-26 19:21:30', 3, 'Logged in.'),
(1203, 75, '2022-06-26 19:23:18', 3, 'User created: Berk: Berk'),
(1204, 1, '2022-06-26 19:44:33', 4, 'Logged in.'),
(1205, 22, '2022-06-26 20:01:16', 3, 'Component deleted: 1'),
(1206, 2, '2022-06-26 20:21:57', 3, 'Logged out.'),
(1207, 1, '2022-06-26 20:21:59', 1, 'Logged in.'),
(1208, 88, '2022-06-26 20:23:04', 1, 'Role created: Viewer'),
(1209, 90, '2022-06-26 20:24:00', 1, 'Role deleted: 3'),
(1210, 1, '2022-06-26 20:40:42', 1, 'Logged in.'),
(1211, 1, '2022-06-29 07:43:20', 4, 'Logged in.'),
(1212, 1, '2022-07-11 18:36:49', 1, 'Logged in.'),
(1213, 1, '2022-07-11 20:50:52', 1, 'Logged in.'),
(1214, 1, '2022-07-19 17:27:59', 1, 'Logged in.'),
(1215, 1, '2022-07-19 21:57:12', 1, 'Logged in.'),
(1216, 1, '2022-07-20 09:11:30', 1, 'Logged in.'),
(1217, 1, '2022-07-20 20:53:26', 1, 'Logged in.'),
(1218, 1, '2022-07-20 20:54:23', 4, 'Logged in.'),
(1219, 1, '2022-07-21 15:54:37', 1, 'Logged in.'),
(1220, 1, '2022-07-21 20:22:16', 1, 'Logged in.'),
(1221, 1, '2022-07-21 20:55:47', 1, 'Logged in.'),
(1222, 1, '2022-07-21 21:11:51', 1, 'Logged in.'),
(1223, 1, '2022-07-21 21:16:50', 1, 'Logged in.'),
(1224, 1, '2022-07-21 21:20:43', 1, 'Logged in.'),
(1225, 1, '2022-07-21 21:36:59', 1, 'Logged in.'),
(1226, 1, '2022-07-21 21:55:57', 1, 'Logged in.'),
(1227, 1, '2022-07-21 22:03:54', 1, 'Logged in.'),
(1228, 1, '2022-07-21 22:04:29', 1, 'Logged in.'),
(1229, 1, '2022-07-21 22:15:23', 1, 'Logged in.'),
(1230, 1, '2022-07-21 22:28:15', 1, 'Logged in.'),
(1231, 1, '2022-07-31 06:41:46', 1, 'Logged in.'),
(1232, 1, '2022-08-07 08:04:34', 1, 'Logged in.'),
(1233, 1, '2022-08-07 08:26:58', 1, 'Logged in.'),
(1234, 83, '2022-08-07 08:29:02', 1, 'Location created: Big transparent box'),
(1235, 54, '2022-08-07 08:30:44', 1, 'Part created: Isolated Power Supply AC-DC 5V 0.7A'),
(1236, 86, '2022-08-07 08:31:08', 1, 'Stock location 19 assigned to 324'),
(1237, 86, '2022-08-07 08:44:15', 1, 'Stock location 19 updated for 42'),
(1238, 86, '2022-08-07 08:51:17', 1, 'Stock location 19 updated for 42'),
(1239, 86, '2022-08-07 08:51:30', 1, 'Stock location 19 updated for 324'),
(1240, 86, '2022-08-07 08:53:41', 1, 'Stock location 19 updated for 14'),
(1241, 86, '2022-08-07 08:53:59', 1, 'Stock location 19 updated for 14'),
(1242, 54, '2022-08-07 09:02:51', 1, 'Part created: DC-DC Adjustable Step-down Module LM2596S'),
(1243, 86, '2022-08-07 09:03:12', 1, 'Stock location 19 assigned to 325'),
(1244, 54, '2022-08-07 09:07:36', 1, 'Part created: DC-DC Adjustable Step-up Module LM2577S'),
(1245, 86, '2022-08-07 09:07:53', 1, 'Stock location 19 assigned to 326'),
(1246, 54, '2022-08-07 09:14:58', 1, 'Part created: Bluetooth USB TF MP3 Decoder Module 2x3W'),
(1247, 86, '2022-08-07 09:16:33', 1, 'Stock location 19 assigned to 327'),
(1248, 86, '2022-08-07 09:23:20', 1, 'Stock location 19 updated for 224'),
(1249, 86, '2022-08-07 09:30:02', 1, 'Stock location 19 updated for 36'),
(1250, 86, '2022-08-07 09:30:14', 1, 'Stock location 19 updated for 36'),
(1251, 86, '2022-08-07 09:31:22', 1, 'Stock location 19 updated for 109'),
(1252, 86, '2022-08-07 09:44:41', 1, 'Stock location 19 updated for 5'),
(1253, 53, '2022-08-07 09:47:41', 1, 'Part updated: 433MHz HC-12 Arduino Board Wireless'),
(1254, 86, '2022-08-07 09:51:51', 1, 'Stock location 19 updated for 10'),
(1255, 86, '2022-08-07 10:06:54', 1, 'Stock location 19 updated for 15'),
(1256, 86, '2022-08-07 10:09:27', 1, 'Stock location 19 updated for 24'),
(1257, 86, '2022-08-07 10:10:22', 1, 'Stock location 19 updated for 4'),
(1258, 54, '2022-08-07 10:23:14', 1, 'Part created: Mini 5V 1A Power Bank Module 18650'),
(1259, 86, '2022-08-07 10:23:41', 1, 'Stock location 19 assigned to 328'),
(1260, 54, '2022-08-07 10:29:07', 1, 'Part created: USB 2.0 Video Capture Card adapter TV DVD VHS'),
(1261, 86, '2022-08-07 10:29:23', 1, 'Stock location 19 assigned to 329'),
(1262, 54, '2022-08-07 10:40:32', 1, 'Part created: USB 2.0 Video Capture Card adapter TV DVD VHS'),
(1263, 55, '2022-08-07 10:40:47', 1, 'Part deleted: '),
(1264, 54, '2022-08-07 10:44:21', 1, 'Part created: MT6820-B Universal LVDS Driver Controller Board'),
(1265, 86, '2022-08-07 10:44:43', 1, 'Stock location 19 assigned to 331'),
(1266, 54, '2022-08-07 10:48:26', 1, 'Part created: TTP226 8Ch Capacitive Touch Sensor Module'),
(1267, 86, '2022-08-07 10:50:11', 1, 'Stock location 19 assigned to 332'),
(1268, 86, '2022-08-07 10:54:31', 1, 'Stock location 19 updated for 25'),
(1269, 86, '2022-08-07 11:02:56', 1, 'Stock location 19 updated for 12'),
(1270, 86, '2022-08-07 11:07:08', 1, 'Stock location 19 updated for 43'),
(1271, 54, '2022-08-07 11:09:57', 1, 'Part created: NCP1117-5 1A LDO'),
(1272, 53, '2022-08-07 11:10:35', 1, 'Part updated: NCP1117-5 1A LDO'),
(1273, 86, '2022-08-07 11:10:44', 1, 'Stock location 19 assigned to 333'),
(1274, 54, '2022-08-07 11:22:03', 1, 'Part created: L298N Motor Driver Module 2A'),
(1275, 86, '2022-08-07 11:22:19', 1, 'Stock location 19 assigned to 334'),
(1276, 86, '2022-08-07 11:24:44', 1, 'Stock location 19 updated for 32'),
(1277, 86, '2022-08-07 11:28:27', 1, 'Stock location 19 updated for 35'),
(1278, 86, '2022-08-07 11:45:42', 1, 'Stock location 19 updated for 239'),
(1279, 86, '2022-08-07 12:06:24', 1, 'Stock location 1 updated for 3'),
(1280, 54, '2022-08-07 12:09:08', 1, 'Part created: Arduino Nano LGT8F328P Type-C'),
(1281, 53, '2022-08-07 12:09:38', 1, 'Part updated: Arduino Nano Mini USB'),
(1282, 86, '2022-08-07 12:09:48', 1, 'Stock location 19 assigned to 335'),
(1283, 86, '2022-08-07 12:09:52', 1, 'Stock location 19 updated for 335'),
(1284, 54, '2022-08-07 12:13:49', 1, 'Part created: Arduino Nano V3.0 RF-NANO Micro USB'),
(1285, 86, '2022-08-07 12:14:03', 1, 'Stock location 19 assigned to 336'),
(1286, 54, '2022-08-07 12:16:38', 1, 'Part created: Arduino Pro Atmega32u4 Micro USB'),
(1287, 86, '2022-08-07 12:16:57', 1, 'Stock location 19 assigned to 337'),
(1288, 54, '2022-08-07 12:20:46', 1, 'Part created: ESP32 DEVKIT V1 Micro USB'),
(1289, 86, '2022-08-07 12:20:57', 1, 'Stock location 19 assigned to 338'),
(1290, 83, '2022-08-07 12:39:32', 1, 'Location created: Big transparent box'),
(1291, 86, '2022-08-07 12:39:47', 1, 'Stock location 20 updated for 333'),
(1292, 86, '2022-08-07 12:39:59', 1, 'Stock location 20 updated for 32'),
(1293, 2, '2022-08-07 16:43:37', 0, 'Logged out.'),
(1294, 1, '2022-08-07 16:43:39', 1, 'Logged in.'),
(1295, 1, '2022-08-07 20:16:23', 1, 'Logged in.'),
(1296, 1, '2022-08-08 20:46:05', 1, 'Logged in.'),
(1297, 1, '2022-08-27 11:19:28', 1, 'Logged in.'),
(1298, 1, '2022-08-27 11:25:01', 1, 'Logged in.'),
(1299, 1, '2022-08-31 13:09:30', 1, 'Logged in.'),
(1300, 1, '2022-09-09 09:21:37', 1, 'Logged in.'),
(1301, 1, '2022-09-09 10:16:44', 1, 'Logged in.'),
(1302, 1, '2022-09-09 10:34:49', 1, 'Logged in.'),
(1303, 1, '2022-09-09 10:36:50', 4, 'Logged in.'),
(1304, 1, '2022-09-09 10:58:09', 4, 'Logged in.'),
(1305, 1, '2022-09-17 03:43:54', 1, 'Logged in.'),
(1306, 1, '2022-09-30 12:57:57', 1, 'Logged in.'),
(1307, 1, '2022-10-03 10:26:05', 1, 'Logged in.'),
(1308, 1, '2022-10-09 06:42:31', 1, 'Logged in.'),
(1309, 1, '2022-10-09 06:45:00', 1, 'Logged in.'),
(1310, 1, '2022-10-09 07:43:11', 1, 'Logged in.'),
(1311, 1, '2022-10-09 09:33:06', 1, 'Logged in.'),
(1312, 1, '2022-10-09 22:11:44', 1, 'Logged in.'),
(1313, 1, '2022-10-09 22:49:37', 1, 'Logged in.'),
(1314, 1, '2022-10-09 22:57:54', 1, 'Logged in.'),
(1315, 1, '2022-10-09 22:58:45', 1, 'Logged in.'),
(1316, 1, '2022-10-09 23:01:44', 1, 'Logged in.'),
(1317, 1, '2022-10-09 23:06:25', 1, 'Logged in.'),
(1318, 1, '2022-10-09 23:13:06', 1, 'Logged in.'),
(1319, 1, '2022-10-09 23:35:17', 1, 'Logged in.'),
(1320, 1, '2022-10-09 23:39:41', 1, 'Logged in.'),
(1321, 1, '2022-10-09 23:44:13', 1, 'Logged in.'),
(1322, 1, '2022-10-09 23:48:10', 1, 'Logged in.'),
(1323, 1, '2022-10-10 06:54:39', 1, 'Logged in.'),
(1324, 1, '2022-10-15 17:10:19', 1, 'Logged in.'),
(1325, 1, '2022-11-05 06:42:30', 1, 'Logged in.'),
(1326, 1, '2022-11-28 01:02:06', 2, 'Logged in.'),
(1327, 1, '2022-12-05 09:59:00', 2, 'Logged in.'),
(1328, 1, '2023-01-08 11:34:42', 2, 'Logged in.'),
(1329, 1, '2023-02-13 00:58:44', 2, 'Logged in.'),
(1330, 1, '2023-03-05 23:48:07', 2, 'Logged in.'),
(1331, 1, '2023-03-13 13:21:17', 2, 'Logged in.'),
(1332, 58, '2023-03-13 13:32:39', 2, 'Category deleted: 48'),
(1333, 56, '2023-03-13 13:33:10', 2, 'Category updated: IC MCU'),
(1334, 58, '2023-03-13 13:33:59', 2, 'Category deleted: 95'),
(1335, 53, '2023-03-13 13:35:10', 2, 'Part updated: ATMEGA32U4-AU TQFP44'),
(1336, 1, '2023-03-19 15:22:36', 2, 'Logged in.'),
(1337, 1, '2023-03-19 16:30:40', 2, 'Logged in.'),
(1338, 1, '2023-03-19 16:59:45', 2, 'Logged in.'),
(1339, 84, '2023-03-19 17:00:50', 2, 'Location updated: Box E2'),
(1340, 84, '2023-03-19 17:02:02', 2, 'Location updated: Plastic Box 2 Mini'),
(1341, 86, '2023-03-19 17:03:03', 2, 'Stock location 14 assigned to 282'),
(1342, 86, '2023-03-19 17:04:07', 2, 'Stock location 14 updated for 155'),
(1343, 86, '2023-03-19 17:06:43', 2, 'Stock location 14 updated for 155'),
(1344, 1, '2023-08-22 11:37:50', 2, 'Logged in.'),
(1345, 1, '2023-10-09 12:19:21', 2, 'Logged in.'),
(1346, 1, '2024-01-14 08:42:54', 2, 'Logged in.'),
(1347, 1, '2024-07-17 04:03:18', 2, 'Logged in.'),
(1348, 1, '2024-10-05 21:29:50', 3, 'Logged in.'),
(1349, 1, '2024-11-30 11:37:10', 1, 'Logged in.'),
(1350, 1, '2024-12-07 07:53:14', 1, 'Logged in.'),
(1351, 1, '2024-12-08 12:57:50', 1, 'Logged in.'),
(1352, 1, '2024-12-13 08:48:08', 1, 'Logged in.'),
(1353, 1, '2024-12-13 11:00:55', 1, 'Logged in.'),
(1354, 1, '2025-01-25 07:11:55', 2, 'Logged in.'),
(1355, 53, '2025-01-25 07:13:19', 2, 'Part updated: Z0103 Triac 1A 600V'),
(1356, 53, '2025-01-25 07:14:35', 2, 'Part updated: WS02S 2.5mm 2P'),
(1357, 53, '2025-01-25 07:16:02', 2, 'Part updated: 10R 0.25W'),
(1358, 53, '2025-01-25 07:17:13', 2, 'Part updated: 2P4M THYRISTOR 400V 2A TO202'),
(1359, 1, '2025-01-25 07:37:14', 1, 'Logged in.'),
(1360, 1, '2025-01-25 13:28:08', 1, 'Logged in.'),
(1361, 1, '2025-02-07 15:33:08', 1, 'Logged in.'),
(1362, 1, '2025-03-18 22:14:14', 1, 'Logged in.'),
(1363, 1, '2025-04-27 09:25:56', 2, 'Logged in.'),
(1364, 1, '2025-06-23 15:56:44', 2, 'Logged in.'),
(1365, 1, '2025-08-31 12:21:47', 2, 'Logged in.'),
(1366, 1, '2025-08-31 12:22:16', 2, 'Logged in.'),
(1367, 1, '2025-10-20 08:05:39', 2, 'Logged in.'),
(1368, 1, '2025-10-27 16:17:52', 2, 'Logged in.'),
(1369, 1, '2025-10-31 12:27:43', 1, 'Logged in.'),
(1370, 1, '2025-12-09 14:28:55', 2, 'Logged in.'),
(1371, 1, '2025-12-09 14:48:04', 2, 'Logged in.'),
(1372, 1, '2025-12-09 23:22:14', 2, 'Logged in.'),
(1373, 1, '2026-03-03 12:24:48', 2, 'Logged in.'),
(1374, 1, '2026-03-28 16:06:11', 2, 'Logged in.'),
(1375, 1, '2026-07-05 08:29:39', 2, 'Logged in.'),
(1376, 1, '2026-07-05 09:00:37', 2, 'Logged in.'),
(1377, 83, '2026-07-05 10:00:00', 1, 'Location created: Grid Storage Box 1'),
(1378, 54, '2026-07-05 10:01:00', 1, 'Part created: Arduino Nano USB-C LGT8F328'),
(1379, 54, '2026-07-05 10:01:00', 1, 'Part created: Arduino NanoRF USB-Micro ATMEGA328P'),
(1380, 54, '2026-07-05 10:01:00', 1, 'Part created: Arduino NanoRF USB-C ATMEGA328P'),
(1381, 54, '2026-07-05 10:01:00', 1, 'Part created: Arduino Nano USB-C ATMEGA328P'),
(1382, 54, '2026-07-05 10:01:00', 1, 'Part created: Black Pill USB-Micro STM32F103C8T6'),
(1383, 54, '2026-07-05 10:01:00', 1, 'Part created: Blue Pill USB-Micro STM32F103C8T6'),
(1384, 54, '2026-07-05 10:01:00', 1, 'Part created: ESP-32S USB-Micro ESP32-WROOM-32'),
(1385, 54, '2026-07-05 10:01:00', 1, 'Part created: ESP32 USB-C ESP32-WROOM-32 with CH340'),
(1386, 54, '2026-07-05 10:01:00', 1, 'Part created: ESP32-C3 Super Mini USB-C'),
(1387, 54, '2026-07-05 10:01:00', 1, 'Part created: STM32F030F4P6 Development Board (Blue)'),
(1388, 54, '2026-07-05 10:01:00', 1, 'Part created: USB Password Manager STM32F070'),
(1389, 54, '2026-07-05 10:01:00', 1, 'Part created: ATMEGA32U4 Development board USB-Micro'),
(1390, 54, '2026-07-05 10:01:00', 1, 'Part created: CH32V003 Development board USB-C'),
(1391, 54, '2026-07-05 10:01:00', 1, 'Part created: Mini STM32F103C8T6 Development Board USB-C with CH340'),
(1392, 54, '2026-07-05 10:01:00', 1, 'Part created: Mini STM32F103C8T6 Development Board USB-C'),
(1393, 54, '2026-07-05 10:01:00', 1, 'Part created: ESP-01S Module'),
(1394, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 339'),
(1395, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 340'),
(1396, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 341'),
(1397, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 342'),
(1398, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 343'),
(1399, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 344'),
(1400, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 345'),
(1401, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 346'),
(1402, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 347'),
(1403, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 348'),
(1404, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 349'),
(1405, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 350'),
(1406, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 351'),
(1407, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 352'),
(1408, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 353'),
(1409, 86, '2026-07-05 10:02:00', 1, 'Stock location 21 assigned to 354'),
(1410, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-DevBoard'),
(1411, 84, '2026-07-05 11:00:00', 1, 'Location updated: Bag-Metal'),
(1412, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Mini-1'),
(1413, 84, '2026-07-05 11:00:00', 1, 'Location updated: Virtual-OnUse'),
(1414, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Big-1'),
(1415, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-1206-1'),
(1416, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-1206-2'),
(1417, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-1206-3'),
(1418, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-1206-Cap'),
(1419, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-0805-1'),
(1420, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-0805-2'),
(1421, 84, '2026-07-05 11:00:00', 1, 'Location updated: Tape-0805-3'),
(1422, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-IC-1'),
(1423, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Mini-2'),
(1424, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Parts-1'),
(1425, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Parts-2'),
(1426, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Robot'),
(1427, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-PCB-JLC'),
(1428, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Clear-A'),
(1429, 84, '2026-07-05 11:00:00', 1, 'Location updated: Box-Clear-B'),
(1430, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 5'),
(1431, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 8'),
(1432, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 12'),
(1433, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 14'),
(1434, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 22'),
(1435, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 25'),
(1436, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 29'),
(1437, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 32'),
(1438, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 34'),
(1439, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 35'),
(1440, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 39'),
(1441, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 40'),
(1442, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 41'),
(1443, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 49'),
(1444, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 51'),
(1445, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 52'),
(1446, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 53'),
(1447, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 55'),
(1448, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 56'),
(1449, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 57'),
(1450, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 63'),
(1451, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 67'),
(1452, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 76'),
(1453, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 77'),
(1454, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 78'),
(1455, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 81'),
(1456, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 82'),
(1457, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 83'),
(1458, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 84'),
(1459, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 88');
INSERT INTO `log` (`logid`, `logtype`, `logdate`, `uid`, `logmsg`) VALUES
(1460, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 91'),
(1461, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 93'),
(1462, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 96'),
(1463, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 97'),
(1464, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 100'),
(1465, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 101'),
(1466, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 102'),
(1467, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 103'),
(1468, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 104'),
(1469, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 109'),
(1470, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 110'),
(1471, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 119'),
(1472, 58, '2026-07-05 11:01:00', 1, 'Category deleted: 2'),
(1473, 75, '2026-07-05 15:44:12', 2, 'User created: api: api');

-- --------------------------------------------------------

--
-- Table structure for table `macs`
--

CREATE TABLE `macs` (
  `macid` int(10) UNSIGNED NOT NULL,
  `macaddr` varchar(20) DEFAULT NULL,
  `unitid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mfgdocs`
--

CREATE TABLE `mfgdocs` (
  `mfgdocid` int(10) UNSIGNED NOT NULL,
  `assyid` int(10) UNSIGNED DEFAULT NULL,
  `mfgdocpath` varchar(120) DEFAULT NULL,
  `mfgdocdescr` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parts`
--

CREATE TABLE `parts` (
  `partid` int(10) UNSIGNED NOT NULL,
  `partdescr` varchar(100) DEFAULT NULL,
  `footprint` int(10) UNSIGNED DEFAULT NULL,
  `partcatid` int(10) UNSIGNED DEFAULT NULL,
  `partnumber` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `parts`
--

INSERT INTO `parts` (`partid`, `partdescr`, `footprint`, `partcatid`, `partnumber`) VALUES
(3, 'Arduino Nano Mini USB', 0, 125, 'AX000003D'),
(4, 'MB102 Breadboard Power Supply Module 3.3V/5V', 0, 127, 'AX000004L'),
(5, 'Tiny RTC I2C Module', 0, 133, 'AX000005T'),
(6, 'MT3608 2A DC-DC Step Up', 0, 127, 'AX000006B'),
(7, 'STM32F103C8T6 ARM STM32 Minimum System Development', 0, 125, 'AX000007J'),
(8, 'MAX6675 K-Type SPI Thermocouple Sensor Module', 0, 128, 'AX000008R'),
(9, 'Nodemcu v3.2 AMICA ESP8266 WiFi Module', 0, 125, 'AX000009Z'),
(10, '433MHz HC-12 Arduino Board Wireless', 0, 129, 'AX000010M'),
(11, 'Ultrasonic Module HC-SR04', 0, 128, 'AX000011U'),
(12, 'Ultrasonic Module HC-SR04 + Bracket', 0, 128, 'AX000012C'),
(13, 'Ultrasonic Module US-015 + Bracket', 0, 128, 'AX000013K'),
(14, '5A DC-DC Adjustable Step-down Module XL4005', 0, 127, 'AX000014S'),
(15, '0BF9 433Mhz Wireless RF Transmitter + Receiver', 0, 129, 'AX000015A'),
(16, 'Bluetooth Module HC-05 SMT', 0, 129, 'AX000016I'),
(17, 'ESP8266 WiFi Module SMD', 0, 129, 'AX000017Q'),
(18, 'ESP8266 WiFi Module THT', 0, 129, 'AX000018Y'),
(19, '0.96\'\' OLED Module 128X64 LCD Display I2C', 0, 131, 'AX000019G'),
(20, 'USB to TTL Converter PL2303', 0, 126, 'AX000020T'),
(21, 'MAX7219 8x8 LED Matrix Module', 0, 131, 'AX000021B'),
(22, 'ULN2003 Stepper Driver', 0, 130, 'AX000022J'),
(23, 'Arduino Uno Clone', 0, 125, 'AX000023R'),
(24, 'Arduino Uno Ethernet Shield V1.1 No SD', 0, 129, 'AX000024Z'),
(25, 'Motor Drive Shield L293D For Arduino Uno', 0, 130, 'AX000025H'),
(26, 'PicKit3 Programmer', 0, 126, 'AX000026P'),
(27, '5V 7-12V Mini MP3 Player Module with USB+IR Remote Controller', 0, 132, 'AX000027X'),
(28, 'MiNi ENC28J60 Ethernet LAN Network Module SPI', 0, 129, 'AX000028F'),
(29, '5-12V LED 3528 5050 Strip String Light Dimmer', 0, 133, 'AX000029N'),
(30, '100K ohm 3950 1% NTC Thermistor With Cable', 0, 121, 'AX000030A'),
(31, 'IDC10 Male to Male Cable 15-25cm', 0, 4, 'AX000031I'),
(32, 'TCRT5000 Optocoupler', 0, 121, 'AX000032Q'),
(33, 'Arduino Nano PCB', 0, 65, 'AX000033Y'),
(34, 'Arduino Pro Mini', 0, 125, 'AX000034G'),
(35, 'MT8870 DTMF Decoder Module', 0, 129, 'AX000035O'),
(36, 'A4988 Stepper Motor Driver Module', 0, 130, 'AX000036W'),
(37, 'ACS712 Current Sensor Module', 0, 128, 'AX000037E'),
(38, 'HS02 Connector', 0, 24, 'AX000038M'),
(39, 'WS02S 2.5mm 2P', 0, 24, 'AX000039U'),
(40, 'Arduino Uno LCD Keypad Shield', 0, 131, 'AX000040H'),
(41, 'L9110 Dual-Channel H-Bridge Motor Driver Module', 0, 130, 'AX000041P'),
(42, 'Isolated Power Supply AC-DC 12V 0.35A', 0, 127, 'AX000042X'),
(43, 'USB to RS485 CH340G Chinese', 0, 126, 'AX000043F'),
(44, 'LCD 20x4 Character HD44780', 0, 61, 'AX000044N'),
(45, 'Serial I2C LCD Display Adapter', 0, 131, 'AX000045V'),
(46, 'Battery 18650 3.7V', 0, 3, 'AX000046D'),
(47, 'Buzzer 12mm Internal Oscilator', 0, 62, 'AX000047L'),
(48, 'IDC10 BH10 Conenctor Male', 0, 28, 'AX000048T'),
(49, 'WF2S 2.54mm 2P Male', 0, 28, 'AX000049B'),
(50, 'HU2 2.54mm 2P Female', 0, 24, 'AX000050O'),
(51, '1xPin Header 2.54mm', 0, 120, 'AX000051W'),
(52, 'WF10S 2.54mm 10P Male', 0, 28, 'AX000052E'),
(53, 'HU10 2.54mm 10P Female', 0, 120, 'AX000053M'),
(54, '1xPin Header 2.54mm Right Angle', 0, 24, 'AX000054U'),
(55, '2xPin Header 2.54mm', 0, 24, 'AX000055C'),
(56, 'IDC10 Conenctor Female', 0, 24, 'AX000056K'),
(57, 'DU06 2.00mm 6P Female', 0, 24, 'AX000057S'),
(58, 'DW06S 2.00mm 6P Male', 0, 24, 'AX000058A'),
(59, '40W 3D Printer Heater', 0, 62, 'AX000059I'),
(60, 'PNB Connector 14mm Metal', 0, 24, 'AX000060V'),
(61, 'HU5 2.54mm 5P Female', 0, 120, 'AX000061D'),
(62, 'WF3S 2.54mm 3P Male', 0, 24, 'AX000062L'),
(63, 'WF4S 2.54mm 4P Male', 0, 24, 'AX000063T'),
(64, '1xPin Header 2.54mm Female', 0, 120, 'AX000064B'),
(65, '7805 TO220', 32, 44, 'AX000065J'),
(66, 'LED 5mm Red', 0, 59, 'AX000066R'),
(67, 'LM317 TO220', 32, 44, 'AX000067Z'),
(68, 'L297 DIP20', 8, 43, 'AX000068H'),
(69, '2P4M THYRISTOR 400V 2A TO202', 0, 123, 'AX000069P'),
(70, 'BC557 TO92 PNP 45V 100mA', 0, 75, 'AX000070C'),
(71, 'BC337 TO92 NPN 45V 500mA', 0, 75, 'AX000071K'),
(72, 'M3 Nut', 0, 62, 'AX000072S'),
(73, 'WB-102 Solderless Breadboard', 0, 65, 'AX000073A'),
(74, 'Solderless Breadboard Jumpers', 0, 4, 'AX000074I'),
(75, 'BC546 NPN 80V 100mA', 0, 75, 'AX000075Q'),
(76, 'LED 5mm White', 0, 59, 'AX000076Y'),
(77, 'BC547 NPN 50V 100mA', 0, 75, 'AX000077G'),
(78, 'LED 5x5mm Piranha White', 0, 59, 'AX000078O'),
(79, 'LED 3mm Red', 0, 59, 'AX000079W'),
(80, 'LED 3mm White', 0, 59, 'AX000080J'),
(81, 'LED 3mm Yellow', 0, 59, 'AX000081R'),
(82, 'Jumper 2P 2.54mm', 0, 24, 'AX000082Z'),
(83, 'LM35 TO92', 0, 121, 'AX000083H'),
(84, 'HGTG12N60A4D TO247 IGBT 600V 54A 167W', 0, 75, 'AX000084P'),
(85, '16MHz Oscilator', 0, 64, 'AX000085X'),
(86, '4MHz Oscillator', 0, 64, 'AX000086F'),
(87, '3.58MHz Oscillator', 0, 64, 'AX000087N'),
(88, 'IRFZ44N N-MOS 55V 49A 94W 0.0175R', 0, 80, 'AX000088V'),
(89, 'Universal PCB 130x60mm', 0, 65, 'AX000089D'),
(90, 'Universal PCB 90x60mm', 0, 65, 'AX000090Q'),
(91, 'M3x20 Bolt', 0, 62, 'AX000091Y'),
(92, 'M3x10 Bolt', 0, 62, 'AX000092G'),
(93, '330uF 200V Electrolytic Cap', 0, 10, 'AX000093O'),
(94, '470uF 200V Electrolytic Cap', 0, 10, 'AX000094W'),
(95, '2200uF 35V Electrolytic Cap', 0, 10, 'AX000095E'),
(96, '3300uF 35V Electrolytic Cap', 0, 10, 'AX000096M'),
(97, '2200uF 16V Electrolytic Cap', 0, 10, 'AX000097U'),
(98, 'BTB16-800BW 16A 800V Triac', 0, 123, 'AX000098C'),
(99, '330R 1206', 0, 68, 'AX000099K'),
(100, '220R 1206', 0, 68, 'AX000100L'),
(101, '100R 1206', 0, 68, 'AX000101T'),
(102, '100K 1206', 0, 68, 'AX000102B'),
(103, '10K 1206', 0, 68, 'AX000103J'),
(104, '5.6K 1206', 0, 68, 'AX000104R'),
(105, '1K 1206', 19, 68, 'AX000105Z'),
(106, '2K 1206', 19, 68, 'AX000106H'),
(107, '22p 1206', 19, 6, 'AX000107P'),
(108, '100n 1206', 0, 6, 'AX000108X'),
(109, 'RFID RC522 Module 13.56Mhz + Key + Card', 0, 128, 'AX000109F'),
(110, '10K 0805', 0, 68, 'AX000110S'),
(111, '1M 0805', 0, 68, 'AX000111A'),
(112, '2.2K 0805', 17, 68, 'AX000112I'),
(113, '750K 0805', 0, 68, 'AX000113Q'),
(114, '75K 0805', 0, 68, 'AX000114Y'),
(115, '750R 0805', 0, 68, 'AX000115G'),
(117, '47R 0805', 0, 68, 'AX000117W'),
(118, '47K 0805', 17, 68, 'AX000118E'),
(119, '470R 0805', 17, 68, 'AX000119M'),
(120, '470K 0805', 17, 68, 'AX000120Z'),
(121, '4.7K 0805', 17, 68, 'AX000121H'),
(122, '22R 0805', 17, 68, 'AX000122P'),
(123, '220R 0805', 17, 68, 'AX000123X'),
(124, '22K 0805', 17, 68, 'AX000124F'),
(125, '0R 0805', 17, 68, 'AX000125N'),
(126, '1K 0805', 17, 68, 'AX000126V'),
(127, '100K 0805', 17, 68, 'AX000127D'),
(128, '220K 0805', 17, 68, 'AX000128L'),
(129, '6.8K 0805', 17, 68, 'AX000129T'),
(130, 'ULN2003', 6, 42, 'AX000130G'),
(131, 'SN74HCT245N', 8, 46, 'AX000131O'),
(132, 'CD4066BE', 4, 46, 'AX000132W'),
(133, 'SN74HC74N', 4, 46, 'AX000133E'),
(134, 'LM358', 3, 43, 'AX000134M'),
(135, 'CD74HCT08', 4, 46, 'AX000135U'),
(136, 'CD4017BE', 6, 46, 'AX000136C'),
(137, 'SN74HC595N', 6, 46, 'AX000137K'),
(138, 'SN74HC595N', 22, 46, 'AX000138S'),
(139, 'IR2101', 3, 42, 'AX000139A'),
(140, 'L293DD', 23, 42, 'AX000140N'),
(141, 'IR2112', 4, 42, 'AX000141V'),
(142, 'CD74HC154E', 11, 46, 'AX000142D'),
(143, 'ATMEGA32A', 16, 94, 'AX000143L'),
(144, 'PIC18F4520', 16, 94, 'AX000144T'),
(145, 'PIC18F4550', 16, 94, 'AX000145B'),
(146, 'MT8870BE', 7, 42, 'AX000146J'),
(147, 'PIC16F73', 13, 94, 'AX000147R'),
(148, 'ATMEGA328P', 13, 94, 'AX000148Z'),
(149, 'MAX6675', 24, 42, 'AX000149H'),
(150, 'MAX485', 24, 42, 'AX000150U'),
(151, 'ACS108-6S', 25, 123, 'AX000151C'),
(152, 'ATTINY44A', 26, 94, 'AX000152K'),
(153, 'PIC16F628A', 27, 94, 'AX000153S'),
(154, 'ATTINY13A-SU', 24, 94, 'AX000154A'),
(155, 'PIC12F675', 24, 94, 'AX000155I'),
(156, 'ML4425CS', 20, 42, 'AX000156Q'),
(157, 'PIC16F819', 27, 94, 'AX000157Y'),
(158, 'DS18B20', 28, 121, 'AX000158G'),
(159, 'NO Thermal Switch 50C', 0, 121, 'AX000159O'),
(160, 'TL072', 3, 43, 'AX000160B'),
(161, 'NTC 100K', 0, 121, 'AX000161J'),
(162, 'BCR108S', 29, 73, 'AX000162R'),
(163, 'BT131-600', 28, 123, 'AX000163Z'),
(164, 'SS34A', 0, 37, 'AX000164H'),
(165, 'IRFL9014', 25, 79, 'AX000165P'),
(166, 'MCP23S17-E/SS', 30, 42, 'AX000166X'),
(167, 'BC817-40', 31, 73, 'AX000167F'),
(168, 'SS14 40V 1A', 0, 37, 'AX000168N'),
(169, 'SS310A 100V 3A', 0, 37, 'AX000169V'),
(170, 'IRLML6344 NMOS 30V 5A', 31, 79, 'AX000170I'),
(171, 'LEG-12F', 0, 113, 'AX000171Q'),
(172, '3.7V 950mA Li-ion', 0, 3, 'AX000172Y'),
(174, 'RJ45', 0, 24, 'AX000174O'),
(175, 'RJ45 Cover', 0, 21, 'AX000175W'),
(176, 'USB Female Type B Connector', 0, 24, 'AX000176E'),
(177, 'BULA20k Banana Plug 4mm', 0, 24, 'AX000177M'),
(178, 'Binding Post For 4mm Banana', 0, 24, 'AX000178U'),
(179, '470K Mono', 0, 66, 'AX000179C'),
(180, '50K Stereo', 0, 66, 'AX000180P'),
(181, '22K Stereo', 0, 66, 'AX000181X'),
(182, 'TO-220 Bushing Nippel', 0, 62, 'AX000182F'),
(183, 'TS-502 3P 5.0mm', 0, 24, 'AX000183N'),
(184, 'TS-502 2P 5.0mm', 0, 24, 'AX000184V'),
(185, 'TBG-5-KB-2P-GN Male PCB', 0, 24, 'AX000185D'),
(186, 'TBW-5-2P-GN Female Cable', 0, 24, 'AX000186L'),
(187, 'TS6P4C-PCB-UH RJ45', 0, 21, 'AX000187T'),
(188, 'DG58C-B 2P 10mm', 0, 26, 'AX000188B'),
(189, 'BD681 NPN 100 V 4 A', 0, 74, 'AX000189J'),
(190, 'Phototransistor 5mm', 0, 121, 'AX000190W'),
(191, 'IR LED 5mm', 0, 59, 'AX000191E'),
(192, 'F581B 2x8P8C 2xRJ45', 0, 21, 'AX000192M'),
(193, 'TS-06 6.0Ñ…6.0x4.3mm Button', 0, 87, 'AX000193U'),
(194, 'TS-06 6.0Ñ…6.0x7.0mm Button', 0, 87, 'AX000194C'),
(195, 'Green LED 5mm', 0, 59, 'AX000195K'),
(196, 'RGB LED 3.5W 25x25mm', 0, 60, 'AX000196S'),
(197, 'KBU810 Single Ph Rectifier 1000V 8A', 0, 33, 'AX000197A'),
(198, 'BR32 Single Ph Rectifier 200V 3A', 0, 33, 'AX000198I'),
(199, 'W10M Single Ph Rectifier 1000V 1.5A', 0, 33, 'AX000199Q'),
(200, 'PNB2x10-2.0', 0, 24, 'AX000200R'),
(201, 'PNB1x8-2.0', 0, 24, 'AX000201Z'),
(202, '670R 0.125W', 0, 69, 'AX000202H'),
(203, '0.68R 1W', 0, 69, 'AX000203P'),
(204, '2K 0.25W', 0, 69, 'AX000204X'),
(205, '330R 0.25W', 0, 69, 'AX000205F'),
(206, '220R 0.25W', 0, 69, 'AX000206N'),
(207, '22K 0.25w', 0, 69, 'AX000207V'),
(208, '47K 0.25W', 0, 69, 'AX000208D'),
(209, '3.3K 0.25', 0, 69, 'AX000209L'),
(210, '1.5R 1W', 0, 69, 'AX000210Y'),
(211, '68K 0.25W', 0, 69, 'AX000211G'),
(212, 'UF4007 Ultra Fast 1000V 1A', 0, 36, 'AX000212O'),
(213, '1N4007 1000V 1A', 0, 36, 'AX000213W'),
(214, '1K 0.25W', 0, 69, 'AX000214E'),
(215, '470R 0.25W', 0, 69, 'AX000215M'),
(216, '100R 0.25', 0, 69, 'AX000216U'),
(217, '10K 0.25W', 0, 69, 'AX000217C'),
(218, '100K 0.25W', 0, 69, 'AX000218K'),
(219, '270R 0.25W', 0, 69, 'AX000219S'),
(220, '160R 0.25W', 0, 69, 'AX000220F'),
(221, '3.3M 0.25W', 0, 69, 'AX000221N'),
(222, '10R 0.25W', 0, 69, 'AX000222V'),
(223, '56K 0.25W', 0, 69, 'AX000223D'),
(224, 'Arduino UNO CNC Shield', 0, 130, 'AX000224L'),
(225, 'Mini MP3 Player', 0, 132, 'AX000225T'),
(226, 'Switch SPDT Round Hole 20mm 6.5A', 0, 90, 'AX000226B'),
(227, 'Switch SPDT Round Hole 14.5mm 3A', 0, 90, 'AX000227J'),
(228, 'MUR160 1A 600V SuperFast', 0, 108, 'AX000228R'),
(229, 'TLE4905L Hall Sensor', 0, 121, 'AX000229Z'),
(230, '5mm Slotted Opto-Coupler', 0, 107, 'AX000230M'),
(231, 'Z0103 Triac 1A 600V', 28, 123, 'AX000231U'),
(232, 'PCB SOIC-16 to DIP16 Adapter', 0, 65, 'AX000232C'),
(233, 'GY-521 MPU6050 Gyroscope Module', 0, 121, 'AX000233K'),
(234, 'Pig tail 3x100', 0, 62, 'AX000234S'),
(235, '0.5mm2 Red 1m', 0, 4, 'AX000235A'),
(236, '0.5mm2 Bue 1m', 0, 4, 'AX000236I'),
(237, 'BAT46 100V 150mA DO35', 0, 108, 'AX000237Q'),
(238, 'USBasp USBISP 3.3V/5V AVR Programmer', 0, 62, 'AX000238Y'),
(239, 'Nucleo-64 STM32F446 Development Board', 0, 125, 'AX000239G'),
(240, '330uF 25V', 0, 10, 'AX000240T'),
(241, '1uF 50V', 0, 10, 'AX000241B'),
(242, '330nF 100V', 0, 11, 'AX000242J'),
(243, '3386 Potentiometer 10K', 0, 66, 'AX000243R'),
(244, 'TIP122 5A 100V NPN Darlington', 0, 74, 'AX000244Z'),
(245, 'Dupont 1x6Pin 2.54mm Header Connector', 0, 120, 'AX000245H'),
(246, '1N4744/BZX85C15 15V 1.3W DO41', 0, 105, 'AX000246P'),
(247, 'QTR-8RC Line Sensor', 0, 121, 'AX000247X'),
(248, 'Micro Gear Motor Metal Gearbox 12V 1000RPM', 0, 62, 'AX000248F'),
(249, 'Pololu Wheel 40x7mm', 0, 62, 'AX000249N'),
(250, 'Motor Holder For N20 Micro Gear Motor', 0, 62, 'AX000250A'),
(251, 'Pololu Ball Caster Mini', 0, 62, 'AX000251I'),
(252, 'USB to USB Mini 1.8m', 0, 4, 'AX000252Q'),
(253, 'USB to USB Micro 1m', 0, 4, 'AX000253Y'),
(254, 'USB to USB Micro 0.5m', 0, 4, 'AX000254G'),
(255, 'USB to USB Micro 1.2m', 0, 4, 'AX000255O'),
(256, 'Micro USB to USB Female 0.2m', 0, 4, 'AX000256W'),
(257, '18650 Battery Holder with Cable', 0, 62, 'AX000257E'),
(258, '47uF 400V', 0, 10, 'AX000258M'),
(259, '100uF 400V', 0, 10, 'AX000259U'),
(260, '22uF 400V', 0, 10, 'AX000260H'),
(261, 'Distance Sensor for Robot', 0, 128, 'AX000261P'),
(262, '2200uF 25V', 0, 10, 'AX000262X'),
(263, 'Arduino ISP Programmer', 0, 124, 'AX000263F'),
(264, '100n 0805', 17, 6, 'AX000264N'),
(265, '10u/16V 1206', 19, 6, 'AX000265V'),
(266, '22p 0805', 17, 6, 'AX000266D'),
(267, 'Q12.000 MHz 3225 SMD', 0, 30, 'AX000267L'),
(268, 'Q16.000 MHz 3225 SMD', 0, 30, 'AX000268T'),
(269, 'Red 1206', 19, 58, 'AX000269B'),
(270, 'Green 1206', 19, 58, 'AX000270O'),
(271, 'Yellow 1206', 19, 58, 'AX000271W'),
(272, 'USB 5 Mini SMD', 0, 16, 'AX000272E'),
(273, 'IRML6402 PMOS 20V 3.7A', 31, 79, 'AX000273M'),
(274, 'IDC6 BH6 Conenctor Male', 0, 28, 'AX000274U'),
(275, 'Mini Slide Switch On-OFF', 0, 89, 'AX000275C'),
(276, 'CH340G', 22, 99, 'AX000276K'),
(277, 'ATMEGA328P-AU', 0, 94, 'AX000277S'),
(280, 'Arduino ISP Programmer PCB', 0, 65, 'AX000280V'),
(281, 'PIC PRO Mini', 0, 124, 'AX000281D'),
(282, 'PIC16F1619 SOIC20W', 23, 94, 'AX000282L'),
(283, 'MCP1703T-5002E/CB', 31, 44, 'AX000283T'),
(284, '1u/50V 0805', 17, 6, 'AX000284B'),
(285, '10u/25V 0805', 17, 6, 'AX000285J'),
(286, 'LED Clock and Temp', 0, 124, 'AX000286R'),
(287, '0R 1206', 19, 68, 'AX000287Z'),
(288, '47R 0805', 17, 68, 'AX000288H'),
(289, 'MCP7940N', 24, 42, 'AX000289P'),
(290, 'ULN2803', 27, 42, 'AX000290C'),
(291, '220uF 25V Electrolytic Cap', 0, 10, 'AX000291K'),
(292, 'QCT32768 (3x8)', 0, 31, 'AX000292S'),
(293, 'MBR0520L', 0, 37, 'AX000293A'),
(294, '78L05ABUTR SOT89', 0, 44, 'AX000294I'),
(295, 'KEYSTONE 1066 Battery Holder CR2032', 0, 62, 'AX000295Q'),
(296, 'HU8 2.54mm 8P Female', 0, 120, 'AX000296Y'),
(297, 'WF8R 2.54mm 8P Male', 0, 28, 'AX000297G'),
(298, 'EG128V-7.5-02P-14', 0, 26, 'AX000298O'),
(299, 'HU3 2.54mm 3P Female', 0, 24, 'AX000299W'),
(300, 'AVR Fuse Reseter', 0, 124, 'AX000300X'),
(301, 'AVR Fuse Reseter PCB', 0, 65, 'AX000301F'),
(302, 'BZV55C12', 0, 106, 'AX000302N'),
(303, 'USB-B Mini', 0, 16, 'AX000303V'),
(304, '6.0Ñ…3.8x2.5mm Button', 0, 87, 'AX000304D'),
(306, 'Timer Board ATMEGA328', 0, 124, 'AX000306T'),
(307, 'BZV55C5V1', 0, 106, 'AX000307B'),
(308, '150pF 1000V', 0, 9, 'AX000308J'),
(309, 'TS-501 2P', 0, 24, 'AX000309R'),
(310, 'TS-501 3P', 0, 24, 'AX000310E'),
(311, '4.7k 1206', 19, 68, 'AX000311M'),
(312, '78M05 TO252', 20, 44, 'AX000312U'),
(313, 'WF3R 2.54mm 3P Male', 0, 24, 'AX000313C'),
(314, 'Timer Board ATMEGA328 PCB', 0, 65, 'AX000314K'),
(315, 'Led Clock and Temp Sensor', 0, 65, 'AX000315S'),
(316, 'PIC Pro Mini Development Board PCB', 0, 65, 'AX000316A'),
(317, 'BH33MA3WHFV HVSOF6', 20, 44, 'AX000317I'),
(318, 'InoBundle 8x8', 0, 124, 'AX000318Q'),
(319, 'ATMEGA32U4-AU TQFP44', 0, 94, 'AX000319Y'),
(320, 'MCP73832T-2ACI/OT Charger', 31, 45, 'AX000320L'),
(321, 'USB B MICRO R/A SMD 2', 0, 16, 'AX000321T'),
(322, 'Matrix 8x8 32x32mm Red', 0, 60, 'AX000322B'),
(323, 'LM337', 32, 44, 'AX000323J'),
(324, 'Isolated Power Supply AC-DC 5V 0.7A', 0, 127, 'AX000324R'),
(325, 'DC-DC Adjustable Step-down Module LM2596S', 0, 127, 'AX000325Z'),
(326, 'DC-DC Adjustable Step-up Module LM2577S', 0, 127, 'AX000326H'),
(327, 'Bluetooth USB TF MP3 Decoder Module 2x3W', 0, 132, 'AX000327P'),
(328, 'Mini 5V 1A Power Bank Module 18650', 0, 127, 'AX000328X'),
(329, 'USB 2.0 Video Capture Card adapter TV DVD VHS', 0, 132, 'AX000329F'),
(331, 'MT6820-B Universal LVDS Driver Controller Board', 0, 131, 'AX000331A'),
(332, 'TTP226 8Ch Capacitive Touch Sensor Module', 0, 128, 'AX000332I'),
(333, 'NCP1117-5 1A LDO', 25, 44, 'AX000333Q'),
(334, 'L298N Motor Driver Module 2A', 0, 130, 'AX000334Y'),
(335, 'Arduino Nano LGT8F328P Type-C', 0, 125, 'AX000335G'),
(336, 'Arduino Nano V3.0 RF-NANO Micro USB', 0, 125, 'AX000336O'),
(337, 'Arduino Pro Atmega32u4 Micro USB', 0, 125, 'AX000337W'),
(338, 'ESP32 DEVKIT V1 Micro USB', 0, 125, 'AX000338E'),
(339, 'Arduino Nano USB-C LGT8F328', 0, 125, 'AX000339M'),
(340, 'Arduino NanoRF USB-Micro ATMEGA328P', 0, 125, 'AX000340Z'),
(341, 'Arduino NanoRF USB-C ATMEGA328P', 0, 125, 'AX000341H'),
(342, 'Arduino Nano USB-C ATMEGA328P', 0, 125, 'AX000342P'),
(343, 'Black Pill USB-Micro STM32F103C8T6', 0, 125, 'AX000343X'),
(344, 'Blue Pill USB-Micro STM32F103C8T6', 0, 125, 'AX000344F'),
(345, 'ESP-32S USB-Micro ESP32-WROOM-32', 0, 125, 'AX000345N'),
(346, 'ESP32 USB-C ESP32-WROOM-32 with CH340', 0, 125, 'AX000346V'),
(347, 'ESP32-C3 Super Mini USB-C', 0, 125, 'AX000347D'),
(348, 'STM32F030F4P6 Development Board (Blue)', 0, 125, 'AX000348L'),
(349, 'USB Password Manager STM32F070', 0, 133, 'AX000349T'),
(350, 'ATMEGA32U4 Development board USB-Micro', 0, 125, 'AX000350G'),
(351, 'CH32V003 Development board USB-C', 0, 125, 'AX000351O'),
(352, 'Mini STM32F103C8T6 Development Board USB-C with CH340', 0, 125, 'AX000352W'),
(353, 'Mini STM32F103C8T6 Development Board USB-C', 0, 125, 'AX000353E'),
(354, 'ESP-01S Module', 0, 129, 'AX000354M');

-- --------------------------------------------------------

--
-- Table structure for table `pgroups`
--

CREATE TABLE `pgroups` (
  `partcatid` int(10) UNSIGNED NOT NULL,
  `catdescr` varchar(50) DEFAULT NULL,
  `datadir` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `pgroups`
--

INSERT INTO `pgroups` (`partcatid`, `catdescr`, `datadir`) VALUES
(3, 'Battery', 'battery'),
(4, 'Cable', 'cable'),
(6, 'Capacitor SMD ceramic', 'capacitor/smd'),
(9, 'Capacitor thru-hole ceramic', 'capacitor/thruhole'),
(10, 'Capacitor thru-hole electrolytic', 'capacitor/thruhole'),
(11, 'Capacitor thru-hole poly', 'capacitor/thruhole'),
(16, 'Connector USB', 'connector/usb'),
(21, 'Connector modular RJ', 'connector/modular'),
(24, 'Connector other', 'connector/other'),
(26, 'Connector power', 'connector/power'),
(28, 'Connector ribbon header', 'connector/ribbon'),
(30, 'Crystal SMD', 'crystal/smd'),
(31, 'Crystal thru-hole', 'crystal/thruhole'),
(33, 'Diode bridge thru-hole', 'diode/bridge'),
(36, 'Diode rectifier thru-hole', 'diode/rectifier'),
(37, 'Diode schottky SMD', 'diode/schottky'),
(38, 'Enclosure', 'enclosure'),
(42, 'IC interface', 'ic/interface'),
(43, 'IC linear op amp', 'ic/linear/opamp'),
(44, 'IC voltage regulator', 'ic/linear/regulator'),
(45, 'IC linear special function', 'ic/linear/special'),
(46, 'IC logic', 'ic/logic'),
(58, 'LED SMD', 'led/smd'),
(59, 'LED thru-hole', 'led/thruhole'),
(60, 'LED other', 'led/other'),
(61, 'LCD display', 'display/lcd'),
(62, 'Misc', 'misc'),
(64, 'Oscillator thru-hole', 'oscillator'),
(65, 'PCB', 'pcb'),
(66, 'Potentiometer', 'potentiometer'),
(68, 'Resistor SMD', 'resistor/smd'),
(69, 'Resistor thru-hole', 'resistor/thruhole'),
(73, 'Transistor SMD BJT', 'transistor/bjt/smd'),
(74, 'Transistor thru-hole BJT', 'transistor/bjt/thruhole'),
(75, 'Transistor other BJT', 'transistor/bjt/other'),
(79, 'Transistor SMD MOSFET', 'transistor/fet/smd'),
(80, 'Transistor thru-hole MOSFET', 'transistor/fet/thruhole'),
(86, 'Switch toggle', 'switch/toggle'),
(87, 'Switch pushbutton', 'switch/pushbutton'),
(89, 'Switch slide', 'switch/slide'),
(90, 'Switch other', 'switch/other'),
(94, 'IC MCU', 'ic/mcu'),
(99, 'IC peripheral serial', 'ic/peripheral/serial'),
(105, 'Diode zener thru-hole', 'diode/zener'),
(106, 'Diode zener SMD', 'diode/zener'),
(107, 'IC opto', 'ic/opto'),
(108, 'Diode schottky thru-hole', 'diode/schottky'),
(113, 'Relay thruhole', 'relay'),
(120, 'Connector SIL header', 'connector/sil'),
(121, 'Sensor', 'sensor'),
(123, 'Triac thru-hole', 'triac/thruhole'),
(125, 'Module - Dev board', 'module/devboard'),
(126, 'Module - Programmer/Adapter', 'module/programmer'),
(127, 'Module - Power', 'module/power'),
(128, 'Module - Sensor', 'module/sensor'),
(129, 'Module - Communication', 'module/communication'),
(130, 'Module - Motor driver', 'module/motor'),
(131, 'Module - Display', 'module/display'),
(132, 'Module - Audio/Media', 'module/audio'),
(133, 'Module - Misc', 'module/misc');

-- --------------------------------------------------------

--
-- Table structure for table `produnits`
--

CREATE TABLE `produnits` (
  `produnitid` int(10) UNSIGNED NOT NULL,
  `unitidsub` int(10) UNSIGNED DEFAULT NULL,
  `unitidmaster` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `roleid` int(10) UNSIGNED NOT NULL,
  `rolename` varchar(64) DEFAULT NULL,
  `privilege` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`roleid`, `rolename`, `privilege`) VALUES
(1, 'su', 2147483623),
(2, 'Modernator', 487);

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `stockid` int(10) UNSIGNED NOT NULL,
  `qty` int(10) UNSIGNED DEFAULT NULL,
  `note` varchar(64) DEFAULT NULL,
  `locid` int(10) UNSIGNED DEFAULT NULL,
  `partid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`stockid`, `qty`, `note`, `locid`, `partid`) VALUES
(1, 2, '', 1, 3),
(2, 2, '', 19, 4),
(3, 4, 'ebay', 19, 5),
(4, 1, '', 1, 6),
(5, 2, '', 1, 7),
(6, 2, '', 1, 8),
(7, 2, '', 1, 9),
(8, 3, '', 19, 10),
(9, 1, '', 1, 11),
(10, 1, '', 19, 12),
(11, 1, '', 1, 13),
(12, 3, '', 19, 14),
(13, 1, '', 19, 15),
(14, 1, '', 1, 16),
(15, 1, '', 1, 17),
(16, 1, '', 1, 18),
(17, 1, '', 1, 19),
(18, 1, '', 1, 20),
(19, 1, '', 1, 21),
(20, 1, '', 1, 22),
(21, 2, '', 1, 23),
(22, 1, '', 19, 24),
(23, 1, '', 19, 25),
(24, 1, '', 2, 26),
(25, 1, '', 1, 27),
(26, 1, '', 1, 28),
(27, 1, '', 1, 29),
(28, 1, '', 1, 30),
(29, 3, '', 2, 31),
(30, 10, '', 20, 32),
(31, 1, '', 1, 33),
(32, 1, '', 1, 34),
(33, 1, '', 19, 35),
(34, 5, '', 19, 36),
(35, 1, '', 1, 37),
(36, 4, '', 5, 38),
(37, 3, '', 5, 39),
(38, 1, '', 1, 40),
(39, 1, '', 1, 41),
(40, 2, '', 19, 42),
(41, 1, '', 19, 43),
(42, 1, '', 1, 44),
(43, 1, '', 1, 45),
(45, 3, '', 2, 46),
(46, 1, '', 4, 46),
(47, 1, '', 5, 47),
(48, 3, '', 5, 48),
(49, 3, '', 5, 49),
(50, 5, '', 5, 50),
(51, 9, '', 5, 52),
(52, 2, '', 5, 53),
(53, 16, '', 5, 51),
(54, 21, '', 5, 51),
(55, 22, '', 5, 51),
(56, 28, '', 5, 51),
(57, 6, '', 5, 51),
(58, 16, '', 5, 54),
(59, 4, '', 5, 54),
(60, 10, '', 1, 54),
(61, 13, '', 5, 54),
(62, 6, '', 5, 55),
(63, 9, '', 5, 56),
(64, 42, '', 5, 58),
(65, 51, '', 5, 57),
(66, 1, '', 1, 59),
(67, 500, '', 5, 60),
(68, 3, '', 5, 61),
(69, 4, '', 5, 62),
(70, 3, '', 5, 63),
(71, 0, '', 5, 64),
(72, 9, '', 5, 65),
(73, 100, '', 5, 66),
(74, 8, '', 5, 67),
(75, 10, '', 5, 68),
(76, 9, '', 5, 69),
(77, 47, '', 5, 70),
(78, 35, '', 5, 71),
(79, 100, '', 2, 72),
(80, 4, '', 2, 73),
(81, 1, '', 2, 74),
(82, 14, '', 5, 75),
(83, 10, '', 5, 76),
(84, 3, '', 5, 77),
(85, 20, '', 5, 78),
(86, 3, '', 5, 79),
(87, 7, '', 5, 80),
(88, 1, '', 5, 81),
(89, 14, '', 5, 71),
(90, 7, '', 5, 82),
(91, 19, '', 5, 55),
(92, 1, '', 5, 83),
(93, 6, '', 5, 84),
(94, 1, '', 5, 85),
(95, 2, '', 5, 86),
(96, 4, '', 5, 87),
(97, 2, '', 5, 88),
(98, 2, '', 2, 89),
(99, 1, '', 2, 90),
(100, 65, '', 2, 91),
(101, 7, '', 5, 92),
(102, 40, '', 5, 55),
(103, 4, '', 2, 93),
(104, 2, '', 2, 94),
(105, 4, '', 2, 95),
(106, 2, '', 2, 96),
(107, 1, '', 2, 97),
(108, 1, '', 5, 98),
(110, 86, '', 6, 99),
(111, 9, '', 6, 100),
(112, 9, '', 6, 101),
(113, 8, '', 6, 102),
(114, 70, '', 7, 103),
(115, 16, '', 7, 104),
(116, 58, '', 7, 105),
(117, 77, '', 8, 106),
(118, 99, '', 9, 107),
(119, 26, '', 9, 108),
(120, 1, '', 19, 109),
(121, 8, '', 10, 110),
(122, 17, '', 10, 111),
(123, 22, '', 10, 112),
(124, 20, '', 10, 113),
(125, 20, '', 10, 114),
(126, 20, '', 10, 115),
(128, 16, '', 11, 117),
(129, 20, '', 11, 118),
(130, 4, '', 11, 119),
(131, 20, '', 11, 120),
(132, 14, '', 11, 121),
(133, 17, '', 11, 122),
(134, 20, '', 11, 123),
(135, 18, '', 11, 124),
(136, 20, '', 12, 125),
(137, 0, '', 12, 126),
(138, 20, '', 12, 127),
(139, 20, '', 12, 128),
(140, 16, '', 12, 129),
(141, 2, '', 13, 130),
(142, 2, '', 13, 131),
(143, 3, '', 13, 132),
(144, 4, '', 13, 133),
(145, 1, '', 13, 134),
(146, 3, '', 13, 135),
(147, 10, '', 13, 136),
(148, 19, '', 13, 137),
(149, 20, '', 13, 138),
(150, 4, '', 13, 139),
(151, 1, '', 13, 140),
(152, 3, '', 13, 141),
(153, 1, '', 13, 142),
(154, 1, '', 14, 143),
(155, 1, '', 14, 144),
(156, 1, '', 14, 145),
(157, 2, '', 13, 146),
(158, 1, '', 14, 147),
(159, 1, '', 14, 148),
(160, 1, '', 13, 149),
(161, 13, '', 13, 150),
(162, 9, '', 3, 151),
(163, 8, '', 14, 152),
(164, 2, '', 14, 153),
(165, 10, '', 14, 154),
(166, 2, '', 14, 155),
(167, 1, '', 13, 156),
(168, 17, '', 14, 157),
(169, 1, 'plovdiv', 3, 158),
(170, 1, '', 3, 159),
(171, 2, '', 13, 160),
(172, 10, '', 3, 161),
(173, 32, '', 3, 162),
(174, 1, '', 3, 163),
(175, 1, '', 3, 164),
(176, 3, '', 3, 165),
(177, 1, '', 14, 166),
(178, 10, '', 3, 167),
(179, 1, '', 3, 168),
(180, 5, '', 3, 169),
(181, 10, '', 3, 170),
(182, 3, '', 5, 70),
(183, 5, '', 15, 171),
(184, 1, '', 2, 172),
(185, 11, '', 15, 174),
(186, 6, '', 15, 175),
(187, 2, '', 15, 176),
(188, 3, '', 15, 177),
(189, 1, '', 15, 178),
(190, 1, '', 15, 179),
(191, 1, '', 15, 180),
(192, 0, '', 15, 181),
(193, 14, '', 15, 182),
(194, 3, '', 15, 183),
(195, 1, '', 15, 184),
(196, 0, '', 15, 185),
(197, 4, '', 15, 186),
(198, 3, '', 15, 187),
(199, 3, '', 15, 188),
(200, 3, '', 15, 189),
(201, 5, '', 15, 190),
(202, 6, '', 15, 191),
(203, 1, '', 15, 192),
(204, 2, '', 15, 194),
(205, 2, '', 15, 193),
(206, 1, '', 15, 195),
(207, 1, '', 15, 196),
(208, 1, '', 15, 197),
(209, 2, '', 15, 198),
(210, 4, '', 15, 199),
(211, 1, '', 5, 200),
(212, 1, '', 5, 201),
(213, 133, '', 16, 202),
(214, 2, '', 16, 203),
(215, 20, '', 16, 204),
(216, 7, '', 16, 205),
(217, 10, '', 16, 206),
(218, 10, '', 16, 207),
(219, 10, '', 16, 208),
(220, 10, '', 16, 209),
(221, 8, '', 16, 210),
(222, 7, '', 16, 211),
(223, 19, '', 16, 212),
(224, 3, '', 16, 213),
(225, 16, '', 16, 214),
(226, 16, '', 16, 215),
(227, 10, '', 16, 216),
(228, 6, '', 16, 217),
(229, 10, '', 16, 218),
(230, 10, '', 16, 219),
(231, 8, '', 16, 220),
(232, 8, '', 16, 221),
(233, 6, '', 16, 222),
(234, 4, '', 16, 223),
(235, 3, '', 19, 224),
(236, 3, 'Green Chinese', 19, 36),
(237, 1, '', 2, 225),
(238, 1, '', 16, 226),
(239, 1, '', 16, 227),
(240, 1, '', 16, 228),
(241, 2, '', 16, 229),
(242, 5, '', 16, 230),
(243, 3, '', 16, 231),
(244, 1, '', 14, 232),
(245, 1, '', 5, 233),
(246, 21, '', 2, 234),
(247, 5, '', 5, 235),
(248, 5, '', 5, 236),
(249, 4, '', 16, 237),
(250, 1, '', 2, 238),
(251, 1, '', 19, 239),
(252, 1, '', 16, 240),
(253, 6, '', 16, 241),
(254, 3, '', 16, 242),
(255, 1, '', 16, 243),
(256, 3, '', 16, 244),
(257, 19, '', 5, 245),
(258, 3, '', 16, 246),
(259, 1, '', 17, 247),
(260, 4, '', 17, 248),
(261, 2, '', 17, 249),
(262, 2, '', 17, 250),
(263, 1, '', 17, 251),
(264, 1, '', 2, 252),
(265, 1, '', 2, 253),
(266, 1, '', 2, 254),
(267, 1, '', 2, 255),
(268, 1, '', 2, 256),
(269, 1, '', 2, 257),
(270, 2, '', 2, 258),
(271, 1, '', 2, 259),
(272, 1, '', 2, 260),
(273, 1, '', 1, 261),
(274, 1, '', 2, 262),
(275, 10, '', 18, 314),
(276, 5, '', 18, 301),
(277, 40, '', 18, 280),
(278, 5, '', 18, 315),
(279, 149, '', 18, 316),
(280, 2, '', 5, 323),
(281, 4, '', 19, 324),
(282, 3, '', 19, 325),
(283, 1, '', 19, 326),
(284, 1, '', 19, 327),
(285, 4, '', 19, 328),
(286, 1, '', 19, 329),
(287, 1, '', 19, 331),
(288, 1, '', 19, 332),
(289, 4, '', 20, 333),
(290, 1, '', 19, 334),
(291, 2, '', 19, 335),
(292, 1, '', 19, 336),
(293, 1, '', 19, 337),
(294, 1, '', 19, 338),
(295, 2, '', 14, 282),
(296, 4, '', 21, 339),
(297, 1, '', 21, 340),
(298, 1, '', 21, 341),
(299, 4, '', 21, 342),
(300, 1, '', 21, 343),
(301, 1, '', 21, 344),
(302, 1, '', 21, 345),
(303, 2, '', 21, 346),
(304, 8, '', 21, 347),
(305, 2, '', 21, 348),
(306, 10, '', 21, 349),
(307, 1, '', 21, 350),
(308, 5, '', 21, 351),
(309, 2, '', 21, 352),
(310, 2, '', 21, 353),
(311, 5, '', 21, 354);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `compsuppid` int(10) UNSIGNED NOT NULL,
  `compid` int(10) UNSIGNED DEFAULT NULL,
  `suppid` int(10) UNSIGNED DEFAULT NULL,
  `suppcatno` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `swbuild`
--

CREATE TABLE `swbuild` (
  `swbuildid` int(10) UNSIGNED NOT NULL,
  `swname` varchar(100) DEFAULT NULL,
  `buildhost` varchar(25) DEFAULT NULL,
  `buildimage` varchar(100) DEFAULT NULL,
  `releaserev` varchar(20) DEFAULT NULL,
  `releasedate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `swlicence`
--

CREATE TABLE `swlicence` (
  `swlid` int(10) UNSIGNED NOT NULL,
  `unitid` int(10) UNSIGNED DEFAULT NULL,
  `swbuildid` int(10) UNSIGNED DEFAULT NULL,
  `licencenum` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `unit`
--

CREATE TABLE `unit` (
  `unitid` int(10) UNSIGNED NOT NULL,
  `serialnum` varchar(20) DEFAULT NULL,
  `assyid` int(10) UNSIGNED DEFAULT NULL,
  `variantid` int(10) UNSIGNED DEFAULT NULL,
  `mfgid` int(10) UNSIGNED DEFAULT NULL,
  `mfgdate` date DEFAULT NULL,
  `custid` int(10) UNSIGNED DEFAULT NULL,
  `custordnum` varchar(20) DEFAULT NULL,
  `myinvnum` varchar(20) DEFAULT NULL,
  `shipdate` date DEFAULT NULL,
  `warranty` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `uid` int(10) UNSIGNED NOT NULL,
  `loginid` varchar(16) DEFAULT NULL,
  `passwd` varchar(128) DEFAULT NULL,
  `username` varchar(128) DEFAULT NULL,
  `lastlogin` datetime DEFAULT NULL,
  `logincount` int(10) UNSIGNED DEFAULT 0,
  `status` int(10) UNSIGNED DEFAULT NULL,
  `roleid` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`uid`, `loginid`, `passwd`, `username`, `lastlogin`, `logincount`, `status`, `roleid`) VALUES
(1, 'admin', 'zZ0MXYLX07ks8rgt1vW48AFzBq9pWTR0RAYohA==', 'Admin', '2025-10-31 12:27:43', 96, 1, 1),
(2, 'berranremzi', 'M/WlLXiiE5pPxIPDJ/bHPFg/4RISV0ZRFlNylw==', 'berran', '2026-07-05 09:00:37', 74, 1, 1),
(3, 'Gul', 'vLGmRGkgoi1oamnEx6nSX8dZOyOCk4QYIAUZVQ==', 'Gulcan', '2024-10-05 21:29:50', 72, 1, 1),
(4, 'Berk', 'zZ0MXYLX07ks8rgt1vW48AFzBq9pWTR0RAYohA==', 'Berk', '2022-09-09 10:58:09', 5, 1, 1),
(5, 'api', 'iBXW1j6rIJ1OnfMtHyXrttQKLCmQdQNVcillIA==', 'api', NULL, 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `variant`
--

CREATE TABLE `variant` (
  `variantid` int(10) UNSIGNED NOT NULL,
  `variantname` varchar(25) DEFAULT NULL,
  `variantdescr` text DEFAULT NULL,
  `variantstate` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `variant`
--

INSERT INTO `variant` (`variantid`, `variantname`, `variantdescr`, `variantstate`) VALUES
(1, '1', '', ''),
(2, '2', '', ''),
(3, '3', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `warranty`
--

CREATE TABLE `warranty` (
  `wrntid` int(10) UNSIGNED NOT NULL,
  `warrantydescr` varchar(25) DEFAULT NULL,
  `wtyweeks` smallint(5) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assemblies`
--
ALTER TABLE `assemblies`
  ADD PRIMARY KEY (`assyid`),
  ADD KEY `partid` (`partid`);

--
-- Indexes for table `boms`
--
ALTER TABLE `boms`
  ADD PRIMARY KEY (`bomid`),
  ADD KEY `partid` (`partid`),
  ADD KEY `assyid` (`assyid`);

--
-- Indexes for table `bomvariants`
--
ALTER TABLE `bomvariants`
  ADD PRIMARY KEY (`bomvid`),
  ADD KEY `variantid` (`variantid`),
  ADD KEY `bomid` (`bomid`);

--
-- Indexes for table `components`
--
ALTER TABLE `components`
  ADD PRIMARY KEY (`compid`),
  ADD KEY `partid` (`partid`);

--
-- Indexes for table `compstates`
--
ALTER TABLE `compstates`
  ADD PRIMARY KEY (`compstateid`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`contid`),
  ADD KEY `cvid` (`cvid`);

--
-- Indexes for table `custvend`
--
ALTER TABLE `custvend`
  ADD PRIMARY KEY (`cvid`),
  ADD KEY `cvname` (`cvname`),
  ADD KEY `cvtype` (`cvtype`);

--
-- Indexes for table `datasheets`
--
ALTER TABLE `datasheets`
  ADD PRIMARY KEY (`dataid`),
  ADD KEY `partcatid` (`partcatid`);

--
-- Indexes for table `engdocs`
--
ALTER TABLE `engdocs`
  ADD PRIMARY KEY (`engdocid`),
  ADD KEY `assyid` (`assyid`);

--
-- Indexes for table `fault`
--
ALTER TABLE `fault`
  ADD PRIMARY KEY (`faultid`),
  ADD KEY `unitid` (`unitid`),
  ADD KEY `fldrtnid` (`fldrtnid`);

--
-- Indexes for table `fldrtn`
--
ALTER TABLE `fldrtn`
  ADD PRIMARY KEY (`fldrtnid`),
  ADD KEY `unitid` (`unitid`);

--
-- Indexes for table `footprint`
--
ALTER TABLE `footprint`
  ADD PRIMARY KEY (`fprintid`);

--
-- Indexes for table `locn`
--
ALTER TABLE `locn`
  ADD PRIMARY KEY (`locid`);

--
-- Indexes for table `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`logid`),
  ADD KEY `logtype` (`logtype`),
  ADD KEY `logdate` (`logdate`),
  ADD KEY `uid` (`uid`);

--
-- Indexes for table `macs`
--
ALTER TABLE `macs`
  ADD PRIMARY KEY (`macid`),
  ADD UNIQUE KEY `macaddr` (`macaddr`),
  ADD KEY `unitid` (`unitid`);

--
-- Indexes for table `mfgdocs`
--
ALTER TABLE `mfgdocs`
  ADD PRIMARY KEY (`mfgdocid`),
  ADD KEY `assyid` (`assyid`);

--
-- Indexes for table `parts`
--
ALTER TABLE `parts`
  ADD PRIMARY KEY (`partid`),
  ADD UNIQUE KEY `partnumber` (`partnumber`),
  ADD KEY `partcatid` (`partcatid`),
  ADD KEY `partdescr` (`partdescr`);

--
-- Indexes for table `pgroups`
--
ALTER TABLE `pgroups`
  ADD PRIMARY KEY (`partcatid`);

--
-- Indexes for table `produnits`
--
ALTER TABLE `produnits`
  ADD PRIMARY KEY (`produnitid`),
  ADD KEY `unitidsub` (`unitidsub`),
  ADD KEY `unitidmaster` (`unitidmaster`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`roleid`),
  ADD UNIQUE KEY `rolename` (`rolename`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`stockid`),
  ADD KEY `locid` (`locid`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`compsuppid`),
  ADD KEY `compid` (`compid`),
  ADD KEY `suppid` (`suppid`);

--
-- Indexes for table `swbuild`
--
ALTER TABLE `swbuild`
  ADD PRIMARY KEY (`swbuildid`);

--
-- Indexes for table `swlicence`
--
ALTER TABLE `swlicence`
  ADD PRIMARY KEY (`swlid`),
  ADD KEY `unitid` (`unitid`),
  ADD KEY `swbuildid` (`swbuildid`);

--
-- Indexes for table `unit`
--
ALTER TABLE `unit`
  ADD PRIMARY KEY (`unitid`),
  ADD UNIQUE KEY `serialnum` (`serialnum`),
  ADD KEY `assyid` (`assyid`),
  ADD KEY `variantid` (`variantid`),
  ADD KEY `mfgid` (`mfgid`),
  ADD KEY `mfgdate` (`mfgdate`),
  ADD KEY `custid` (`custid`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`uid`),
  ADD UNIQUE KEY `loginid` (`loginid`),
  ADD KEY `status` (`status`),
  ADD KEY `roleid` (`roleid`);

--
-- Indexes for table `variant`
--
ALTER TABLE `variant`
  ADD PRIMARY KEY (`variantid`);

--
-- Indexes for table `warranty`
--
ALTER TABLE `warranty`
  ADD PRIMARY KEY (`wrntid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assemblies`
--
ALTER TABLE `assemblies`
  MODIFY `assyid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `boms`
--
ALTER TABLE `boms`
  MODIFY `bomid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=191;

--
-- AUTO_INCREMENT for table `bomvariants`
--
ALTER TABLE `bomvariants`
  MODIFY `bomvid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=191;

--
-- AUTO_INCREMENT for table `components`
--
ALTER TABLE `components`
  MODIFY `compid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `compstates`
--
ALTER TABLE `compstates`
  MODIFY `compstateid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `contid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custvend`
--
ALTER TABLE `custvend`
  MODIFY `cvid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `datasheets`
--
ALTER TABLE `datasheets`
  MODIFY `dataid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `engdocs`
--
ALTER TABLE `engdocs`
  MODIFY `engdocid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fault`
--
ALTER TABLE `fault`
  MODIFY `faultid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fldrtn`
--
ALTER TABLE `fldrtn`
  MODIFY `fldrtnid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `footprint`
--
ALTER TABLE `footprint`
  MODIFY `fprintid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `locn`
--
ALTER TABLE `locn`
  MODIFY `locid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `log`
--
ALTER TABLE `log`
  MODIFY `logid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1474;

--
-- AUTO_INCREMENT for table `macs`
--
ALTER TABLE `macs`
  MODIFY `macid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mfgdocs`
--
ALTER TABLE `mfgdocs`
  MODIFY `mfgdocid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `parts`
--
ALTER TABLE `parts`
  MODIFY `partid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=355;

--
-- AUTO_INCREMENT for table `pgroups`
--
ALTER TABLE `pgroups`
  MODIFY `partcatid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `produnits`
--
ALTER TABLE `produnits`
  MODIFY `produnitid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `roleid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `stockid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=312;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `compsuppid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `swbuild`
--
ALTER TABLE `swbuild`
  MODIFY `swbuildid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `swlicence`
--
ALTER TABLE `swlicence`
  MODIFY `swlid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `unit`
--
ALTER TABLE `unit`
  MODIFY `unitid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `uid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `variant`
--
ALTER TABLE `variant`
  MODIFY `variantid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `warranty`
--
ALTER TABLE `warranty`
  MODIFY `wrntid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
