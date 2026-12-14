-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Czas generowania: 02 Mar 2024, 19:51
-- Wersja serwera: 10.1.9-MariaDB
-- Wersja PHP: 5.6.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `dataczas`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `osoby`
--

CREATE TABLE `osoby` (
  `id` int(11) NOT NULL,
  `imie` varchar(20) DEFAULT NULL,
  `nazwisko` varchar(30) DEFAULT NULL,
  `data_ur` date DEFAULT NULL,
  `waga` int(11) NOT NULL,
  `predkosc` decimal(7,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Zrzut danych tabeli `osoby`
--

INSERT INTO `osoby` (`id`, `imie`, `nazwisko`, `data_ur`, `waga`, `predkosc`) VALUES
(1, 'Anna', 'Zajc', '2000-01-01', 45, '5.00'),
(2, 'Karol', 'Nowak', '2000-02-01', 50, '331.00'),
(3, 'Piotr', 'Kornik', '1999-03-08', 55, '330.00'),
(4, 'Otto', 'Kuc', '1998-04-01', 60, '9.71'),
(5, 'Zofia', 'Nowak', '1998-05-05', 65, '8.50'),
(6, 'Barbara', 'Dec', '1999-06-01', 70, '40.00'),
(7, 'Ada', 'Rojek', '1990-07-22', 40, '100.00'),
(8, 'Ana', 'Dobrackowa', '2000-08-15', 55, '42.00'),
(9, 'Jan', 'Borek', '2000-10-10', 62, '11.19'),
(10, 'Aga', 'Bereza', '2000-09-01', 56, '20.00'),
(11, 'Piotr', 'Kulig', '1999-03-08', 80, '30.00'),
(12, 'Zenek', 'Dzik', '1998-05-05', 110, '200.00'),
(13, 'Karol', 'Radar', '2000-02-01', 90, '220.00'),
(14, 'Rafal', 'Rotator', '1998-04-01', 90, '60.00'),
(15, 'Dominik', 'Kajak', '1999-03-08', 75, '50.00'),
(16, 'Stefan', 'Potop', '2000-01-01', 120, '150.00'),
(17, 'Bob', 'Adams', '2008-01-02', 99, '90.00'),
(18, 'Natan', 'Kot', '2008-02-17', 100, '400.00'),
(19, 'Ala', 'Nowik', '2008-03-08', 65, '10.50'),
(20, 'Natalia', 'Marczak', '2004-03-06', 48, '10.00');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indexes for table `osoby`
--
ALTER TABLE `osoby`
  ADD PRIMARY KEY (`id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
