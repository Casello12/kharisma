-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 30, 2025 at 03:47 AM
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
-- Database: `db_kharisma`
--

-- --------------------------------------------------------

--
-- Table structure for table `akun`
--

CREATE TABLE `akun` (
  `userID` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Finance','Admin','Sales','Staff Gudang') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(10) NOT NULL,
  `kodeBarang` varchar(10) NOT NULL,
  `namaBarang` varchar(255) DEFAULT NULL,
  `deskripsiBarang` text DEFAULT NULL,
  `hargaBarang` decimal(10,0) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `jenisBarang` varchar(255) DEFAULT NULL,
  `tanggalExpired` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customerID` int(11) NOT NULL,
  `kodeCustomer` varchar(255) NOT NULL,
  `tanggalPembuatan` date NOT NULL DEFAULT curdate(),
  `nama` varchar(255) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `noKontak` varchar(50) NOT NULL,
  `namaSales` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deliveryorder`
--

CREATE TABLE `deliveryorder` (
  `idDO` int(11) NOT NULL,
  `kodeDO` varchar(255) NOT NULL,
  `idSO` int(11) NOT NULL,
  `tanggalKirim` date NOT NULL,
  `statusPengiriman` varchar(255) NOT NULL,
  `alamatPengiriman` varchar(255) NOT NULL,
  `namaKurir` varchar(255) NOT NULL,
  `hargaBarang` decimal(15,2) NOT NULL,
  `catatanPengiriman` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `idInvoice` int(11) NOT NULL,
  `kodeInvoice` varchar(255) NOT NULL,
  `idSO` int(11) NOT NULL,
  `tglInvoice` date NOT NULL,
  `jumlahBayar` decimal(15,2) NOT NULL,
  `statusPembayaran` varchar(255) NOT NULL,
  `tanggalJatuhTempo` date NOT NULL,
  `metodePembayaran` varchar(255) NOT NULL,
  `catatanInvoice` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listorder`
--

CREATE TABLE `listorder` (
  `idLO` int(11) NOT NULL,
  `kodeLO` varchar(255) NOT NULL,
  `tanggalOrder` date NOT NULL DEFAULT curdate(),
  `idSales` int(11) NOT NULL,
  `idCustomer` int(11) NOT NULL,
  `daftarBarang` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`daftarBarang`)),
  `totalKuantitas` int(11) NOT NULL,
  `catatan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salesorder`
--

CREATE TABLE `salesorder` (
  `idSO` int(11) NOT NULL,
  `kodeSO` varchar(255) NOT NULL,
  `tanggalOrder` date NOT NULL,
  `idCustomer` int(11) NOT NULL,
  `statusOrder` varchar(255) NOT NULL,
  `totalHarga` decimal(15,2) NOT NULL,
  `metodePembayaran` varchar(255) NOT NULL,
  `catatan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `idSupplier` int(11) NOT NULL,
  `namaSupplier` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `kontak` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `akun`
--
ALTER TABLE `akun`
  ADD PRIMARY KEY (`userID`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `kodeBarang` (`kodeBarang`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customerID`),
  ADD UNIQUE KEY `kodeCustomer` (`kodeCustomer`);

--
-- Indexes for table `deliveryorder`
--
ALTER TABLE `deliveryorder`
  ADD PRIMARY KEY (`idDO`),
  ADD UNIQUE KEY `kodeDO` (`kodeDO`),
  ADD KEY `idSO` (`idSO`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`idInvoice`),
  ADD UNIQUE KEY `kodeInvoice` (`kodeInvoice`),
  ADD KEY `idSO` (`idSO`);

--
-- Indexes for table `listorder`
--
ALTER TABLE `listorder`
  ADD PRIMARY KEY (`idLO`),
  ADD UNIQUE KEY `kodeLO` (`kodeLO`);

--
-- Indexes for table `salesorder`
--
ALTER TABLE `salesorder`
  ADD PRIMARY KEY (`idSO`),
  ADD UNIQUE KEY `kodeSO` (`kodeSO`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`idSupplier`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `akun`
--
ALTER TABLE `akun`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customerID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deliveryorder`
--
ALTER TABLE `deliveryorder`
  MODIFY `idDO` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice`
--
ALTER TABLE `invoice`
  MODIFY `idInvoice` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listorder`
--
ALTER TABLE `listorder`
  MODIFY `idLO` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salesorder`
--
ALTER TABLE `salesorder`
  MODIFY `idSO` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `idSupplier` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `deliveryorder`
--
ALTER TABLE `deliveryorder`
  ADD CONSTRAINT `deliveryorder_ibfk_1` FOREIGN KEY (`idSO`) REFERENCES `salesorder` (`idSO`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`idSO`) REFERENCES `salesorder` (`idSO`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
