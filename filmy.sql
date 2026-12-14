-- phpMyAdmin SQL Dump
-- version 4.4.14
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Czas generowania: 18 Gru 2016, 12:34
-- Wersja serwera: 5.6.26
-- Wersja PHP: 5.6.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `filmy3`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `filmy`
--

CREATE TABLE IF NOT EXISTS `filmy` (
  `IDFilm` int(10) unsigned NOT NULL,
  `Tytul` text,
  `Gatunek` text,
  `RezyserID` int(10) unsigned DEFAULT NULL,
  `RecenzjaID` int(10) unsigned DEFAULT NULL,
  `Link` text
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Zrzut danych tabeli `filmy`
--

INSERT INTO `filmy` (`IDFilm`, `Tytul`, `Gatunek`, `RezyserID`, `RecenzjaID`, `Link`) VALUES
(1, 'Matrix', 'SF', 1, 1, NULL),
(2, 'Gwiezdne Wojny', 'SF', 2, 2, NULL),
(3, 'Indiana Jones i Ostatnia Krucjata', 'Przygodowy', 3, 3, NULL),
(4, 'Matrix2', 'Przygodowy', 4, 4, NULL),
(5, 'Jurassic Park', 'Przygodowy', 5, 5, NULL),
(6, 'Jurrassic Park2', 'Przygodowy', 6, 6, NULL),
(7, 'Minecraft', 'Przygodowy', 5, 7, NULL),
(8, 'Rambo', 'Wojenny', 4, 8, NULL),
(9, 'Minecraft', 'Przygodowy', 5, 6, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `recenzje`
--

CREATE TABLE IF NOT EXISTS `recenzje` (
  `IDRecenzja` int(10) unsigned NOT NULL,
  `Ocena` int(10) unsigned DEFAULT NULL,
  `Tresc` longtext,
  `Recenzent` text
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Zrzut danych tabeli `recenzje`
--

INSERT INTO `recenzje` (`IDRecenzja`, `Ocena`, `Tresc`, `Recenzent`) VALUES
(1, 5, 'Dobry film', 'Jan Nowak'),
(2, 4, 'Klasyka gatunku', 'Jan Nowak'),
(3, 4, 'Ciekawy', 'Andrzej Kowalski'),
(4, 3, 'Dinozaury i ludzie', 'Andrzej Kowalski'),
(5, 3, 'Anty dinozaury', 'Andrzej Nowak'),
(6, 3, 'Dinozaury i ludzie', 'Jan Kowalski'),
(7, 3, 'dla dzieci i nie tylko', 'ZAgmult Jezioranski'),
(8, 3, 'nudny', 'Andrzej Wallenrod'),
(9, 5, 'Bardzo Ciekawy', 'Andrzej Nowacki');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `rezyserzy`
--

CREATE TABLE IF NOT EXISTS `rezyserzy` (
  `IDRezyser` int(10) unsigned NOT NULL,
  `Imie` text,
  `Nazwisko` text
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

--
-- Zrzut danych tabeli `rezyserzy`
--

INSERT INTO `rezyserzy` (`IDRezyser`, `Imie`, `Nazwisko`) VALUES
(1, 'Andy', 'Wachowski'),
(2, 'George', 'Lucas'),
(3, 'Steven', 'Spielberg'),
(4, 'Loan', 'Zawadzky'),
(5, 'Joany', 'Kowalsky'),
(6, 'Steven', 'Wallenrod'),
(8, 'Joan', 'Spielberg2'),
(9, 'Adams', 'Kowalsky'),
(10, 'Tom', 'Lucas');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indexes for table `filmy`
--
ALTER TABLE `filmy`
  ADD PRIMARY KEY (`IDFilm`);

--
-- Indexes for table `recenzje`
--
ALTER TABLE `recenzje`
  ADD PRIMARY KEY (`IDRecenzja`);

--
-- Indexes for table `rezyserzy`
--
ALTER TABLE `rezyserzy`
  ADD PRIMARY KEY (`IDRezyser`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT dla tabeli `filmy`
--
ALTER TABLE `filmy`
  MODIFY `IDFilm` int(10) unsigned NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT dla tabeli `recenzje`
--
ALTER TABLE `recenzje`
  MODIFY `IDRecenzja` int(10) unsigned NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT dla tabeli `rezyserzy`
--
ALTER TABLE `rezyserzy`
  MODIFY `IDRezyser` int(10) unsigned NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=11;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
