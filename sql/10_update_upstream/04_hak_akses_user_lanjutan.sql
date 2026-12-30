-- =====================================================================
-- SIMRS Khanza - cabang rsam-jdk25 : hak akses user, lanjutan (12 kolom baru)
-- Lanjutan dari sql/9_akses_upstream/01_hak_akses_user_upstream.sql (jalankan yang itu dulu).
-- Tanpa kolom ini login gagal karena akses.java membaca semua kolom hak akses.
--   penilaian_awal_fungsi_kognitif_moca_ina
--   satu_sehat_mapping_penjab
--   satu_sehat_coverage
--   penilaian_awal_keperawatan_intensif_dewasa
--   master_masalah_keperawatan_intensif
--   master_rencana_keperawatan_intensif
--   penilaian_awal_keperawatan_intensif_anak
--   master_masalah_keperawatan_intensif_anak
--   master_rencana_keperawatan_intensif_anak
--   penilaian_awal_keperawatan_intensif_neonatus
--   master_masalah_keperawatan_intensif_neonatus
--   master_rencana_keperawatan_intensif_neonatus
-- Sumber : selisih sik.sql upstream mas-elkhanza/simrs-khanza (commit ae52197de7 -> b466f50655, 10 Nov - 30 Des 2026).
-- Aman dijalankan berulang (IF NOT EXISTS / IF EXISTS). Butuh MariaDB 10.0.2 ke atas.
-- Pilih dulu database SIMRS (USE nama_database;) dan CADANGKAN database sebelum menjalankan.
-- Jalankan SEBELUM aplikasi hasil build cabang ini dibuka.
-- =====================================================================

ALTER TABLE `user`
  ADD COLUMN IF NOT EXISTS `penilaian_awal_fungsi_kognitif_moca_ina` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `satu_sehat_mapping_penjab` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `satu_sehat_coverage` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penilaian_awal_keperawatan_intensif_dewasa` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `master_masalah_keperawatan_intensif` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `master_rencana_keperawatan_intensif` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penilaian_awal_keperawatan_intensif_anak` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `master_masalah_keperawatan_intensif_anak` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `master_rencana_keperawatan_intensif_anak` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penilaian_awal_keperawatan_intensif_neonatus` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `master_masalah_keperawatan_intensif_neonatus` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `master_rencana_keperawatan_intensif_neonatus` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL;
