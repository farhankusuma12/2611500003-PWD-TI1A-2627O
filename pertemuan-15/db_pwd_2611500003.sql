-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: db_pwd_2611500003
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tbl_kontak_2611500003`
--

DROP TABLE IF EXISTS `tbl_kontak_2611500003`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_kontak_2611500003` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_kontak_2611500003`
--

LOCK TABLES `tbl_kontak_2611500003` WRITE;
/*!40000 ALTER TABLE `tbl_kontak_2611500003` DISABLE KEYS */;
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (1,'Farhan Kusuma','farhan@atmaluhur.ac.id',2,'2026-11-23','saran','HTML, CSS','TI','ini percobaan');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (2,'Andi','andi@example.com',2,'2026-11-23','pertanyaan','HTML, CSS','TI','Saya ingin belajar pemrograman web.');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (3,'farhankusuma','kusuma@gmail.com',2,'2026-11-30','pertanyaan','HTML, CSS','TI','saya sedang menjalankan percobaan');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (4,'frann','dinata@gmail.com',2,'2026-11-30','pertanyaan','HTML, CSS','TI','hai, ini percobaan.');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (5,'nuha','nuha@gmail.com',1,'2026-12-07','pertanyaan','HTML','TI','saya senang belajar pwd');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (6,'alek bhizer','bhizer@gmail.com',3,'2026-12-07','pertanyaan','HTML, CSS','SI','saya sedang belajar');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (7,'rudi','rudi@gmail.com',1,'2026-12-07','saran','CSS','TI','haiiii');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (8,'Aril Wijaya','aril.wijaya@gmail.com',3,'2026-12-14','pertanyaan','HTML, CSS','TI','Pengujian UPDATE dan READ P14 berhasil disimpan.');
INSERT INTO `tbl_kontak_2611500003` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES (9,'samson','samson@gmail.com',1,'2026-12-21','pertanyaan','CSS','TI','pengujian untuk tugas P15');
/*!40000 ALTER TABLE `tbl_kontak_2611500003` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
