-- =====================================================================
-- SIMRS Khanza - cabang rsam-jdk25 : perubahan tipe kolom (86 kolom, hampir semuanya pelebaran)
-- Pelebaran varchar, penambahan nilai enum, dan default '' pada kolom id_* SATUSEHAT.
-- Nilai enum lama dipertahankan (nilai baru ditambahkan) supaya data lama tidak hilang.
-- Foreign key yang menyangkut kolom ini (15 buah) dilepas dulu lalu dipasang kembali.
-- Sumber : selisih sik.sql upstream mas-elkhanza/simrs-khanza (commit ae52197de7 -> b466f50655, 10 Nov - 30 Des 2026).
-- Aman dijalankan berulang (IF NOT EXISTS / IF EXISTS). Butuh MariaDB 10.0.2 ke atas.
-- Pilih dulu database SIMRS (USE nama_database;) dan CADANGKAN database sebelum menjalankan.
-- Jalankan SEBELUM aplikasi hasil build cabang ini dibuka.
-- =====================================================================

SET @OLD_FK=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;

-- 1. lepas foreign key
ALTER TABLE `admisi_skoring_tolac` DROP FOREIGN KEY IF EXISTS `admisi_skoring_tolac_ibfk_2`;
ALTER TABLE `bayar_beban_hutang_lain` DROP FOREIGN KEY IF EXISTS `bayar_beban_hutang_lain_ibfk_4`;
ALTER TABLE `bayar_piutang_jasa_perusahaan` DROP FOREIGN KEY IF EXISTS `bayar_piutang_jasa_perusahaan_ibfk_1`;
ALTER TABLE `bayar_piutang_jasa_perusahaan` DROP FOREIGN KEY IF EXISTS `bayar_piutang_jasa_perusahaan_ibfk_4`;
ALTER TABLE `bayar_piutang_lainlain` DROP FOREIGN KEY IF EXISTS `bayar_piutang_lainlain_ibfk_4`;
ALTER TABLE `labkesling_detail_pembayaran_pengujian_sampel` DROP FOREIGN KEY IF EXISTS `labkesling_detail_pembayaran_pengujian_sampel_ibfk_1`;
ALTER TABLE `mapping_penyakit_smart_klaim_bpjs` DROP FOREIGN KEY IF EXISTS `mapping_penyakit_smart_klaim_bpjs_ibfk_1`;
ALTER TABLE `pegawai` DROP FOREIGN KEY IF EXISTS `pegawai_ibfk_1`;
ALTER TABLE `permintaan_binrohtal` DROP FOREIGN KEY IF EXISTS `permintaan_binrohtal_ibfk_4`;
ALTER TABLE `skrining_tolac` DROP FOREIGN KEY IF EXISTS `skrining_tolac_ibfk_2`;
ALTER TABLE `surat_keluar_kendali` DROP FOREIGN KEY IF EXISTS `surat_keluar_kendali_ibfk_2`;
ALTER TABLE `surat_masuk_kendali` DROP FOREIGN KEY IF EXISTS `surat_masuk_kendali_ibfk_2`;
ALTER TABLE `surat_pengajuan_cuti_pasien` DROP FOREIGN KEY IF EXISTS `surat_pengajuan_cuti_pasien_ibfk_4`;
ALTER TABLE `tampjurnal` DROP FOREIGN KEY IF EXISTS `tampjurnal_ibfk_1`;
ALTER TABLE `tampjurnal2` DROP FOREIGN KEY IF EXISTS `tampjurnal2_ibfk_1`;

