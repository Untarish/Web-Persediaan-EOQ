-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 09 Sep 2023 pada 06.43
-- Versi server: 10.4.24-MariaDB
-- Versi PHP: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `aquali`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barangs`
--

CREATE TABLE `barangs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_barang` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_barang` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori_id` int(11) NOT NULL,
  `rule_id` int(11) NOT NULL,
  `harga_beli` int(11) NOT NULL DEFAULT 0,
  `harga_jual` int(11) NOT NULL DEFAULT 0,
  `penggunaan_tahun` int(11) NOT NULL DEFAULT 0,
  `stok` int(11) NOT NULL DEFAULT 0,
  `safety_stok` int(11) NOT NULL DEFAULT 0,
  `eoq` int(11) NOT NULL DEFAULT 0,
  `rop` int(11) NOT NULL DEFAULT 0,
  `gambar` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `barangs`
--

INSERT INTO `barangs` (`id`, `kode_barang`, `nama_barang`, `kategori_id`, `rule_id`, `harga_beli`, `harga_jual`, `penggunaan_tahun`, `stok`, `safety_stok`, `eoq`, `rop`, `gambar`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'cup001', 'Cup 200 ml', 2, 1, 120, 0, 33696000, 287839, 33305161, 390839, 33306721, '1689512088_gelas plastik.jpg', 'Cup 200 ml ini digunakan untuk pengemasan air mineral', '2023-07-16 06:54:48', '2023-07-16 23:28:10'),
(2, 'lid001', 'Lid SE', 2, 2, 2880000, 0, 878, 5, 864, 14, 2424, '1689515166_lid cup.jpg', 'Lid SE digunakan untuk tutup gelas kemasan yang menjaga minuman agar tidak tumpah', '2023-07-16 07:45:29', '2023-07-16 07:46:06'),
(3, 'pipet001', 'Pipet', 2, 3, 46, 0, 33696000, 571738, 33019047, 676953, 33020607, '1689515447_sedotan.jpg', NULL, '2023-07-16 07:50:47', '2023-07-16 23:24:07'),
(4, 'karton001', 'Karton', 2, 4, 5500, 0, 702000, 10311, 692889, 9111, 694449, '1689515645_kardus.jpg', 'Karton atau Kardus yang digunakan untuk mengemas air minum dalam kemasan cup yang sudah jadi/selesai di produksi', '2023-07-16 07:54:05', '2023-08-03 21:24:25'),
(5, 'lakban001', 'Lakban', 2, 5, 24000, 0, 1406, 15, 1210, 196, 2770, '1689515810_lakban.jpg', 'Lakban digunakan untuk menutup kemasan karton/dus', '2023-07-16 07:56:50', '2023-07-16 07:56:50');

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang_masuks`
--

CREATE TABLE `barang_masuks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pembelian_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `barang_masuks`
--

INSERT INTO `barang_masuks` (`id`, `pembelian_id`, `barang_id`, `jumlah`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 676953, 2, '2023-07-16 23:13:12', '2023-07-16 23:13:12'),
(2, 2, 1, 390839, 2, '2023-07-16 23:26:31', '2023-07-16 23:26:31'),
(3, 3, 4, 9111, 2, '2023-08-03 21:24:25', '2023-08-03 21:24:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `distribusis`
--

CREATE TABLE `distribusis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `permintaan_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `distribusis`
--

INSERT INTO `distribusis` (`id`, `permintaan_id`, `barang_id`, `jumlah`, `user_id`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 108000, 2, NULL, '2023-07-16 23:24:07', '2023-07-16 23:24:07'),
(2, 2, 1, 108000, 2, NULL, '2023-07-16 23:28:10', '2023-07-16 23:28:10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_eoq` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama_kategori`, `is_eoq`, `created_at`, `updated_at`) VALUES
(2, 'Barang Baku', 1, '2023-05-22 12:58:20', '2023-05-22 12:58:20');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_05_22_173937_create_barangs_table', 2),
(6, '2023_05_22_174102_create_kategoris_table', 3),
(7, '2023_05_22_174505_create_suppliers_table', 3),
(8, '2023_05_22_174521_create_rules_table', 3),
(9, '2023_05_27_103235_create_pembelians_table', 4),
(10, '2023_05_27_104010_create_pembelian_details_table', 4),
(11, '2023_05_28_125150_create_barang_masuks_table', 5),
(12, '2023_05_31_074351_create_permintaans_table', 6),
(13, '2023_05_31_074738_create_permintaan_details_table', 6),
(14, '2023_06_03_115528_create_distribusis_table', 7);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembelians`
--

