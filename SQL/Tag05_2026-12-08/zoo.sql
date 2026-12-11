-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 11:07 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

DROP SCHEMA IF EXISTS `zoo`;
CREATE SCHEMA `zoo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `zoo`;
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `zoo`
--

-- --------------------------------------------------------

--
-- Table structure for table `futter`
--

CREATE TABLE `futter` (
  `FutterID` int(11) NOT NULL,
  `Futtername` varchar(30) NOT NULL,
  `Futterbeschreibung` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `futterration`
--

CREATE TABLE `futterration` (
  `FutterrationsID` int(11) NOT NULL,
  `TierID` int(11) NOT NULL,
  `FutterID` int(11) NOT NULL,
  `Menge` varchar(30) NOT NULL,
  `Fuetterungszeit` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gattung`
--

CREATE TABLE `gattung` (
  `GattungsID` int(11) NOT NULL,
  `Gattungsname` varchar(30) NOT NULL,
  `Beschreibung` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gehege`
--

CREATE TABLE `gehege` (
  `GehegeID` int(11) NOT NULL,
  `Gehegename` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gehegebetreuung`
--

CREATE TABLE `gehegebetreuung` (
  `BetreuungsID` int(11) NOT NULL,
  `MitarbeiterID` int(11) NOT NULL,
  `GehegeID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tier`
--

CREATE TABLE `tier` (
  `TierID` int(11) NOT NULL,
  `Name` varchar(30) NOT NULL,
  `Geschlecht` varchar(10) NOT NULL,
  `Geburtsdatum` date NOT NULL,
  `GattungsID` int(11) NOT NULL,
  `GehegeID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tierpfleger`
--

CREATE TABLE `tierpfleger` (
  `TierpflegerID` int(11) NOT NULL,
  `Anrede` varchar(10) NOT NULL,
  `Name` varchar(30) NOT NULL,
  `Vorname` varchar(30) NOT NULL,
  `Strasse` varchar(30) NOT NULL,
  `PLZ` varchar(6) NOT NULL,
  `Ort` varchar(30) NOT NULL,
  `Telefon` varchar(30) NOT NULL,
  `email` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `futter`
--
ALTER TABLE `futter`
  ADD PRIMARY KEY (`FutterID`);

--
-- Indexes for table `futterration`
--
ALTER TABLE `futterration`
  ADD PRIMARY KEY (`FutterrationsID`);

--
-- Indexes for table `gattung`
--
ALTER TABLE `gattung`
  ADD PRIMARY KEY (`GattungsID`);

--
-- Indexes for table `gehege`
--
ALTER TABLE `gehege`
  ADD PRIMARY KEY (`GehegeID`);

--
-- Indexes for table `gehegebetreuung`
--
ALTER TABLE `gehegebetreuung`
  ADD PRIMARY KEY (`BetreuungsID`);

--
-- Indexes for table `tier`
--
ALTER TABLE `tier`
  ADD PRIMARY KEY (`TierID`);

--
-- Indexes for table `tierpfleger`
--
ALTER TABLE `tierpfleger`
  ADD PRIMARY KEY (`TierpflegerID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `futter`
--
ALTER TABLE `futter`
  MODIFY `FutterID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `futterration`
--
ALTER TABLE `futterration`
  MODIFY `FutterrationsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gattung`
--
ALTER TABLE `gattung`
  MODIFY `GattungsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gehege`
--
ALTER TABLE `gehege`
  MODIFY `GehegeID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gehegebetreuung`
--
ALTER TABLE `gehegebetreuung`
  MODIFY `BetreuungsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tier`
--
ALTER TABLE `tier`
  MODIFY `TierID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tierpfleger`
--
ALTER TABLE `tierpfleger`
  MODIFY `TierpflegerID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints (Fremdschlüssel)
--

ALTER TABLE `tier`
  ADD CONSTRAINT `fk_tier_gattung` FOREIGN KEY (`GattungsID`) REFERENCES `gattung` (`GattungsID`);
-- kein Fremdschlüssel auf gehege: in zoo-data.sql hat Horst die GehegeID 0

ALTER TABLE `futterration`
  ADD CONSTRAINT `fk_futterration_tier` FOREIGN KEY (`TierID`) REFERENCES `tier` (`TierID`),
  ADD CONSTRAINT `fk_futterration_futter` FOREIGN KEY (`FutterID`) REFERENCES `futter` (`FutterID`);

-- kein Fremdschlüssel auf tierpfleger: in zoo-data.sql gibt es MitarbeiterID 5, aber nur Tierpfleger 1–4
ALTER TABLE `gehegebetreuung`
  ADD CONSTRAINT `fk_betreuung_gehege` FOREIGN KEY (`GehegeID`) REFERENCES `gehege` (`GehegeID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
