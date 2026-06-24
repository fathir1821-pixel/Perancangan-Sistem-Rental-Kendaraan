-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 24 Jun 2026 pada 14.54
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sewa_kendaraan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_mobil`
--

CREATE TABLE `data_mobil` (
  `plat_nomor` varchar(20) NOT NULL,
  `merek` varchar(50) DEFAULT NULL,
  `nama_mobil` varchar(50) DEFAULT NULL,
  `harga_sewa` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `data_mobil`
--

INSERT INTO `data_mobil` (`plat_nomor`, `merek`, `nama_mobil`, `harga_sewa`) VALUES
('B 1111 VWX', 'Daihatsu', 'Xenia', 350000),
('B 1234 ABC', 'Suzuki', 'Ertiga', 350000),
('B 2222 YZA', 'Daihatsu', 'Ayla', 250000),
('B 2345 PQR', 'Toyota', 'Innova Zenix', 650000),
('B 3333 BCD', 'Suzuki', 'Ignis', 300000),
('B 3456 JKL', 'Mitsubishi', 'Xpander', 400000),
('B 4444 EFG', 'Nissan', 'Livina', 380000),
('B 5555 HIJ', 'Wuling', 'Almaz', 500000),
('B 5678 DEF', 'Honda', 'Brio', 300000),
('B 6666 KLM', 'Hyundai', 'Stargazer', 400000),
('B 6789 STU', 'Toyota', 'Fortuner', 850000),
('B 7777 NOP', 'Hyundai', 'Creta', 450000),
('B 7890 MNO', 'Toyota', 'Avanza', 350000),
('B 8888 QRS', 'Mazda', 'Mazda CX-5', 750000),
('B 9012 GHI', 'Honda', 'Civic', 800000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_sewa`
--

CREATE TABLE `transaksi_sewa` (
  `id_transaksi` int(11) NOT NULL,
  `nama_penyewa` varchar(100) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `plat_nomor` varchar(20) DEFAULT NULL,
  `merek` varchar(50) DEFAULT NULL,
  `nama_mobil` varchar(50) DEFAULT NULL,
  `harga_sewa` int(11) DEFAULT NULL,
  `lama_sewa` int(11) DEFAULT NULL,
  `total_bayar` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi_sewa`
--

INSERT INTO `transaksi_sewa` (`id_transaksi`, `nama_penyewa`, `no_hp`, `plat_nomor`, `merek`, `nama_mobil`, `harga_sewa`, `lama_sewa`, `total_bayar`) VALUES
(1, 'fathir', '08517933737', 'B 2222 YZA', 'Daihatsu', 'Ayla', 250000, 2, 500000),
(2, 'dihar', '097362922', 'B 6666 KLM', 'Hyundai', 'Stargazer', 400000, 3, 1200000),
(3, 'hilmi', '963946932', 'B 4444 EFG', 'Nissan', 'Livina', 380000, 3, 1140000),
(4, 'gdjdjgd', '86968696', 'B 2222 YZA', 'Daihatsu', 'Ayla', 250000, 4, 1000000),
(5, 'gcgjfjfgj', '8970889', 'B 2345 PQR', 'Toyota', 'Innova Zenix', 650000, 5, 3250000),
(6, 'pak dosen', '8970707', 'B 2345 PQR', 'Toyota', 'Innova Zenix', 650000, 8, 5200000);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `data_mobil`
--
ALTER TABLE `data_mobil`
  ADD PRIMARY KEY (`plat_nomor`);

--
-- Indeks untuk tabel `transaksi_sewa`
--
ALTER TABLE `transaksi_sewa`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `transaksi_sewa`
--
ALTER TABLE `transaksi_sewa`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
