-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 14, 2026 at 04:31 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pwd_2611500003`
--
CREATE DATABASE IF NOT EXISTS `db_pwd_2611500003` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_pwd_2611500003`;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kontak_2611500003`
--

CREATE TABLE `tbl_kontak_2611500003` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_kontak_2611500003`
--

INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
(1, 'Farhan Kusuma', 'farhan@atmaluhur.ac.id', 2, '2026-11-23', 'saran', 'HTML, CSS', 'TI', 'ini percobaan'),
(2, 'Andi', 'andi@example.com', 2, '2026-11-23', 'pertanyaan', 'HTML, CSS', 'TI', 'Saya ingin belajar pemrograman web.'),
(3, 'farhankusuma', 'kusuma@gmail.com', 2, '2026-11-30', 'pertanyaan', 'HTML, CSS', 'TI', 'saya sedang menjalankan percobaan'),
(4, 'frann', 'dinata@gmail.com', 2, '2026-11-30', 'pertanyaan', 'HTML, CSS', 'TI', 'hai, ini percobaan.'),
(5, 'nuha', 'nuha@gmail.com', 1, '2026-12-07', 'pertanyaan', 'HTML', 'TI', 'saya senang belajar pwd'),
(6, 'alek', 'bhizer@gmail.com', 3, '2026-12-07', 'pertanyaan', 'HTML, CSS', 'SI', 'saya sedang belajar'),
(7, 'rudi', 'rudi@gmail.com', 1, '2026-12-07', 'saran', 'CSS', 'TI', 'haiiii'),
(8, 'Aril Wijaya', 'aril.wijaya@gmail.com', 3, '2026-12-14', 'pertanyaan', 'HTML, CSS', 'TI', 'Pengujian UPDATE dan READ P14 berhasil disimpan.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_kontak_2611500003`
--
ALTER TABLE `tbl_kontak_2611500003`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_kontak_2611500003`
--
ALTER TABLE `tbl_kontak_2611500003`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
