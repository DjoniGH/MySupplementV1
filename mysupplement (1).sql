-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 30, 2025 at 09:25 AM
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
-- Database: `mysupplement`
--

-- --------------------------------------------------------

--
-- Table structure for table `korisnik`
--

CREATE TABLE `korisnik` (
  `id` int(11) NOT NULL,
  `korisnickoIme` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `sifra` varchar(255) NOT NULL,
  `imeIPrezime` varchar(100) DEFAULT NULL,
  `adresa` varchar(255) DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Dumping data for table `korisnik`
--

INSERT INTO `korisnik` (`id`, `korisnickoIme`, `email`, `sifra`, `imeIPrezime`, `adresa`, `is_admin`) VALUES
(1, 'Djoni', 'djoniwarrior33@gmail.com', 'scrypt:32768:8:1$J8fFKKmtuuexAPL8$370c969fe1c2e2c062dbeaa2f7fb683569dac744ed7e2a7f43909b1e6eb92e9a922c4aba94eb9b576d1387e012d7e515840a285b7841ed1f74308aa09e6e12b8', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `korpa`
--

CREATE TABLE `korpa` (
  `id` int(11) NOT NULL,
  `korisnickiID` int(11) DEFAULT NULL,
  `proizvodID` int(11) DEFAULT NULL,
  `kolicina` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `narudzbinaproizvoda`
--

CREATE TABLE `narudzbinaproizvoda` (
  `id` int(11) NOT NULL,
  `narudzbinaID` int(11) DEFAULT NULL,
  `proizvodID` int(11) DEFAULT NULL,
  `kolicina` int(11) DEFAULT 0,
  `cena` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Dumping data for table `narudzbinaproizvoda`
--

INSERT INTO `narudzbinaproizvoda` (`id`, `narudzbinaID`, `proizvodID`, `kolicina`, `cena`) VALUES
(1, 1, 6, 1, 1400.00);

-- --------------------------------------------------------

--
-- Table structure for table `narudzbine`
--

CREATE TABLE `narudzbine` (
  `id` int(11) NOT NULL,
  `korisnickiID` int(11) DEFAULT NULL,
  `ukupnaCena` decimal(10,2) DEFAULT NULL,
  `vreme` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('na cekanju','placeno','dostavljeno','otkazano') DEFAULT 'na cekanju'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Dumping data for table `narudzbine`
--

INSERT INTO `narudzbine` (`id`, `korisnickiID`, `ukupnaCena`, `vreme`, `status`) VALUES
(1, 1, 1400.00, '2025-08-29 15:46:44', 'na cekanju');

-- --------------------------------------------------------

--
-- Table structure for table `proizvodi`
--

CREATE TABLE `proizvodi` (
  `id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `opis` text DEFAULT NULL,
  `cena` decimal(10,2) NOT NULL,
  `stanje` int(11) DEFAULT 0,
  `slikaURL` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Dumping data for table `proizvodi`
--

INSERT INTO `proizvodi` (`id`, `naziv`, `opis`, `cena`, `stanje`, `slikaURL`) VALUES
(2, 'Kalcijum', 'Kalcijum sa sibirskim biljem', 1400.00, 421, '/static/images/EssentialMinerals/Calcium.png'),
(3, 'Jod', 'Jod sa sibirskim biljem', 1400.00, 0, '/static/images/EssentialMinerals/Iodine.png'),
(4, 'Gvozdje', 'Organsko Gvozdje', 1400.00, 45, '/static/images/EssentialMinerals/Iron.png'),
(5, 'Selen', 'Organski Selen', 1400.00, 12, '/static/images/EssentialMinerals/Selenium.png'),
(6, 'Cink', 'Esencijalni organski cink', 1400.00, 42, '/static/images/EssentialMinerals/Zinc.png'),
(7, 'Magnezijum', 'Magnezijum citrat sa korenom valerijane', 1400.00, 124, '/static/images/EssentialMinerals/Magnesium.png');

-- --------------------------------------------------------

--
-- Table structure for table `tagovi`
--

CREATE TABLE `tagovi` (
  `id` int(11) NOT NULL,
  `naziv` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Dumping data for table `tagovi`
--

INSERT INTO `tagovi` (`id`, `naziv`) VALUES
(9, 'detoks'),
(3, 'energija'),
(5, 'fokus'),
(4, 'imunitet'),
(6, 'izdržljivost'),
(7, 'oporavak'),
(8, 'snaga'),
(12, 'varenje'),
(10, 'zdravlje kostiju'),
(11, 'zdravlje srca');

-- --------------------------------------------------------

--
-- Table structure for table `tagoviproizvoda`
--

CREATE TABLE `tagoviproizvoda` (
  `proizvodID` int(11) NOT NULL,
  `tagID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Dumping data for table `tagoviproizvoda`
--

INSERT INTO `tagoviproizvoda` (`proizvodID`, `tagID`) VALUES
(2, 3),
(2, 5),
(2, 9);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `korisnik`
--
ALTER TABLE `korisnik`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `korisnickoIme` (`korisnickoIme`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `korpa`
--
ALTER TABLE `korpa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `korisnickiID` (`korisnickiID`),
  ADD KEY `proizvodID` (`proizvodID`);

--
-- Indexes for table `narudzbinaproizvoda`
--
ALTER TABLE `narudzbinaproizvoda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `narudzbinaID` (`narudzbinaID`),
  ADD KEY `proizvodID` (`proizvodID`);

--
-- Indexes for table `narudzbine`
--
ALTER TABLE `narudzbine`
  ADD PRIMARY KEY (`id`),
  ADD KEY `korisnickiID` (`korisnickiID`);

--
-- Indexes for table `proizvodi`
--
ALTER TABLE `proizvodi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tagovi`
--
ALTER TABLE `tagovi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `naziv` (`naziv`);

--
-- Indexes for table `tagoviproizvoda`
--
ALTER TABLE `tagoviproizvoda`
  ADD PRIMARY KEY (`proizvodID`,`tagID`),
  ADD KEY `tagID` (`tagID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `korisnik`
--
ALTER TABLE `korisnik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `korpa`
--
ALTER TABLE `korpa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `narudzbinaproizvoda`
--
ALTER TABLE `narudzbinaproizvoda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `narudzbine`
--
ALTER TABLE `narudzbine`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `proizvodi`
--
ALTER TABLE `proizvodi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tagovi`
--
ALTER TABLE `tagovi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `korpa`
--
ALTER TABLE `korpa`
  ADD CONSTRAINT `korpa_ibfk_1` FOREIGN KEY (`korisnickiID`) REFERENCES `korisnik` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `korpa_ibfk_2` FOREIGN KEY (`proizvodID`) REFERENCES `proizvodi` (`id`);

--
-- Constraints for table `narudzbinaproizvoda`
--
ALTER TABLE `narudzbinaproizvoda`
  ADD CONSTRAINT `narudzbinaproizvoda_ibfk_1` FOREIGN KEY (`narudzbinaID`) REFERENCES `narudzbine` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `narudzbinaproizvoda_ibfk_2` FOREIGN KEY (`proizvodID`) REFERENCES `proizvodi` (`id`);

--
-- Constraints for table `narudzbine`
--
ALTER TABLE `narudzbine`
  ADD CONSTRAINT `narudzbine_ibfk_1` FOREIGN KEY (`korisnickiID`) REFERENCES `korisnik` (`id`);

--
-- Constraints for table `tagoviproizvoda`
--
ALTER TABLE `tagoviproizvoda`
  ADD CONSTRAINT `tagoviproizvoda_ibfk_1` FOREIGN KEY (`proizvodID`) REFERENCES `proizvodi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tagoviproizvoda_ibfk_2` FOREIGN KEY (`tagID`) REFERENCES `tagovi` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
