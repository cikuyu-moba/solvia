-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 29, 2025 at 02:49 AM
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
-- Database: `solvia`
--

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_keuangan`
--

CREATE TABLE `nilai_auditor_keuangan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` enum('Audit 1','Audit 2','Audit 3','Audit 4','Audit 5','Audit 6','Audit 7','Audit 8','Audit 9','Audit 10') DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_keuangan`
--

INSERT INTO `nilai_auditor_keuangan` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`, `foto`) VALUES
(7, 'Muhammad Paisal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:39:42', NULL, NULL, 'muhammad_paisal.png'),
(8, 'Dedi Miswar Mustafa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:39:42', NULL, NULL, 'dedi_miswar_mustafa.png'),
(9, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, 70, 70, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'ka_unit', '2025-08-15 00:30:41', 'Audit 3', NULL, NULL),
(10, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, 70, 70, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:46:42', 'Audit 4', NULL, NULL),
(12, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, 65, 65, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:48:00', 'Audit 2', NULL, NULL),
(13, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, 70, 70, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'ka_unit', '2025-08-26 00:48:40', 'Audit 1', NULL, NULL),
(14, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, 70, 70, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'ka_unit', '2025-08-26 00:49:26', 'Audit 3', NULL, NULL),
(15, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, 55, 55, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'KKA', 'ka_unit', '2025-08-26 00:50:05', 'Audit 2', NULL, NULL),
(16, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, 70, 70, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review KKA', 'ka_unit', '2025-08-26 00:50:30', 'Audit 1', NULL, NULL),
(17, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, 75, 75, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'ka_unit', '2025-08-26 00:50:56', 'Audit 1', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_keuangan_qa`
--

CREATE TABLE `nilai_auditor_keuangan_qa` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` varchar(100) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_keuangan_qa`
--

INSERT INTO `nilai_auditor_keuangan_qa` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`) VALUES
(9, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'ka_unit', '2025-08-15 00:30:41', 'Audit 3', NULL),
(10, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:46:42', 'Audit 4', NULL),
(11, 'Muhamad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:47:12', 'Audit 4', NULL),
(12, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:48:00', 'Audit 2', NULL),
(13, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'ka_unit', '2025-08-26 00:48:40', 'Audit 1', NULL),
(14, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'ka_unit', '2025-08-26 00:49:26', 'Audit 3', NULL),
(15, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'KKA', 'ka_unit', '2025-08-26 00:50:05', 'Audit 2', NULL),
(16, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review KKA', 'ka_unit', '2025-08-26 00:50:30', 'Audit 1', NULL),
(17, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, NULL, NULL, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'ka_unit', '2025-08-26 00:50:56', 'Audit 1', NULL),
(18, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 3', NULL),
(19, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 4', NULL),
(20, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(21, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(22, 'Muhammad Paisal', 'Akuntansi & Keuangan', 100, 65, 65, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'KKA', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(23, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, 70, 70, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review KKA', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(24, 'Dedi Miswar Mustafa', 'Akuntansi & Keuangan', 100, 80, 80, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_komersial`
--

CREATE TABLE `nilai_auditor_komersial` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` enum('Audit 1','Audit 2','Audit 3','Audit 4','Audit 5','Audit 6','Audit 7','Audit 8','Audit 9','Audit 10') DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_komersial`
--

INSERT INTO `nilai_auditor_komersial` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`, `foto`) VALUES
(1, 'A.Irsal Wahid', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:43:03', NULL, NULL, 'a_irsal_wahid.png'),
(2, 'Ahmad', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:43:03', NULL, NULL, 'ahmad.png'),
(3, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, 70, 70, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:57:07', 'Audit 1', NULL, NULL),
(4, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, 65, 65, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 00:57:24', 'Audit 2', NULL, NULL),
(5, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, 75, 75, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:57:43', 'Audit 1', NULL, NULL),
(6, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, 70, 70, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'ka_unit', '2025-08-26 00:58:01', 'Audit 1', NULL, NULL),
(7, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, 80, 80, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'ka_unit', '2025-08-26 00:58:19', 'Audit 1', NULL, NULL),
(8, 'Ahmad', 'Komersial & Tata Kelola', 100, 75, 75, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'KKA', 'ka_unit', '2025-08-26 00:58:38', 'Audit 1', NULL, NULL),
(9, 'Ahmad', 'Komersial & Tata Kelola', 100, 50, 50, '3. Kualitas Temuan dan Rekomendasi Audit', 'Kepatuhan Terhadap Regulasi', 'ka_unit', '2025-08-26 00:59:01', 'Audit 1', NULL, NULL),
(10, 'Ahmad', 'Komersial & Tata Kelola', 100, 70, 70, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'ka_unit', '2025-08-26 00:59:17', 'Audit 1', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_komersial_qa`
--

CREATE TABLE `nilai_auditor_komersial_qa` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` varchar(100) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_komersial_qa`
--

INSERT INTO `nilai_auditor_komersial_qa` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`) VALUES
(3, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:57:07', 'Audit 1', NULL),
(4, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 00:57:24', 'Audit 2', NULL),
(5, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:57:43', 'Audit 1', NULL),
(6, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'ka_unit', '2025-08-26 00:58:01', 'Audit 1', NULL),
(7, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'ka_unit', '2025-08-26 00:58:19', 'Audit 1', NULL),
(8, 'Ahmad', 'Komersial & Tata Kelola', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'KKA', 'ka_unit', '2025-08-26 00:58:38', 'Audit 1', NULL),
(9, 'Ahmad', 'Komersial & Tata Kelola', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Kepatuhan Terhadap Regulasi', 'ka_unit', '2025-08-26 00:59:01', 'Audit 1', NULL),
(10, 'Ahmad', 'Komersial & Tata Kelola', 100, NULL, NULL, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'ka_unit', '2025-08-26 00:59:17', 'Audit 1', NULL),
(11, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(12, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(13, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(14, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(15, 'A.Irsal Wahid', 'Komersial & Tata Kelola', 100, NULL, NULL, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(16, 'Ahmad', 'Komersial & Tata Kelola', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'KKA', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(17, 'Ahmad', 'Komersial & Tata Kelola', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Kepatuhan Terhadap Regulasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(18, 'Ahmad', 'Komersial & Tata Kelola', 100, NULL, NULL, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_manajemen`
--

CREATE TABLE `nilai_auditor_manajemen` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` enum('Audit 1','Audit 2','Audit 3','Audit 4','Audit 5','Audit 6','Audit 7','Audit 8','Audit 9','Audit 10') DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_manajemen`
--

INSERT INTO `nilai_auditor_manajemen` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`, `foto`) VALUES
(23, 'Arman.S', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:36:05', NULL, NULL, 'arman_s.png'),
(25, 'Marsani', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:36:05', NULL, NULL, 'marsani.png'),
(28, 'H.Ismail', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-12 00:50:00', NULL, NULL, 'h_ismail.png'),
(30, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, 70, 70, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Draft LHAP', 'ka_unit', '2025-08-26 01:00:31', 'Audit 1', NULL, NULL),
(31, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, 80, 80, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 01:00:50', 'Audit 1', NULL, NULL),
(32, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, 85, 85, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 01:01:07', 'Audit 1', NULL, NULL),
(33, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, 75, 75, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'ka_unit', '2025-08-26 01:01:25', 'Audit 1', NULL, NULL),
(34, 'Arman.S', 'Sistem Manajemen & Lingkungan', 100, 75, 75, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 01:02:02', 'Audit 2', NULL, NULL),
(35, 'Arman.S', 'Sistem Manajemen & Lingkungan', 100, 87, 87, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'ka_unit', '2025-08-26 01:03:04', 'Audit 2', NULL, NULL),
(36, 'H.Ismail', 'Sistem Manajemen & Lingkungan', 100, 86, 86, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 01:03:30', 'Audit 1', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_manajemen_qa`
--

CREATE TABLE `nilai_auditor_manajemen_qa` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` varchar(100) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_manajemen_qa`
--

INSERT INTO `nilai_auditor_manajemen_qa` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`) VALUES
(26, 'Cici Damayanti', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-08 07:44:57', 'Audit 2', NULL),
(27, 'Cici Damayanti', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'ka_unit', '2025-08-08 07:45:18', 'Audit 2', NULL),
(29, 'Miftah', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-15 01:32:24', 'Audit 1', NULL),
(30, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Draft LHAP', 'ka_unit', '2025-08-26 01:00:31', 'Audit 1', NULL),
(31, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 01:00:50', 'Audit 1', NULL),
(32, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 01:01:07', 'Audit 1', NULL),
(33, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'ka_unit', '2025-08-26 01:01:25', 'Audit 1', NULL),
(34, 'Arman.S', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 01:02:02', 'Audit 2', NULL),
(35, 'Arman.S', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'ka_unit', '2025-08-26 01:03:04', 'Audit 2', NULL),
(36, 'H.Ismail', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 01:03:30', 'Audit 1', NULL),
(39, 'Cici Damayanti', 'Sistem Manajemen & Lingkungan', 100, 70, 70, '1. Kepatuhan terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-08 07:45:39', 'Audit 2', NULL),
(40, 'Cici Damayanti', 'Sistem Manajemen & Lingkungan', 100, 80, 80, '1. Kepatuhan terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'qa_audit_development', '2025-08-08 07:45:39', 'Audit 2', NULL),
(41, 'Miftah', 'Sistem Manajemen & Lingkungan', 100, 60, 60, '1. Kepatuhan terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-15 01:32:52', 'Audit 1', NULL),
(42, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Draft LHAP', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(43, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(44, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(45, 'Marsani', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(46, 'Arman.S', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(47, 'Arman.S', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(48, 'H.Ismail', 'Sistem Manajemen & Lingkungan', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_teknik`
--

CREATE TABLE `nilai_auditor_teknik` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` enum('Audit 1','Audit 2','Audit 3','Audit 4','Audit 5','Audit 6','Audit 7','Audit 8','Audit 9','Audit 10') DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_teknik`
--

INSERT INTO `nilai_auditor_teknik` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`, `foto`) VALUES
(1, 'Muh.Amir', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:44:50', NULL, NULL, 'muh_amir.png'),
(2, 'Sapriadi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-07 06:44:50', NULL, NULL, 'sapriadi.png'),
(3, 'Muh. Amir', 'Teknik & Operasi', 100, 70, 70, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:52:26', 'Audit 1', NULL, NULL),
(4, 'Muh. Amir', 'Teknik & Operasi', 100, 75, 75, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'ka_unit', '2025-08-26 00:52:44', 'Audit 1', NULL, NULL),
(5, 'Muh. Amir', 'Teknik & Operasi', 100, 80, 80, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 00:53:09', 'Audit 1', NULL, NULL),
(6, 'Muh. Amir', 'Teknik & Operasi', 100, 80, 80, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:53:25', 'Audit 1', NULL, NULL),
(7, 'Muh. Amir', 'Teknik & Operasi', 100, 65, 65, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'ka_unit', '2025-08-26 00:53:52', 'Audit 1', NULL, NULL),
(8, 'Sapriadi', 'Teknik & Operasi', 100, 70, 70, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:54:18', 'Audit 2', NULL, NULL),
(9, 'Sapriadi', 'Teknik & Operasi', 100, 75, 75, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 00:54:44', 'Audit 2', NULL, NULL),
(10, 'Sapriadi', 'Teknik & Operasi', 100, 80, 80, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'ka_unit', '2025-08-26 00:55:03', 'Audit 2', NULL, NULL),
(11, 'Sapriadi', 'Teknik & Operasi', 100, 80, 80, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'ka_unit', '2025-08-26 00:55:37', 'Audit 2', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_auditor_teknik_qa`
--

CREATE TABLE `nilai_auditor_teknik_qa` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `unit_name` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('ka_unit','qa_audit_development') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `giat_audit` varchar(100) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_auditor_teknik_qa`
--

INSERT INTO `nilai_auditor_teknik_qa` (`id`, `nama`, `unit_name`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `created_at`, `giat_audit`, `deleted_at`) VALUES
(3, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:52:26', 'Audit 1', NULL),
(4, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'ka_unit', '2025-08-26 00:52:44', 'Audit 1', NULL),
(5, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 00:53:09', 'Audit 1', NULL),
(6, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'ka_unit', '2025-08-26 00:53:25', 'Audit 1', NULL),
(7, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'ka_unit', '2025-08-26 00:53:52', 'Audit 1', NULL),
(8, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'ka_unit', '2025-08-26 00:54:18', 'Audit 2', NULL),
(9, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'ka_unit', '2025-08-26 00:54:44', 'Audit 2', NULL),
(10, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'ka_unit', '2025-08-26 00:55:03', 'Audit 2', NULL),
(11, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'ka_unit', '2025-08-26 00:55:37', 'Audit 2', NULL),
(12, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(13, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(14, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(15, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(16, 'Muh. Amir', 'Teknik & Operasi', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 1', NULL),
(17, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(18, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Opening Meeting', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(19, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL),
(20, 'Sapriadi', 'Teknik & Operasi', 100, NULL, NULL, '3. Kualitas Temuan dan Rekomendasi Audit', 'Pengendalian Internal', 'qa_audit_development', '2025-08-26 01:13:52', 'Audit 2', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_ka_unit`
--

CREATE TABLE `nilai_ka_unit` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `bidang` enum('Akuntansi & Keuangan','Komersial & Tata Kelola','Sistem Manajemen & Lingkungan','Teknik & Operasi') DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `role_penilai` enum('qa_audit_development','kadep_audit') DEFAULT NULL,
  `giat_audit` enum('Audit 1','Audit 2','Audit 3','Audit 4','Audit 5','Audit 6','Audit 7','Audit 8','Audit 9','Audit 10') NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_ka_unit`
--

INSERT INTO `nilai_ka_unit` (`id`, `nama`, `bidang`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `role_penilai`, `giat_audit`, `foto`, `created_at`, `deleted_at`) VALUES
(7, 'Syamsul Rizal', 'Komersial & Tata Kelola', 100, 60, 60, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'qa_audit_development', 'Audit 1', 'syamsul_rizal.png', '2025-08-20 11:00:18', NULL),
(11, 'Suzan Agustin Rewah', 'Akuntansi & Keuangan', NULL, NULL, NULL, NULL, NULL, NULL, 'Audit 1', 'suzan_agustin_rewah.png', '2025-08-20 11:00:18', NULL),
(12, 'Muh.Ridwan Belli', 'Sistem Manajemen & Lingkungan', NULL, NULL, NULL, NULL, NULL, NULL, 'Audit 1', 'muh_ridwan_belli.png', '2025-08-20 11:00:18', NULL),
(13, 'Chandra Irawan Saleh', 'Teknik & Operasi', NULL, NULL, NULL, NULL, NULL, NULL, 'Audit 1', 'chandra_irawan_saleh.png', '2025-08-20 11:00:18', NULL),
(14, 'Syamsul Rizal', 'Komersial & Tata Kelola', 100, 60, 75, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'kadep_audit', 'Audit 1', NULL, '2025-08-22 10:48:42', NULL),
(15, 'Suzan Agustin Rewah', 'Akuntansi & Keuangan', 100, 75, 75, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Review Dokumentasi', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:17:14', NULL),
(16, 'Suzan Agustin Rewah', 'Akuntansi & Keuangan', 100, 80, 80, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review IC', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:17:35', NULL),
(17, 'Suzan Agustin Rewah', 'Akuntansi & Keuangan', 100, 75, 75, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:17:56', NULL),
(18, 'Muh.Ridwan Belli', 'Sistem Manajemen & Lingkungan', 100, 77, 77, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:18:52', NULL),
(19, 'Muh.Ridwan Belli', 'Sistem Manajemen & Lingkungan', 100, 80, 80, '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)', 'Review KKA', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:19:15', NULL),
(20, 'Chandra Irawan Saleh', 'Teknik & Operasi', 100, 80, 80, '1. Kepatuhan Terhadap Metodologi dan Standar Audit', 'Observasi Langsung', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:20:02', NULL),
(21, 'Chandra Irawan Saleh', 'Teknik & Operasi', 100, 68, 68, '3. Kualitas Temuan dan Rekomendasi Audit', 'Efektivitas dan Efisiensi', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:21:20', NULL),
(22, 'Chandra Irawan Saleh', 'Teknik & Operasi', 100, 70, 70, '4. Respons Terhadap Umpan Balik Auditee', 'Hasil Penilaian Auditee/Stakeholder', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:21:41', NULL),
(23, 'Chandra Irawan Saleh', 'Teknik & Operasi', 100, 78, 78, '5. Kolaborasi Tim', 'Penilaian Atasan Langsung', 'qa_audit_development', 'Audit 1', NULL, '2025-08-26 09:22:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_qa`
--

