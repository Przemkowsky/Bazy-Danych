-- phpMyAdmin SQL Dump
-- version 3.5.5
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Czas wygenerowania: 12 Lis 2017, 16:07
-- Wersja serwera: 5.5.21-log
-- Wersja PHP: 5.3.20

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Baza danych: `oceny`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `oceny`
--

CREATE TABLE IF NOT EXISTS `oceny` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uczenId` int(11) NOT NULL,
  `przedmiot` varchar(20) COLLATE utf8_polish_ci NOT NULL,
  `ocena` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci AUTO_INCREMENT=11 ;

--
-- Zrzut danych tabeli `oceny`
--

INSERT INTO `oceny` (`id`, `uczenId`, `przedmiot`, `ocena`) VALUES
(1, 1, 'polski', 4),
(2, 1, 'fizyka', 6),
(3, 2, 'polski', 3),
(4, 2, 'chemia', 5),
(5, 2, 'biologia', 4),
(6, 3, 'polski', 6),
(7, 4, 'chemia', 5),
(8, 4, 'biologia', 5),
(9, 5, 'chemia', 4),
(10, 6, 'fizyka', 3);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `uczniowie`
--

CREATE TABLE IF NOT EXISTS `uczniowie` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `imie` varchar(20) COLLATE utf8_polish_ci NOT NULL,
  `nazwisko` varchar(30) COLLATE utf8_polish_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=utf8 COLLATE=utf8_polish_ci AUTO_INCREMENT=7 ;

--
-- Zrzut danych tabeli `uczniowie`
--

INSERT INTO `uczniowie` (`id`, `imie`, `nazwisko`) VALUES
(1, 'Anna', 'Nowak'),
(2, 'Jan', 'Banaś'),
(3, 'Karol', 'Biegus'),
(4, 'Ewa', 'Bracka'),
(5, 'Marek', 'Małek'),
(6, 'Marta', 'Górna');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