CREATE TABLE `pembelians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_pembelian` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `status_permintaan` int(11) NOT NULL DEFAULT 0 COMMENT '0: permintaan, 1: disetujui, 2: ditolak',
  `status_pembelian` int(11) NOT NULL DEFAULT 0 COMMENT '0: belum diterima, 1: diterima',
  `tanggal_permintaan` date NOT NULL,
  `tanggal_pembelian` date DEFAULT NULL,
  `user_id_permintaan` int(11) NOT NULL,
  `user_id_pembelian` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pembelians`
--

INSERT INTO `pembelians` (`id`, `kode_pembelian`, `supplier_id`, `status_permintaan`, `status_pembelian`, `tanggal_permintaan`, `tanggal_pembelian`, `user_id_permintaan`, `user_id_pembelian`, `created_at`, `updated_at`) VALUES
(1, 'PB-1689569863570', 1, 1, 1, '2023-07-17', NULL, 4, NULL, '2023-07-16 22:59:27', '2023-07-16 23:04:13'),
(2, 'PB-1689571492254', 1, 1, 1, '2023-07-17', NULL, 2, NULL, '2023-07-16 23:25:03', '2023-07-16 23:25:48'),
(3, 'PB-1691119298359', 2, 1, 1, '2023-08-04', NULL, 2, NULL, '2023-08-03 21:22:33', '2023-08-03 21:23:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembelian_details`
--

CREATE TABLE `pembelian_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pembelian_id` int(11) NOT NULL,
  `kode_pembelian` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `barang_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` int(11) NOT NULL,
  `harga_total` int(11) NOT NULL,
  `tanggal_diterima` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pembelian_details`
--

INSERT INTO `pembelian_details` (`id`, `pembelian_id`, `kode_pembelian`, `barang_id`, `jumlah`, `harga_satuan`, `harga_total`, `tanggal_diterima`, `created_at`, `updated_at`) VALUES
(1, 1, 'PB-1689569863570', 3, 676953, 46, 31139838, NULL, '2023-07-16 22:59:27', '2023-07-16 22:59:27'),
(2, 2, 'PB-1689571492254', 1, 390839, 120, 46900680, NULL, '2023-07-16 23:25:03', '2023-07-16 23:25:03'),
(3, 3, 'PB-1691119298359', 4, 9111, 5500, 50110500, NULL, '2023-08-03 21:22:33', '2023-08-03 21:22:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `permintaans`
--

CREATE TABLE `permintaans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_permintaan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0 COMMENT '0: Belum diproses, 1: Disetujui, 2: Ditolak',
  `keterangan` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permintaans`
--

INSERT INTO `permintaans` (`id`, `kode_permintaan`, `status`, `keterangan`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'PM-1689571228036', 1, NULL, 3, '2023-07-16 23:21:28', '2023-07-16 23:21:58'),
(2, 'PM-1689571624751', 1, NULL, 3, '2023-07-16 23:27:23', '2023-07-16 23:27:52'),
(3, 'PM-1691119165881', 0, NULL, 3, '2023-08-03 21:20:25', '2023-08-03 21:20:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `permintaan_details`
--

CREATE TABLE `permintaan_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_permintaan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permintaan_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permintaan_details`
--

INSERT INTO `permintaan_details` (`id`, `kode_permintaan`, `permintaan_id`, `barang_id`, `jumlah`, `created_at`, `updated_at`) VALUES
(1, 'PM-1689571228036', 1, 3, 108000, '2023-07-16 23:21:28', '2023-07-16 23:21:28'),
(2, 'PM-1689571624751', 2, 1, 108000, '2023-07-16 23:27:23', '2023-07-16 23:27:23'),
(3, 'PM-1691119165881', 3, 4, 2250, '2023-08-03 21:20:25', '2023-08-03 21:20:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rules`
--