CREATE TABLE `nilai_qa` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL,
  `bobot` float DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL,
  `aspek` varchar(100) DEFAULT NULL,
  `poin` varchar(100) DEFAULT NULL,
  `bidang` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nilai_qa`
--

INSERT INTO `nilai_qa` (`id`, `nama`, `skor`, `bobot`, `nilai`, `aspek`, `poin`, `bidang`) VALUES
(1, 'Ryan', 50, 20, 10, 'waktu', 'Opening meeting', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `solvia_auditi`
--

CREATE TABLE `solvia_auditi` (
  `pic_sap` varchar(10) NOT NULL,
  `name_pers` varchar(100) DEFAULT NULL,
  `dept1PIC` varchar(100) DEFAULT NULL,
  `biro2PIC` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `solvia_auditi`
--

INSERT INTO `solvia_auditi` (`pic_sap`, `name_pers`, `dept1PIC`, `biro2PIC`, `email`) VALUES
('1211', 'TAUFAN MAULANA, ST.', 'Dept. of Sales', 'Unit of Sales Senior Officer', 'taufan.maulana@sig.id'),
('1794', 'FAJAR HENDRA RAHAYU', 'Dept. of Sales', 'Unit of Sales Senior Officer', 'fajar.hendra@sig.id'),
('4318', 'LA SIDUDU', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'LA.SIDUDU@SIG.ID'),
('4329', 'NURDIN W.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'NURDIN.W@SIG.ID'),
('4338', 'NURDIN.P', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'NURDIN.P4338@SIG.ID'),
('4349', 'M.ARSYAD.D', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'M.ARSYAD4349@SIG.ID'),
('4350', 'ATTAS RIDWAN', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'ATTAS.RIDWAN@SIG.ID'),
('4351', 'ARIFIN.R', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ARIFIN.R@SIG.ID'),
('4395', 'SAHAR.T', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'SAHAR.T@SIG.ID'),
('4405', 'ILHAM', 'Dept. of Production Planning & Control', 'Unit of OHS', 'ILHAM.4405@SIG.ID'),
('4408', 'BASRI.G', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'BASRI.G@SIG.ID'),
('4422', 'ALIMUDDIN', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ALIMUDDIN.4422@SIG.ID'),
('4423', 'JUDDIN C.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'JUDDIN.C@SIG.ID'),
('4437', 'JAMALUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'JAMALUDDIN.4437@SIG.ID'),
('4438', 'AMRANI', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'AMRANI@SIG.ID'),
('4442', 'MUHAMMAD SAHIR', 'Dept. of Production Planning & Control', 'Unit of OHS', 'MUHAMMAD.SAHIR@SIG.ID'),
('4448', 'DANO', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'DANO@SIG.ID'),
('4453', 'ABD.HARIS', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ABD.HARIS4453@SIG.ID'),
('4464', 'ABD.RAHMAN.D', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ABD.RAHMAN4464@SIG.ID'),
('4475', 'SUKRIADI TOLA', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'SUKRIADI.TOLA@SIG.ID'),
('4488', 'RACHMAD', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'RACHMAD@SIG.ID'),
('4491', 'AMIRUDDIN', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'AMIRUDDIN.SIRE@SIG.ID'),
('4497', 'BASRI.N', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'BASRI.N@SIG.ID'),
('4522', 'ISMAIL', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ISMAIL.4522@SIG.ID'),
('4523', 'MATHIUS.M', 'Dept. of Production Planning & Control', 'Unit of OHS', 'MATHIUS.M@SIG.ID'),
('4533', 'SAHARUDDIN', 'Dept. of Sales', 'Unit of Outbound Logistic', 'SAHARUDDIN.M@SIG.ID'),
('4548', 'SAHARUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'SAHARUDDIN.4548@SIG.ID'),
('4549', 'ABD.HAKIM', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'ABD.HAKIM@SIG.ID'),
('4553', 'M.TAHA', 'Dept. of Production Planning & Control', 'Unit of OHS', 'M.TAHA4553@SIG.ID'),
('4570', 'RUSLI.S', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'RUSLI.S@SIG.ID'),
('4581', 'KAMARUDDIN', '', 'Unit of Warehouse', 'KAMARUDDIN.4581@SIG.ID'),
('4582', 'ABD.HAMID', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'ABD.HAMID@SIG.ID'),
('4583', 'SULAIMAN', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'SULAIMAN.4583@SIG.ID'),
('4586', 'ARSYAD JAYA, SE.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'ARSYAD.JAYA@SIG.ID'),
('4587', 'PALIMBONG TANDIGAU', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'PALIMBONG.TANDIGAU@SIG.ID'),
('4592', 'SYAMSUL BAHRI', 'Dept. of Production Planning & Control', 'Unit of OHS', 'SYAMSUL.BAHRI4592@SIG.ID'),
('4593', 'RAHMATIAH', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'RAHMATIAH@SIG.ID'),
('4594', 'ABD.WAHIDUL KAHAR', '', 'Unit of Warehouse', 'ABD.KAHAR@SIG.ID'),
('4598', 'TUTI HARIYANI', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'TUTI.HARIYANI@SIG.ID'),
('4601', 'HARIS', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'HARIS@SIG.ID'),
('4602', 'MALLARANGAN USMAN', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'MALLARANGAN.USAMAN@SIG.ID'),
('4603', 'JUMADIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'JUMADIN@SIG.ID'),
('4607', 'SYAHRUL', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'SYAHRUL@SIG.ID'),
('4608', 'AMIRUDDIN.S', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AMIRUDDIN.S@SIG.ID'),
('4609', 'HASRIADI', 'Dept. of Production Planning & Control', 'Unit of OHS', 'HASRIADI.4609@SIG.ID'),
('4617', 'MIRIAM ZA.', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'MIRIAM.ZA@SIG.ID'),
('4618', 'H. M.TAHIR', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'M.TAHIR4618@SIG.ID'),
('4626', 'MUH.BASRI', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUH.BASRI4626@SIG.ID'),
('4635', 'ASRI', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ASRI@SIG.ID'),
('4640', 'ALFONSUS.A, AMD.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ALFONSUS.A@SIG.ID'),
('4646', 'ANWAR', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'ANWAR.4646@SIG.ID'),
('4652', 'HARRY KURNIAWAN, SE.', '', 'Staff of Pres Dir (Topabiring)', 'HARRY.KURNIAWAN@SIG.ID'),
('4654', 'AZIS HM.', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'AZIS.HM@SIG.ID'),
('4655', 'MARKUS PALANDA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MARKUS.PALANDA@SIG.ID'),
('4656', 'H. MUSTARI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUSTARI.4656@SIG.ID'),
('4657', 'ILHAM', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'ILHAM.4657@SIG.ID'),
('4658', 'ABD.HARIS.BZ, SE.', 'Department of Human Capital & GRC', '', 'ABD.HARIS4658@SIG.ID'),
('4659', 'M.AMIRUDDIN H.A, ST.,QIA.,QRMO.,CGRCOP.', 'Department of Internal Audit', '', 'M.AMIRUDDIN@SIG.ID'),
('4660', 'HARDINSON, S.ST', '', 'Staff of Pres Dir (Tonasa Lines)', 'HARDINSON@SIG.ID'),
('4661', 'ANWAR', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'ANWAR.4661@SIG.ID'),
('4662', 'AGUS.D', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'AGUS.D@SIG.ID'),
('4663', 'BAHARUDDIN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'BAHARUDDIN.4663@SIG.ID'),
('4664', 'MUH.BAKRI.A', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'MUH.BAKRI4664@SIG.ID'),
('4665', 'BASRI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'BASRI.4665@SIG.ID'),
('4666', 'ATJO MUCHLIS,ST., M.Kom.', '', 'Staff of Pres Dir (YKST)', 'ATJO.MUCHLIS@SIG.ID'),
('4667', 'ABD.KADIR F, SE.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'ABD.KADIR@SIG.ID'),
('4669', 'M.NAWIR', 'Dept. of Sales', 'Unit of Outbound Logistic', 'M.NAWIR4669@SIG.ID'),
('4670', 'TAMSIL THAMRIN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'TAMSIL.THAMRIN@SIG.ID'),
('4671', 'MUH.RIDWAN BELLI', 'Department of Internal Audit', 'Staff of Internal Audit', 'MUH.BELLI@SIG.ID'),
('4672', 'RAMLAH SINGGIH', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'RAMLAH.SINGGIH@SIG.ID'),
('4674', 'SYAFARUDDIN.P', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SYAFARUDDIN.P@SIG.ID'),
('4675', 'NURDIN P, S.HUT.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'NURDIN.P4675@SIG.ID'),
('4676', 'H. HAERUDDIN HARIS', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'HAERUDDIN.HARIS@SIG.ID'),
('4677', 'IWAN', 'Dept. of Sales', 'Unit of Outbound Logistic', 'IWAN.BACHTIAR@SIG.ID'),
('4678', 'THAMRIN RAMLI', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'THAMRIN.RAMLI@SIG.ID'),
('4679', 'H. HAMZAH HABE', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'HAMZAH.HABE@SIG.ID'),
('4680', 'SUKRI', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'SUKRI.4680@SIG.ID'),
('4682', 'SYAMSUDDIN TAE, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SYAMSUDDIN.TAE@SIG.ID'),
('4683', 'SAHAT WINSTON GULTOM, Ir.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'SAHAT.GULTOM@SIG.ID'),
('4684', 'M.SAID Y.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'M.SAID4684@SIG.ID'),
('4685', 'SUKRY', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'M.SYUKRI@SIG.ID'),
('4686', 'SULTAN, S.S', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'SULTAN@SIG.ID'),
('4687', 'SYARIFUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'SYARIFUDDIN.4687@SIG.ID'),
('4688', 'FARIDHA LATIEF, BSc.', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'FARIDHA.LATIEF@SIG.ID'),
('4689', 'RUBEN TOTONG', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'RUBEN.TOTONG@SIG.ID'),
('4690', 'H. ILYAS HM, Ir.', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'ILYAS.HM@SIG.ID'),
('4691', 'BAHARUDDIN.A', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'BAHARUDDIN.A@SIG.ID'),
('4692', 'MUHAMMAD TAMRIN , SE., MM., DR.', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'MUHAMMAD.TAMRIN@SIG.ID'),
('4693', 'RIMON.S', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'RIMON.S@SIG.ID'),
('4694', 'ABD.RAHMAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ABD.RAHMAN4694@SIG.ID'),
('4695', 'SUROSO', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'SUROSO.4695@SIG.ID'),
('4697', 'FIRMAN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'FIRMAN.4697@SIG.ID'),
('4698', 'NASARUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'NASARUDDIN.4698@SIG.ID'),
('4699', 'AKBAR GUNAWAN T, ST., S.HI.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'AKBAR.GUNAWAN@SIG.ID'),
('4702', 'DARMEN, SE.', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'DARMEN@SIG.ID'),
('4703', 'AHMAD', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'AHMAD.4703@SIG.ID'),
('4704', 'NURDIN', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'NURDIN.4704@SIG.ID'),
('4705', 'RAHMATIAH RUSLI', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'RAHMATIAH.RUSLI@SIG.ID'),
('4706', 'M.RAHMAT', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'M.RAHMAT@SIG.ID'),
('4707', 'ANDI KASMAN SARANSI, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'ANDI.SARANSI@SIG.ID'),
('4708', 'SOPYAN K.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SOPYAN.K@SIG.ID'),
('4709', 'LINUS MANYAK', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'LINUS.MANYAK@SIG.ID'),
('4710', 'NURSALIM', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'NURSALIM@SIG.ID'),
('4711', 'MARHABANG', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MARHABANG@SIG.ID'),
('4712', 'BASRI SEHU', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'BASRI.SEHU@SIG.ID'),
('4713', 'ARIFIN NOOR, ST.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ARIFIN.NOOR@SIG.ID'),
('4715', 'AMBO UPE', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'AMBO.UPE4715@SIG.ID'),
('4716', 'KAMIL', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'KAMIL@SIG.ID'),
('4717', 'AMIRUDDIN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'AMIRUDDIN.4717@SIG.ID'),
('4719', 'MUH.IDRUS', 'Dept. of Sales', 'Unit of Outbound Logistic', 'MUH.IDRUS4719@SIG.ID'),
('4720', 'WAHYUDI B.', 'Department of Strategic Procurement II', 'Unit of Strategic Proc. Land & Facility', 'WAHYUDI.B@SIG.ID'),
('4721', 'M.RISAL', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'M.RISAL@SIG.ID'),
('4722', 'MUHTAR A.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'MUHTAR.A@SIG.ID'),
('4723', 'Hj. SURIANI, SE.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'SURIANI@SIG.ID'),
('4724', 'JUFRI.M', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'JUFRI.M@SIG.ID'),
('4725', 'AHMAD NOHONG', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'AHMAD.NOHONG@SIG.ID'),
('4726', 'MUHAMMAD ARIEF', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAMMAD.ARIEF@SIG.ID'),
('4727', 'AKHMAD SALAHUDDIN', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'AKHMAD.SALAHUDDIN@SIG.ID'),
('4728', 'SYAHARUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'SYAHARUDDIN@SIG.ID'),
('4729', 'KISMAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'KISMAN@SIG.ID'),
('4730', 'AMINULLAH', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'AMINULLAH@SIG.ID'),
('4731', 'MUH.ICHSAN STEPHEN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'STEVEN.KAREL@SIG.ID'),
('4732', 'BENYAMIN', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'BENYAMIN@SIG.ID'),
('4733', 'MUSTAFA SUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'MUSTAFA.SUDDIN@SIG.ID'),
('4734', 'TAJUDDIN NUR', 'Dept. of Production Planning & Control', 'Unit of OHS', 'TAJUDDIN.NUR@SIG.ID'),
('4735', 'M.DAHLAN, SE.', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'M.DAHLAN@SIG.ID'),
('4736', 'MUSTADIR', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MUSTADIR@SIG.ID'),
('4737', 'GURIL MOLINDO', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'GURIL.MOLINDO@SIG.ID'),
('4738', 'IBRAHIM.K', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'IBRAHIM.K@SIG.ID'),
('4741', 'GIOVANNI S', 'Department of Strategic Procurement I', 'Unit of Stra. Proc. Logistic', 'GIOVANNI.S@SIG.ID'),
('4742', 'HAERUL HL., S.Sos.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'HAERUL.HL@SIG.ID'),
('4743', 'SYAHRUDDIN A.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SYAHRUDDIN.A@SIG.ID'),
('4744', 'GAZALY, ST.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'GAZALY@SIG.ID'),
('4745', 'M.AKBAR', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'M.AKBAR4745@SIG.ID'),
('4746', 'LAMASI SIGIRA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'LAMASI.SIGIRA@SIG.ID'),
('4748', 'JERMIA T., SE.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'JERMIA.T@SIG.ID'),
('4749', 'RAPIUDDIN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'RAPIUDDIN@SIG.ID'),
('4750', 'AKBAR', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'AKBAR.4750@SIG.ID'),
('4751', 'MUKARRAMAH', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'MUKARRAMAH@SIG.ID'),
('4752', 'BURHANUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'BURHANUDDIN.4752@SIG.ID'),
('4753', 'SYAMSUL BAHRI S.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SYAMSUL.BAHRI4753@SIG.ID'),
('4755', 'MUCHLIS', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUCHLIS.4755@SIG.ID'),
('4756', 'ALIMUDDIN R.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ALIMUDDIN.R4756@SIG.ID'),
('4757', 'MURSALIM MUIN', '', 'Unit of Warehouse', 'MURSALIM.MUIN@SIG.ID'),
('4760', 'RUSTAM S.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'RUSTAM.S@SIG.ID'),
('4762', 'H. ARIFUDDIN HS', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ARIFUDDIN.HS@SIG.ID'),
('4764', 'YUSMAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'YUSMAN.4764@SIG.ID'),
('4765', 'ABDURRAHMAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ABDURRAHMAN@SIG.ID'),
('4766', 'ASRIF', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ASRIF@SIG.ID'),
('4767', 'YUSUF RANDE', 'Dept. of Production Planning & Control', 'Unit of OHS', 'YUSUF.RANDE@SIG.ID'),
('4768', 'M.ALI', 'Dept. of Sales', 'Unit of Outbound Logistic', 'M.ALI4768@SIG.ID'),
('4769', 'RUSLI YUSUF', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'RUSLI.YUSUF@SIG.ID'),
('4770', 'M.SALIM SARIHUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'SALIM.SARIHUDDIN@SIG.ID'),
('4771', 'MUH.BASRI', '', 'Unit of Warehouse', 'MUH.BASRI4771@SIG.ID'),
('4772', 'BURHANUDDIN', 'Dept. of Sales', 'Unit of Outbound Logistic', 'BURHANUDDIN.4772@SIG.ID'),
('4773', 'SONGKENG', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'SONGKENG@SIG.ID'),
('4774', 'ZAINUDDIN S.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ZAINUDDIN.S@SIG.ID'),
('4775', 'H. MUSAKKIR, SE.', '', 'Unit of Warehouse', 'MUSAKKIR@SIG.ID'),
('4776', 'MUJAHID', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'MUJAHID@SIG.ID'),
('4777', 'AGUS.S', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'AGUS.S@SIG.ID'),
('4778', 'ABDUL MAPPI', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ABDUL.MAPPI@SIG.ID'),
('4779', 'SIRAJUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'SIRAJUDDIN@SIG.ID'),
('4780', 'NAJIR.M', 'Dept. of Sales', 'Unit of Outbound Logistic', 'NAJIR.M@SIG.ID'),
('4781', 'RAHMAYANI', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'RAHMAYANI@SIG.ID'),
('4782', 'M.ALI.HS', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'M.ALI4782@SIG.ID'),
('4783', 'KAMALUDDIN P, SE.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'KAMALUDDIN.P@SIG.ID'),
('4785', 'BAHARUDDIN.AG', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BAHARUDDIN.AG@SIG.ID'),
('4786', 'KARNADI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'KARNADI@SIG.ID'),
('4788', 'RASYID', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'RASYID@SIG.ID'),
('4792', 'HAFILUDDIN', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'HAFILUDDIN@SIG.ID'),
('4793', 'JAMALUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'JAMALUDDIN.4793@SIG.ID'),
('4794', 'HERU YUWANTO', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'HERU.YUWANTO@SIG.ID'),
('4795', 'ARFIAN RAMLI, S.Sos.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ARFIAN.RAMLI@SIG.ID'),
('4796', 'M.NATSIR, S.Sos.', '', 'Unit of Warehouse', 'M.NATSIR4796@SIG.ID'),
('4797', 'ARIATI ARIANDARI', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'ARIATI.ARIANDARI@SIG.ID'),
('4798', 'MUH.RUSLAN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'MUH.RUSLAN@SIG.ID'),
('4799', 'HAERONG', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'HAERONG@SIG.ID'),
('4800', 'RUSLAN PAWAWOI', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'RUSLAN.PAWAWOI@SIG.ID'),
('4801', 'ISWAR', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'ISWAR@SIG.ID'),
('4802', 'ACHMAD FIRMANSJAH', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'ACHMAD.FIRMANSJAH@SIG.ID'),
('4804', 'MUCHTAR RUMPA', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'MUCHTAR.RUMPA@SIG.ID'),
('4805', 'ABDULLAH', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'ABDULLAH.4805@SIG.ID'),
('4806', 'RAWI SALAMUN', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of CAPEX Management', 'RAWI.SALAMUN@SIG.ID'),
('4807', 'FAIZAL AMIR RAZAK, SE.', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'FAIZAL.RAZAK@SIG.ID'),
('4808', 'H. ZAINAL ARIFIN ANJANI, S.M.', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'ZAINAL.ANJANI@SIG.ID'),
('4809', 'FATMA HAERANI, S.AP.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'FATMA.HAERANI@SIG.ID'),
('4810', 'YUSUF MUHAMMAD', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'YUSUF.MUHAMMAD@SIG.ID'),
('4811', 'IHSAN NURDIN, S.Kom.', '', 'Staff of Pres Dir (Dana Pensiun)', 'IHSAN.NURDIN@SIG.ID'),
('4812', 'SYAMSUDDIN, AMD.KES', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'SYAMSUDDIN.4812@SIG.ID'),
('4813', 'PRI DWI HARYANTO', 'Dept. of Maintenance', '', 'PRI.HARYANTO@SIG.ID'),
('4814', 'HASRAN HABE', 'Dept. of Sales', 'Unit of Outbound Logistic', 'HASRAN.HABE@SIG.ID'),
('4815', 'SAHARUDDIN', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'SAHARUDDIN.4815@SIG.ID'),
('4816', 'ADY YUSWANTORO', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ADY.YUSWANTORO@SIG.ID'),
('4817', 'SAFRI MADJID', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'SAFRI.MADJID@SIG.ID'),
('4818', 'AMIRULLAH', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'AMIRULLAH.4818@SIG.ID'),
('4819', 'ABD.RAHMAN', 'Dept. of Sales', 'Unit of Outbound Logistic', 'ABD.RAHMAN@SIG.ID'),
('4820', 'MUH.NAMRIN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MUH.NAMRIN@SIG.ID'),
('4821', 'MULYONO', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MULYONO.4821@SIG.ID'),
('4822', 'VICTOR ATTO SURA', 'Dept. of Sales', 'Unit of Outbound Logistic', 'VICTOR.SURA@SIG.ID'),
('4823', 'SUPARDY, SE.', 'Department of Finance & Accounting', 'Unit of Finance', 'SUPARDY@SIG.ID'),
('4824', 'WIDJIASTUTI, SE., MM.', 'Dept. of Communication, Legal & GA', 'Unit of Legal', 'WIDJIASTUTI@SIG.ID'),
('4825', 'RUDY AKAY', 'Department of Fin. Policy & Excellence', '', 'RUDY.AKAY@SIG.ID'),
('4826', 'TENRI SOMPA', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'TENRI.SOMPA@SIG.ID'),
('4827', 'AMBO MASSE., ST.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'AMBO.MASSE@SIG.ID'),
('4828', 'MUH.ARHAM, ST., MM.', 'Department of IT Infrastructure & Ops.', 'Unit of IT Network & Site Operations', 'MUH.ARHAM@SIG.ID'),
('4829', 'LAODE MUH.SYAFAAT', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'LAODE.SYAFAAT@SIG.ID'),
('4830', 'LUKMAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'LUKMAN.4830@SIG.ID'),
('4833', 'MADYSON MALANGUNA', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'MADYSON.MALANGUNA@SIG.ID'),
('4835', 'MUSTAMIN, SE.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'MUSTAMIN@SIG.ID'),
('4836', 'Hj. JUMRIAH HAFID, SE, M.Ak', 'Department of Finance & Accounting', 'Unit of Finance', 'JUMRIAH.HAFID@SIG.ID'),
('4837', 'AMIR.U', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'AMIR.U@SIG.ID'),
('4838', 'LUKAS', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'LUKAS@SIG.ID'),
('4839', 'IDRUS.A', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'IDRUS.A@SIG.ID'),
('4840', 'MANSUR', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MANSUR.4840@SIG.ID'),
('4841', 'HUSNAENI, SE.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'HUSNAENI@SIG.ID'),
('4842', 'MUH.RIFAI M, AMD.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'MUH.RIFAI@SIG.ID'),
('4843', 'YUSBIN.Y', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'YUSBIN.Y@SIG.ID'),
('4844', 'IMAM RACHMAD GAZALIE, SE.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'IMAM.GAZALIE@SIG.ID'),
('4845', 'AMIR', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'AMIR@SIG.ID'),
('4847', 'MUH.WASI', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'MUH.WASI@SIG.ID'),
('4848', 'ABU BAKAR', 'Dept. of Sales', 'Unit of Sales Senior Officer', 'ABU.BAKAR@SIG.ID'),
('4849', 'SAIKAL AR, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'SAIKAL.AR@SIG.ID'),
('4850', 'YOHANIS LT., AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'YOHANIS.LT@SIG.ID'),
('4851', 'ABD.ASIS M.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ABD.ASIS@SIG.ID'),
('4852', 'SARIFUDDIN D.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'SARIFUDDIN.D@SIG.ID'),
('4853', 'MURSALIN TAWANG, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Interplant Logistic', 'MURSALIM.TAWANG@SIG.ID'),
('4855', 'MASJUM', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MASJUM@SIG.ID'),
('4856', 'ABD.KADIR PATTA, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ABD.PATTA@SIG.ID'),
('4857', 'WACHYUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'WACHYUDDIN@SIG.ID'),
('4858', 'MESAK RANDABUNGA, SE.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'MESAK.RANDABUNGA@SIG.ID'),
('4859', 'PAISAL', 'Dept. of Sales', 'Unit of Outbound Logistic', 'PAISAL@SIG.ID'),
('4860', 'M.NAWIR', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'M.NAWIR4860@SIG.ID'),
('4861', 'M.YUSRAN ANSARI', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'YUSRAN.ANSARI@SIG.ID'),
('4862', 'PETRUS REMAK', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'PETRUS.REMAK@SIG.ID'),
('4863', 'MUH.IRSYAD', 'Dept. of Sales', 'Unit of Outbound Logistic', 'MUH.IRSYAD@SIG.ID'),
('4864', 'AMIRUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'AMIRUDDIN.4864@SIG.ID'),
('4865', 'SYAMSYARIF SYAMSUAR', 'Dept. of Mining & Power Plant', '', 'SYAM.SYAMSUAR@SIG.ID'),
('4866', 'HARIANTO MARZUKI, SE.', 'Department of SCM Infrastructure Mgmt 2', 'Unit of Packing Plant 6', 'HARIANTO.MARZUKI@SIG.ID'),
('4867', 'YUSRI MUHTAR', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'YUSRI.MUHTAR@SIG.ID'),
('4868', 'EMY AMOS DAUD', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'EMY.DAUD@SIG.ID'),
('4869', 'HADIJAH', 'Department of Finance & Accounting', 'Unit of Finance', 'HADIJAH@SIG.ID'),
('4870', 'M.AHMADI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'M.AHMADI@SIG.ID'),
('4871', 'SUKMA JAYA', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'SUKMA.JAYA@SIG.ID'),
('4872', 'SATTU LOMBI', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'SATTU.LOMBI@SIG.ID'),
('4873', 'BASRI', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'BASRI.4873@SIG.ID'),
('4874', 'MARKUS BUNGA, SE.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'MARKUS.BUNGA@SIG.ID'),
('4875', 'AHMAD.H', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AHMAD.H@SIG.ID'),
('4876', 'AMINOLLAH AIDID', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'AMINOLLAH.AIDID@SIG.ID'),
('4877', 'ASKAR THALIB', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ASKAR.THALIB@SIG.ID'),
('4878', 'ARDIANSYAH, SE.', '', 'Staff of Pres Dir ( Pelsindo )', 'ARDIANSYAH@SIG.ID'),
('4879', 'HANURSA', 'Department of Operational Procurement', 'Unit of Service Procurement 1', 'HANURSA@SIG.ID'),
('4880', 'IDAYANA, SE.', '', 'Staff of Pres Dir (Tonasa Lines)', 'IDAYANA@SIG.ID'),
('4881', 'AZIS, S.KM.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'AZIS4881@SIG.ID'),
('4882', 'H. BAHAR', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BAHAR.4882@SIG.ID'),
('4883', 'AGUS SINA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'AGUS.SINA@SIG.ID'),
('4885', 'SAMPARA.H', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SAMPARA.H@SIG.ID'),
('4887', 'H. BUDIJANTO, SE.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'BUDIJANTO@SIG.ID'),
('4888', 'HEDAR', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'HEDAR@SIG.ID'),
('4889', 'MUH.SARWI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MUH.SARWI@SIG.ID'),
('4890', 'UDIN IBRAHIM, ST.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'UDIN.IBRAHIM@SIG.ID'),
('4891', 'MAHYUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MAHYUDDIN@SIG.ID'),
('4892', 'ABDULLAH', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ABDULLAH.4892@SIG.ID'),
('4893', 'M.RUSLI A.RASYID', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'RUSLI.RASYID@SIG.ID'),
('4894', 'SYAHARUDDIN NGEWA', 'Dept. of Maintenance', '', 'SYAHRUDDIN.NGEWA@SIG.ID'),
('4895', 'ROMYAWAN HARDJO', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ROMYAWAN.HARDJO@SIG.ID'),
('4896', 'IRWAN JEFRI M.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'IRWAN.JEFRI@SIG.ID'),
('4897', 'BAKRI', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BAKRI.4897@SIG.ID'),
('4898', 'HELMI', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'HELMI@SIG.ID'),
('4899', 'HAERUDDIN, SE.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'HAERUDDIN@SIG.ID'),
('4900', 'MARSANI, SE., MM.', 'Department of Internal Audit', 'Staff of Internal Audit', 'MARSANI@SIG.ID'),
('4901', 'SULAIHA MUHYIDDIN, SE, M.BUS, Ak', '', 'Staff of Pres Dir (Tonasa Lines)', 'SULAIHA.MUHYIDDIN@SIG.ID'),
('4902', 'M.ICHWAN', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'M.ICHWAN@SIG.ID'),
('4904', 'A.TENRITATA', 'Dept. of Sales', 'Unit of Outbound Logistic', 'A.TENRITATA@SIG.ID'),
('4905', 'HAMZAH', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'HAMZAH.4905@SIG.ID'),
('4906', 'M.SAHRIR, S.Sos.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'M.SAHRIR@SIG.ID'),
('4907', 'SAINUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'SAINUDDIN.4907@SIG.ID'),
('4909', 'RUSLAN YUSUF', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'RUSLAN.YUSUF@SIG.ID'),
('4910', 'ALIM BAHRI, S.Sos.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ALIM.BAHRI@SIG.ID'),
('4911', 'MUH.BASRI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'MUH.BASRI4911@SIG.ID'),
('4912', 'M.YUNUS YUSUF', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'YUNUS.YUSUF@SIG.ID'),
('4913', 'BOBI HASRUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'BOBI.HASRUDDIN@SIG.ID'),
('4914', 'ANDI RAHMAT', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ANDI.RAHMAT@SIG.ID'),
('4915', 'AHMAD JAELANI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'AHMAD.JAELANI@SIG.ID'),
('4916', 'SUDARMAN, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'SUDARMAN@SIG.ID'),
('4917', 'HAERUDDIN SALEH, SE.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'HAERUDDIN.SALEH@SIG.ID'),
('4918', 'ISKANDAR SULKARNAIN', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'ISKANDAR.SULKARNAIN@SIG.ID'),
('4919', 'YUYUN MUJIREJEKI', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'YUYUN.MUJIREJEKI@SIG.ID'),
('4920', 'IBRAHIM', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'IBRAHIM.4920@SIG.ID'),
('4921', 'UMAR T., SE.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'UMAR.T@SIG.ID'),
('4922', 'ELDY PUTRATAMA, SE.', '', 'Unit of Warehouse', 'ELDY.PUTRATAMA@SIG.ID'),
('4924', 'AHMAD', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'AHMAD.4924@SIG.ID'),
('4925', 'YUSUF BUDI PAKADANG, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'YUSUF.PAKADANG@SIG.ID'),
('4926', 'ARIFUDDIN', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ARIFUDDIN@SIG.ID'),
('4928', 'SUTARDI BADO', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'SUTARDI.BADO@SIG.ID'),
('4929', 'ABD.MAJID S.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ABD.MAJID@SIG.ID'),
('4930', 'RUSTAM AZIS', '', 'Unit of Warehouse', 'RUSTAM.AZIS@SIG.ID'),
('4931', 'MARKUS SULE', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MARKUS.SULE@SIG.ID'),
('4932', 'WANTY.R', 'Department of Operational Procurement', 'Unit of Import Management', 'WANTY.R@SIG.ID'),
('4933', 'SUHARTO ABDULLAH', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'SUHARTO.ABDULLAH@SIG.ID'),
('4934', 'YUNUS PALANDONGAN', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'YUNUS.PALANDONGAN@SIG.ID'),
('4935', 'EKO SUDARMANTO', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'EKO.SUDARMANTO@SIG.ID'),
('4936', 'MUH.AMIN, SE.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'MUH.AMIN4936@SIG.ID'),
('4937', 'HASNAWING', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'HASNAWING.4937@SIG.ID'),
('4938', 'MUSLIMIN MUNADIR, S.M.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUSLIMIN.MUNADIR@SIG.ID'),
('4939', 'JOHN.B', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'JOHN.B@SIG.ID'),
('4940', 'BACHTIAR, SE.', 'Dept. of Communication, Legal & GA', 'Unit of Security', 'BACHTIAR.4940@SIG.ID'),
('4941', 'BAHTIAR KUBA', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BAHTIAR.KUBA@SIG.ID'),
('4942', 'YULIUS DAEL', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'YULIUS.DAEL@SIG.ID'),
('4943', 'SAHIDE', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'SAHIDE@SIG.ID'),
('4944', 'ISMAIL AMIN', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'ISMAIL.AMIN@SIG.ID'),
('4945', 'MUH.ARIEF, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'MUH.ARIEF4945@SIG.ID'),
('4946', 'KRISTINA KEBO', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'KRISTINA.KEBO@SIG.ID'),
('4947', 'ALBERTIN SAGTI, SE.', 'Department of Strategic Procurement II', 'Unit of Strategic Proc. General Services', 'ALBERTIN.SAGTI@SIG.ID'),
('4949', 'SAFARUDDIN', '', 'Unit of Warehouse', 'SAFARUDDIN.4949@SIG.ID'),
('4950', 'A.IRSAL WAHID', 'Department of Internal Audit', 'Staff of Internal Audit', 'IRSAL.WAHID@SIG.ID'),
('4951', 'ABD.LATIF', 'Dept. of Sales', 'Unit of Outbound Logistic', 'ABD.LATIF4951@SIG.ID'),
('4952', 'HAERUDDIN N.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'HAERUDDIN.N@SIG.ID'),
('4953', 'AGUS', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'AGUS@SIG.ID'),
('4954', 'AGUS RIFANDY', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'AGUS.RIFANDY@SIG.ID'),
('4955', 'M.RIVAI.AP', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'M.RIVAI@SIG.ID'),
('4956', 'ANDI MULYADI S., SE.', 'Dept. of Communication, Legal & GA', 'Unit of Legal', 'ANDI.MULYADI4956@SIG.ID'),
('4957', 'ABD.RAHMAN.A', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'ABD.RAHMAN4957@SIG.ID'),
('4958', 'FACHRUDDIN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'FACHRUDDIN.4958@SIG.ID'),
('4959', 'MARANG', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MARANG@SIG.ID'),
('4960', 'SURADI', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'SURADI@SIG.ID'),
('4961', 'KARLIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'KARLIN@SIG.ID'),
('4962', 'FARIS AQIL, SE.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'FARIS.AQIL@SIG.ID'),
('4963', 'SYAMSU RIJAL', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SYAMSU.RIJAL@SIG.ID'),
('4964', 'SAHABUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SAHABUDDIN.4964@SIG.ID'),
('4965', 'SUPRIADI', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'SUPRIADI@SIG.ID'),
('4966', 'A.CHAERUDDIN PI., SE. MM.', '', 'Staff of Pres Dir (Dana Pensiun)', 'A.CHAERUDDIN@SIG.ID'),
('4967', 'M.YUNUS', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'M.YUNUS@SIG.ID'),
('4968', 'M.ALI', 'Dept. of Production Planning & Control', 'Unit of OHS', 'M.ALI4968@SIG.ID'),
('4969', 'AZIS ACHMAD', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'AZIS.ACHMAD@SIG.ID'),
('4970', 'HAMBALI KADU', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'HAMBALI.KADU@SIG.ID'),
('4971', 'RAMLAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'RAMLAN@SIG.ID'),
('4972', 'SYAHRIR.HN.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'SYAHRIR.HN@SIG.ID'),
('4973', 'MUH.RUSTAM', '', 'Unit of Warehouse', 'MUH.RUSTAM@SIG.ID'),
('4974', 'SANGKALA', 'Dept. of Sales', 'Unit of Outbound Logistic', 'SANGKALA@SIG.ID'),
('4975', 'RUSTAM', 'Department of Finance & Accounting', 'Unit of Accounting', 'RUSTAM.4975@SIG.ID'),
('4976', 'ABD.RAHMAN P.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ABD.RAHMAN4976@SIG.ID'),
('4977', 'RUSLI, ST.', 'Dept. of Maintenance', '', 'RUSLI.4977@SIG.ID'),
('4978', 'ASZRIADI, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Interplant Logistic', 'ASZRIADI@SIG.ID'),
('4979', 'SYAMSUL', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SYAMSUL@SIG.ID'),
('4980', 'HAIRUDDIN, SE., MM.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'HAIRUDDIN@SIG.ID'),
('4981', 'JOHN PERDI.L', 'Dept. of Clinker & Cement Production', 'Unit of Interplant Logistic', 'JOHN.PERDI@SIG.ID'),
('4982', 'AZHARI, SE.', 'Department of Strategic Procurement II', 'Unit of Stra.Proc. Pack/Grind Plant,Term', 'AZHARI@SIG.ID'),
('4983', 'RUSLI', 'Dept. of Sales', 'Unit of Outbound Logistic', 'RUSLI.4983@SIG.ID'),
('4984', 'ILYAS', '', 'Unit of Warehouse', 'ILYAS.4984@SIG.ID'),
('4985', 'DANIEL PAROMON', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'DANIEL.4985@SIG.ID'),
('4986', 'DORCE', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'DORCE@SIG.ID'),
('4987', 'MULYADI M.', '', 'Unit of Warehouse', 'MULYADI.M@SIG.ID'),
('4988', 'DIPARTO ALDES ABIA A.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'DIPARTO.ABIA@SIG.ID'),
('4989', 'SYAFRUDDIN, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SYAFRUDDIN.4989@SIG.ID'),
('4990', 'M.HALIS', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'M.HALIS@SIG.ID'),
('4991', 'SUFRIADI DJOJONEGORO, SE.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'SUFRIADI.DJOJONEGORO@SIG.ID'),
('4992', 'MUH.AKHDHARISA SJ, SH. MH, CLA.CGP., DR.', 'Dept. of Communication, Legal & GA', '', 'MUH.AKHDARISA@SIG.ID'),
('4993', 'ABUBAKAR', '', 'Unit of Warehouse', 'ABUBAKAR@SIG.ID'),
('4994', 'DANANG REZKI FAJAR', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'DANANG.FAJAR@SIG.ID'),
('4996', 'AMIRULLAH', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AMIRULLAH.4996@SIG.ID'),
('4997', 'SYAMSUAR, SE.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'SYAMSUAR.4997@SIG.ID'),
('4998', 'ANDI MUH.IDRIS', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ANDI.IDRIS@SIG.ID'),
('4999', 'H. MANSYUR', 'Dept. of Clinker & Cement Production', 'Unit of Interplant Logistic', 'MANSYUR@SIG.ID'),
('5000', 'HERMANTO KURNIAWAN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'HERMANTO.KURNIAWAN@SIG.ID'),
('5001', 'EDY SARTO APPANG', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'EDY.APPANG@SIG.ID'),
('5002', 'HERWANTO S.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'HERWANTO.S@SIG.ID'),
('5003', 'ALI AMRAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ALI.AMRAN@SIG.ID'),
('5004', 'ALIMUDDIN R.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'ALIMUDDIN.R5004@SIG.ID'),
('5005', 'SYAMSUL P.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SYAMSUL.P@SIG.ID'),
('5006', 'YANAH, SE.', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'YANAH@SIG.ID'),
('5007', 'RIONI TANTAYO', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'RIONI.TANTAYO@SIG.ID'),
('5009', 'HERY', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'HERY@SIG.ID'),
('5010', 'H. FERRY WARDANA', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'FERRY.WARDANA@SIG.ID'),
('5011', 'MUH.SYAHTAR, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUH.SYAHTAR@SIG.ID'),
('5012', 'IGNASIUS LANDE', 'Department of Human Capital & GRC', '', 'IGNASIUS.LANDE@SIG.ID'),
('5013', 'ANDI RAHMAN', 'Dept. of Production Planning & Control', 'Unit of OHS', 'ANDI.RAHMAN@SIG.ID'),
('5014', 'ARHAM ARDIYANTO', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'ARHAM.ARDIYANTO@SIG.ID'),
('5015', 'BAHTIAR, SE.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'BAHTIAR.5015@SIG.ID'),
('5016', 'HIRWAN, AMD.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'HIRWAN.K@SIG.ID'),
('5017', 'HUSAIN.M', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'HUSAIN.M@SIG.ID'),
('5018', 'SJARIFUDDIN SAID, ST.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'SJARIFUDDIN.SAID@SIG.ID'),
('5019', 'YOSEF ARIS, S.Kom.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'YOSEF.ARIS@SIG.ID'),
('5020', 'IRWAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'IRWAN@SIG.ID'),
('5021', 'LUTHER MANGENDONG', '', 'Unit of Warehouse', 'LUTHER.MANGENDONG@SIG.ID'),
('5022', 'BAKRI SALIM', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'BAKRI.SALIM@SIG.ID'),
('5024', 'BAHARUDDIN LASAPE, SE.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'BAHARUDDIN.LASAPE@SIG.ID'),
('5025', 'WIBOWO, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'WIBOWO@SIG.ID'),
('5026', 'MUH.AMIN, ST.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'MUH.AMIN5026@SIG.ID'),
('5027', 'H. ALIMUDDIN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ALIMUDDIN.5027@SIG.ID'),
('5028', 'ENOS, SE., MH.', '', 'Staff of Pres Dir (Dana Pensiun)', 'ENOS@SIG.ID'),
('5030', 'WAHAR E.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'WAHAR.E@SIG.ID'),
('5031', 'EDY LIMBONG, SE.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'EDY.LIMBONG@SIG.ID'),
('5032', 'LAMASI, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'LAMASI@SIG.ID'),
('5033', 'DJUMHARI', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'DJUMHARI@SIG.ID'),
('5034', 'HARIS D.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HARIS.D@SIG.ID'),
('5035', 'YUSRAN YUNUS', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'YUSRAN.YUNUS@SIG.ID'),
('5036', 'M.RIDWAN, ST.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'M.RIDWAN@SIG.ID'),
('5037', 'ZULFIKAR SHINDU DHARMA, SE.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'ZULFIKAR.DHARMA@SIG.ID'),
('5038', 'ANDRE L.G.TAPILOUW', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'ANDRE.TAPILOUW@SIG.ID'),
('5039', 'SYARIFUDDIN, SE.', 'Department of Finance & Accounting', 'Unit of Accounting', 'SYARIFUDDIN@SIG.ID'),
('5040', 'JUWASNI D, S.Psi.', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'JUWASNI.D@SIG.ID'),
('5041', 'ISLAMUDDIN', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ISLAMUDDIN@SIG.ID'),
('5042', 'ACHMAD.S', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ACHMAD.S@SIG.ID'),
('5043', 'BAKRI', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'BAKRI.5043@SIG.ID'),
('5044', 'ARMIN ARSYAD', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ARMIN.ARSYAD@SIG.ID'),
('5045', 'SUARDI', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'SUARDI.5045@SIG.ID'),
('5047', 'MUH.ALI N., S.Kom.', '', 'Staff of Pres Dir (BKS Raya)', 'MUH.ALI@SIG.ID'),
('5048', 'ERVAN HARDJO', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ERVAN.HARDJO@SIG.ID'),
('5050', 'AHMAD RIFAI, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'AHMAD.RIFAI@SIG.ID'),
('5051', 'RAHMADI R.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'RAHMADI.R@SIG.ID'),
('5052', 'UTARI SRI MINARNI', '', 'Staff of Pres Dir (Dana Pensiun)', 'UTARI.MINARNI@SIG.ID'),
('5053', 'SYAMSUL RIZAL', 'Department of Internal Audit', 'Staff of Internal Audit', 'SYAMSUL.RIZAL@SIG.ID'),
('5054', 'ABD.MALIK SORE', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'ABD.SORE@SIG.ID'),
('5055', 'ARDIANSYAH', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ARDIANSYAH.5055@SIG.ID'),
('5056', 'MATHIUS ROTA, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'MATHIUS.ROTA@SIG.ID'),
('5057', 'YOHAN ARIFIN IMAN S, ST.', 'Department of Maintenance Management', 'Unit of Maintenance Technical Services', 'YOHAN.IMAN@SIG.ID'),
('5058', 'MUSTAKIM', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'MUSTAKIM.5058@SIG.ID'),
('5059', 'SAMIRUDDIN', 'Dept. of Maintenance', '', 'SAMIRUDDIN@SIG.ID'),
('5060', 'AMIRUDDIN G.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'AMIRUDDIN.G@SIG.ID'),
('5061', 'NASRUDDIN L.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'NASRUDDIN.L@SIG.ID'),
('5062', 'JOSEPH', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'JOSEPH@SIG.ID'),
('5063', 'ANWAR, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'ANWAR@SIG.ID'),
('5064', 'H. SYAHRUDDIN, SE.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'SYAHRUDDIN.5064@SIG.ID'),
('5065', 'GUSRIANTO P.JAFAR, ST.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'GUSRIANTO.JAFAR@SIG.ID'),
('5066', 'ABBAS, SE.', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'ABBAS.5066@SIG.ID'),
('5067', 'RAHADIANSYAH', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'RAHADIANSYAH@SIG.ID'),
('5068', 'ABD.RASAK, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'ABD.RASAK@SIG.ID'),
('5069', 'WIRA PURNAMA, SE.', '', 'Staff of Pres Dir (Dana Pensiun)', 'WIRA.PURNAMA@SIG.ID'),
('5070', 'ISAK, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'ISAK@SIG.ID'),
('5071', 'ARIFUDDIN AMIN SIKKI', 'Dept. of Mining & Power Plant', '', 'ARIFUDDIN.SIKKI@SIG.ID'),
('5072', 'DARWADI, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'DARWADI@SIG.ID'),
('5073', 'GUSTIANTO', 'Dept. of Sales', 'Unit of Outbound Logistic', 'GUSTIANTO@SIG.ID'),
('5074', 'SIMON SALEA, ST, M.Si', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SIMON.SALEA@SIG.ID'),
('5075', 'MUHAMMAD RAIS', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUHAMMAD.RAIS@SIG.ID'),
('5077', 'SYAIRUL TONAPA, SE.', 'Dept. of Mining & Power Plant', '', 'SYAIRUL.TONAPA@SIG.ID'),
('5078', 'JERRI JUSTINUS L.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'JERRI.JUSTINUS@SIG.ID'),
('5079', 'MOH.JERRYNINDRA, ST.,S.I.Kom., M.I.Kom.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'MOH.JERRYNINDRA@SIG.ID'),
('5080', 'RAMLA AMBO TUWO', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'RAMLA.TUWO@SIG.ID'),
('5082', 'ABD.WAHID', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'ABD.WAHID5082@SIG.ID'),
('5083', 'RUDI SUSANTO', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'RUDI.SUSANTO@SIG.ID'),
('5084', 'M.TAUFIK M., ST.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'M.TAUFIK@SIG.ID'),
('5085', 'VICTOR NURDIN SITOLA', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'VICTOR.SITOLA@SIG.ID'),
('5086', 'ALBERT FAISAL, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ALBERT.FAISAL@SIG.ID'),
('5087', 'MUH.FAISAL', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'MUH.FAISAL@SIG.ID'),
('5088', 'IRWAN SAPARUDDIN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'IRWAN.SAPARUDDIN@SIG.ID'),
('5089', 'M.YASIN, SE.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'M.YASIN@SIG.ID'),
('5090', 'ASNAWI', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ASNAWI@SIG.ID'),
('5091', 'SHABIR', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'SHABIR@SIG.ID'),
('5092', 'NATAN S.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'NATAN.S@SIG.ID'),
('5093', 'BACHTIAR T.', 'Department of SCM Infrastructure Mgmt 2', 'Unit of Packing Plant 6', 'BACHTIAR.T@SIG.ID'),
('5094', 'JAMALUDDIN, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'JAMALUDDIN.5094@SIG.ID'),
('5095', 'ISMAIL', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'ISMAIL.5095@SIG.ID'),
('5096', 'M.ALIANTO M, ST.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'M.ALIANTO@SIG.ID'),
('5097', 'MUH.RAFIUDDIN, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'MUH.RAFIUDDIN@SIG.ID'),
('5098', 'HASNAWATI, SE., PIA.', 'Department of Internal Audit', 'Staff of Quality Assurance Int. Audit', 'HASNAWATI@SIG.ID'),
('5100', 'M.ASDAR BASIR, SE.', 'Department of Strategic Procurement II', 'Unit of Strategic Proc. Land & Facility', 'ASDAR.BASIR@SIG.ID'),
('5101', 'HIKMATILLAH', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'HIKMATILLAH@SIG.ID'),
('5102', 'DEASY PRAGAWATI, S.Sos.', 'Department of Finance & Accounting', 'Unit of Accounting', 'DEASY.PRAGAWATI@SIG.ID');
INSERT INTO `solvia_auditi` (`pic_sap`, `name_pers`, `dept1PIC`, `biro2PIC`, `email`) VALUES
('5103', 'ILHAM', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ILHAM.5103@SIG.ID'),
('5104', 'ALI SOFAH', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ALI.SOFAH@SIG.ID'),
('5105', 'MUH.MIFTAH EMIL A.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUH.EMIL@SIG.ID'),
('5106', 'LUKMAN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'LUKMAN.5106@SIG.ID'),
('5107', 'SYARIFUDDIN.S, SE.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'SYARIFUDDIN.S@SIG.ID'),
('5108', 'ALIMUDDIN', 'Dept. of Sales', 'Unit of Outbound Logistic', 'ALIMUDDIN.5108@SIG.ID'),
('5109', 'BERENS TANGKUNA, SE.', 'Dep. of Project Mngmnt & Maint. Support', '', 'BERENS.TANGKUNA@SIG.ID'),
('5110', 'MAHARUDDIN', 'Dept. of Sales', 'Unit of Outbound Logistic', 'MAHARUDDIN@SIG.ID'),
('5111', 'MARYONO, SE.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MARYONO@SIG.ID'),
('5112', 'BUNGIN R., ST.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'BUNGIN.R@SIG.ID'),
('5113', 'JAMALUDDIN SESA', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'JAMALUDDIN.SESA@SIG.ID'),
('5114', 'MUH.RIZAL', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'MUH.RIZAL@SIG.ID'),
('5116', 'MUHARRAM', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'MUHARRAM@SIG.ID'),
('5117', 'ABD.SALAM', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'ABD.SALAM5117@SIG.ID'),
('5118', 'WELLEM ARIANCE, S.Kom.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'WELLEM.ARIANCE@SIG.ID'),
('5119', 'SUMARDI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SUMARDI@SIG.ID'),
('5120', 'ABDULLAH', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ABDULLAH@SIG.ID'),
('5122', 'MARLINA DUMA, A.Md.Kep', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'MARLINA.DUMA@SIG.ID'),
('5124', 'AKRAM BUNYAMIN, SE., MM.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'AKRAM.BUNYAMIN@SIG.ID'),
('5125', 'PAHARUDDIN', '', 'Unit of Warehouse', 'PAHARUDDIN@SIG.ID'),
('5126', 'YUNUS KASIM, SE.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'YUNUS.KASIM@SIG.ID'),
('5127', 'ANDI MUH.IRFAN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ANDI.IRFAN@SIG.ID'),
('5128', 'HAMZAH GAMMA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'HAMZAH.GAMMA@SIG.ID'),
('5129', 'BASIR NUNTUNG', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'BASIR.NUNTUNG@SIG.ID'),
('5130', 'HASBI', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'HASBI.5130@SIG.ID'),
('5131', 'ARMAN S., S.Kom.', 'Department of Internal Audit', 'Staff of Internal Audit', 'ARMAN.S@SIG.ID'),
('5132', 'BAHRUN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BAHRUN@SIG.ID'),
('5133', 'NASARUDDIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'NASARUDDIN.5133@SIG.ID'),
('5134', 'HARDIMAN, SE.', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'HARDIMAN@SIG.ID'),
('5135', 'NUR ALAM, SE.', 'Department of Inventory Management', 'Unit of Supplier Relationship Mgmt', 'NUR.ALAM@SIG.ID'),
('5136', 'ZUL FADLI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ZUL.FADLI@SIG.ID'),
('5137', 'HAERUDDIN', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'HAERUDDIN.5137@SIG.ID'),
('5138', 'SAWEDIAL, SE.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'SAWEDIAL@SIG.ID'),
('5139', 'IKBAR YANTO', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'IKBAR.YANTO@SIG.ID'),
('5140', 'ZAM ZAM, SE.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'ZAM.ZAM@SIG.ID'),
('5141', 'ABD.HAFID', 'Dept. of Sales', 'Unit of Outbound Logistic', 'ABD.HAFID@SIG.ID'),
('5142', 'MUHSIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MUHSIN@SIG.ID'),
('5143', 'M.AMRAN ARIFUDDIN, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'AMRAN.ARIFUDDIN@SIG.ID'),
('5144', 'MUH.MUSAFIR, ST.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUH.MUSAFIR@SIG.ID'),
('5145', 'SITTI ISWARNI, SE.', '', 'Staff of Pres Dir (BKS Raya)', 'SITTI.ISWARNI@SIG.ID'),
('5146', 'AKMAL', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'AKMAL.5146@SIG.ID'),
('5147', 'NAJAMUDDIN', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'NAJAMUDDIN@SIG.ID'),
('5148', 'HERMAN, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'HERMAN.5148@SIG.ID'),
('5149', 'AHMAD, ST.', 'Department of Internal Audit', 'Staff of Internal Audit', 'AHMAD.5149@SIG.ID'),
('5150', 'ARHAM ARAS', 'Department of Strategic Procurement II', 'Unit of Stra.Proc. Pack/Grind Plant,Term', 'ARHAM.ARAS@SIG.ID'),
('5151', 'DIDI AMIN', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'DIDI.AMIN@SIG.ID'),
('5152', 'FIRMANSAH', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'FIRMANSAH@SIG.ID'),
('5153', 'LA AMI ENTE', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'AMI.ENTE@SIG.ID'),
('5154', 'IMRAN KASIM', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'IMRAN.KASIM@SIG.ID'),
('5155', 'DASA AGUSTRIAWAN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'DASA.AGUSTRIAWAN@SIG.ID'),
('5156', 'LAODE FAJARIN, S.Kom.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'LAODE.FAJARIN@SIG.ID'),
('5157', 'SHUBHAN ANAS', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'SHUBAN.ANAS@SIG.ID'),
('5158', 'SITTI IRNA, SE.', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'SITTI.IRNA@SIG.ID'),
('5159', 'H. ISMAIL, SE., MM., PIA.', 'Department of Internal Audit', 'Staff of Internal Audit', 'ISMAIL.5159@SIG.ID'),
('5160', 'DERMINTO MULAK R.S, SE.', 'Department of Strategic Procurement I', 'Unit of Stra. Proc. Fin&Corp Serv. Pack', 'DERMINTO.MULAK@SIG.ID'),
('5161', 'IMRAN, SE.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'IMRAN.5161@SIG.ID'),
('5162', 'YAKOBUS AMBANG', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'YAKOBUS.AMBANG@SIG.ID'),
('5163', 'M.TAHIR, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'M.TAHIR5163@SIG.ID'),
('5164', 'MUNAWAR TAIYEB', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUNAWAR.TAIYEB@SIG.ID'),
('5165', 'BUDI SANTOSO', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'BUDI.SANTOSO@SIG.ID'),
('5167', 'WIJANARKO, SE.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'WIJANARKO@SIG.ID'),
('5168', 'M.ALWI, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'M.ALWI@SIG.ID'),
('5169', 'ANDI TENRIAMPA, SE.', 'Department of Operational Procurement', 'Unit of Goods Procurement 2', 'ANDI.TENRIAMPA@SIG.ID'),
('5170', 'ABDUL RIVAI RAMLI, SE.', '', 'Staff of Pres Dir (Dana Pensiun)', 'ABDUL.RAMLI@SIG.ID'),
('5171', 'ABRAHAM PALADANG', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ABRAHAM.PALADANG@SIG.ID'),
('5172', 'DANIEL TANDO, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'DANIEL.TANDO@SIG.ID'),
('5173', 'MANSUR', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'MANSUR@SIG.ID'),
('5174', 'AHMAD ASNAWI, SE., MM.', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'AHMAD.ASNAWI@SIG.ID'),
('5175', 'MUHAMMAD ASHAR', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ASHAR@SIG.ID'),
('5176', 'M.DARUSLAN', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'M.DARUSLAN@SIG.ID'),
('5177', 'MASMUDDIN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'MASMUDDIN@SIG.ID'),
('5178', 'AMIRUDDIN SAID, SE.', '', 'Staff of Pres Dir (PKM)', 'AMIRUDDIN.SAID@SIG.ID'),
('5180', 'AMIRULLAH', 'Dept. of Sales', 'Unit of Outbound Logistic', 'AMIRULLAH.5180@SIG.ID'),
('5181', 'HASRUL', 'Department of Distrans Management', 'Unit of Sea Transportation Planning', 'HASRUL@SIG.ID'),
('5182', 'SUKARJONO', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'SUKARJONO@SIG.ID'),
('5183', 'SYAMSUL BAHRI', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'SYAMSUL.BAHRI@SIG.ID'),
('5184', 'MUH.ANWAR, SE.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUH.ANWAR5184@SIG.ID'),
('5185', 'KAMARUDDIN, SE.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'KAMARUDDIN.5185@SIG.ID'),
('5186', 'HASRAWATI, S.HI', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'HASRAWATI@SIG.ID'),
('5187', 'ISAK PAERAN P.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'ISAK.PAERAN@SIG.ID'),
('5188', 'BADRI.S', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BADRI.S@SIG.ID'),
('5189', 'MARJAN SISWANTO', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MARJAN.SISWANTO@SIG.ID'),
('5190', 'MARCEL SAPAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MARCEL.SAPAN@SIG.ID'),
('5191', 'SADRAKH MARTODA MASIKU', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'SADRAKH.MASIKU@SIG.ID'),
('5193', 'RUBEN BONDO, SE.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'RUBEN.BONDO@SIG.ID'),
('5194', 'REZKY TRI MULYONO', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'REZKY.MULYONO@SIG.ID'),
('5195', 'NASRUDDIN', 'Department of Strategic Procurement II', 'Unit of Strategic Proc. Land & Facility', 'NASRUDDIN@SIG.ID'),
('5196', 'ANDINI LANDAWE, SE.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'ANDINI.LANDAWE@SIG.ID'),
('5197', 'MARDIANAH, SE.', 'Dept. of Communication, Legal & GA', '', 'MARDIANA@SIG.ID'),
('5198', 'MURSIDA H.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'MURSIDA.H@SIG.ID'),
('5199', 'AKMAL SANJAYA', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'AKMAL.SANJAYA@SIG.ID'),
('5200', 'MANSYUR.R', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MANSYUR.R@SIG.ID'),
('5201', 'MUH.AMIR, ST., PIA.', 'Department of Internal Audit', 'Staff of Internal Audit', 'MUH.AMIR@SIG.ID'),
('5202', 'IRWAN, S.Sos.', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'IRWAN.5202@SIG.ID'),
('5204', 'H. M.RUSLI', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'M.RUSLI@SIG.ID'),
('5205', 'KADIR', 'Dept. of Clinker & Cement Production', '', 'KADIR@SIG.ID'),
('5206', 'LAKASANG', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'LAKASANG@SIG.ID'),
('5207', 'HELTON YHONI, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'HELTON.YHONI@SIG.ID'),
('5208', 'H. RUSLI, ST.', 'Dept. of Communication, Legal & GA', 'Unit of Security', 'RUSLI.5208@SIG.ID'),
('5211', 'HARJUNA', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'HARJUNA@SIG.ID'),
('5212', 'ZULFADLI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of SCM Infrastructure Port Mngmnt', 'ZULFADLI@SIG.ID'),
('5213', 'USMAN, S.Kom.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'USMAN.5213@SIG.ID'),
('5214', 'HUSAIRI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HUSAIRI@SIG.ID'),
('5215', 'WAHYU A.R., S.Sos.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'WAHYU.A@SIG.ID'),
('5216', 'AKMAL ABDULLAH', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'AKMAL.ABDULLAH@SIG.ID'),
('5217', 'WARNIANTY, SE.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'WARNIANTY@SIG.ID'),
('5218', 'AHMADI', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'AHMADI@SIG.ID'),
('5219', 'YEHEZKEL BANDOLAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'YEHEZKEL.BANDOLAN@SIG.ID'),
('5220', 'RAHMAT.S', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'RAHMAT.S@SIG.ID'),
('5221', 'CH.ROBBY SOELI, SE.', 'Department of Human Capital & GRC', '', 'ROBBY.SOELI@SIG.ID'),
('5222', 'AMIN NUR', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'AMIN.NUR@SIG.ID'),
('5223', 'JIMMY K.SEROH', 'Dept. of Communication, Legal & GA', '', 'JIMMY.SEROH@SIG.ID'),
('5224', 'SYAIFUL BAHRI, SE., MM.', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'SYAIFUL.BAHRI@SIG.ID'),
('5225', 'M.HUSNI TAMRIN', '', 'Unit of Warehouse', 'HUSNI.TAMRIN@SIG.ID'),
('5226', 'ALIMUDDIN S.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ALIMUDDIN.S@SIG.ID'),
('5227', 'H. SURADI', '', 'Unit of Warehouse', 'SURADI.5227@SIG.ID'),
('5228', 'AKBAR', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'AKBAR.5228@SIG.ID'),
('5230', 'MUH.ILYAS S., SE.', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'MUH.ILYAS@SIG.ID'),
('5231', 'MAKMUR BEDDU', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'MAKMUR.BEDDU@SIG.ID'),
('5232', 'MAKMUR', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'MAKMUR.5232@SIG.ID'),
('5233', 'SAFARUDDIN, S.KM.', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'SAFARUDDIN@SIG.ID'),
('5234', 'MUHAMMAD ZUBAIR BASO, ST.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUHAMMAD.BASO@SIG.ID'),
('5235', 'SAINUDDIN', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'SAINUDDIN@SIG.ID'),
('5236', 'ASIPA', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'ASIPA@SIG.ID'),
('5237', 'MAPPINCARA, S.Kom.', 'Department of Inventory Management', '', 'MAPPINCARA@SIG.ID'),
('5238', 'MARDIYAH L, AM., KEB', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'MARDIYAH.L@SIG.ID'),
('5239', 'ASRI AZIS', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ASRI.AZIS@SIG.ID'),
('5240', 'NURHIDAYAH', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'NURHIDAYAH@SIG.ID'),
('5241', 'NURBAYA', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'NURBAYA@SIG.ID'),
('5242', 'WISNU WARDHANA, SE., MM.', 'Staff of Pres Dir - BU Non Cement', '', 'WISNU.WARDHANA@SIG.ID'),
('5243', 'HAKMAL CANDRA, ST.', 'Staff of Pres Dir - BU Non Cement', '', 'HAKMAL.CANDRA@SIG.ID'),
('5244', 'ANDI AHMAD ILHAM, SE.', 'Staff of Pres Dir - BU Non Cement', '', 'ANDI.ILHAM@SIG.ID'),
('5245', 'BAHRUL', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'BAHRUL@SIG.ID'),
('5246', 'RENDRA JAKADILAGA, ST.', 'Dept. of Market Planning & Development', '', 'RENDRA.JAKADILAGA@SIG.ID'),
('5247', 'ALAMSYAH, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'ALAMSYAH.5247@SIG.ID'),
('5248', 'IRWAN NURDIN, ST.', 'Department of Operational Procurement', 'Unit of Goods Procurement 2', 'IRWAN.NURDIN@SIG.ID'),
('5249', 'DARYANTO, ST.', 'Department of Project Management', '', 'DARYANTO@SIG.ID'),
('5251', 'MOHAMMAD ANDI YUSTIAN, S.Si.', 'Department of IT Infrastructure & Ops.', 'Unit of IT Asset & DC Operations', 'ANDI.YUSTIAN@SIG.ID'),
('5252', 'SITTI ZAKIAH', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'SITTI.ZAKIAH@SIG.ID'),
('5253', 'M.AZIKIN AZIS, ST.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'AZIKIN.AZIS@SIG.ID'),
('5254', 'DEDDY EDRIANSAH, ST., M.S.M', '', 'Staff of Pres Dir (Kopkar)', 'DEDDY.EDRIANSAH@SIG.ID'),
('5255', 'INMAN YASIN, ST., MM.', 'Department of Project Management', 'Unit of Project Performance & Support', 'INMAN.YASIN@SIG.ID'),
('5256', 'SUDARJO KATU, ST., MSc.', '', '', 'SUDARJO.KATU@SIG.ID'),
('5257', 'RENDI TRIHARYO LAKSONO, SE.', 'Department of Treasury', 'Unit of Commercial Finance 1', 'RENDI.LAKSONO@SIG.ID'),
('5258', 'PARLINDUNGAN PARDOSI, ST.,M.S.M', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'PARLINDUNGAN.PARDOSI@SIG.ID'),
('5259', 'ADE MEIRIYADI, ST.', 'Department of Strategic Procurement II', '', 'ADE.MEIRIYADI@SIG.ID'),
('5260', 'MUHAMMAD RUSDIANTO HN, ST., MT.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUHAMMAD.RUSDIANTO@SIG.ID'),
('5261', 'MANAT L.SILITONGA, ST., MM.', '', 'Staff of Pres Dir (Topabiring)', 'MANAT.SILITONGA@SIG.ID'),
('5262', 'RABENKA PALESA, ST. M.S.M', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'RABENKA.PALESA@SIG.ID'),
('5263', 'MUDASSIR SYAM, ST.', 'Dept. of Mining & Power Plant', '', 'MUDASSIR.SYAM@SIG.ID'),
('5264', 'ZULHAJRIANI NUR, SE., MSM.', 'Department of Export Sales', 'Unit of Regional Sales Export', 'ZULHAJRIANI.NUR@SIG.ID'),
('5265', 'ANDI UDIN FAHRUDDIN, ST.', '', 'Staff of Pres Dir (PKM)', 'ANDI.FAHRUDDIN@SIG.ID'),
('5266', 'ANDI RACHMAN, ST.', 'Department of Distrans Management', 'Unit of Sea Transportation Planning', 'ANDI.RACHMAN@SIG.ID'),
('5267', 'YANUAR P.PAMUNGKAS, ST., MT.', 'Dept. of Market Planning & Development', 'Unit of Pricing & Promotion', 'YANUAR.PAMUNGKAS@SIG.ID'),
('5268', 'MUH. TAUFIQ, ST., MM.', 'Department of Business Dev & Innovation', 'Unit of Business Optimization', 'MUH.TAUFIQ@SIG.ID'),
('5269', 'YATMAN SETIAWAN, ST., MM.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'YATMAN.SETIAWAN@SIG.ID'),
('5270', 'IRA FIRMANTI, S.Sos.', '', 'Staff of Pres Dir (Dana Pensiun)', 'IRA.FIRMANTI@SIG.ID'),
('5271', 'TEMMALEGGA, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'TEMMALEGGA@SIG.ID'),
('5272', 'MUHAMMAD MURSHAM, ST., M.S.M', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'MUHAMMAD.MURSHAM@SIG.ID'),
('5273', 'ASRIZAL, ST.', '', 'Staff of Pres Dir (PKM)', 'ASRIZAL@SIG.ID'),
('5274', 'RAHMAT HIDAYAT, SE., MBA.', 'Employee on Duty', 'PT Semen Baturaja', 'RAHMAT.HIDAYAT@SIG.ID'),
('5275', 'GATOT SUSANTO, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'GATOT.SUSANTO@SIG.ID'),
('5276', 'IRSAN. ST., M.S.M', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'IRSAN@SIG.ID'),
('5277', 'CHANDRA IRAWAN SALEH, ST.,M.S.M.,CPIA', 'Department of Internal Audit', 'Staff of Internal Audit', 'CHANDRA.SALEH@SIG.ID'),
('5278', 'SYAFARDINO, ST.', 'Dept. of Maintenance', '', 'SYAFARDINO@SIG.ID'),
('5279', 'AHMAD ZAKKI MUBAROK, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'AHMAD.ZAKKI@SIG.ID'),
('5280', 'AFHARIADI S.W.FATTAH, SE.', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'AFHARIADI.FATTAH@SIG.ID'),
('5281', 'MUHAMMAD PAISAL, S.Sos.', 'Department of Internal Audit', 'Staff of Internal Audit', 'MUHAMMAD.PAISAL@SIG.ID'),
('5282', 'WIRYAWAN BATARA KENCANA, ST.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'WIRYAWAN.KENCANA@SIG.ID'),
('5284', 'SIGIT PRIHATIN, ST.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'SIGIT.PRIHATIN@SIG.ID'),
('5285', 'IHRAR NUZUL AZIS, ST.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'IHRAR.AZIS@SIG.ID'),
('5286', 'YULIANTO PRAYOGA, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'YULIANTO.PRAYOGA@SIG.ID'),
('5287', 'HENDRA ADI KURNIAWAN, ST.', 'Department of Project Management', '', 'HENDRA.KURNIAWAN@SIG.ID'),
('5288', 'IFNUL MUBARAK, S.Si., M.Si.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'IFNUL.MUBARAK@SIG.ID'),
('5289', 'ADI FATKHURROHMAN, ST., MSc.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ADI.FATKHURROHMAN@SIG.ID'),
('5290', 'ANANTYO PRADHANA PUTRO, ST., MM.', 'Department of Operational Procurement', 'Unit of Service Procurement 1', 'ANANTYO.PRADHANA@SIG.ID'),
('5292', 'KAHARUDDIN, AMD.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'KAHARUDDIN.5292@SIG.ID'),
('5293', 'ADIB MUZAKKI, AMD.', '', '', 'ADIB.MUZAKKI@SIG.ID'),
('5294', 'ISWAHYUDI, ST., MT.', 'Department of Energy Management', '', 'ISWAHYUDI@SIG.ID'),
('5295', 'OME RESTULLAH, AMD.', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'OME.RESTULLAH@SIG.ID'),
('5296', 'IMRAN, ST., MT.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'IMRAN@SIG.ID'),
('5297', 'AMRULLAH YUSUF, ST.', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'AMRULLAH.YUSUF@SIG.ID'),
('5298', 'ASRIYANTO NASIR, ST., MM.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'ASRIYANTO.NASIR@SIG.ID'),
('5299', 'ARI N.K. TRI MAHESTHI, ST.', '', '', 'ARI.MAHESTHI@SIG.ID'),
('5300', 'LUKAS TANDI, AMD.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'LUKAS.TANDI@SIG.ID'),
('5301', 'AZTAR AZIS, ST.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'AZTAR.AZIS@SIG.ID'),
('5302', 'JUSMAN ARSYAD, ST.', 'Department of Strategic Procurement I', 'Unit of Stra. Proc. Mechanical Part', 'JUSMAN.ARSYAD@SIG.ID'),
('5303', 'DWI KURNIAWAN, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'DWI.KURNIAWAN@SIG.ID'),
('5304', 'ADNAN, Ir., ST., MM., IPM.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'ADNAN@SIG.ID'),
('5305', 'MUH.AFANDY MARASABESSY, SE.', 'Dept. of Sales', '', 'MUH.MARASABESSY@SIG.ID'),
('5306', 'HERLINA, ST.', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'HERLINA@SIG.ID'),
('5307', 'ANON SULISTYO, ST., MT.', 'Department of IT Infrastructure & Ops.', '', 'ANON.SULISTYO@SIG.ID'),
('5308', 'NUR ASMAL MUSTAFA, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'NUR.MUSTAFA@SIG.ID'),
('5309', 'JASMIATI, ST.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'JASMIATI@SIG.ID'),
('5310', 'ARIF BUDIMAN, AMD.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ARIF.BUDIMAN@SIG.ID'),
('5311', 'ANDI HILMAN, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'ANDI.HILMAN@SIG.ID'),
('5312', 'YOSI REAPRADANA, ST.', 'Dept. of Production Planning & Control', '', 'YOSI.REAPRADANA@SIG.ID'),
('5313', 'AWALUDDIN, AMD.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'AWALUDDIN.5313@SIG.ID'),
('5315', 'MUH. JUFRI HAMZAH, ST.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'MUH.HAMZAH@SIG.ID'),
('5316', 'FANDI HAKIM, ST.', 'Department of Raw Material Expansion', '', 'FANDI.HAKIM@SIG.ID'),
('5317', 'SUZAN AGUSTIN REWAH, SE.', 'Department of Internal Audit', 'Staff of Internal Audit', 'SUZAN.REWAH@SIG.ID'),
('5318', 'ARYO SUGARWANTO, AMD.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'ARYO.SUGARWANTO@SIG.ID'),
('5319', 'FARID NUGRAHA, SE.', 'Employee on Duty', 'PT Solusi Bangun Indonesia', 'FARID.NUGRAHA@SIG.ID'),
('5320', 'RESTI SETIANINGRUM, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'RESTI.SETIANINGRUM@SIG.ID'),
('5321', 'BUDI WIYONO, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'BUDI.WIYONO@SIG.ID'),
('5322', 'KADARUDDIN, ST.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'KADARUDDIN@SIG.ID'),
('5323', 'SURYADANI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SURYADANI@SIG.ID'),
('5324', 'ARIF KURNIAWAN, ST., MM.', 'Staff of Pres Dir - BU Non Cement', '', 'ARIF.KURNIAWAN@SIG.ID'),
('5325', 'RICKY NOVIANTO, S.Ak.', '', 'Staff of Pres Dir(Sedaya Multi Matra)', 'RICKY.NOVIANTO@SIG.ID'),
('5326', 'NOVA TIKUPASANG, SE.', 'Department of Financial Plan & Analysis', '', 'NOVA.TIKUPASANG@SIG.ID'),
('5327', 'REDI GARJITO, S.Kom., MM.', '', '', 'REDI.GARJITO@SIG.ID'),
('5328', 'ANTONIUS F.H. SUKMA, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ANTONIUS.SUKMA@SIG.ID'),
('5329', 'BENGET P. SITORUS, ST., MM.', 'Department of Quality Assurance', 'Unit of Material QA Management', 'BENGET.SITORUS@SIG.ID'),
('5330', 'MUH. ASIS ASRI, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of CAPEX Management', 'MUH.ASIS@SIG.ID'),
('5332', 'MZ SUKMA HASTIKA, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SUKMA.HASTIKA@SIG.ID'),
('5333', 'MUH. NASRUN SYAH, ST.', 'Department of Operational Procurement', 'Unit of Goods Procurement 2', 'MUH.SYAH@SIG.ID'),
('5334', 'STEVANUS BODRO WIBOWO, S.Si.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'STEVANUS.BODRO@SIG.ID'),
('5335', 'IRVAN AFIAT.ST.,CSCA', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'IRVAN.AFIAT@SIG.ID'),
('5336', 'YENNY KASIM, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'YENNY.KASIM@SIG.ID'),
('5338', 'MUHAMMAD AGENG ANOM, AMD.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUHAMMAD.AGENG@SIG.ID'),
('5339', 'SRI ASTRI IVO, SE., MM., CRMO', '', 'Staff of Pres Dir ( Pelsindo )', 'SRI.IVO@SIG.ID'),
('5341', 'R.FINANDARU GUNTUR SUTRISNO PUTRO, SE.', 'Department of Treasury', 'Unit of AR/AP Management & Liquidity', 'FINANDARU.SUTRISNO@SIG.ID'),
('5342', 'NURFADHILAH JUFRI ST.,MM.,MT.,QIA.,CSCM', 'Department of Corporate Learning & Dev', 'Unit of L&D Operational', 'NURFADHILAH.JUFRI@SIG.ID'),
('5343', 'LUKMAN RAZAK, ST.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'LUKMAN.RAZAK@SIG.ID'),
('5344', 'ASHAR ASDAR, AMD.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of CAPEX Management', 'ASHAR.ASDAR@SIG.ID'),
('5346', 'AKHMAD ROZIQIN, AMD.', 'Department of Strategic Procurement I', 'Unit of Stra. Proc. Mechanical Part', 'AKHMAD.ROZIQIN@SIG.ID'),
('5347', 'WIDYA KURNIASARI RAHIM, ST.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'WIDYA.RAHIM@SIG.ID'),
('5349', 'WIRAWAN YUSUF, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'WIRAWAN.YUSUF@SIG.ID'),
('5350', 'ENDAH SULISTYO HARYANI, SE., Akt., MSi.', 'Department of Fin. Policy & Excellence', '', 'ENDAH.HARYANI@SIG.ID'),
('5351', 'SURAHMAN, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'SURAHMAN@SIG.ID'),
('5352', 'RUSTAMIN RUSTAM, SE.', '', '', 'RUSTAMIN.RUSTAM@SIG.ID'),
('5353', 'ANDITA SELY BESTORO, AMD.', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'ANDITA.BESTORO@SIG.ID'),
('5354', 'DEDI ABRIYANTORO, ST., MSc.', 'Department of SCM Dev & Performance', 'Unit of Supply Chain Development', 'DEDI.ABRIYANTORO@SIG.ID'),
('5355', 'ANDIKA MARGAWAN AS, ST.', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'ANDIKA.MARGAWAN@SIG.ID'),
('5356', 'KARDIANUSTI T. BUA, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'KARDIANUSTI.BUA@SIG.ID'),
('5357', 'RIFKI S.PRADIPTA, S.Kom.', '', 'Staff of Pres Dir (BKS Raya)', 'RIFKI.PRADIPTA@SIG.ID'),
('5358', 'JAMAL, AMD.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'JAMAL.5358@SIG.ID'),
('5359', 'MAULANA F.HIDAYATULLAH, SE, CAPM', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'MAULANA.HIDAYATULLAH@SIG.ID'),
('5361', 'HARIYONO GUNAWAN, ST., M.S.M.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'HARIYONO.GUNAWAN@SIG.ID'),
('5362', 'SURYADI PASAMBANGI, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'SURYADI.PASAMBANGI@SIG.ID'),
('5363', 'SYAMSUPRIADI, S.Si.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'SYAMSUPRIADI@SIG.ID'),
('5364', 'DWI CATUR YANUARI, S.Si. M.M', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'DWI.YANUARI@SIG.ID'),
('5365', 'M.RIZAL M., ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'M.RIZAL@SIG.ID'),
('5366', 'JUSRIADI, AMD.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'JUSRIADI@SIG.ID'),
('5367', 'STANISLAUS RIZAL, AMD.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'STANISLAUS.RIZAL@SIG.ID'),
('5368', 'MUH.SUAIB, AMD.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'MUH.SUAIB@SIG.ID'),
('5369', 'AHMAR, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'AHMAR@SIG.ID'),
('5370', 'WAHYUDIN, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'WAHYUDIN.M@SIG.ID'),
('5371', 'ZULKARNAEN NATSIR, AMD.', 'Dep. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'ZULKARNAEN.NATSIR@SIG.ID'),
('5372', 'NANI SIWI LESTARI, AMD.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'NANI.LESTARI@SIG.ID'),
('5373', 'ILYASUSANTO, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ILYASUSANTO@SIG.ID'),
('5374', 'ANGGA ADHITYA, ST.', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'ANGGA.ADHITYA@SIG.ID'),
('5375', 'MUHAMMAD ALWI, AMD.', 'Dept. of Mining & Power Plant', '', 'MUHAMMAD.ALWI@SIG.ID'),
('5376', 'PAHMAN, AMD.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'PAHMAN@SIG.ID'),
('5377', 'EUNIKE YULINAH S, SE.', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'EUNIKE.YULINAH@SIG.ID'),
('5378', 'REZA HENRADI, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'REZA.HENRADI@SIG.ID'),
('5379', 'NELAWANI ANGELIA SANGGARIA, AMD.', 'Department of Fin. Policy & Excellence', '', 'NELAWANI.SANGGARIA@SIG.ID'),
('5380', 'NURFAH INDRASARI, SE.', '', 'Staff of Pres Dir (Topabiring)', 'NURFAH.INDRASARI@SIG.ID'),
('5381', 'ALBAR BUDIMAN, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ALBAR.BUDIMAN@SIG.ID'),
('5382', 'AL AZHAR, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'AL.AZHAR@SIG.ID'),
('5383', 'MUHAMMAD ARHAM ISNAN', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'ARHAM.ISNAN@SIG.ID'),
('5384', 'ARDIANSYAH, S.ST', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ARDIANSYAH.5384@SIG.ID'),
('5385', 'PUTRA ADHI SUMARYANTO, S.ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'PUTRA.SUMARYANTO@SIG.ID'),
('5386', 'YUDI MUSFUDI YANTO, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'YUDI.YANTO@SIG.ID'),
('5388', 'NUR AZIZAH SETYARINI, AMD.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'NUR.AZIZAH@SIG.ID'),
('5390', 'MARTSEL KIDING ALLO, SE.', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'MARTSEL.ALLO@SIG.ID'),
('5391', 'HANIF YUSMY KARTONO, SE., MM.', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'HANIF.KARTONO@SIG.ID'),
('5392', 'RANDY APRIZAL REWAH, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'RANDY.REWAH@SIG.ID'),
('5393', 'MAYLTON SUMOMBA, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'MAYLTON.SUMOMBA@SIG.ID'),
('5394', 'WIWIN MURSIDIN, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'WIWIN.MURSIDIN@SIG.ID'),
('5395', 'EZRA, ST.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'EZRA@SIG.ID'),
('5396', 'MUHAMMAD FAUSI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MUHAMMAD.FAUSI@SIG.ID'),
('5397', 'KAMARUDIN, AMD.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'KAMARUDIN.5397@SIG.ID'),
('5398', 'YULIANA WULANDARI, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'YULIANA.W5398@SIG.ID'),
('5400', 'CENDHIKA LARASSAYOM ESA, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'CENDHIKA.ESA@SIG.ID'),
('5401', 'AGUS FIRMANTO, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'AGUS.FIRMANTO@SIG.ID'),
('5402', 'PERMATA KUSUMADEWI, SH.', 'Dept. of Communication, Legal & GA', 'Unit of Legal', 'PERMATA.KUSUMADEWI@SIG.ID'),
('5403', 'ADI AKMAL, SE.', 'Department of SOE Sales', 'Unit of SOE Sales 1', 'ADI.AKMAL@SIG.ID'),
('5404', 'AKHMAD MIFTAKHUL ULUM, AMD.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'AKHMAD.ULUM@SIG.ID'),
('5405', 'SYARIF HIDAYAT FIRMAN, S.Sos.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'SYARIF.FIRMAN@SIG.ID'),
('5407', 'MARGIANTONIUS, S.ST', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MARGIANTONIUS@SIG.ID'),
('5408', 'MU\'AMMAR AULADY, ST.', 'Dept. of Production Planning & Control', 'Unit of AFR & Energy', 'MUAMMAR.AULADY@SIG.ID'),
('5409', 'ESRA KARRA\' DUA, S.M.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'ESRA.DUA@SIG.ID'),
('5410', 'FAHRUL ARIFIANTO, ST.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'FAHRUL.ARIFIANTO@SIG.ID'),
('5411', 'IMAM SUYUTI, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'IMAM.SUYUTI@SIG.ID'),
('5413', 'MUHAMMAD ARIF, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'MUHAMMAD.ARIF@SIG.ID'),
('5414', 'HERIYAWAL, S.Kom.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'HERIYAWAL@SIG.ID'),
('5415', 'GERY HARDIK KADEMBO, S.Tr.T', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'GERY.KADEMBO@SIG.ID'),
('5417', 'MUH. DARIS DANIAL, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'MUH.DANIAL@SIG.ID'),
('5418', 'DEDI FARID RAMLI, SE.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'DEDI.RAMLI@SIG.ID'),
('5419', 'AHMAD RIZKY DARAJAT TAHIR, SE.,MM.,CPIA', 'Department of Internal Audit', 'Staff of Quality Assurance Int. Audit', 'AHMAD.TAHIR@SIG.ID'),
('5420', 'YUKI TRI BASKORO, SE.', 'Department of Finance & Accounting', 'Unit of Accounting', 'YUKI.BASKORO@SIG.ID'),
('5421', 'AHMAD ZAKY IMANI, AMD.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'AHMAD.IMANI@SIG.ID'),
('5422', 'ALFIAN JAIS, ST.,M.Si', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'ALFIAN.JAIS@SIG.ID'),
('5423', 'SONAL PILO, S.ST', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'SONAL.PILO@SIG.ID'),
('5424', 'SAFRUDDIN HAERUDDIN, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SAFRUDDIN.HAERUDDIN@SIG.ID'),
('5425', 'NUR WAHYU B., S.KM.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'NUR.WAHYU@SIG.ID'),
('5427', 'ANDIKA SARLY TANDIRURA, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ANDIKA.TANDIRURA@SIG.ID'),
('5428', 'MUHAMMAD APRIS CAM, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'MUHAMMAD.CAM@SIG.ID'),
('5834', 'IBRAHIM, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'IBRAHIM.5834@SIG.ID'),
('5835', 'IRWAN', 'Department of Finance & Accounting', 'Unit of Finance', 'IRWAN.5835@SIG.ID'),
('5836', 'ANSAR', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ANSAR@SIG.ID'),
('5837', 'MUH.ALWI S.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHALWI.S@SIG.ID'),
('5838', 'JOENARDY', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'JOENARDY@SIG.ID'),
('5839', 'TOHIRIN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'TOHIRIN@SIG.ID'),
('5840', 'SYAHRIR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'SYAHRIR.5840@SIG.ID'),
('5841', 'ANI RISNA S', 'Department of Finance & Accounting', 'Unit of Finance', 'ANI.RISNA@SIG.ID'),
('5842', 'MUH.RISAL', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHRISAL@SIG.ID'),
('5843', 'ARMIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ARMIN@SIG.ID'),
('5844', 'PANCE ASYIK, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'PANCE.ASYIK@SIG.ID'),
('5845', 'MUH.YUNUS GAUS', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'MUHYUNUS.GAUS@SIG.ID'),
('5846', 'ABDUL KHALIK', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ABDUL.KHALIK@SIG.ID'),
('5847', 'MUNAWIR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUNAWIR@SIG.ID'),
('5848', 'ZULKARNAIN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ZULKARNAIN@SIG.ID'),
('5849', 'RAHMAT YAKIN', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'RAHMAT.YAKIN@SIG.ID'),
('5850', 'ARMAN NAIM, S.Pd.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ARMAN.NAIM@SIG.ID'),
('5851', 'A.ABUSTAN ARIFIN', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'AABUSTAN.ARIFIN@SIG.ID'),
('5852', 'IRWAN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'IRWAN.5852@SIG.ID'),
('5853', 'INDRA AHMAD SETIAWAN, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'INDRA.SETIAWAN@SIG.ID'),
('5854', 'SAPRIADI, ST.', 'Department of Internal Audit', 'Staff of Internal Audit', 'SAPRIADI@SIG.ID'),
('5855', 'ALAMSYAH, S.M.', 'Department of Finance & Accounting', 'Unit of Accounting', 'ALAMSYAH.5855@SIG.ID'),
('5856', 'FAHRUL', 'Department of SCM Infrastructure Mgmt 2', 'Unit of Packing Plant 4', 'FAHRUL@SIG.ID'),
('5857', 'RAHMAT HARUNA, S.M', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'RAHMAT.HARUNA@SIG.ID'),
('5858', 'ARIANTO AMIR, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ARIANTO.AMIR@SIG.ID'),
('5859', 'RAMLI, SE., MM.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'RAMLI.5859@SIG.ID'),
('5860', 'ARSYAD', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ARSYAD@SIG.ID'),
('5861', 'SETIAWAN PUTRA', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'SETIAWAN.PUTRA@SIG.ID'),
('5862', 'MUH.ARIF HIDAYAT', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHARIF.HIDAYAT@SIG.ID'),
('5863', 'HERMAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'HERMAN.5863@SIG.ID'),
('5864', 'FIRMANSYAH HERMAN', '', 'Unit of Warehouse', 'FIRMANSYAH.HERMAN@SIG.ID'),
('5865', 'SYARIFUDDIN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'SYARIFUDDIN.5865@SIG.ID'),
('5866', 'USMAN HASAN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'USMAN.HASAN@SIG.ID'),
('5867', 'ZULFIKAR', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'ZULFIKAR@SIG.ID'),
('5869', 'ROBI ERWIN, ST', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'ROBI.AMD@SIG.ID'),
('5870', 'RAIS', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'RAIS@SIG.ID'),
('5871', 'HARDI', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'HARDI.5871@SIG.ID'),
('5872', 'HERMAN NUR', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'HERMAN.NUR@SIG.ID'),
('5873', 'MUH.SALEH, SE.', 'Department of Finance & Accounting', 'Unit of Accounting', 'MUHSALEH@SIG.ID'),
('5874', 'DANIAL', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'DANIAL@SIG.ID'),
('5875', 'ABDUL RAHIM AKIB', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'ABDUL.AKIB@SIG.ID'),
('5876', 'AHMAD MADEHAR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'AHMAD.MADEHAR@SIG.ID'),
('5877', 'AHMAD', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'AHMAD.5877@SIG.ID'),
('5878', 'ABDUL RAHMAN', 'Dept. of Market Planning & Development', 'Unit of Pricing & Promotion', 'ABDUL.RAHMAN5878@SIG.ID'),
('5879', 'ERWIN IDRIS, S.KM.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'ERWIN.IDRIS@SIG.ID'),
('5880', 'YADWAL IRFAN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'YADWAL.IRFAN@SIG.ID'),
('5881', 'SADRI M.NUR, ST.', '', 'Unit of Warehouse', 'SADRI.MNUR@SIG.ID'),
('5882', 'AKBAR', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AKBAR.5882@SIG.ID'),
('5883', 'MUHAMMAD ARDIANSYAH NUR', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'MUHAMMAD.NUR5883@SIG.ID'),
('5884', 'ARFADLY A.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'ARFADLY.A@SIG.ID'),
('5885', 'MURZID', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'MURZID@SIG.ID'),
('5886', 'RACHMAT AR.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'RACHMAT.AR@SIG.ID'),
('5887', 'MUHAMMAD SYAHRUL SALEH, ST.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'MUHAMMAD.SALEH@SIG.ID'),
('5888', 'ASRIL GAZALI', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'ASRIL.GAZALI@SIG.ID'),
('5889', 'ABDUL RAHMAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ABDUL.RAHMAN5889@SIG.ID'),
('5890', 'FAISAL', 'Department of Fin. Policy & Excellence', '', 'FAISAL.5890@SIG.ID'),
('5891', 'YUSRIADI, S.M.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'YUSRIADI@SIG.ID'),
('5892', 'SUARDI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'SUARDI.5892@SIG.ID'),
('5893', 'WAHYUDDIN TAHIR, ST.', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'WAHYUDDIN.TAHIR@SIG.ID'),
('5894', 'BAHTIAR B.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'BAHTIAR.B@SIG.ID'),
('5895', 'MUHAMMAD AKIL', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'MUHAMMAD.AKIL@SIG.ID'),
('5896', 'MUHAMMAD NUR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUHAMMAD.NUR5896@SIG.ID'),
('5897', 'RICHARDSON', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'RICHARDSON@SIG.ID'),
('5898', 'NUR ASIR', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'NUR.ASIR@SIG.ID'),
('5899', 'SUFRI ARGANTI SAMRA, ST.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'SUFRI.SAMRA@SIG.ID'),
('5900', 'FAIZAL TANJUNG', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'FAIZAL.TANJUNG@SIG.ID'),
('5901', 'MUHLIS SUNUSI', 'Department of Operational Procurement', 'Unit of Service Procurement 1', 'MUHLIS.SUNUSI@SIG.ID'),
('5902', 'HENDRA', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'HENDRA.5902@SIG.ID'),
('5903', 'ARMAN TAHIR', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'ARMAN.TAHIR@SIG.ID'),
('5904', 'MIFTAHUL KHAER', 'Dept. of Market Planning & Development', 'Unit of Sales Planning & Evaluation', 'MIFTAHUL.KHAER@SIG.ID'),
('5905', 'RESKI', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'RESKI@SIG.ID'),
('5906', 'ILHAM RAHMAN, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ILHAM.RAHMAN@SIG.ID'),
('5907', 'ZULKARNAEN', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'ZULKARNAEN.5907@SIG.ID'),
('5908', 'RUSTAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'RUSTAN@SIG.ID'),
('5909', 'ST.ZAENAB, S.KM.', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'STZAENAB@SIG.ID'),
('5910', 'TASMIR', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'TASMIR@SIG.ID'),
('5911', 'SUPARDI D., ST.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'SUPARDI.D@SIG.ID'),
('5912', 'NURYADIN SUDARMAN, AMD.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'NURYADIN.AMD@SIG.ID'),
('5913', 'AFRIYANTO DAHLAN', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'AFRIYANTO.DAHLAN@SIG.ID'),
('5914', 'AKMAL', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'AKMAL.5914@SIG.ID'),
('5915', 'DARWIS R.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'DARWIS.R@SIG.ID'),
('5916', 'JUNAEDY S., ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'JUNAEDY.S@SIG.ID'),
('5917', 'RACHMAH AMALIA YUSUF', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'RACHMAH.YUSUF@SIG.ID'),
('5918', 'NUR AMALINI', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'NUR.AMALINI@SIG.ID'),
('5919', 'FITRAH ROSLAN, S.KM.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'FITRAH.ROSLAN@SIG.ID'),
('5920', 'RIDWAN RASYID', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'RIDWAN.RASYID@SIG.ID'),
('5921', 'ASNUR', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ASNUR@SIG.ID'),
('5922', 'SYAIFUL BACHRI, SE.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'SYAIFUL.BACHRI@SIG.ID'),
('5923', 'JASMIN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'JASMIN@SIG.ID'),
('5924', 'MAPPIARE, AMD.', '', 'Unit of Warehouse', 'MAPPIARE.5924@SIG.ID'),
('5925', 'ARDINI ANSAR, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'ARDINI.ANSAR@SIG.ID'),
('5926', 'SANDI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'SANDI@SIG.ID'),
('5927', 'IRFAN', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'IRFAN@SIG.ID'),
('5929', 'MUHAMMAD IKBAL', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'MUHAMMAD.IKBAL5929@SIG.ID'),
('5930', 'AWAL WAHID, S.Pd.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'AWAL.WAHID@SIG.ID'),
('5931', 'NASRULLAH', 'Department of Operational Procurement', 'Unit of Import Management', 'NASRULLAH.5931@SIG.ID'),
('5932', 'WAHYU', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'WAHYU.5932@SIG.ID'),
('5933', 'OKTOVIANUS PAREKEN, SE', 'Dept. of Market Planning & Development', 'Unit of Sales Planning & Evaluation', 'OKTOVIANUS.PAREKEN@SIG.ID'),
('5934', 'WIRYANTO SOMALINGGI, AMAK', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'WIRYANTO.SOMALINGGI@SIG.ID'),
('5935', 'ARIZAL BAKRI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ARIZAL.BAKRI@SIG.ID'),
('5936', 'AHMAD, S.Pd.', 'Department of Human Capital & GRC', '', 'AHMAD.5936@SIG.ID'),
('5937', 'ASGITO', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ASGITO@SIG.ID'),
('5938', 'SULAEMAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SULAEMAN@SIG.ID'),
('5939', 'NURALAM', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'NURALAM@SIG.ID'),
('5940', 'ABDUL AZIS, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'ABDUL.AZIS5940@SIG.ID'),
('5941', 'TRI KARNO, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'TRI.KARNO@SIG.ID'),
('5942', 'MUSRIADI, S.Pd.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MUSRIADI@SIG.ID'),
('5943', 'ANDINI UMIATI, S.Si.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'ANDINI.UMIATI@SIG.ID'),
('5944', 'ILYAS', 'Department of Channel & Sales Force Mgmt', 'Unit of Corporate Sales Planning & Ctrl', 'ILYAS.5944@SIG.ID'),
('5945', 'JUMKHAIRIL, S.Pd.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'JUMKHAIRIL@SIG.ID'),
('5946', 'ZULKIPLI, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ZULKIPLI@SIG.ID'),
('5947', 'ZAENAL', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'ZAENAL.5947@SIG.ID'),
('5948', 'WAHYUDIN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'WAHYUDIN.5948@SIG.ID'),
('5949', 'ABBAS', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'ABBAS.5949@SIG.ID'),
('5950', 'SULHAM', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'SULHAM@SIG.ID'),
('5951', 'A.WALDY IRAWAN, S.M.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'AWALDY.IRAWAN@SIG.ID'),
('5952', 'ILHAM YUSUF', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'ILHAM.YUSUF5952@SIG.ID'),
('5953', 'ILHAM YUSUF, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ILHAM.YUSUF5953@SIG.ID'),
('5954', 'INDRA ARIFIN', 'Department of Treasury', 'Unit of Commercial Finance 1', 'INDRA.ARIFIN@SIG.ID'),
('5955', 'MUCHLIS L., ST.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'MUCHLIS.L@SIG.ID'),
('5956', 'DANDI AFRIANDI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'DANDI.AFRIANDI@SIG.ID'),
('5957', 'MURSALIM', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MURSALIM@SIG.ID'),
('5958', 'ASWANDI SYAMSUL', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ASWANDI.SYAMSUL@SIG.ID'),
('5959', 'ABD.AZIS, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ABDAZIS@SIG.ID'),
('5960', 'SYAHRIR', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'SYAHRIR.5960@SIG.ID'),
('5961', 'SUARDI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'SUARDI.5961@SIG.ID'),
('5962', 'ANSAR ACO, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ANSAR.ACO@SIG.ID'),
('5963', 'SULAIMAN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'SULAIMAN.5963@SIG.ID'),
('5964', 'ZULKIFLI JAMALUDDIN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ZULKIFLI.JAMALUDDIN@SIG.ID'),
('5965', 'RUSLI, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'RUSLI.5965@SIG.ID'),
('5966', 'MUHAMMAD LUTHFI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MUHAMMAD.LUTHFI@SIG.ID'),
('5967', 'MUHAMMAD RAHMAN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'MUHAMMAD.RAHMAN@SIG.ID'),
('5968', 'AGUS SALIM, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'AGUS.SALIM5968@SIG.ID'),
('5969', 'ASDARLAN, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ASDARLAN@SIG.ID'),
('5970', 'RUSTAM EFENDI, SE.', '', 'Unit of Warehouse', 'RUSTAM.EFENDI@SIG.ID'),
('5971', 'ISKANDAR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'ISKANDAR.5971@SIG.ID'),
('5972', 'MUHAMMAD KAMAL SIDIK, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'MUHAMMAD.SIDIK@SIG.ID'),
('5973', 'M.AGUS', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'MAGUS@SIG.ID'),
('5974', 'MUHAMMAD ANHAR R., S.Pd.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'MUHAMMAD.ANHAR@SIG.ID'),
('5975', 'SUKIRMAN AE., AMD.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'SUKIRMAN.AE@SIG.ID'),
('5976', 'DEDI MISWAR MUSTAFA, SE., M.Ak.', 'Department of Internal Audit', 'Staff of Internal Audit', 'DEDI.MUSTAFA@SIG.ID'),
('5977', 'MASKUR RAUF, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'MASKUR.RAUF@SIG.ID'),
('5978', 'ABD.MALIK NUR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'ABDMALIK.NUR@SIG.ID'),
('5979', 'ZALDI SANJAYA', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'ZALDI.SANJAYA@SIG.ID'),
('5980', 'SAMSUL BAHRI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SAMSUL.BAHRI@SIG.ID');
INSERT INTO `solvia_auditi` (`pic_sap`, `name_pers`, `dept1PIC`, `biro2PIC`, `email`) VALUES
('5981', 'HENDRA RUKMANA', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'HENDRA.RUKMANA@SIG.ID'),
('5982', 'FIRDAUS, SE.', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'FIRDAUS.5982@SIG.ID'),
('5983', 'FADLY H.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'FADLY.H@SIG.ID'),
('5985', 'MAULANA HARJO', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'MAULANA.HARJO@SIG.ID'),
('5986', 'BAHTIAR, AMD.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'BAHTIAR.5986@SIG.ID'),
('5987', 'MUHAMMAD YUSUF', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'MUHAMMAD.YUSUF5987@SIG.ID'),
('5988', 'WAHYUDI SANTOSO, S.Pd.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'WAHYUDI.SANTOSO@SIG.ID'),
('5989', 'ANZAR R.LANTIK, AMD.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'ANZAR.RLANTIK@SIG.ID'),
('5990', 'EKO RIYANTO', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'EKO.RIYANTO@SIG.ID'),
('5991', 'ABDUL MALIK, AMD.', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'ABDUL.MALIK@SIG.ID'),
('5992', 'JUPRI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'JUPRI@SIG.ID'),
('5993', 'MUHAMMAD ILHAM', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUHAMMAD.ILHAM@SIG.ID'),
('5995', 'SEMOEL EDOWARD H.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'SEMOEL.EDOWARD@SIG.ID'),
('5996', 'TRI NUR PACHRIADI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'TRI.PACHRIADI@SIG.ID'),
('5997', 'MUSRAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MUSRAN@SIG.ID'),
('5998', 'MUHAMMAD HARIS AKMAL,AMG', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'MUHAMMAD.AKMAL@SIG.ID'),
('5999', 'RAHMAT', 'Department of Treasury', 'Unit of AR/AP Management & Liquidity', 'RAHMAT.5999@SIG.ID'),
('6000', 'IRWAN MAHARDIKA, AMD.', 'Dept. of Production Planning & Control', 'Unit of OHS', 'IRWAN.MAHARDIKA@SIG.ID'),
('6001', 'ZAENAL', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'ZAENAL.6001@SIG.ID'),
('6002', 'FATHURRAHMAN AZIS, S.Sos.', 'Dept. of Sales', 'Unit of Sales Kalimantan 2', 'FATHURRAHMAN.AZIS@SIG.ID'),
('6003', 'RAHMAT', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'RAHMAT.6003@SIG.ID'),
('6004', 'NURHAMDI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'NURHAMDI@SIG.ID'),
('6005', 'AMIRULLAH', 'Dept. of Sales', 'Unit of Outbound Logistic', 'AMIRULLAH.6005@SIG.ID'),
('6006', 'RIZAL', 'Dept. of Sales', 'Unit of Outbound Logistic', 'RISAL@SIG.ID'),
('6008', 'HALWING', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'HALWING@SIG.ID'),
('6009', 'ASRA AZIS, S.Pd.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ASRA.AZIS@SIG.ID'),
('6010', 'JURJANI, SE.', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'JURJANI@SIG.ID'),
('6011', 'TAUFIK AINUL YAKIN, AMD.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'TAUFIK.YAKIN@SIG.ID'),
('6012', 'ARI BUDIMAN, S.Kom.', 'Dept. of Market Planning & Development', 'Unit of Pricing & Promotion', 'ARI.BUDIMAN@SIG.ID'),
('6013', 'SARDIUN MARYO APRIANUS NABABAN, AMD.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SARDIUN.NABABAN@SIG.ID'),
('6014', 'MIRNA', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'MIRNA@SIG.ID'),
('6015', 'SYAHRUN NUGRAHA, SE.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'SYAHRUN.NUGRAHA@SIG.ID'),
('6016', 'SYAHRUL RAMADHAN, S.Pd.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'SYAHRUL.RAMADHAN@SIG.ID'),
('6017', 'AHMAD AMIRUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'AHMAD.AMIRUDDIN@SIG.ID'),
('6018', 'LUKMAN', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'LUKMAN.6018@SIG.ID'),
('6019', 'ARMEY RAMA KURNIAWAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ARMEY.KURNIAWAN@SIG.ID'),
('6020', 'MUH.SYAHRIR WODI S.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MUHSYAHRIR.WODI@SIG.ID'),
('6021', 'DIDI SAIFUL, SH.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'DIDI.SAIFUL@SIG.ID'),
('6022', 'SYAWALUDDIN ARBIAN HERYANTO, S.Sos.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SYAWALUDDIN.HERYANTO@SIG.ID'),
('6024', 'SUDARMIN S.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SUDARMIN.S@SIG.ID'),
('6025', 'ZYAENAL YUSUF M., ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'ZYAENAL.YUSUF@SIG.ID'),
('6026', 'HASRUL, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HASRUL.6026@SIG.ID'),
('6027', 'RUSLI', 'Dept. of Mining & Power Plant', '', 'RUSLI.6027@SIG.ID'),
('6028', 'MUH.ALI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'MUHALI@SIG.ID'),
('6029', 'M.YASIN FAJRIN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MYASIN.FAJRIN@SIG.ID'),
('6030', 'MAGFIRATUR RAHMA, SE.', 'Department of Finance & Accounting', 'Unit of Accounting', 'MAGFIRATUR.RAHMA@SIG.ID'),
('6031', 'MUHAMMAD TAKBIR HABIBI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAMMAD.HABIBI@SIG.ID'),
('6032', 'HASAN BASRI A., ST.', 'Department of Strategic Procurement II', 'Unit of Strategic Procurement Capex', 'HASAN.BASRI6032@SIG.ID'),
('6033', 'HERMAN HIDAYAT', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HERMAN.HIDAYAT@SIG.ID'),
('6034', 'SAFRI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'SAFRI.6034@SIG.ID'),
('6035', 'A.AKBAR ALI Z.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'AAKBAR.ALI@SIG.ID'),
('6036', 'RIZAL FAHRIZA S.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'RIZAL.FAHRIZA@SIG.ID'),
('6037', 'SABRUL', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'SABRUL@SIG.ID'),
('6038', 'MUH.LISWANDI N.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'MUHLISWANDI.N@SIG.ID'),
('6039', 'HAMKA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'HAMKA@SIG.ID'),
('6040', 'IRIANTI R.', 'Dept. of Communication, Legal & GA', '', 'IRIANTI.R@SIG.ID'),
('6041', 'AGUSNADI, SE.', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'AGUSNADI@SIG.ID'),
('6042', 'JULHAIDIR A.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'JULHAIDIR.A@SIG.ID'),
('6043', 'MUHAMMAD NASRUL, S.M.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAMMAD.NASRUL@SIG.ID'),
('6044', 'MUHAMMAD TAUFIK UTINA, SH.', 'Dept. of Communication, Legal & GA', 'Unit of Legal', 'MUHAMMAD.UTINA@SIG.ID'),
('6045', 'MUHAMAD ANAS', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'MUHAMAD.ANAS@SIG.ID'),
('6046', 'ARIFUDDIN MUSTAFA', 'Department of Operational Procurement', 'Unit of Goods Procurement 2', 'ARIFUDDIN.MUSTAFA@SIG.ID'),
('6047', 'LUKMAN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'LUKMAN.6047@SIG.ID'),
('6048', 'SAFARUDDIN, SE.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'SAFARUDDIN.6048@SIG.ID'),
('6049', 'MUHAMMAD IHSAN HATTA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAMMAD.HATTA6049@SIG.ID'),
('6050', 'ARDILA BAYU FIRDAUS, SE.', 'Dept. of Clinker & Cement Production', '', 'ARDILA.FIRDAUS@SIG.ID'),
('6051', 'MUH.ZAINAL SYAM', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'MUHZAINAL.SYAM@SIG.ID'),
('6052', 'INDRA NANDA, SH.', 'Dept. of Communication, Legal & GA', 'Unit of Legal', 'INDRA.NANDA@SIG.ID'),
('6053', 'MUH.JAMAL SYUKUR, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MUHJAMAL.SYUKUR@SIG.ID'),
('6055', 'DUDUNG SUDDIN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'DUDUNG.SUDDIN@SIG.ID'),
('6056', 'AMRAN, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'AMRAN.6056@SIG.ID'),
('6057', 'DWI SATRIA NUGRAHA, SE.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'DWI.NUGRAHA@SIG.ID'),
('6058', 'BAGUS IMAM PRATOMO', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'BAGUS.PRATOMO@SIG.ID'),
('6059', 'ZAIMUL JAFRI, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'ZAIMUL.JAFRI@SIG.ID'),
('6060', 'A.BASO MAPPINCARA, ST.', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'ABASO.MAPPINCARA@SIG.ID'),
('6061', 'M.ARWIN SAPUTRA, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'MARWIN.SAPUTRA@SIG.ID'),
('6062', 'TOPAN MUHAMMAD RIDWAN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'TOPAN.RIDWAN@SIG.ID'),
('6063', 'WAHYU, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'WAHYU.6063@SIG.ID'),
('6064', 'ROSMINI RAMLI', 'Dept. of Sales', 'Unit of Outbound Logistic', 'ROSMINI.RAMLI@SIG.ID'),
('6065', 'MUHAMMAD MASDAR HASANUDDIN', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'MUHAMMAD.HASANUDDIN@SIG.ID'),
('6066', 'ANSAR MUHAJI', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'ANSAR.MUHAJI@SIG.ID'),
('6067', 'FIRMAN TEGUH, S.Pd.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'FIRMAN.TEGUH@SIG.ID'),
('6068', 'MUH.SABRI MB.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'MUHSABRI.MB@SIG.ID'),
('6069', 'FIRMAN USMAN, S.Pd.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'FIRMAN.USMAN@SIG.ID'),
('6070', 'DIAN HIMAWAN, ST.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'DIAN.HIMAWAN@SIG.ID'),
('6071', 'AAN RAMJANI DAHLAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AAN.DAHLAN@SIG.ID'),
('6073', 'AKBAR, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AKBAR.6073@SIG.ID'),
('6074', 'FARDIANSYAH', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'FARDIANSYAH@SIG.ID'),
('6075', 'MUHAMAD RIZAL', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'MUHAMAD.RIZAL@SIG.ID'),
('6076', 'MUHAMMAD DANIAL', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHAMMAD.DANIAL@SIG.ID'),
('6077', 'SUDARMANSYAH, SE.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'SUDARMANSYAH@SIG.ID'),
('6078', 'MUHAMMAD HANAFI', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'MUHAMMAD.HANAFI@SIG.ID'),
('6079', 'FERDIANSYAH ANUGRAH, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'FERDIANSYAH.ANUGRAH@SIG.ID'),
('6080', 'HERWIN HARUNA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HERWIN.HARUNA@SIG.ID'),
('6081', 'SYAHRIL, ST., MM.', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'SYAHRIL@SIG.ID'),
('6082', 'AKMAL HATAMAN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'AKMAL.HATAMAN@SIG.ID'),
('6083', 'SUDIRMAN', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'SUDIRMAN@SIG.ID'),
('6084', 'A.AMIRUDDIN ALIAH, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'AAMIRUDDIN.ALIAH@SIG.ID'),
('6085', 'ABDUL MAARIF', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'ABDUL.MAARIF@SIG.ID'),
('6086', 'NASRI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'NASRI@SIG.ID'),
('6087', 'SUPRIADI JAPIS', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'SUPRIADI.JAPIS@SIG.ID'),
('6088', 'SULFITRA SULAIMAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'SULFITRA.SULAIMAN@SIG.ID'),
('6089', 'SOFYANA, SE.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'SOFYANA@SIG.ID'),
('6090', 'FAISAL', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'FAISAL.6090@SIG.ID'),
('6091', 'HARDIANSYAH HAFID', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'HARDIANSYAH.HAFID@SIG.ID'),
('6092', 'ANDI MAYUNDARI, S.Kom.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'ANDI.MAYUNDARI@SIG.ID'),
('6093', 'ILMAN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ILMAN@SIG.ID'),
('6094', 'MOH.YUSUF DAHNIAR, AMD.', 'Department of Retail Sales Regional VI', 'Unit of Retail Sales Sulawesi 2', 'MOHYUSUF.DAHNIAR@SIG.ID'),
('6095', 'FIRMAN TAMRIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'FIRMAN.TAMRIN@SIG.ID'),
('6096', 'MUH.ANSAR J.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'MUHANSAR.J@SIG.ID'),
('6097', 'JAMALUDDIN', '', 'Unit of Warehouse', 'JAMALUDDIN.6097@SIG.ID'),
('6098', 'MUHAMMAD FIRWANSYAH', 'Department of Fin. Policy & Excellence', '', 'MUHAMMAD.FIRWANSYAH@SIG.ID'),
('6099', 'MUHAMMAD YUHLIS', 'Dept. of Market Planning & Development', 'Unit of Pricing & Promotion', 'MUHAMMAD.YUHLIS@SIG.ID'),
('6100', 'ISKANDAR', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ISKANDAR.6100@SIG.ID'),
('6101', 'RUSLAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'RUSLAN@SIG.ID'),
('6102', 'SUHERDI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'SUHERDI@SIG.ID'),
('6103', 'YULIUS SANDA BIN S T.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'YULIUS.BIN@SIG.ID'),
('6104', 'DAHRI', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'DAHRI@SIG.ID'),
('6105', 'AGUS SALIM', '', 'Unit of Warehouse', 'AGUS.SALIM6105@SIG.ID'),
('6106', 'MUH.ABU KHAIR A.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'MUHABU.KHAIR@SIG.ID'),
('6107', 'IRVAN AFANDI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'IRVAN.AFANDI@SIG.ID'),
('6108', 'AHMAD NUR, AMD.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'AHMAD.NUR@SIG.ID'),
('6110', 'FAISAL MUNARFAH, S.ST', 'Department of Financial Plan & Analysis', '', 'FAISAL.MUNARFAH@SIG.ID'),
('6111', 'JAMAL', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'JAMAL.6111@SIG.ID'),
('6112', 'SYAHRUL ADHAN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'SYAHRUL.ADHAN@SIG.ID'),
('6113', 'ASHAR AGUS RIZANDY', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ASHAR.RIZANDY@SIG.ID'),
('6114', 'NASRULLAH', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'NASRULLAH.6114@SIG.ID'),
('6115', 'ASRIADI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'ASRIADI.6115@SIG.ID'),
('6116', 'SEPRYADI MARAMPA', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'SEPRYADI.MARAMPA@SIG.ID'),
('6117', 'PAHRUL', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'PAHRUL@SIG.ID'),
('6118', 'MUHAMMAD ARKAM H.A.T., SE.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'MUHAMMAD.HAT@SIG.ID'),
('6119', 'ASWIN BAHAR', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ASWIN.BAHAR@SIG.ID'),
('6120', 'ISMAIL SYARIF', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ISMAIL.SYARIF@SIG.ID'),
('6121', 'MUH.ADNAN, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'MUHADNAN@SIG.ID'),
('6122', 'RISWADI R.', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'RISWADI.R@SIG.ID'),
('6123', 'MUH.NURDIANSYAH ILYAS, S.Kom.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'MUHNURDIANSYAH.ILYAS@SIG.ID'),
('6124', 'ANDIKA PUTRA', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ANDIKA.PUTRA@SIG.ID'),
('6125', 'YUSTIAR YUSUF, ST.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'YUSTIAR.YUSUF@SIG.ID'),
('6126', 'KARMAN MALIK', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'KARMAN.MALIK@SIG.ID'),
('6127', 'RUSTAN MUIN', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'RUSTAN.MUIN@SIG.ID'),
('6128', 'UMAR ADAM', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'UMAR.ADAM@SIG.ID'),
('6129', 'RICHARDO LUTHER M.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'RICHARDO.LUTHER@SIG.ID'),
('6130', 'NASRULLAH', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'NASRULLAH.6130@SIG.ID'),
('6131', 'HENDRIK ALVIAN', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'HENDRIK.ALVIAN@SIG.ID'),
('6132', 'DIDIN AWALUDDIN Y.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'DIDIN.AWALUDDIN@SIG.ID'),
('6133', 'MUSABIR', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'MUSABIR@SIG.ID'),
('6134', 'ACHMAD AS\'AD', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ACHMAD.ASAD@SIG.ID'),
('6135', 'ARHAM AZIS', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ARHAM.AZIS@SIG.ID'),
('6136', 'HUTPARTO', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HUTPARTO@SIG.ID'),
('6137', 'ASRIADI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'ASRIADI.6137@SIG.ID'),
('6138', 'IMRAN', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'IMRAN.6138@SIG.ID'),
('6139', 'HARISMAN HALID', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'HARISMAN.HALID@SIG.ID'),
('6140', 'HENRIADI', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'HENRIADI@SIG.ID'),
('6141', 'DYDA ADITAMA HIDAYAT', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'DYDA.HIDAYAT@SIG.ID'),
('6143', 'A.HENRA PRAMANA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AHENRA.PRAMANA@SIG.ID'),
('6144', 'LISNA PURNAMA WAHID, SE.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'LISNA.WAHID@SIG.ID'),
('6145', 'M.FACHRY RAMADHAN Y.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'MFACHRY.RAMADHAN@SIG.ID'),
('6146', 'REZKIYANTI TRI UTAMI, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'REZKIYANTI.UTAMI@SIG.ID'),
('6147', 'HASRUL AZWAR Z.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'HASRUL.AZWAR@SIG.ID'),
('6148', 'MELISA', 'Dept. of Market Planning & Development', 'Unit of Sales Planning & Evaluation', 'MELISA@SIG.ID'),
('6149', 'MUH.ANZHARI ACHSAN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHANZHARI.ACHSAN@SIG.ID'),
('6150', 'SAHDAN HUSAIN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'SAHDAN.HUSAIN@SIG.ID'),
('6151', 'SUAIB', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'SUAIB@SIG.ID'),
('6152', 'BAHRUL ULUM SYAH, S.P.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'BAHRUL.SYAH@SIG.ID'),
('6153', 'IMAN SETIAWAN', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'IMAN.SETIAWAN@SIG.ID'),
('6154', 'WIWIED, SE.', 'Department of Human Capital & GRC', 'Unit of GRC & IC', 'WIWIED@SIG.ID'),
('6155', 'M.ZUBAIR AKRAM', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'MZUBAIR.AKRAM@SIG.ID'),
('6157', 'MUHAMMAD RUSLI, SH.', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'MUHAMMAD.RUSLI6157@SIG.ID'),
('6158', 'ISMAIL, S.Pd.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'ISMAIL.6158@SIG.ID'),
('6159', 'M.SULTAN ASHARI S.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MSULTAN.ASHARI@SIG.ID'),
('6161', 'SUDIANTO KURNIAWAN P., ST.', 'Dept. of Clinker & Cement Production', 'Unit of Quality Assurance', 'SUDIANTO.KURNIAWAN@SIG.ID'),
('6162', 'DEDI', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'DEDI@SIG.ID'),
('6163', 'FIRDAUS RASYID, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of CAPEX Management', 'FIRDAUS.RASYID@SIG.ID'),
('6164', 'DANIAL RAMADHAN, ST., MM.', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'DANIAL.RAMADHAN@SIG.ID'),
('6165', 'IQWAN SYAH MALUDIN', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'IQWAN.MALUDIN@SIG.ID'),
('6166', 'RISMAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'RISMAN@SIG.ID'),
('6167', 'ANDI AYU FUTRI BATARA, S.M.', 'Dept. of Communication, Legal & GA', '', 'ANDI.BATARA@SIG.ID'),
('6168', 'MUH.SYAHREZA RIFTI, S.Sos., M.S.M', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'MUHSYAHREZA.RIFTI@SIG.ID'),
('6170', 'RIZAL', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'RIZAL@SIG.ID'),
('6171', 'FIRMAN', 'Dept. of Maintenance', 'Unit of Machine Maintenance 1', 'FIRMAN.6171@SIG.ID'),
('6172', 'JUSMAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'JUSMAN@SIG.ID'),
('6173', 'ILHAM', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ILHAM.6173@SIG.ID'),
('6174', 'FIRMAN SALIM, STP', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'FIRMAN.SALIM@SIG.ID'),
('6176', 'APRIANTO', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'APRIANTO.6176@SIG.ID'),
('6177', 'MUHAMMAD TAUFIQ', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAMMAD.TAUFIQ@SIG.ID'),
('6179', 'A.ARYA WIJAYA', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'AARYA.WIJAYA@SIG.ID'),
('6180', 'AMAR MARUF', 'Dept. of Production Planning & Control', 'Unit of OHS', 'AMAR.MARUF@SIG.ID'),
('6181', 'ABDUL FATTAH NAWING', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'ABDUL.NAWING@SIG.ID'),
('6182', 'A.RAHMAN JAYA, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 1', 'ARAHMAN.JAYA@SIG.ID'),
('6183', 'MUHAMMAD IMRAN AZIS, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHAMMAD.AZIS@SIG.ID'),
('6184', 'NUR IRVANSYAH', 'Dept. of Mining & Power Plant', '', 'NUR.IRVANSYAH@SIG.ID'),
('6185', 'NAWIR NATSIR', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'NAWIR.NATSIR@SIG.ID'),
('6186', 'WAHYUDIN YUSUF, S.I.Kom', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'WAHYUDIN.YUSUF@SIG.ID'),
('6187', 'EKO UTOMO SRIANTO P.', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'EKO.SRIANTO@SIG.ID'),
('6188', 'HASBI SYAMSUDDIN, S.KM.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'HASBI.SYAMSUDDIN@SIG.ID'),
('6189', 'AMRAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AMRAN.6189@SIG.ID'),
('6190', 'AFANDY M.', 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'AFANDY.M@SIG.ID'),
('6191', 'SYAMSUL ARIF', 'Department of Treasury', 'Unit of Commercial Finance 1', 'SYAMSUL.ARIF@SIG.ID'),
('6192', 'RAKHMAT HIDAYAT', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'RAKHMAT.HIDAYAT@SIG.ID'),
('6193', 'SUPRIADI', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'SUPRIADI.6193@SIG.ID'),
('6194', 'MUHAJIR K.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAJIR.K@SIG.ID'),
('6195', 'MUHAMMAD FAISAL', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MUHAMMAD.FAISAL@SIG.ID'),
('6196', 'ISMAIL IBRAHIM', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'ISMAIL.IBRAHIM@SIG.ID'),
('6197', 'AMRIL AMIRUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'AMRIL.AMIRUDDIN@SIG.ID'),
('6198', 'JASMAN', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'JASMAN.6198@SIG.ID'),
('6199', 'KHAERIL ILYAS, SE, M.Ak', 'Department of Finance & Accounting', 'Unit of Accounting', 'KHAERIL.ILYAS@SIG.ID'),
('6200', 'MUHAMMAD AGUS, SE.', 'Department of Finance & Accounting', 'Unit of Accounting', 'MUHAMMAD.AGUS@SIG.ID'),
('6201', 'AGUS MASSERE', 'Dept. of Production Planning & Control', 'Unit of Production Support', 'AGUS.MASSERE@SIG.ID'),
('6202', 'AKMAL. S.M.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'AKMAL.6202@SIG.ID'),
('6203', 'DICKY DARMAWAN', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'DICKY.DARMAWAN@SIG.ID'),
('6204', 'ASRIADI K.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ASRIADI.K@SIG.ID'),
('6205', 'NESTOR CATIS JR., ST.', 'Dept. of Sales', 'Unit of Outbound Logistic', 'NESTOR.CATIS@SIG.ID'),
('6206', 'ADE SANJAYA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ADE.SANJAYA@SIG.ID'),
('6207', 'M.SEPTIAN RAHMAT J.', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'MSEPTIAN.RAHMAT@SIG.ID'),
('6208', 'MUH.HASBI AFSANI SY.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'MUHHASBI.AFSANI@SIG.ID'),
('6209', 'RIZAL TAWANI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'RIZAL.TAWANI@SIG.ID'),
('6210', 'WAHYUDIN, SE.', 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'WAHYUDIN.6210@SIG.ID'),
('6211', 'SHAITHO DEMSI AMPING', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'SHAITO.AMPING@SIG.ID'),
('6212', 'WILLIAM LOLOALLO', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'WILLIAM.LOLOALLO@SIG.ID'),
('6213', 'MUHAMMAD ANWAR', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'MUHAMMAD.ANWAR@SIG.ID'),
('6215', 'WALIYADIN TAHIR', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'WALIYADIN.TAHIR@SIG.ID'),
('6216', 'AGUS', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'AGUS.6216@SIG.ID'),
('6217', 'MUH.RUSLAN HT.', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHRUSLAN.HT@SIG.ID'),
('6218', 'MUHAMMAD NUR', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHAMMAD.NUR6218@SIG.ID'),
('6219', 'ARHAM RAFIQ, SE.', 'Department of Strategic Procurement II', 'Unit of Strategic Procurement Energy', 'ARHAM.RAFIQ@SIG.ID'),
('6220', 'ASWAR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'ASWAR@SIG.ID'),
('6221', 'ALBERTUS NOEL PASALINA', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ALBERTUS.PASALINA@SIG.ID'),
('6222', 'MUHAMMAD IQBAL', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'MUHAMMAD.IQBAL6222@SIG.ID'),
('6223', 'MUHAMMAD NASAR', 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'MUHAMMAD.NASAR@SIG.ID'),
('6224', 'ARMAN DANI UNTUNG', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'ARMAN.UNTUNG@SIG.ID'),
('6225', 'AQMAL KUSUMAH', 'Dept. of Market Planning & Development', 'Unit of Pricing & Promotion', 'AQMAL.KUSUMAH@SIG.ID'),
('6226', 'ALIM WAHYU', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of CAPEX Management', 'ALIM.WAHYU@SIG.ID'),
('6227', 'ISMAIL S.', 'Department of Inventory Management', 'Unit of Central Spare Part Management', 'ISMAIL.S@SIG.ID'),
('6228', 'ALI AKBAR', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'ALI.AKBAR6228@SIG.ID'),
('6229', 'MUHAMMAD SUBAIR', 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'MUHAMMAD.SUBAIR@SIG.ID'),
('6230', 'MUHAMMAD RIZAL', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'MUHAMMAD.RIZAL6230@SIG.ID'),
('6231', 'ANGGI SULISTYO', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ANGGI.SULISTYO@SIG.ID'),
('6232', 'RESKI KARIM', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'RESKI.KARIM@SIG.ID'),
('6233', 'ANDI SUPRIADI', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'ANDI.SUPRIADI@SIG.ID'),
('6234', 'OTTO MARIO, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'OTTO.MARIO@SIG.ID'),
('6235', 'ZULFAHRI', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'ZULFAHRI@SIG.ID'),
('6236', 'PRAJA ACHMAD ALKASAT', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'PRAJA.ALKASAT@SIG.ID'),
('6237', 'AHMAD IKRAM DJAYA, SE.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'AHMAD.DJAYA@SIG.ID'),
('6238', 'ABDUL KADIR', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ABDUL.KADIR6238@SIG.ID'),
('6239', 'RUDINI', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'RUDINI@SIG.ID'),
('6240', 'ANDI SURIANTO', 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'ANDI.SURIANTO@SIG.ID'),
('6241', 'FIAM REZKA RAMADHAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'FIAM.RAMADHAN@SIG.ID'),
('6242', 'HASRIADI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'HASRIADI.6242@SIG.ID'),
('6243', 'ZAINUDDIN', 'Dept. of Sales', 'Unit of Sales Sulawesi 2', 'ZAINUDDIN.6243@SIG.ID'),
('6244', 'SAEPUL, SE.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of CAPEX Management', 'SAEPUL@SIG.ID'),
('6245', 'SUPARDI', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'SUPARDI.6245@SIG.ID'),
('6246', 'INCE AZHAR BASIR, S.M', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'INCE.BASIR@SIG.ID'),
('6247', 'IRWAN', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'IRWAN.6247@SIG.ID'),
('6249', 'ABDUL RAHMAN, SE.', 'Dept. of Market Planning & Development', 'Unit of Pricing & Promotion', 'ABDUL.RAHMAN6249@SIG.ID'),
('6250', 'ANDI MAPPANYOMPA PK.', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'ANDI.MAPPANYOMPA@SIG.ID'),
('6251', 'JUSMEIDI MUHTAR', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'JUSMEIDI.MUHTAR@SIG.ID'),
('6252', 'REZKY KUMBARA BASO', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'REZKY.BASO@SIG.ID'),
('6253', 'ROBBY RINALDY RONY', 'Department of Export Sales', 'Unit of Regional Sales Export', 'ROBBY.RONY@SIG.ID'),
('6254', 'INDRA MAULANA', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'INDRA.MAULANA@SIG.ID'),
('6255', 'KURNIASARI', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'KURNIASARI@SIG.ID'),
('6256', 'SAFRI', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Elins Maintenance', 'SAFRI.6256@SIG.ID'),
('6257', 'BAHARUDDIN', 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'BAHARUDDIN.6257@SIG.ID'),
('6258', 'ARFANDY ARIFIN', 'Dept. of Market Planning & Development', 'Unit of Sales Planning & Evaluation', 'ARFANDY.ARIFIN@SIG.ID'),
('6259', 'UMAR', 'Department of Operational Procurement', 'Unit of Goods Procurement 2', 'UMAR.6259@SIG.ID'),
('6260', 'YUNI ASTINA', 'Department of Finance & Accounting', 'Unit of Finance', 'YUNI.ASTINA@SIG.ID'),
('6261', 'MUH.RIFQI SANUDDIN, SE.', 'Department of Finance & Accounting', 'Unit of Finance', 'MUHRIFQI.SANUDDIN@SIG.ID'),
('6262', 'WAHYUDI', 'Dept. of Clinker & Cement Production', 'Unit of Packing Plant 2', 'WAHYUDI.6262@SIG.ID'),
('6263', 'RONIANSYAH MALINGGI, ST.', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'RONIANSYAH.MALINGGI@SIG.ID'),
('6264', 'JUMAING', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'JUMAING@SIG.ID'),
('6265', 'NUR IHLAS YUSUF', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'NUR.YUSUF@SIG.ID'),
('6266', 'FIQIH KARTIKA PS., SE.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'FIQIH.KARTIKA@SIG.ID'),
('6267', 'MUHAMMAD SYAHRUL M.', 'Dept. of Communication, Legal & GA', 'Unit of TJSL', 'MUHAMMAD.SYAHRUL@SIG.ID'),
('6268', 'MUH.SYUKRI, SE.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'MUHSYUKRI@SIG.ID'),
('6269', 'MUH.SAIFULLAH, SE.', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'MUHSAIFULLAH@SIG.ID'),
('6270', 'UMAR, SE., MM.', 'Dept. of Market Planning & Development', 'Unit of Sales Planning & Evaluation', 'UMAR.6270@SIG.ID'),
('6271', 'HAJAR ASWAR', 'Dept. of Maintenance', 'Unit of Elins Maintenance 1', 'HAJAR.ASWAR@SIG.ID'),
('6273', 'WAHYUDI', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'WAHYUDI.6273@SIG.ID'),
('6274', 'IRIANTO', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'IRIANTO.6274@SIG.ID'),
('6275', 'IWAN HN.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'IWAN.HN@SIG.ID'),
('6276', 'SONY DJANUARDI', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'SONY.DJANUARDI@SIG.ID'),
('6277', 'ARIF SURAHMAN', 'Dept. of Mining & Power Plant', 'Unit of Power Distribution', 'ARIF.SURAHMAN@SIG.ID'),
('6279', 'MUHAMMAD IQBAL', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'MUHAMMAD.IQBAL6279@SIG.ID'),
('7476', 'AHMAD GHAZALI BASIR, DR.', 'Department of Human Capital & GRC', 'Unit of STMC Management', 'AHMAD.BASIR@SIG.ID'),
('7631', 'MUHAMMAD SIDDIQ RAMADHAN, SE.', 'Department of Financial Plan & Analysis', '', 'SIDDIQ.RAMADHAN@SIG.ID'),
('7632', 'HIKMANIA AYU FEBRIANTI, S.Psi.', 'Department of Human Capital & GRC', 'Unit of HC Operational', 'HIKMANIA.AYU@SIG.ID'),
('7633', 'MISNAWATI, SE.', 'Department of Finance & Accounting', 'Unit of Accounting', 'MISNAWATI@SIG.ID'),
('7634', 'SURIYANI, S.Ak.', 'Department of Treasury', 'Unit of AR/AP Management & Liquidity', 'SURIYANI@SIG.ID'),
('7635', 'MUHAMMAD FATWATUL HAQ, S. Tr. Ak.', 'Department of Finance & Accounting', 'Unit of Finance', 'MUH.FATWATUL@SIG.ID'),
('7636', 'IBNU SYAHID SIRA HAQ, SE.', 'Department of Financial Plan & Analysis', '', 'IBNU.SIRA@SIG.ID'),
('7637', 'MUH.FACHREZA NUGRAHA, SE.', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'FACHREZA.NUGRAHA@SIG.ID'),
('7700', 'HASAN BASRI, S.Kom.', 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'HASAN.BASRI@SIG.ID'),
('7701', 'RIAN HASIDI', 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'ryan.hasidi@sig.id'),
('7880', 'SUYATNO', 'Dept. of Sales', 'Unit of Sales Senior Officer', 'suyatno.sbi@sig.id'),
('7910', 'DARWIN LIWIDJAYA', 'Dept. of Sales', 'Unit of Sales Sulawesi 1', 'darwin.liwidjaya@sig.id'),
('7918', 'ELVERA MELIANA FODJU', 'Dept. of Sales', 'Unit of Sales East Indonesia', 'elvera.fodju@sig.id'),
('8100', 'HAMKA', 'Dept. of Communication, Legal & GA', 'Unit of Security', 'HAMKA.8100@SIG.ID'),
('8180', 'ALIZA MADINA PUTRI, SH.', 'Dept. of Communication, Legal & GA', 'Unit of Legal', 'ALIZA.PUTRI@SIG.ID'),
('8181', 'AYU WINDI LESTARI, ST.', 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Maintenance Planning & Eval.', 'AYU.LESTARI@SIG.ID'),
('8264', 'A. MUHAMMAD ATTHARIQ, SE.', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'A.ATTHARIQ@SIG.ID'),
('8265', 'MAULANA MUHAMMAD B. BOSSA, ST.', 'Dept. of Maintenance', 'Unit of Elins Maintenance 2', 'MAULANA.BOSSA@SIG.ID'),
('8267', 'MUH. ZUHAL JAYA, ST.', 'Dept. of Mining & Power Plant', 'Unit of Mining', 'MUH.JAYA@SIG.ID'),
('8279', 'LOVELY OCTAVIOLENDY, SE.', 'Department of Finance & Accounting', 'Unit of Budgeting & Performance', 'LOVELY.OCTAVIOLENDY@SIG.ID'),
('8280', 'ZULKIFLI DWI SEPTIAN ARDIANSYAH, ST.', 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'ZULKIFLI.ARDIANSYAH@SIG.ID'),
('8281', 'DAVID LAMASALAS, ST.', 'Dept. of Maintenance', 'Unit of Machine Maintenance 2', 'DAVID.SALAS@SIG.ID'),
('8282', 'WENDY C. SIHOMBING L.T., ST.', 'Dept. of Production Planning & Control', 'Unit of Prod. Plan Eval. & Environmental', 'WENDY.SIHOMBING@SIG.ID'),
('8322', 'YUDI HARSONO', 'Dept. of Sales', 'Unit of Sales Senior Officer', 'yudi.harsono@sig.id'),
('8387', 'SURYANTO MANURUNG, S.KM.', 'Department of Human Capital & GRC', '', 'SURYANTO.MANURUNG@SIG.ID');

-- --------------------------------------------------------

--
-- Table structure for table `solvia_evaluation_aspect_groups`
--

CREATE TABLE `solvia_evaluation_aspect_groups` (
  `group_id` int(11) NOT NULL,
  `group_name` varchar(100) DEFAULT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `solvia_evaluation_aspect_items`
--

CREATE TABLE `solvia_evaluation_aspect_items` (
  `item_id` int(11) NOT NULL,
  `group_id` int(11) DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `solvia_reminders`
--

CREATE TABLE `solvia_reminders` (
  `reminder_id` int(11) NOT NULL,
  `no_lhaf` varchar(50) DEFAULT NULL,
  `observasi` text DEFAULT NULL,
  `sebab` text DEFAULT NULL,
  `akibat` text DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `no_rekomendasi` varchar(50) DEFAULT NULL,
  `rekomendasi` text DEFAULT NULL,
  `tanggapan` text DEFAULT NULL,
  `tindak_lanjut` text DEFAULT NULL,
  `target` date DEFAULT NULL,
  `pic_sap` varchar(50) DEFAULT NULL,
  `name_pers` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  `keterangan_status` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reminder_frequency` enum('none','daily','weekly','monthly') DEFAULT 'none',
  `start_date` date DEFAULT NULL,
  `last_reminded_at` date DEFAULT NULL,
  `realisasi_selesai` date DEFAULT NULL,
  `dept1PIC` varchar(100) DEFAULT NULL,
  `biro2PIC` varchar(100) DEFAULT NULL,
  `unit_name` enum('Akuntansi & Keuangan','Komersial & Tata Kelola','Sistem Manajemen & Lingkungan','Teknik & Operasi') DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `solvia_reminders`
