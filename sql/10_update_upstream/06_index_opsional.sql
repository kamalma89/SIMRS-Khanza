-- =====================================================================
-- SIMRS Khanza - cabang rsam-jdk25 : index tambahan untuk kecepatan laporan (OPSIONAL)
-- Membangun index pada tabel besar (reg_periksa, periksa_lab, dll.) memakan waktu dan mengunci tabel : jalankan di luar jam pelayanan.
-- Sumber : selisih sik.sql upstream mas-elkhanza/simrs-khanza (commit ae52197de7 -> b466f50655, 10 Nov - 30 Des 2026).
-- Aman dijalankan berulang (IF NOT EXISTS / IF EXISTS). Butuh MariaDB 10.0.2 ke atas.
-- Pilih dulu database SIMRS (USE nama_database;) dan CADANGKAN database sebelum menjalankan.
-- Jalankan SEBELUM aplikasi hasil build cabang ini dibuka.
-- =====================================================================

ALTER TABLE `booking_mcu_perusahaan` ADD KEY IF NOT EXISTS `kode_perusahaan_tanggal` (`kode_perusahaan`,`tanggal_mcu`);
ALTER TABLE `bridging_sep` ADD KEY IF NOT EXISTS `no_kartu` (`no_kartu`);
ALTER TABLE `bridging_sep` ADD KEY IF NOT EXISTS `tglsep` (`tglsep`);
ALTER TABLE `bridging_sep_internal` ADD KEY IF NOT EXISTS `tglsep` (`tglsep`);
ALTER TABLE `kamar_inap` ADD KEY IF NOT EXISTS `tgl_masuk` (`tgl_masuk`);
ALTER TABLE `pemeriksaan_ralan` ADD KEY IF NOT EXISTS `tgl_perawatan` (`tgl_perawatan`);
ALTER TABLE `penjualan` ADD KEY IF NOT EXISTS `tgl_jual` (`tgl_jual`);
ALTER TABLE `periksa_lab` ADD KEY IF NOT EXISTS `tgl_periksa` (`tgl_periksa`);
ALTER TABLE `periksa_radiologi` ADD KEY IF NOT EXISTS `tgl_periksa` (`tgl_periksa`);
ALTER TABLE `permintaan_lab` ADD KEY IF NOT EXISTS `tgl_hasil` (`tgl_hasil`);
ALTER TABLE `permintaan_lab` ADD KEY IF NOT EXISTS `tgl_permintaan` (`tgl_permintaan`);
ALTER TABLE `permintaan_lab` ADD KEY IF NOT EXISTS `tgl_sampel` (`tgl_sampel`);
ALTER TABLE `permintaan_labmb` ADD KEY IF NOT EXISTS `tgl_hasil` (`tgl_hasil`);
ALTER TABLE `permintaan_labmb` ADD KEY IF NOT EXISTS `tgl_permintaan` (`tgl_permintaan`);
ALTER TABLE `permintaan_labmb` ADD KEY IF NOT EXISTS `tgl_sampel` (`tgl_sampel`);
ALTER TABLE `permintaan_labpa` ADD KEY IF NOT EXISTS `tgl_hasil` (`tgl_hasil`);
ALTER TABLE `permintaan_labpa` ADD KEY IF NOT EXISTS `tgl_permintaan` (`tgl_permintaan`);
ALTER TABLE `permintaan_labpa` ADD KEY IF NOT EXISTS `tgl_sampel` (`tgl_sampel`);
ALTER TABLE `permintaan_radiologi` ADD KEY IF NOT EXISTS `tgl_hasil` (`tgl_hasil`);
ALTER TABLE `permintaan_radiologi` ADD KEY IF NOT EXISTS `tgl_permintaan` (`tgl_permintaan`);
ALTER TABLE `permintaan_radiologi` ADD KEY IF NOT EXISTS `tgl_sampel` (`tgl_sampel`);
ALTER TABLE `piutang` ADD KEY IF NOT EXISTS `tgl_piutang` (`tgl_piutang`);
ALTER TABLE `rawat_inap_drpr` ADD KEY IF NOT EXISTS `tgl_perawatan` (`tgl_perawatan`);
ALTER TABLE `rawat_inap_pr` ADD KEY IF NOT EXISTS `tgl_perawatan` (`tgl_perawatan`);
ALTER TABLE `referensi_mobilejkn_bpjs` ADD KEY IF NOT EXISTS `tanggalperiksa` (`tanggalperiksa`);
ALTER TABLE `reg_periksa` ADD KEY IF NOT EXISTS `tgl_registrasi` (`tgl_registrasi`);
ALTER TABLE `rekap_presensi` ADD KEY IF NOT EXISTS `jam_datang` (`jam_datang`);
ALTER TABLE `riwayat_barang_medis` ADD KEY IF NOT EXISTS `tanggal` (`tanggal`);
ALTER TABLE `surat_keluar` ADD KEY IF NOT EXISTS `tgl_kirim` (`tgl_kirim`);
ALTER TABLE `surat_keluar` ADD KEY IF NOT EXISTS `tgl_surat` (`tgl_surat`);
ALTER TABLE `surat_masuk` ADD KEY IF NOT EXISTS `tgl_terima` (`tgl_terima`);
ALTER TABLE `tagihan_sadewa` ADD KEY IF NOT EXISTS `tgl_bayar` (`tgl_bayar`);
