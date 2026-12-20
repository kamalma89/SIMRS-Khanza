-- =====================================================================
-- SIMRS Khanza - Hak akses baru dari upstream (38 kolom pada tabel user)
-- Untuk cabang rsam-jdk25: akses.java dan DlgUser.java sudah disamakan dengan
-- versi upstream (mas-elkhanza/simrs-khanza, 119 commit setelah 10 Nov 2026),
-- ditambah 12 hak akses kustom rsam yang sudah ada sebelumnya.
-- Tanpa kolom ini, login gagal karena akses.java membaca semua kolom hak akses.
-- Aman dijalankan berulang : kolom yang sudah ada dilewati (ADD COLUMN IF NOT EXISTS).
-- Butuh MariaDB 10.0.2 ke atas. Cadangkan database sebelum menjalankan.
-- Pilih dulu database SIMRS (USE nama_database;) sebelum menjalankan.
-- Jalankan SEBELUM aplikasi hasil build cabang ini dibuka.
-- Kolom : tampilan di DlgUser
-- =====================================================================
--   profil_ringkas_rawat_jalan : [M]Profil Ringkas Rawat Jalan
--   hasil_usg_testis : [M]Hasil USG Testis
--   hasil_usg_kepala : [M]Hasil USG Kepala
--   hasil_usg_mammae : [M]Hasil USG Mammae
--   hasil_spirometri : [M]Hasil Pemeriksaan Spirometri
--   surat_pernyataan_bersedia_dirujuk : [P]Surat Pernyataan Bersedia Dirujuk
--   surat_kesediaan_menunggu_igd : [P]Surat Pernyataan Bersedia Menunggu Di IGD/UGD
--   penilaian_awal_medis_gigi_mulut : [M]Pengkajian Awal Medis Ralan Gigi
--   laporan_meso : Laporan Monitoring Efek Samping Obat
--   pcra_icra_kelas_kewaspadaan : [R]Kelas Kewaspadaan ICRA
--   pcra_icra_matriks_kelas_kewaspadaan : [R]Matriks Kelas Kewaspadaan ICRA
--   pcra_icra_pengkajian_risiko_infeksi : [R]Pengkajian Risiko Pengendalian Infeksi/ICRA
--   pcra_icra_item_monitoring_infeksi : [R]Item Monitoring ICRA
--   pcra_icra_monitoring_infeksi : [R]Monitoring Pengendalian Infeksi/ICRA
--   pcra_icra_item_evaluasi : [R]Item Evaluasi Akhir ICRA
--   pcra_icra_evaluasi_akhir : [R]Evaluasi Akhir Pengendalian Infeksi/ICRA
--   pcra_icra_item_monitoring_konstruksi : [R]Item Monitoring PCRA
--   pcra_icra_monitoring_konstruksi : [R]Monitoring Risiko Pra Konstruksi/PCRA
--   pcra_icra_item_evaluasi_konstruksi : [R]Item Evaluasi Akhir PCRA
--   pcra_icra_evaluasi_konstruksi : [R]Evaluasi Akhir Risiko Pra Konstruksi/PCRA
--   pcra_icra_rekap_status_proyek : [R]Rekap Status Proyek PCRA/ICRA
--   pcra_icra_jadwal_monitoring_konstruksi : [R]Jadwal Monitoring PCRA
--   pcra_icra_jadwal_monitoring_infeksi : [R]Jadwal Monitoring ICRA
--   pcra_icra_pengingat_monitoring_konstruksi : [R]Pengingat Monitoring PCRA
--   pcra_icra_pengingat_monitoring_infeksi : [R]Pengingat Monitoring ICRA
--   pcra_icra_analisis_temuan_konstruksi : [R]Analisis Temuan PCRA
--   pcra_icra_analisis_temuan_infeksi : [R]Analisis Temuan ICRA
--   pcra_icra_rekap_kinerja_kontraktor : [R]Rekap Kinerja Kontraktor PCRA/ICRA
--   pcra_icra_rekap_kepatuhan_konstruksi : [R]Rekap Kepatuhan Monitoring PCRA
--   pcra_icra_rekap_kepatuhan_infeksi : [R]Rekap Kepatuhan Monitoring ICRA
--   rekap_kepatuhan_kebersihan_tangan : [C]Rekap Kepatuhan Kebersihan Tangan
--   skp_rekap_kepatuhan_petugas : [C]Rekap Kepatuhan Petugas SKP
--   rekap_kepatuhan_bundle_hais : [C]Rekap Kepatuhan Bundle HAIs
--   rekap_kepatuhan_audit_ppi : [C]Rekap Kepatuhan Audit PPI
--   rekap_pasien_isolasi : [J]Rekap Pasien Isolasi
--   penilaian_awal_keperawatan_invasif_non_bedah : [M]Pengkajian Awal Keperawatan Tindakan Invasif Non Bedah
--   satu_sehat_kirim_nutritionorder : [L]Kirim Permintaan Diet Satu Sehat
--   satu_sehat_mapping_diet : [L]Mapping Diet Satu Sehat

ALTER TABLE `user`
  ADD COLUMN IF NOT EXISTS `profil_ringkas_rawat_jalan` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `hasil_usg_testis` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `hasil_usg_kepala` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `hasil_usg_mammae` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `hasil_spirometri` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `surat_pernyataan_bersedia_dirujuk` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `surat_kesediaan_menunggu_igd` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penilaian_awal_medis_gigi_mulut` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `laporan_meso` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_kelas_kewaspadaan` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_matriks_kelas_kewaspadaan` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_pengkajian_risiko_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_item_monitoring_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_monitoring_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_item_evaluasi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_evaluasi_akhir` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_item_monitoring_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_monitoring_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_item_evaluasi_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_evaluasi_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_rekap_status_proyek` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_jadwal_monitoring_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_jadwal_monitoring_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_pengingat_monitoring_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_pengingat_monitoring_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_analisis_temuan_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_analisis_temuan_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_rekap_kinerja_kontraktor` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_rekap_kepatuhan_konstruksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pcra_icra_rekap_kepatuhan_infeksi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `rekap_kepatuhan_kebersihan_tangan` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `skp_rekap_kepatuhan_petugas` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `rekap_kepatuhan_bundle_hais` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `rekap_kepatuhan_audit_ppi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `rekap_pasien_isolasi` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `penilaian_awal_keperawatan_invasif_non_bedah` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `satu_sehat_kirim_nutritionorder` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `satu_sehat_mapping_diet` enum('true','false') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL;
