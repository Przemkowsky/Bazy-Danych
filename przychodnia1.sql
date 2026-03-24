-- phpMyAdmin SQL Dump
-- version 3.5.2
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Dec 12, 2017 at 08:16 AM
-- Server version: 5.5.25a
-- PHP Version: 5.4.4

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `przychodnia`
--

-- --------------------------------------------------------

--
-- Table structure for table `lekarze`
--

CREATE TABLE IF NOT EXISTS `lekarze` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nazwisko` text COLLATE utf8_polish_ci NOT NULL,
  `imie` text COLLATE utf8_polish_ci NOT NULL,
  `telefon` text COLLATE utf8_polish_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci AUTO_INCREMENT=4 ;

--
-- Dumping data for table `lekarze`
--

INSERT INTO `lekarze` (`id`, `nazwisko`, `imie`, `telefon`) VALUES
(1, 'Kowalski', 'Kazimierz', '+48123456789'),
(2, 'Brzozowska', 'Zofia', '+48123465671'),
(3, 'Sitarz', 'Krzysztof', '+48989675432');

-- --------------------------------------------------------

--
-- Table structure for table `pacjenci`
--

CREATE TABLE IF NOT EXISTS `pacjenci` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nazwisko` text COLLATE utf8_polish_ci NOT NULL,
  `imie` text COLLATE utf8_polish_ci NOT NULL,
  `adres` text COLLATE utf8_polish_ci NOT NULL,
  `data_urodzenia` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci AUTO_INCREMENT=8 ;

--
-- Dumping data for table `pacjenci`
--

INSERT INTO `pacjenci` (`id`, `nazwisko`, `imie`, `adres`, `data_urodzenia`) VALUES
(1, 'Lasocki', 'Karol', 'ul. Nowa 15 12-345 Konin', '1995-06-12'),
(2, 'Misiak', 'Katarzyna', 'ul. Bulwarowa 14 22-435 Warszawa', '1990-12-01'),
(3, 'Krawiec', 'Wojciech', 'ul. Zamkowa 4 98-222 Lublin', '1999-03-13'),
(4, 'Borkowski', 'Damian', 'ul. Rynek 44 98-452 Warszawa', '1998-10-23'),
(5, 'Domacka', 'Joanna', 'ul. Kochanowskiego 87 99-452 Warszawa', '1996-11-30'),
(6, 'Krakowiak', 'Adam', 'ul. Zielona 33 78-345 Katowice', '1998-04-04'),
(7, 'Fus', 'Kamil', 'ul. Rolna 13 87-346 Katowice', '1997-06-23');

-- --------------------------------------------------------

--
-- Table structure for table `wizyty`
--

CREATE TABLE IF NOT EXISTS `wizyty` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_lekarza` int(11) NOT NULL,
  `id_pacjenta` int(11) NOT NULL,
  `data` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci AUTO_INCREMENT=10 ;

--
-- Dumping data for table `wizyty`
--

INSERT INTO `wizyty` (`id`, `id_lekarza`, `id_pacjenta`, `data`) VALUES
(1, 1, 2, '2017-12-05 14:00:00'),
(2, 1, 4, '2017-12-05 15:00:00'),
(3, 2, 1, '2017-12-06 14:00:00'),
(4, 2, 5, '2017-12-06 14:30:00'),
(5, 2, 6, '2017-12-06 15:00:00'),
(6, 3, 7, '2017-12-06 15:30:00'),
(7, 3, 3, '2017-12-10 16:00:00'),
(8, 3, 2, '2017-12-10 16:30:00'),
(9, 3, 4, '2017-12-10 17:00:00');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