CREATE TABLE `rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `biaya_pemesanan` int(11) NOT NULL DEFAULT 0,
  `biaya_penyimpanan` int(11) NOT NULL DEFAULT 0,
  `lead_time` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `rules`
--

INSERT INTO `rules` (`id`, `biaya_pemesanan`, `biaya_penyimpanan`, `lead_time`, `created_at`, `updated_at`) VALUES
(1, 6800, 3, 5, '2023-07-16 06:43:20', '2023-07-16 06:43:20'),
(2, 6800, 60000, 5, '2023-07-16 07:19:37', '2023-07-16 07:19:37'),
(3, 6800, 1, 5, '2023-07-16 07:20:51', '2023-07-16 07:20:51'),
(4, 6800, 115, 5, '2023-07-16 07:21:41', '2023-07-16 07:21:41'),
(5, 6800, 500, 5, '2023-07-16 07:38:45', '2023-07-16 07:38:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_supplier` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telepon` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `suppliers`
--

INSERT INTO `suppliers` (`id`, `nama_supplier`, `alamat`, `kota`, `telepon`, `email`, `website`, `created_at`, `updated_at`) VALUES
(1, 'PT. Hokkan Deltapack', 'Jl. Terminal KM12 (Alang-alang Lebar)', 'Palembang', '(0711) 8888361', '-', 'https://www.deltapack.co.id/', '2023-07-16 06:59:43', '2023-07-16 07:33:39'),
(2, 'PT. Konverta Mitra Abadi', 'Jl. Ayin 220 Talang Kelapa', 'Banyuasin', '(0711) 825739', '-', '-', '2023-07-16 07:00:44', '2023-07-16 07:00:44'),
(3, 'PT. Century Mitra Sukses', 'Jl. Raya Serang KM. 13 No. 29', 'Tanggerang', '(021) 5963399', '-', '-', '2023-07-16 07:01:39', '2023-07-16 07:01:39'),
(4, 'PDAM Tirta Musi', 'Jl. H. M. Ryacudu Kel. 7 Ulu', 'Palembang', '(0711) 515971', '-', '-', '2023-07-16 07:02:28', '2023-07-16 07:02:28'),
(5, 'PT. Tyas Engineering', 'Jl. Dipati Unus No.16, RT.003/RW.001, Cibodas, Kec. Cibodas', 'Tanggerang', '0815-1411-8287', '-', '-', '2023-07-16 07:07:03', '2023-07-16 07:07:03'),
(6, 'Toko Hakim', '13 Ulu, Kec. Seberang Ulu II', 'Palembang', '0819-5805-8900', '-', '-', '2023-07-16 07:32:33', '2023-07-16 07:32:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@aquali.com', 'admin', NULL, '$2y$10$swfPh0H4kGVVY6knjUdmHeg.vaKU.6n1r0Pp3BqhoUXe2Bwssukku', NULL, '2023-05-21 07:06:36', '2023-05-21 07:06:36'),
(2, 'gudang', 'gudang@aquali.com', 'gudang', NULL, '$2y$10$FS2sdCXetYadIzQmavlsG.DqM7hvjDdY2N7/8UoHqE1L6X2hhT8Di', NULL, '2023-05-21 07:06:36', '2023-05-21 07:06:36'),
(3, 'produksi', 'produksi@aquali.com', 'produksi', NULL, '$2y$10$U7wmmMOQqX3HGAWu7wZB7eOFymhLBqysVak3hYBtiUZt3z6PyEmYK', NULL, NULL, NULL),
(4, 'keuangan', 'pembelian@aquali.com', 'keuangan', NULL, '$2y$10$iM5uuW1plpstkQT0PmvAf.fAwTEJR.XkoUbKpbCeFR3nKFfq0aoWq', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barangs`
--
ALTER TABLE `barangs`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `barang_masuks`
--
ALTER TABLE `barang_masuks`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `distribusis`
--
ALTER TABLE `distribusis`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `pembelians`
--
ALTER TABLE `pembelians`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pembelian_details`
--
ALTER TABLE `pembelian_details`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `permintaans`
--
ALTER TABLE `permintaans`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `permintaan_details`
--
ALTER TABLE `permintaan_details`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `rules`
--
ALTER TABLE `rules`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barangs`
--
ALTER TABLE `barangs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `barang_masuks`
--
ALTER TABLE `barang_masuks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `distribusis`
--
ALTER TABLE `distribusis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `pembelians`
--
ALTER TABLE `pembelians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `pembelian_details`
--
ALTER TABLE `pembelian_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `permintaans`
--
ALTER TABLE `permintaans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `permintaan_details`
--
ALTER TABLE `permintaan_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rules`
--
ALTER TABLE `rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
