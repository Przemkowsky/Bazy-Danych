-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Czas generowania: 08 Gru 2023, 20:18
-- Wersja serwera: 10.1.9-MariaDB
-- Wersja PHP: 5.6.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `firma2023`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pracownicy`
--

CREATE TABLE `pracownicy` (
  `id_prac` int(11) NOT NULL,
  `nazwisko` varchar(20) COLLATE utf8_polish_ci NOT NULL,
  `etat` varchar(15) COLLATE utf8_polish_ci NOT NULL,
  `id_szefa` int(11) NOT NULL,
  `zatrudniony` date NOT NULL,
  `placa_pod` decimal(10,2) NOT NULL,
  `placa_dod` decimal(10,2) NOT NULL,
  `id_zesp` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `pracownicy`
--

INSERT INTO `pracownicy` (`id_prac`, `nazwisko`, `etat`, `id_szefa`, `zatrudniony`, `placa_pod`, `placa_dod`, `id_zesp`) VALUES
(100, 'Weglarz', 'dyrektor', 0, '1968-01-01', '1730.00', '420.50', 10),
(110, 'Blazewicz', 'profesor', 100, '1973-05-01', '1350.00', '210.00', 40),
(120, 'Slowinski', 'profesor', 100, '1997-09-01', '1070.00', '0.00', 30),
(130, 'Brzezinski', 'proferor', 100, '1968-07-01', '960.00', '0.00', 20),
(140, 'Morzy', 'profesor', 130, '1975-09-15', '830.00', '105.00', 20),
(150, 'Krolikowski', 'adiunkt', 130, '1977-09-01', '645.50', '0.00', 20),
(160, 'Koszlajda', 'adiunkt', 130, '1985-03-01', '590.00', '0.00', 20),
(170, 'Jezierski', 'asystent', 130, '1992-10-01', '439.70', '80.50', 20),
(180, 'Marek', 'sekretarka', 100, '1985-02-20', '410.20', '0.00', 10),
(190, 'Matysiak', 'asystent', 140, '1993-09-01', '371.00', '0.00', 20),
(200, 'Zakrzewicz', 'stazysta', 140, '1994-07-15', '208.00', '0.00', 30),
(210, 'Bialy', 'stazysta', 130, '1993-10-15', '250.00', '170.60', 30),
(220, 'Konopka', 'asystent', 110, '1993-10-01', '480.00', '0.00', 20),
(230, 'Hapke', 'asystent', 120, '1992-09-01', '480.00', '90.00', 30);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zespoly`
--

CREATE TABLE `zespoly` (
  `id_zesp` int(11) NOT NULL,
  `nazwa` varchar(30) COLLATE utf8_polish_ci NOT NULL,
  `adres` varchar(30) COLLATE utf8_polish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci;

--
-- Zrzut danych tabeli `zespoly`
--

INSERT INTO `zespoly` (`id_zesp`, `nazwa`, `adres`) VALUES
(10, 'Bazy danych', 'Reja 13'),
(20, 'Systemy rozproszone', 'Piotrowo 3A'),
(30, 'Systemy eksperckie', 'Strzelecka 14'),
(40, 'Algorytmy', 'Wlodkowica 16'),
(50, 'Badania operacyjne', 'Mielzynskiego 30');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indexes for table `pracownicy`
--
ALTER TABLE `pracownicy`
  ADD PRIMARY KEY (`id_prac`);

--
-- Indexes for table `zespoly`
--
ALTER TABLE `zespoly`
  ADD PRIMARY KEY (`id_zesp`),
  ADD UNIQUE KEY `nazwa_idx` (`nazwa`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
