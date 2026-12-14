-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 20, 2024 at 09:29 AM
-- Wersja serwera: 10.4.28-MariaDB
-- Wersja PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `klienci`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `dane`
--

CREATE TABLE `dane` (
  `Id` int(11) NOT NULL,
  `Nazwisko` varchar(30) CHARACTER SET utf8 COLLATE utf8_polish_ci NOT NULL,
  `Imie` varchar(20) CHARACTER SET utf8 COLLATE utf8_polish_ci NOT NULL,
  `Miasto` varchar(25) CHARACTER SET utf8 COLLATE utf8_polish_ci NOT NULL,
  `Ulica` varchar(30) CHARACTER SET utf8 COLLATE utf8_polish_ci NOT NULL,
  `Nazwa_towaru` varchar(30) CHARACTER SET utf8 COLLATE utf8_polish_ci NOT NULL,
  `Cena` decimal(7,2) NOT NULL,
  `Data_zakupu` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `dane`
--

INSERT INTO `dane` (`Id`, `Nazwisko`, `Imie`, `Miasto`, `Ulica`, `Nazwa_towaru`, `Cena`, `Data_zakupu`) VALUES
(1, 'Jankowski', 'Marek', 'Szczecin', 'Szeroka', 'Okap', 320.00, '2012-12-15'),
(2, 'Markowski', 'Marek', 'Warszawa', 'Marszalkowska', 'Lodowka', 1200.00, '2012-09-12'),
(3, 'Nowak', 'Roman', 'Gdansk', 'Reja', 'Pralka', 1100.00, '2012-09-24'),
(4, 'Nowak', 'Karol', 'Gdynia', 'Mickiewicza', 'Czajnik', 120.00, '2012-11-11'),
(5, 'Gorecka', 'Daria', 'Gdynia', 'Prusa', 'Odkurzacz', 390.00, '2012-09-30'),
(6, 'Mirski', 'Dariusz', 'Sopot', 'Sienkiewicza', 'Odkurzacz', 390.00, '2012-10-30'),
(7, 'Witkowski', 'Piotr', 'Sopot', 'Grunwaldzka', 'Zmywarka', 1450.00, '2012-10-10'),
(8, 'Adamska', 'Ewa', 'Gdansk', 'Grunwaldzka', 'Robot kuchenny', 450.00, '2012-10-15'),
(9, 'Admiral', 'Agata', 'Gdansk', 'Zwyciestwa', 'Robot kuchenny', 450.00, '2012-10-25'),
(10, 'Wilk', 'Agata', 'Gdansk', 'Dluga', 'Robot kuchenny', 450.00, '2012-10-29'),
(11, 'Wysocka', 'Joanna', 'Sopot', 'Piastow', 'Zmywarka', 1250.00, '2012-11-02'),
(12, 'Norek', 'Anna', 'Sopot', 'Gruwaldzka', 'Okap', 300.00, '2012-11-15'),
(13, 'Walec', 'Piotr', 'Gdansk', 'Tuwima', 'Robot kuchenny ', 400.00, '2012-11-05'),
(14, 'Nowakowski', 'Piotr', 'Warszawa', 'Pilotow', 'Okap ', 300.00, '2012-11-10'),
(15, 'Borek', 'Andrzej', 'Warszawa', 'Slowackiego', 'Lodowka ', 1000.00, '2012-12-10'),
(16, 'Borkowski', 'Jan', 'Gdansk', 'Krasickiego', 'Odkurzacz ', 400.00, '2012-12-11');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `dane`
--
ALTER TABLE `dane`
  ADD PRIMARY KEY (`Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
