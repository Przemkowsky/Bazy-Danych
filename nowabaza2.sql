-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Czas generowania: 19 Lut 2024, 19:19
-- Wersja serwera: 10.1.9-MariaDB
-- Wersja PHP: 5.6.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `nowabaza`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `osoby`
--

CREATE TABLE `osoby` (
  `id` int(11) NOT NULL,
  `imie` varchar(15) COLLATE utf8_polish_ci NOT NULL,
  `nazwisko` varchar(25) COLLATE utf8_polish_ci NOT NULL,
  `miasto` varchar(20) COLLATE utf8_polish_ci NOT NULL,
  `stanowisko` varchar(20) COLLATE utf8_polish_ci NOT NULL,
  `pensja` decimal(8,2) NOT NULL,
  `premia` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `osoby`
--

INSERT INTO `osoby` (`id`, `imie`, `nazwisko`, `miasto`, `stanowisko`, `pensja`, `premia`) VALUES
(1, 'Jan', 'Kowalski', 'Gdansk', 'urzednik', '900.00', '500.00'),
(2, 'Waldemar', 'Pawlak', 'Sopot', 'kierownik', '3000.00', '1000.00'),
(3, 'Marian', 'Malinowski', 'Gdynia', 'urzednik', '1100.00', '400.00'),
(4, 'Adam', 'Nowak', 'Gdansk', 'ksiegowy', '2000.00', '900.00'),
(5, 'Ewa', 'Misiak', 'Gdansk', 'stazysta', '0.00', '0.00'),
(6, 'Zenon', 'Mroz', 'Gdynia', 'stazysta', '0.00', '0.00'),
(7, 'Paul', 'Donowan', 'Londyn', 'prezes', '8000.00', '2000.00'),
(8, 'Mieczyslaw', 'Dobek', 'Warszawa', 'kontroler', '3000.00', '1000.00'),
(9, 'Alicja', 'Norton', 'Gdansk', 'informatyk', '3500.00', '1500.00');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indexes for table `osoby`
--
ALTER TABLE `osoby`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT dla tabeli `osoby`
--
ALTER TABLE `osoby`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
