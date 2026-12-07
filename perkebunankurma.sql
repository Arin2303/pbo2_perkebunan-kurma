-- ============================================================
-- Database : perkebunan_kurma
-- Tabel    : admin, investor, kavling, k_tanaman
-- Import   : phpMyAdmin (Laragon) -> tab Import -> pilih file ini
-- Catatan  : hanya menghapus 4 tabel milik perkebunan_kurma
--            (urutan anak -> induk), database lain tidak disentuh.
-- ============================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS `perkebunan_kurma`
  DEFAULT CHARACTER SET utf8mb4;
USE `perkebunan_kurma`;

-- Hapus tabel lama (anak dulu, baru induk)
DROP TABLE IF EXISTS `k_tanaman`;
DROP TABLE IF EXISTS `kavling`;
DROP TABLE IF EXISTS `investor`;
DROP TABLE IF EXISTS `admin`;

-- --------------------------------------------------------
-- Struktur tabel `admin`
-- --------------------------------------------------------
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Struktur tabel `investor`
-- --------------------------------------------------------
CREATE TABLE `investor` (
  `id_investor` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` varchar(10) DEFAULT NULL,
  `no_ktp` varchar(30) DEFAULT NULL,
  `agama` varchar(30) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `no_rek` varchar(50) DEFAULT NULL,
  `bank` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_investor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Struktur tabel `kavling`
-- --------------------------------------------------------
CREATE TABLE `kavling` (
  `id_kavling` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `luas` decimal(12,2) DEFAULT NULL,
  `pohon` int DEFAULT NULL,
  `harga` decimal(15,2) DEFAULT NULL,
  `id_admin` int DEFAULT NULL,
  PRIMARY KEY (`id_kavling`),
  KEY `fk_kavling_admin` (`id_admin`),
  CONSTRAINT `fk_kavling_admin` FOREIGN KEY (`id_admin`) REFERENCES `admin` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Struktur tabel `k_tanaman`
-- --------------------------------------------------------
CREATE TABLE `k_tanaman` (
  `id_k_tanaman` int NOT NULL AUTO_INCREMENT,
  `status` varchar(50) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `id_investor` varchar(20) DEFAULT NULL,
  `id_kavling` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_k_tanaman`),
  KEY `fk_k_tanaman_investor` (`id_investor`),
  KEY `fk_k_tanaman_kavling` (`id_kavling`),
  CONSTRAINT `fk_k_tanaman_investor` FOREIGN KEY (`id_investor`) REFERENCES `investor` (`id_investor`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_k_tanaman_kavling` FOREIGN KEY (`id_kavling`) REFERENCES `kavling` (`id_kavling`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ========================================================
-- DATA DUMMY (urutan: induk dulu, baru anak)
-- ========================================================

-- admin (password = SHA-256 dari 'admin123' dan 'kurma123')
INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', SHA2('admin123', 256)),
(2, 'operator', SHA2('kurma123', 256));

-- investor
INSERT INTO `investor` (`id_investor`, `name`, `age`, `no_ktp`, `agama`, `alamat`, `no_telp`, `email`, `no_rek`, `bank`) VALUES
('INV001', 'Ahmad Fauzi',     '35', '7371010101900001', 'Islam', 'Jl. Perintis Kemerdekaan No. 12, Makassar', '081234567801', 'ahmad.fauzi@example.com',  '1234567801', 'BCA'),
('INV002', 'Siti Rahmawati',  '29', '7371014505960002', 'Islam', 'Jl. Pettarani No. 45, Makassar',            '081234567802', 'siti.rahma@example.com',   '1234567802', 'Mandiri'),
('INV003', 'Budi Santoso',    '42', '7371011207830003', 'Islam', 'Jl. Urip Sumoharjo No. 8, Makassar',        '081234567803', 'budi.santoso@example.com', '1234567803', 'BNI'),
('INV004', 'Nurhaliza',       '31', '7371016309940004', 'Islam', 'Jl. Veteran Selatan No. 21, Makassar',      '081234567804', 'nurhaliza@example.com',    '1234567804', 'BRI'),
('INV005', 'Muhammad Rizky',  '38', '7371012002870005', 'Islam', 'Jl. AP Pettarani No. 77, Makassar',         '081234567805', 'm.rizky@example.com',      '1234567805', 'BSI');

-- kavling
INSERT INTO `kavling` (`id_kavling`, `name`, `luas`, `pohon`, `harga`, `id_admin`) VALUES
('KVL001', 'Kavling Ajwa A',     1000.00, 50,  50000000.00, 1),
('KVL002', 'Kavling Ajwa B',     1500.00, 75,  75000000.00, 1),
('KVL003', 'Kavling Medjool A',  2000.00, 100, 100000000.00, 2),
('KVL004', 'Kavling Sukkari A',  1200.00, 60,  60000000.00, 2),
('KVL005', 'Kavling Barhi A',    800.00,  40,  40000000.00, 1);

-- k_tanaman (id_k_tanaman diisi 1..8, berikutnya dibuat otomatis oleh AUTO_INCREMENT)
INSERT INTO `k_tanaman` (`id_k_tanaman`, `status`, `gambar`, `id_investor`, `id_kavling`) VALUES
(1, 'Bibit',       'ajwa_bibit.jpg',      'INV001', 'KVL001'),
(2, 'Tumbuh',      'ajwa_tumbuh.jpg',     'INV002', 'KVL002'),
(3, 'Berbunga',    'medjool_bunga.jpg',   'INV003', 'KVL003'),
(4, 'Berbuah',     'sukkari_buah.jpg',    'INV004', 'KVL004'),
(5, 'Siap Panen',  'barhi_panen.jpg',     'INV005', 'KVL005'),
(6, 'Tumbuh',      'ajwa_tumbuh2.jpg',    'INV001', 'KVL002'),
(7, 'Berbuah',     'medjool_buah.jpg',    'INV002', 'KVL003'),
(8, 'Siap Panen',  'sukkari_panen.jpg',   'INV003', 'KVL004');