-- 2. ubah kolom
ALTER TABLE `admisi_skoring_tolac` MODIFY `kd_dokter` varchar(20) DEFAULT NULL;
ALTER TABLE `bayar_beban_hutang_lain` MODIFY `no_hutang` varchar(20) NOT NULL;
ALTER TABLE `bayar_piutang_jasa_perusahaan` MODIFY `kode_perusahaan` varchar(8) NOT NULL;
ALTER TABLE `bayar_piutang_jasa_perusahaan` MODIFY `no_piutang` varchar(20) NOT NULL;
ALTER TABLE `bayar_piutang_lainlain` MODIFY `nota_piutang` varchar(20) NOT NULL;
ALTER TABLE `catatan_keperawatan_ralan` MODIFY `uraian` varchar(2000) DEFAULT NULL;
ALTER TABLE `catatan_keperawatan_ranap` MODIFY `uraian` varchar(2000) DEFAULT NULL;
ALTER TABLE `data_triase_igd` MODIFY `id_observation_cara_masuk` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_alat_transportasi` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_alasan_kedatangan` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_macam_kasus` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_tekanan_darah` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_nadi` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_pernapasan` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_suhu` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_saturasi_o2` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_observation_nyeri` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igd` MODIFY `id_composition` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igddetail_skala1` MODIFY `id_observation_skala1` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igddetail_skala2` MODIFY `id_observation_skala2` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igddetail_skala3` MODIFY `id_observation_skala3` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igddetail_skala4` MODIFY `id_observation_skala4` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igddetail_skala5` MODIFY `id_observation_skala5` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdprimer` MODIFY `id_observation_keluhan_utama` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdprimer` MODIFY `id_observation_kebutuhan_khusus` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdprimer` MODIFY `id_observation_catatan` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdprimer` MODIFY `id_careplan_keputusan` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdsekunder` MODIFY `id_clinicalimpression_anamnesa` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdsekunder` MODIFY `id_observation_catatan` varchar(40) DEFAULT '';
ALTER TABLE `data_triase_igdsekunder` MODIFY `id_careplan_keputusan` varchar(40) DEFAULT '';
ALTER TABLE `labkesling_detail_pembayaran_pengujian_sampel` MODIFY `no_pembayaran` varchar(20) NOT NULL;
ALTER TABLE `mapping_penyakit_smart_klaim_bpjs` MODIFY `icd10` varchar(15) NOT NULL;
ALTER TABLE `pegawai` MODIFY `jnj_jabatan` varchar(10) NOT NULL;
ALTER TABLE `penilaian_awal_keperawatan_gigi` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_awal_keperawatan_igd_masalah` MODIFY `id_condition_masalah` varchar(40) DEFAULT '';
ALTER TABLE `penilaian_awal_keperawatan_kebidanan_ranap` MODIFY `alergi` varchar(80) NOT NULL;
ALTER TABLE `penilaian_awal_keperawatan_mata` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_awal_keperawatan_ralan` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_awal_keperawatan_ralan_bayi` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_awal_keperawatan_ralan_geriatri` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY `riwayat_alergi` varchar(80) NOT NULL;
ALTER TABLE `penilaian_awal_keperawatan_ranap` MODIFY `pemeriksaan_gastrointestinal_abdomen` enum('Supel','Asictes',' Tegang','Nyeri Tekan/Lepas','Lain-lain','Tegang') NOT NULL;
ALTER TABLE `penilaian_awal_keperawatan_ranap_bayi` MODIFY `alergi` varchar(80) NOT NULL;
ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` MODIFY `tinggal_bersama` enum('Suami','Orang Tua',' Teman','Anak','Sendiri','Lainnya','Teman') NOT NULL;
ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` MODIFY `kemampuan_bacatulis` enum('Baik',' Kurang','Tidak Bisa','Kurang') NOT NULL;
ALTER TABLE `penilaian_mcu` MODIFY `sinus_frontalis` enum('Tidak Ada','Ada','=','-') NOT NULL;
ALTER TABLE `penilaian_mcu` MODIFY `bibir` enum('Lembab','Kering','-') NOT NULL;
ALTER TABLE `penilaian_mcu` MODIFY `ictus_cordis` enum('Tidak Terlihat','Terlihat',' Teraba','Tidak Teraba','-','Teraba') NOT NULL;
ALTER TABLE `penilaian_medis_ralan` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY `kesadaran` enum('Compos Mentis','Apatis','Delirum','Somnolen','Sopor','Koma') NOT NULL;
ALTER TABLE `penilaian_medis_ralan_bedah` MODIFY `nyeri` varchar(50) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_bedah_mulut` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_gawat_darurat_psikiatri` MODIFY `riwayat_alergi` varchar(80) DEFAULT NULL;
ALTER TABLE `penilaian_medis_ralan_geriatri` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_jantung` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY `rpk` varchar(1000) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY `kesadaran` enum('Compos Mentis','Apatis','Delirum','Somnolen','Sopor','Koma') NOT NULL;
ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY `pemeriksaan` varchar(1000) NOT NULL;
ALTER TABLE `penilaian_medis_ralan_kulitdankelamin` MODIFY `tindakan` varchar(500) NOT NULL;
ALTER TABLE `penilaian_medis_ralan_mata` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_neurologi` MODIFY `kesadaran` enum('Compos Mentis','Apatis','Delirum','Somnolen','Sopor','Koma') NOT NULL;
ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY `kesadaran` enum('Compos Mentis','Apatis','Delirum','Somnolen','Sopor','Koma') NOT NULL;
ALTER TABLE `penilaian_medis_ralan_orthopedi` MODIFY `nyeri` varchar(50) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_paru` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_paru` MODIFY `kesadaran` enum('Compos Mentis','Apatis','Delirum','Somnolen','Sopor','Koma') NOT NULL;
ALTER TABLE `penilaian_medis_ralan_penyakit_dalam` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_psikiatrik` MODIFY `alergi` varchar(80) NOT NULL;
ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY `alergi` varchar(80) DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_rehab_medik` MODIFY `kesadaran` enum('Compos Mentis','Apatis','Delirum','Somnolen','Sopor','Koma') DEFAULT NULL;
ALTER TABLE `penilaian_medis_ralan_tht` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ralan_urologi` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ranap_jantung` MODIFY `alergi` varchar(80) NOT NULL DEFAULT '';
ALTER TABLE `penilaian_medis_ranap_psikiatrik` MODIFY `alergi` varchar(80) NOT NULL;
ALTER TABLE `permintaan_binrohtal` MODIFY `kd_bangsal` varchar(5) NOT NULL;
ALTER TABLE `skrining_nutrisi_lansia` MODIFY `nilai4` enum('0','1','2') NOT NULL;
ALTER TABLE `skrining_pneumonia_severity_index` MODIFY `skor_interpretasi` enum('Ditentukan Algoritma Awal','?70','71–90','91–130','>130','<=70') DEFAULT NULL;
ALTER TABLE `skrining_tolac` MODIFY `kd_dokter` varchar(20) DEFAULT NULL;
ALTER TABLE `surat_keluar_kendali` MODIFY `no_urut` varchar(15) NOT NULL;
ALTER TABLE `surat_masuk_kendali` MODIFY `no_urut` varchar(15) NOT NULL;
ALTER TABLE `surat_pengajuan_cuti_pasien` MODIFY `kd_bangsal` varchar(5) NOT NULL;
ALTER TABLE `surat_pulang_atas_permintaan_sendiri` MODIFY `hubungan` enum('Suami','Istri','Anak','Ayah','Ibu','Saudara','Keponakan','Diri Sendiri') NOT NULL;
ALTER TABLE `tampjurnal` MODIFY `kd_rek` varchar(15) NOT NULL;
ALTER TABLE `tampjurnal2` MODIFY `kd_rek` varchar(15) NOT NULL;

-- 3. pasang foreign key kembali
ALTER TABLE `admisi_skoring_tolac` ADD CONSTRAINT `admisi_skoring_tolac_ibfk_2` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON UPDATE CASCADE;
ALTER TABLE `bayar_beban_hutang_lain` ADD CONSTRAINT `bayar_beban_hutang_lain_ibfk_4` FOREIGN KEY (`no_hutang`) REFERENCES `beban_hutang_lain` (`no_hutang`) ON UPDATE CASCADE;
ALTER TABLE `bayar_piutang_jasa_perusahaan` ADD CONSTRAINT `bayar_piutang_jasa_perusahaan_ibfk_1` FOREIGN KEY (`kode_perusahaan`) REFERENCES `perusahaan_pasien` (`kode_perusahaan`) ON UPDATE CASCADE;
ALTER TABLE `bayar_piutang_jasa_perusahaan` ADD CONSTRAINT `bayar_piutang_jasa_perusahaan_ibfk_4` FOREIGN KEY (`no_piutang`) REFERENCES `piutang_jasa_perusahaan` (`no_piutang`) ON UPDATE CASCADE;
ALTER TABLE `bayar_piutang_lainlain` ADD CONSTRAINT `bayar_piutang_lainlain_ibfk_4` FOREIGN KEY (`nota_piutang`) REFERENCES `piutang_lainlain` (`nota_piutang`) ON UPDATE CASCADE;
ALTER TABLE `labkesling_detail_pembayaran_pengujian_sampel` ADD CONSTRAINT `labkesling_detail_pembayaran_pengujian_sampel_ibfk_1` FOREIGN KEY (`no_pembayaran`) REFERENCES `labkesling_pembayaran_pengujian_sampel` (`no_pembayaran`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `mapping_penyakit_smart_klaim_bpjs` ADD CONSTRAINT `mapping_penyakit_smart_klaim_bpjs_ibfk_1` FOREIGN KEY (`icd10`) REFERENCES `penyakit` (`kd_penyakit`) ON UPDATE CASCADE;
ALTER TABLE `pegawai` ADD CONSTRAINT `pegawai_ibfk_1` FOREIGN KEY (`jnj_jabatan`) REFERENCES `jnj_jabatan` (`kode`) ON UPDATE CASCADE;
ALTER TABLE `permintaan_binrohtal` ADD CONSTRAINT `permintaan_binrohtal_ibfk_4` FOREIGN KEY (`kd_bangsal`) REFERENCES `bangsal` (`kd_bangsal`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `skrining_tolac` ADD CONSTRAINT `skrining_tolac_ibfk_2` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `surat_keluar_kendali` ADD CONSTRAINT `surat_keluar_kendali_ibfk_2` FOREIGN KEY (`no_urut`) REFERENCES `surat_keluar` (`no_urut`) ON UPDATE CASCADE;
ALTER TABLE `surat_masuk_kendali` ADD CONSTRAINT `surat_masuk_kendali_ibfk_2` FOREIGN KEY (`no_urut`) REFERENCES `surat_masuk` (`no_urut`) ON UPDATE CASCADE;
ALTER TABLE `surat_pengajuan_cuti_pasien` ADD CONSTRAINT `surat_pengajuan_cuti_pasien_ibfk_4` FOREIGN KEY (`kd_bangsal`) REFERENCES `bangsal` (`kd_bangsal`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `tampjurnal` ADD CONSTRAINT `tampjurnal_ibfk_1` FOREIGN KEY (`kd_rek`) REFERENCES `rekening` (`kd_rek`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `tampjurnal2` ADD CONSTRAINT `tampjurnal2_ibfk_1` FOREIGN KEY (`kd_rek`) REFERENCES `rekening` (`kd_rek`) ON DELETE CASCADE ON UPDATE CASCADE;

SET FOREIGN_KEY_CHECKS=@OLD_FK;