--

INSERT INTO `solvia_reminders` (`reminder_id`, `no_lhaf`, `observasi`, `sebab`, `akibat`, `keterangan`, `no_rekomendasi`, `rekomendasi`, `tanggapan`, `tindak_lanjut`, `target`, `pic_sap`, `name_pers`, `email`, `status`, `keterangan_status`, `created_at`, `reminder_frequency`, `start_date`, `last_reminded_at`, `realisasi_selesai`, `dept1PIC`, `biro2PIC`, `unit_name`, `user_id`) VALUES
(149, 'LHA001', 'Laporan penjualan bulanan belum dikompilasi tepat waktu', 'Keterlambatan input dari beberapa unit', 'Keputusan manajemen terhambat', 'Perlu peningkatan koordinasi antar divisi', 'RKM001', 'Menerapkan jadwal tetap untuk laporan', 'Akan dibuat mekanisme reminder', 'Membuat kalender pelaporan digital', '2025-08-27', '1211', 'TAUFAN MAULANA, ST.', 'taufan.maulana@sig.id', 'Open (BJT)', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Dept. of Sales', 'Unit of Sales Senior Officer', 'Akuntansi & Keuangan', 15),
(150, 'LHA002', 'Proses validasi data penjualan tidak seragam antar cabang', 'Ketiadaan standar validasi', 'Penyajian data berpotensi salah', 'Perlu penyamaan prosedur validasi data', 'RKM002', 'Menyusun SOP validasi data penjualan', 'Telah disosialisasikan ke cabang', 'Menyiapkan pelatihan validasi data', '2025-09-03', '1794', 'FAJAR HENDRA RAHAYU', 'fajar.hendra@sig.id', 'BSC (JT)', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Dept. of Sales', 'Unit of Sales Senior Officer', 'Akuntansi & Keuangan', 15),
(151, 'LHA003', 'Mesin produksi clinker mengalami downtime tidak terjadwal', 'Perawatan preventif tidak optimal', 'Produksi menurun dan biaya meningkat', 'Diperlukan perencanaan perawatan lebih baik', 'RKM003', 'Meningkatkan jadwal preventive maintenance', 'Tim maintenance siap menindaklanjuti', 'Menambah checklist harian mesin', '2025-09-10', '4318', 'LA SIDUDU', 'LA.SIDUDU@SIG.ID', 'Revoke', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'Akuntansi & Keuangan', 15),
(152, 'LHA004', 'Hasil inspeksi produksi belum terdokumentasi lengkap', 'Kelalaian pencatatan oleh petugas', 'Data historis sulit ditelusuri', 'Perlu penguatan sistem dokumentasi', 'RKM004', 'Menggunakan sistem e-inspeksi terintegrasi', 'Dalam tahap uji coba aplikasi baru', 'Memberikan pelatihan pencatatan digital', '2025-09-17', '4329', 'NURDIN W.', 'NURDIN.W@SIG.ID', 'Open (BT)', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'Akuntansi & Keuangan', 15),
(153, 'LHA005', 'Monitoring proyek pemeliharaan tidak lengkap', 'Kurangnya supervisi lapangan', 'Potensi keterlambatan proyek', 'Perlu peningkatan kontrol progress proyek', 'RKM005', 'Menerapkan dashboard monitoring proyek', 'Manajemen menyetujui penerapan sistem', 'Implementasi dashboard dimulai bulan depan', '2025-09-24', '4338', 'NURDIN.P', 'NURDIN.P4338@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'Akuntansi & Keuangan', 15),
(154, 'LHA006', 'Evaluasi kinerja karyawan belum diperbarui sesuai jadwal', 'Terbatasnya tenaga HR dalam proses evaluasi', 'Penentuan reward/punishment tertunda', 'Perlu alokasi SDM tambahan untuk HR', 'RKM006', 'Menambah tenaga HR untuk evaluasi', 'Telah diusulkan ke manajemen', 'Menyusun rencana evaluasi kinerja bulanan', '2025-10-01', '4349', 'M.ARSYAD.D', 'M.ARSYAD4349@SIG.ID', 'Closed', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Department of Human Capital & GRC', 'Unit of STMC Management', 'Akuntansi & Keuangan', 15),
(155, 'LHA007', 'Dokumen legal belum diperbarui sesuai regulasi terbaru', 'Keterlambatan update dari pihak legal', 'Resiko sanksi hukum meningkat', 'Perlu percepatan update regulasi', 'RKM007', 'Melakukan audit kepatuhan legal', 'Akan ditindaklanjuti bersama tim hukum', 'Menyusun daftar dokumen legal prioritas', '2025-10-08', '4350', 'ATTAS RIDWAN', 'ATTAS.RIDWAN@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:36:21', 'none', NULL, NULL, NULL, 'Dept. of Communication, Legal & GA', 'Unit of Communication & Secretariate', 'Akuntansi & Keuangan', 15),
(156, 'LHA008', 'Proses penggilingan clinker mengalami keterlambatan', 'Kendala teknis pada mesin penggilingan', 'Target produksi terganggu', 'Perlu pengecekan berkala mesin', 'RKM008', 'Menambah jadwal maintenance bulanan', 'Tim siap melakukan perbaikan', 'Membuat SOP pengecekan rutin', '2025-10-15', '4351', 'ARIFIN.R', 'ARIFIN.R@SIG.ID', 'Open (BT)', '', '2025-08-26 07:39:53', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'Sistem Manajemen & Lingkungan', 23),
(157, 'LHA009', 'Laporan inspeksi produksi tidak lengkap', 'Kurang teliti saat pencatatan', 'Laporan audit menjadi tidak valid', 'Butuh peningkatan ketelitian', 'RKM009', 'Menggunakan form inspeksi digital', 'Tim setuju migrasi sistem', 'Mengadakan pelatihan aplikasi inspeksi', '2025-10-22', '4395', 'SAHAR.T', 'SAHAR.T@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:39:53', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 1', 'Sistem Manajemen & Lingkungan', 23),
(158, 'LHA010', 'Data OHS belum diperbarui sesuai standar', 'Keterlambatan update dari unit OHS', 'Laporan keselamatan tidak akurat', 'Harus ada reminder update data', 'RKM010', 'Menetapkan PIC khusus update OHS', 'Disetujui bagian kontrol', 'Implementasi reminder otomatis', '2025-10-29', '4405', 'ILHAM', 'ILHAM.4405@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:39:53', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of OHS', 'Sistem Manajemen & Lingkungan', 23),
(159, 'LHA011', 'Monitoring kegiatan tambang belum sesuai prosedur', 'Kurangnya kontrol lapangan', 'Resiko operasional meningkat', 'Harus ada sistem pengawasan tambahan', 'RKM011', 'Membentuk tim audit lapangan', 'Disetujui oleh manajemen', 'Menambah laporan harian tambang', '2025-11-05', '4408', 'BASRI.G', 'BASRI.G@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:39:53', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Mining', 'Sistem Manajemen & Lingkungan', 23),
(160, 'LHA012', 'Inventaris aset tidak diperbarui secara berkala', 'Human error dalam pendataan', 'Data aset tidak sinkron', 'Harus dilakukan pembaruan database', 'RKM012', 'Menerapkan aplikasi inventaris aset', 'Telah diuji coba di beberapa unit', 'Implementasi penuh awal bulan depan', '2025-11-12', '4422', 'ALIMUDDIN', 'ALIMUDDIN.4422@SIG.ID', 'Closed', '', '2025-08-26 07:39:53', 'none', NULL, NULL, NULL, 'Dept. of Communication, Legal & GA', 'Unit of General Facility & Asset', 'Sistem Manajemen & Lingkungan', 23),
(161, 'LHA018', 'Hasil uji mutu semen tidak terdokumentasi lengkap', 'Prosedur dokumentasi tidak diikuti', 'Kesulitan verifikasi kualitas', 'Perlu sistem pencatatan digital', 'RKM018', 'Penerapan e-document control', 'Disetujui QC', 'Implementasi aplikasi pencatatan mutu', '2025-11-25', '4423', 'JUDDIN C.', 'JUDDIN.C@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'Teknik & Operasi', 27),
(162, 'LHA019', 'Jadwal pemeliharaan port tidak konsisten', 'Koordinasi antar tim kurang baik', 'Keterlambatan bongkar muat kapal', 'Perlu sistem penjadwalan terintegrasi', 'RKM019', 'Integrasi jadwal port ke ERP', 'Disetujui manajemen', 'Input data ke ERP sedang berjalan', '2025-11-27', '4437', 'JAMALUDDIN', 'JAMALUDDIN.4437@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Port Operation & Maintenance', 'Teknik & Operasi', 27),
(163, 'LHA020', 'Workshop kurang memiliki sparepart cadangan', 'Perencanaan stok kurang baik', 'Perbaikan mesin tertunda', 'Perlu stok minimal sparepart kritis', 'RKM020', 'Pembuatan daftar sparepart wajib tersedia', 'Disetujui tim workshop', 'Menyiapkan gudang kecil untuk sparepart', '2025-12-02', '4438', 'AMRANI', 'AMRANI@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'Teknik & Operasi', 27),
(164, 'LHA021', 'Audit OHS menemukan APD kadaluarsa', 'Pengawasan logistik APD kurang', 'Keselamatan kerja berkurang', 'Perlu sistem peringatan kadaluarsa', 'RKM021', 'Menambahkan reminder APD di sistem SAP', 'Disetujui HSE', 'Update modul SAP OHS', '2025-12-06', '4442', 'MUHAMMAD SAHIR', 'MUHAMMAD.SAHIR@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of OHS', 'Teknik & Operasi', 27),
(165, 'LHA022', 'Proses surat menyurat tidak terdigitalisasi', 'Masih dominan manual', 'Lambatnya disposisi surat', 'Perlu sistem e-office', 'RKM022', 'Penerapan aplikasi e-office', 'Disetujui GA', 'Training pengguna tahap awal', '2025-12-08', '4448', 'DANO', 'DANO@SIG.ID', 'Closed', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Communication Legal & GA', 'Unit of Communication & Secretariate', 'Teknik & Operasi', 27),
(166, 'LHA023', 'Penumpukan material baku di yard', 'Distribusi material tidak sesuai rencana', 'Keterlambatan produksi', 'Harus ada pengawasan distribusi material', 'RKM023', 'Integrasi data supply chain', 'Disetujui Mining Dept', 'Pembuatan dashboard SCM', '2025-12-11', '4453', 'ABD.HARIS', 'ABD.HARIS4453@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'Teknik & Operasi', 27),
(167, 'LHA024', 'Beberapa data QC tidak sinkron dengan laporan bulanan', 'Kelalaian input data', 'Analisa mutu tidak akurat', 'Harus ada validasi data otomatis', 'RKM024', 'Menerapkan validasi ganda di sistem laporan', 'Disetujui QC', 'Update sistem laporan mutu', '2025-12-14', '4464', 'ABD.RAHMAN.D', 'ABD.RAHMAN4464@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'Teknik & Operasi', 27),
(168, 'LHA025', 'Workshop tidak memiliki SOP terbaru', 'Revisi SOP belum disosialisasikan', 'Operator bekerja tanpa panduan jelas', 'Risiko kesalahan kerja meningkat', 'RKM025', 'Distribusi SOP terbaru ke semua workshop', 'Disetujui tim workshop', 'Sosialisasi SOP baru', '2025-12-16', '4475', 'SUKRIADI TOLA', 'SUKRIADI.TOLA@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Project Mngmnt & Maint. Support', 'Unit of Workshop & Design', 'Teknik & Operasi', 27),
(169, 'LHA026', 'Inspeksi tambang tidak sesuai jadwal', 'Tim inspeksi kekurangan personel', 'Risiko bahaya tambang meningkat', 'Harus ada penambahan tim inspeksi', 'RKM026', 'Menambah personel inspeksi tambang', 'Disetujui mining management', 'Rekrutmen sedang berlangsung', '2025-12-19', '4488', 'RACHMAD', 'RACHMAD@SIG.ID', 'Open (BT)', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Mining', 'Teknik & Operasi', 27),
(170, 'LHA027', 'QC Lab kekurangan peralatan kalibrasi', 'Anggaran pengadaan tertunda', 'Hasil pengujian berpotensi tidak akurat', 'Harus ada prioritas anggaran', 'RKM027', 'Percepatan pengadaan alat kalibrasi', 'Disetujui Finance', 'Proses pengadaan dimajukan', '2025-12-22', '4491', 'AMIRUDDIN', 'AMIRUDDIN.SIRE@SIG.ID', 'Closed', '', '2025-08-26 07:41:48', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of Quality Control', 'Teknik & Operasi', 27),
(171, 'LHA028', 'Catatan pemeliharaan turbin tidak lengkap', 'Petugas tidak konsisten input data', 'Kesulitan analisis performa turbin', 'Perlu sistem pencatatan digital', 'RKM028', 'Otomasi catatan pemeliharaan di SAP', 'Disetujui Power Plant', 'Implementasi form digital', '2025-12-24', '4498', 'BASRI.N', 'BASRI.N@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'Sistem Manajemen & Lingkungan', 22),
(172, 'LHA029', 'Distribusi material ke Raw Mill tidak merata', 'Koordinasi kurang antara unit', 'Raw Mill sering kehabisan material', 'Perlu dashboard distribusi material', 'RKM029', 'Integrasi monitoring supply ke ERP', 'Disetujui Mining Dept', 'Pembuatan modul distribusi ERP', '2025-12-27', '4502', 'ISMAIL', 'ISMAIL.4522@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Raw Material Management', 'Sistem Manajemen & Lingkungan', 22),
(173, 'LHA030', 'Simulasi tanggap darurat tidak rutin dilakukan', 'Tim OHS tidak update jadwal', 'Risiko respon lambat saat insiden', 'Perlu reminder otomatis di sistem OHS', 'RKM030', 'Reminder jadwal simulasi di aplikasi OHS', 'Disetujui HSE', 'Integrasi reminder ke SAP', '2025-12-29', '4509', 'MATHIUS.M', 'MATHIUS.M@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of OHS', 'Sistem Manajemen & Lingkungan', 22),
(174, 'LHA031', 'Proses distribusi semen ke kapal terlambat', 'Koordinasi port kurang baik', 'Kapal sering menunggu lama', 'Perlu SOP distribusi semen terbaru', 'RKM031', 'Penyusunan SOP distribusi semen', 'Disetujui Sales Dept', 'Sosialisasi SOP baru ke port', '2026-01-02', '4514', 'SAHARUDDIN', 'SAHARUDDIN.M@SIG.ID', 'Open (BT)', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Sales', 'Unit of Outbound Logistic', 'Sistem Manajemen & Lingkungan', 22),
(175, 'LHA032', 'Inspeksi area tambang tidak terdokumentasi', 'Form inspeksi manual tidak disimpan', 'Data potensi bahaya hilang', 'Perlu aplikasi digital inspeksi', 'RKM032', 'Penerapan e-inspection untuk tambang', 'Disetujui Mining Dept', 'Pengadaan aplikasi e-inspection', '2026-01-05', '4520', 'SAHARUDDIN', 'SAHARUDDIN.4548@SIG.ID', 'Closed', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Mining', 'Sistem Manajemen & Lingkungan', 22),
(176, 'LHA033', 'Informasi resmi tidak tersampaikan cepat ke karyawan', 'Proses komunikasi masih manual', 'Informasi kebijakan terlambat diterima', 'Perlu sistem komunikasi digital', 'RKM033', 'Penggunaan aplikasi komunikasi internal', 'Disetujui GA', 'Implementasi aplikasi chat internal', '2026-01-08', '4527', 'ABD.HAKIM', 'ABD.HAKIM@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Communication Legal & GA', 'Unit of Communication & Secretariat', 'Sistem Manajemen & Lingkungan', 22),
(177, 'LHA034', 'Beberapa APD tidak tercatat dalam sistem', 'Tim OHS tidak update data', 'Keselamatan kerja berkurang', 'Perlu update data APD otomatis', 'RKM034', 'Integrasi APD ke SAP OHS', 'Disetujui HSE', 'Update SAP sedang berlangsung', '2026-01-11', '4532', 'M.TAHA', 'M.TAHA4553@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of OHS', 'Sistem Manajemen & Lingkungan', 22),
(178, 'LHA035', 'Mesin cement mill sering breakdown', 'Preventive maintenance tidak berjalan baik', 'Produksi semen sering terganggu', 'Perlu penjadwalan preventive maintenance', 'RKM035', 'Optimasi jadwal preventive maintenance di SAP', 'Disetujui Production Dept', 'Update jadwal PM di SAP', '2026-01-14', '4538', 'RUSLI.S', 'RUSLI.S@SIG.ID', 'Closed', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'Sistem Manajemen & Lingkungan', 22),
(179, 'LHA036', 'Pencatatan keluar-masuk barang gudang tidak realtime', 'Input manual menyebabkan delay', 'Data stok sering tidak akurat', 'Perlu barcode system di gudang', 'RKM036', 'Penerapan barcode system di warehouse', 'Disetujui Warehouse', 'Implementasi barcode scanner', '2026-01-18', '4541', 'KAMARUDDIN', 'KAMARUDDIN.4581@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:43:36', 'none', NULL, NULL, NULL, 'Dept. of Warehouse', 'Unit of Warehouse', 'Sistem Manajemen & Lingkungan', 22),
(180, 'LHA037', 'Catatan inspeksi keselamatan tidak konsisten', 'Form manual tidak selalu diisi', 'Data OHS tidak lengkap', 'Perlu audit digital', 'RKM037', 'Penerapan form inspeksi digital', 'Disetujui OHS', 'Implementasi aplikasi inspeksi', '2026-01-20', '4586', 'ARSYAD JAYA SE.', 'ARSYAD.JAYA@SIG.ID', 'Open (BT)', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of OHS', 'Komersial & Tata Kelola', 19),
(181, 'LHA038', 'Mesin utility sering overheat', 'Jadwal maintenance tidak sesuai', 'Risiko kerusakan mesin meningkat', 'Butuh engineering review', 'RKM038', 'Optimasi jadwal maintenance utility', 'Disetujui Engineering', 'Penyesuaian jadwal preventive', '2026-01-22', '4587', 'PALIMBONG TANDIGAU', 'PALIMBONG.TANDIGAU@SIG.ID', 'Closed', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dep. of Project Mngmnt & Maint. Support', 'Unit of Engineering', 'Komersial & Tata Kelola', 19),
(182, 'LHA039', 'Data K3 tidak realtime', 'Operator tidak update di SAP', 'Monitoring OHS terlambat', 'Perlu integrasi sensor', 'RKM039', 'Integrasi sensor OHS ke SAP', 'Disetujui OHS Dept', 'Instalasi sensor monitoring', '2026-01-25', '4592', 'SYAMSUL BAHRI', 'SYAMSUL.BAHRI4592@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dept. of Production Planning & Control', 'Unit of OHS', 'Komersial & Tata Kelola', 19),
(183, 'LHA040', 'Peralatan fasilitas umum sering tidak terawat', 'Koordinasi antar unit lemah', 'Asset cepat rusak', 'Perlu penanggung jawab fasilitas', 'RKM040', 'Penetapan PIC fasilitas umum', 'Disetujui GA Dept', 'Pengangkatan PIC tiap area', '2026-01-28', '4593', 'RAHMATIAH', 'RAHMATIAH@SIG.ID', 'Open (BJT)', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dept. of Communication legal & GA', 'Unit of General Facility & Asset', 'Komersial & Tata Kelola', 19),
(184, 'LHA041', 'Pencatatan keluar-masuk barang lambat', 'Sistem gudang manual', 'Data inventory tidak akurat', 'Perlu sistem barcode', 'RKM041', 'Implementasi barcode gudang', 'Disetujui Warehouse', 'Pengadaan scanner barcode', '2026-01-30', '4594', 'ABD.WAHIDUL KAHAR', 'ABD.KAHAR@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dept. of Warehouse', 'Unit of Warehouse', 'Komersial & Tata Kelola', 19),
(185, 'LHA042', 'Program inovasi karyawan belum berjalan baik', 'Sosialisasi masih kurang', 'Ide karyawan tidak tersalurkan', 'Perlu aplikasi ide digital', 'RKM042', 'Pembuatan aplikasi ide inovasi', 'Disetujui HC & GRC', 'Implementasi platform CLD', '2026-02-02', '4598', 'TUTI HARIYANI', 'TUTI.HARIYANI@SIG.ID', 'Open (BT)', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Department of Human Capital & GRC', 'Unit of CLD & Innovation', 'Komersial & Tata Kelola', 19),
(186, 'LHA043', 'Cement mill downtime meningkat', 'PM tidak optimal', 'Produksi semen turun', 'Perlu analisis root cause', 'RKM043', 'Analisis RCA cement mill', 'Disetujui Production Dept', 'Pelaksanaan RCA dengan tim teknis', '2026-02-05', '4601', 'HARIS', 'HARIS@SIG.ID', 'Closed', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'Komersial & Tata Kelola', 19),
(187, 'LHA044', 'Laporan fasilitas kantor sering terlambat', 'Laporan manual via kertas', 'Manajemen sulit ambil keputusan cepat', 'Perlu digitalisasi laporan', 'RKM044', 'Digitalisasi laporan fasilitas', 'Disetujui GA', 'Implementasi aplikasi pelaporan', '2026-02-07', '4602', 'MALLARANGAN USMAN', 'MALLARANGAN.USMAN@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:47:55', 'none', NULL, NULL, NULL, 'Dept. of Communication legal & GA', 'Unit of General Facility & Asset', 'Komersial & Tata Kelola', 19),
(188, 'LHA045', 'Distribusi semen ke pelanggan sering terlambat', 'Koordinasi outbound logistic kurang', 'Customer complain meningkat', 'Perlu sistem tracking pengiriman', 'RKM045', 'Implementasi sistem tracking logistik', 'Disetujui Sales', 'Integrasi GPS & SAP', '2026-02-10', '4814', 'HASRAN HABE', 'HASRAN.HABE@SIG.ID', 'Open (BT)', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Sales', 'Unit of Outbound Logistic', 'Sistem Manajemen & Lingkungan', 24),
(189, 'LHA046', 'Monitoring proyek tidak sesuai timeline', 'Manajemen proyek manual', 'Proyek sering terlambat', 'Perlu software manajemen proyek', 'RKM046', 'Penerapan software project management', 'Disetujui Project Management', 'Penggunaan aplikasi digital PM', '2026-02-12', '4815', 'SAHARUDDIN', 'SAHARUDDIN.4815@SIG.ID', 'Closed', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Project Mngmnt & Maint. Support', 'Unit of Project Management', 'Sistem Manajemen & Lingkungan', 24),
(190, 'LHA047', 'PLTU internal sering boros bahan bakar', 'Pengendalian operasi kurang efisien', 'Biaya produksi meningkat', 'Butuh optimasi operasi PLTU', 'RKM047', 'Optimasi operasi Power Plant', 'Disetujui Mining & Power Plant', 'Pelatihan operator & kalibrasi alat', '2026-02-15', '4816', 'ADY YUSWANTORO', 'ADY.YUSWANTORO@SIG.ID', 'Open (BT)', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'Sistem Manajemen & Lingkungan', 24),
(191, 'LHA048', 'TPM (Total Productive Maintenance) belum optimal', 'Staff belum terlatih penuh', 'Kerusakan mesin berulang', 'Perlu training TPM', 'RKM048', 'Pelatihan TPM untuk staff', 'Disetujui Project Mngmnt & Maint. Support', 'Training intensif TPM', '2026-02-17', '4817', 'SAFRI MADJID', 'SAFRI.MADJID@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Project Mngmnt & Maint. Support', 'Staff of TPM', 'Sistem Manajemen & Lingkungan', 24),
(192, 'LHA049', 'Kualitas semen tidak konsisten', 'Parameter produksi tidak stabil', 'Customer complain meningkat', 'Butuh control kualitas ketat', 'RKM049', 'Pengetatan quality control semen', 'Disetujui Cement Production', 'Penambahan checkpoint QC', '2026-02-20', '4818', 'AMIRULLAH', 'AMIRULLAH.4818@SIG.ID', 'Closed', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Cement Production', 'Sistem Manajemen & Lingkungan', 24),
(193, 'LHA050', 'Pengiriman outbound logistic sering salah alamat', 'Pencatatan manual gudang', 'Distribusi tidak efisien', 'Perlu sistem digital delivery order', 'RKM050', 'Digitalisasi delivery order outbound', 'Disetujui Sales', 'Implementasi DO digital', '2026-02-22', '4819', 'ABD.RAHMAN', 'ABD.RAHMAN@SIG.ID', 'Open (BT)', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Sales', 'Unit of Outbound Logistic', 'Sistem Manajemen & Lingkungan', 24),
(194, 'LHA051', 'Jadwal maintenance tidak konsisten', 'Koordinasi reliability maintenance lemah', 'Mesin produksi sering breakdown', 'Perlu maintenance plan terintegrasi', 'RKM051', 'Penyusunan integrated maintenance plan', 'Disetujui Maintenance Dept', 'Penyusunan RCM plan', '2026-02-25', '4820', 'MUH.NAMRIN', 'MUH.NAMRIN@SIG.ID', 'BSU (BJT)', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'Sistem Manajemen & Lingkungan', 24),
(195, 'LHA052', 'Data reliabilitas mesin belum terdokumentasi baik', 'Pencatatan manual', 'Analisis reliability tidak akurat', 'Perlu digitalisasi data maintenance', 'RKM052', 'Digitalisasi data reliability maintenance', 'Disetujui Maintenance Dept', 'Pengembangan sistem database maintenance', '2026-02-27', '4821', 'MULYONO', 'MULYONO.4821@SIG.ID', 'Open (BT)', '', '2025-08-26 07:49:40', 'none', NULL, NULL, NULL, 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'Sistem Manajemen & Lingkungan', 24),
(196, 'LHA053', 'Stok batubara PLTU tidak stabil', 'Koordinasi unit mining kurang', 'Beban operasional PLTU meningkat', 'Perlu pengawasan stok', 'RKM053', 'Optimalisasi pengelolaan stok batubara', 'Disetujui Mining Dept', 'Pemantauan stok harian digital', '2026-03-02', '4873', 'BASRI', 'BASRI.4873@SIG.ID', 'Open (BT)', '', '2025-08-26 07:55:20', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Mining', 'Teknik & Operasi', 25),
(197, 'LHA054', 'Mesin Power Plant sering breakdown', 'Jadwal maintenance mesin tidak konsisten', 'Produksi listrik tidak stabil', 'Perlu maintenance terjadwal', 'RKM054', 'Maintenance preventif mesin Power Plant', 'Disetujui Mining & Power Plant', 'Implementasi preventive maintenance', '2026-03-05', '4874', 'MARKUS BUNGA SE.', 'MARKUS.BUNGA@SIG.ID', 'Closed', '', '2025-08-26 07:55:20', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Power Plant Machine Maint', 'Teknik & Operasi', 25),
(198, 'LHA055', 'Produksi klinker 2 sering tidak mencapai target', 'Proses produksi tidak terkontrol', 'Output menurun', 'Perlu pengawasan produksi', 'RKM055', 'Pengetatan kontrol klinker produksi 2', 'Disetujui Cement Production', 'Monitoring tambahan proses', '2026-03-07', '4875', 'AHMAD.H', 'AHMAD.H@SIG.ID', 'Open (BT)', '', '2025-08-26 07:55:20', 'none', NULL, NULL, NULL, 'Dept. of Clinker & Cement Production', 'Unit of Clinker Production 2', 'Teknik & Operasi', 25),
(199, 'LHA056', 'Efisiensi operasi Power Plant rendah', 'Operator belum terlatih penuh', 'Biaya bahan bakar meningkat', 'Butuh pelatihan operator', 'RKM056', 'Pelatihan operator Power Plant', 'Disetujui Mining & Power Plant', 'Training teknis operasi', '2026-03-10', '4876', 'AMINOLLAH AIDID', 'AMINOLLAH.AIDID@SIG.ID', 'Continuous Monitoring', '', '2025-08-26 07:55:20', 'none', NULL, NULL, NULL, 'Dept. of Mining & Power Plant', 'Unit of Power Plant Operation', 'Teknik & Operasi', 25),
(200, 'LHA057', 'Reliability mesin tidak terpantau', 'Data maintenance tidak lengkap', 'Kerusakan berulang', 'Perlu database reliability', 'RKM057', 'Digitalisasi reliability maintenance', 'Disetujui Maintenance Dept', 'Pengembangan database maintenance', '2026-03-12', '4877', 'ASKAR THALIB', 'ASKAR.THALIB@SIG.ID', 'Open (BT)', '', '2025-08-26 07:55:20', 'none', NULL, NULL, NULL, 'Dept. of Maintenance', 'Unit of Reliability Maintenance', 'Teknik & Operasi', 25),
(201, 'LHA058', 'Koordinasi PresDir Staff Pelsindo dengan unit kerja tidak optimal', 'Proses komunikasi tidak terstruktur', 'Keputusan strategis terlambat', 'Perlu sistem komunikasi formal', 'RKM058', 'Peningkatan koordinasi staff PresDir', 'Disetujui Manajemen', 'Implementasi rapat koordinasi rutin', '2026-03-15', '4878', 'ARDIANSYAH SE.', 'ARDIANSYAH@SIG.ID', 'Open (BT)', '', '2025-08-26 07:55:20', 'none', NULL, NULL, NULL, 'Staff of Pres Dir ( Pelsindo )', 'Staff of Pres Dir ( Pelsindo )', 'Teknik & Operasi', 25);

-- --------------------------------------------------------

--
-- Table structure for table `solvia_users`
--

CREATE TABLE `solvia_users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('kadep_audit','ka_unit','auditor','qa_audit_development') DEFAULT NULL,
  `unit_name` enum('Akuntansi & Keuangan','Komersial & Tata Kelola','Sistem Manajemen & Lingkungan','Teknik & Operasi') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `solvia_users`
--

INSERT INTO `solvia_users` (`user_id`, `username`, `password_hash`, `full_name`, `email`, `role`, `unit_name`) VALUES
(6, 'Ahmad', '$2y$10$VfZ6Bc3wW/cjdFlDGr/HeemJgNZcqnc17M.4bC6H8SWhcS8gYKdeK', 'Ahmad Dzaky', 'ahmad123@gmail.com', 'qa_audit_development', NULL),
(7, 'Abdul', '$2y$10$SD64mCvf2lbeuLsQoZYw0u9GPkqPm69cSE1z4vTxNBKAykgMjlNIy', 'Abdullah', 'abdul21@gmail.com', 'kadep_audit', NULL),
(8, 'Tika', '$2y$10$MDBVNHjVSP/x8Wv7b0AThuwKU9Qk9.eKLL7UKA8JanGg2m3UL0jBy', 'Dwi Mustika', 'tika12@gmail.com', 'auditor', ''),
(9, 'Akbar', '$2y$10$XVWRLfwpQIKefHM68AF8w.cHSRaW9Eg.iEZOWaWpHTu4qa0bMIdcO', 'Akbar Amir', 'akbaramir23@gmail.com', 'kadep_audit', NULL),
(11, 'Cici', '$2y$10$5O824cPXj6HHMGMPmmYVIeExEFdQEtuR6h/Tx.En1rz46l1WK/KCG', 'Cici Damayanti', 'cici123@gmail.com', 'auditor', 'Sistem Manajemen & Lingkungan'),
(12, 'Ulfa', '$2y$10$DApQaDweUgzUBwnGU2x5MuKL.mLROrlYnjK.HlHjGlJnKGSBo/22e', 'Ulfa Rifky', 'ulfarifky@gmail.com', 'ka_unit', 'Akuntansi & Keuangan'),
(13, 'Dian', '$2y$10$CgBdFgCePB5KMKrLHNSep.md8INxEX5GM7SO5.rD9gFSkPrAzv8Uu', 'Dian Fitriah', 'dianftrh@gmail.com', 'ka_unit', 'Sistem Manajemen & Lingkungan'),
(14, 'Ahmad Rizky Darajat', '$2y$10$MhIiuptLEZY6YjV/6hXknu3jZKoh2p4hLbIoiprACe3ucPO0HQl7a', 'Ahmad Rizky Darajat Tahir', 'ahmadrizkydt@aol.com', 'qa_audit_development', NULL),
(15, 'Suzan', '$2y$10$tn92E4rL7jKLuCMukBe4Xesfvq2jg.7yLGCHOEso2WyyHV6omxA26', 'Suzan Agustin Rewah', 'suzanagustin@gmail.com', 'ka_unit', 'Akuntansi & Keuangan'),
(16, 'Paisal', '$2y$10$44s2jhWH4i55TiYLtCgSyeo0RbpHShCrpR7qeFLfqXLEvI8gd0bka', 'Muhammad Paisal', 'muhpaisal@gmail.com', 'auditor', 'Akuntansi & Keuangan'),
(17, 'Dedi', '$2y$10$Mw6ixugWHMUJsGubzfoz9eC8.J0wQDHBJmBLZ34jCfuyr/Dl7RFsu', 'Dedi Miswar Mustafa', 'dedimiswar@gmail.com', 'auditor', 'Akuntansi & Keuangan'),
(18, 'Rizal', '$2y$10$ikChvaV8/tupDLi1isEWIeddK08r/XeQNQpfcFXouhSzf9rgnIOIG', 'Syamsul Rizal', 'syamsulrizal@gmail.com', 'ka_unit', 'Komersial & Tata Kelola'),
(19, 'Irsal', '$2y$10$hlzanh6Ku3qRt3oXD8ChFOlH6GHpQz0XOZ1M6KeJqMTEJemO7YJwC', 'A.Irsal Wahid', 'irsalwahid@gmail.com', 'auditor', 'Komersial & Tata Kelola'),
(20, 'Ahmad', '$2y$10$E3jzTVQzHm06mp67UIzD0e2OFPqQ2B0w9ZwoegoAX45/ffuZkco0C', 'Ahmad', 'ahmad@gmail.com', 'auditor', 'Komersial & Tata Kelola'),
(21, 'Ridwan', '$2y$10$g2MJZ7f.hrt5wzV5lPaJQeM4v9Bvrci74RXy5vYdR6BIzKZ9Jhs4m', 'Muh. Ridwan Belli', 'ridwanbelli@gmail.com', 'ka_unit', 'Sistem Manajemen & Lingkungan'),
(22, 'Marsani', '$2y$10$EuPpv47kc9ai44lmB1u7ve8InLkYrWzkqy999duPUGLTfA.m6OPk6', 'Marsani', 'marsani@gmail.com', 'auditor', 'Sistem Manajemen & Lingkungan'),
(23, 'Arman', '$2y$10$1rFtAELYZZpj2Czdge8FkOVWVi8Y1ewaZ7NeDA5cZft6C4OybSTJe', 'Arman S.', 'arman@gmail.com', 'auditor', 'Sistem Manajemen & Lingkungan'),
(24, 'Ismail', '$2y$10$PnYeCGMzTVZJUyFG51CwjOgF2Xf6BgMFO5c5xFvoMYaxnAS9vAvz6', 'H. Ismail', 'ismail@gmail.com', 'auditor', 'Sistem Manajemen & Lingkungan'),
(25, 'Chandra', '$2y$10$SD9j0odWjHzrrPNex5AKF.OgS5P1MyHFdYYoCmpJRn1W8crkNUnhW', 'Chandra Irawan Saleh', 'chandrairawan@gmail.com', 'ka_unit', 'Teknik & Operasi'),
(26, 'Amir', '$2y$10$Jd4TceYpqB/qO3jK2MLJ6e3xF8qXZ1rdEyS1mFXB3cfcESysMysPe', 'Muh. Amir', 'muhamir@gmail.com', 'auditor', 'Teknik & Operasi'),
(27, 'Sapriadi', '$2y$10$y85ylSK2Cld6j3NNc.O5kelWqC2sFA8eVSR0PXkHZsUFAuek1WGB2', 'Sapriadi', 'sapriadi@gmail.com', 'auditor', 'Teknik & Operasi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `nilai_auditor_keuangan`
--
ALTER TABLE `nilai_auditor_keuangan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_keuangan_qa`
--
ALTER TABLE `nilai_auditor_keuangan_qa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_komersial`
--
ALTER TABLE `nilai_auditor_komersial`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_komersial_qa`
--
ALTER TABLE `nilai_auditor_komersial_qa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_manajemen`
--
ALTER TABLE `nilai_auditor_manajemen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_manajemen_qa`
--
ALTER TABLE `nilai_auditor_manajemen_qa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_teknik`
--
ALTER TABLE `nilai_auditor_teknik`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_auditor_teknik_qa`
--
ALTER TABLE `nilai_auditor_teknik_qa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_ka_unit`
--
ALTER TABLE `nilai_ka_unit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_qa`
--
ALTER TABLE `nilai_qa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `solvia_auditi`
--
ALTER TABLE `solvia_auditi`
  ADD PRIMARY KEY (`pic_sap`);

--
-- Indexes for table `solvia_evaluation_aspect_groups`
--
ALTER TABLE `solvia_evaluation_aspect_groups`
  ADD KEY `group_id` (`group_id`) USING BTREE;

--
-- Indexes for table `solvia_evaluation_aspect_items`
--
ALTER TABLE `solvia_evaluation_aspect_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `group_id` (`group_id`);

--
-- Indexes for table `solvia_reminders`
--
ALTER TABLE `solvia_reminders`
  ADD PRIMARY KEY (`reminder_id`),
  ADD KEY `fk_reminder_user` (`user_id`);

--
-- Indexes for table `solvia_users`
--
ALTER TABLE `solvia_users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `nilai_auditor_keuangan`
--
ALTER TABLE `nilai_auditor_keuangan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `nilai_auditor_keuangan_qa`
--
ALTER TABLE `nilai_auditor_keuangan_qa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `nilai_auditor_komersial`
--
ALTER TABLE `nilai_auditor_komersial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `nilai_auditor_komersial_qa`
--
ALTER TABLE `nilai_auditor_komersial_qa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `nilai_auditor_manajemen`
--
ALTER TABLE `nilai_auditor_manajemen`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `nilai_auditor_manajemen_qa`
--
ALTER TABLE `nilai_auditor_manajemen_qa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `nilai_auditor_teknik`
--
ALTER TABLE `nilai_auditor_teknik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `nilai_auditor_teknik_qa`
--
ALTER TABLE `nilai_auditor_teknik_qa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `nilai_ka_unit`
--
ALTER TABLE `nilai_ka_unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `nilai_qa`
--
ALTER TABLE `nilai_qa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `solvia_evaluation_aspect_groups`
--
ALTER TABLE `solvia_evaluation_aspect_groups`
  MODIFY `group_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `solvia_evaluation_aspect_items`
--
ALTER TABLE `solvia_evaluation_aspect_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `solvia_reminders`
--
ALTER TABLE `solvia_reminders`
  MODIFY `reminder_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `solvia_users`
--
ALTER TABLE `solvia_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `solvia_evaluation_aspect_items`
--
ALTER TABLE `solvia_evaluation_aspect_items`
  ADD CONSTRAINT `solvia_evaluation_aspect_items_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `solvia_evaluation_aspect_groups` (`group_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `solvia_reminders`
--
ALTER TABLE `solvia_reminders`
  ADD CONSTRAINT `fk_reminder_user` FOREIGN KEY (`user_id`) REFERENCES `solvia_users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
