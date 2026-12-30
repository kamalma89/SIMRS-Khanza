SQL KHUSUS CABANG rsam
======================
Isi folder ini hanya modifikasi database yang dipakai kode cabang rsam.

URUTAN (jalankan berurutan menurut nomor folder, lalu nama berkas)
  1_bedah_anestesi/01_tabel_baru.sql
  1_bedah_anestesi/02_persetujuan_pasien_penandaan.sql
  1_bedah_anestesi/03_jam_persetujuan_penandaan.sql
      RM Bedah/Anestesi, penandaan lokasi luka (+ jam persetujuan), hak akses user
  2_surat_persetujuan/04_jam_persetujuan_penolakan_tindakan.sql
  2_surat_persetujuan/05_jam_persetujuan_umum_dan_penolakan_tindakan.sql
  2_surat_persetujuan/persetujuan_penolakan_tindakan.sql
      kolom waktu_persetujuan pada surat persetujuan umum/penolakan; Suami/Istri
  3_perencanaan_pulang/06_perencanaan_pulang_dewasa_kebidanan.sql
      7 kolom perencanaan pulang pada penilaian awal keperawatan ranap dewasa dan kebidanan
  4_pencegahan_jatuh/01_tabel_pelaksanaan_pencegahan_jatuh.sql
  4_pencegahan_jatuh/02_hak_akses_user.sql
  4_pencegahan_jatuh/03_ubah_kolom_saran_menjadi_text.sql
      6 tabel pelaksanaan_pencegahan_jatuh_*, hak akses user, kolom saran jadi TEXT
  5_handover/01_tabel_handover.sql
  5_handover/02_hak_akses_user.sql
      tabel handover dan validasi_handover, hak akses user
  6_pemberi_informasi/01_pemberi_informasi.sql
      pemberi_informasi dan jenis_pemberi_informasi (Dokter/Perawat)
  8_pelaksanaan_edukasi/01_metode_edukasi.sql
      Metode edukasi pada Pelaksanaan Informasi dan Edukasi diperluas menjadi 7 pilihan
      (Ceramah, Diskusi, Demonstrasi, Simulasi, Observasi, Praktik Langsung, Lain-lain)
  9_akses_upstream/01_hak_akses_user_upstream.sql
      38 kolom hak akses baru dari upstream pada tabel user. Hanya untuk cabang
      rsam-jdk25: akses.java dan DlgUser.java di cabang itu sudah menyertakannya.
      WAJIB dijalankan sebelum aplikasi hasil build cabang itu dibuka.
  10_update_upstream/  (hanya cabang rsam-jdk25; jalankan SETELAH folder 1 sampai 9)
  10_update_upstream/01_tabel_baru.sql
      70 tabel baru dari upstream (struktur saja). Tabel alergi_pasien lama rsam
      (8 kolom, tidak dipakai kode) otomatis diganti namanya menjadi alergi_pasien_lama.
  10_update_upstream/02_kolom_baru.sql
      3.421 kolom baru (id_observation_*, id_condition_*, id_careplan_*, id_composition,
      dan lain-lain, untuk SATUSEHAT) pada tabel yang sudah ada. Pada 7 tabel
      penilaian_awal_keperawatan_ranap (+masalah/rencana), ..._kebidanan_ranap dan
      ..._ranap_bayi (+masalah/rencana) kolom baru ditambahkan DI UJUNG tabel (tanpa AFTER),
      setelah 7 kolom Perencanaan Pulang rsam, agar INSERT posisional form versi rsam+upstream
      cocok. Jalankan folder 3_perencanaan_pulang lebih dulu seperti biasa (urutan folder).
  10_update_upstream/03_ubah_tipe_kolom.sql
      86 pelebaran kolom (varchar lebih panjang, nilai enum bertambah).
  10_update_upstream/04_hak_akses_user_lanjutan.sql
      12 kolom hak akses upstream lanjutan pada tabel user. WAJIB (login gagal tanpanya).
  10_update_upstream/05_data_master_awal.sql
      Data master awal untuk tabel baru (masalah/rencana keperawatan intensif, item PCRA/ICRA).
  10_update_upstream/06_index_opsional.sql
      OPSIONAL: 32 index tanggal untuk mempercepat laporan. Lambat pada tabel besar,
      jalankan di luar jam pelayanan.

CARA MENJALANKAN
  Pilih database SIMRS yang dipakai (USE nama_database;) lalu jalankan skrip
  sesuai urutan di bawah, misalnya lewat HeidiSQL/Navicat atau:
      mysql -u root -p nama_database < sql/1_bedah_anestesi/01_tabel_baru.sql
  Semua skrip aman dijalankan berulang (CREATE TABLE IF NOT EXISTS,
  ADD COLUMN IF NOT EXISTS, atau dicek lewat information_schema).
  Butuh MariaDB 10.0.2 ke atas. Cadangkan database sebelum menjalankan.
  File sik.sql TIDAK diubah; folder ini hanya berisi modifikasi cabang ini.

CATATAN PENTING
  Tabel penandaan_lokasi_luka, catatan_durante_anestesi dan
  catatan_observasi_ruang_pulih sudah ada di database RS dan dipakai apa
  adanya. Tabel itu TIDAK ada di sik.sql repo ini dan tidak dibuat oleh skrip
  mana pun di sini. 02_persetujuan_pasien_penandaan.sql memerlukan
  penandaan_lokasi_luka sudah ada (foreign key). Pada database kosong yang
  hanya berisi sik.sql dari repo, skrip itu akan gagal sampai tabel tersebut
  dibuat (misalnya dari sik.sql resmi yang lebih baru).

CATATAN folder 10_update_upstream
  Diuji pada salinan database rsam (MariaDB 10.11): skrip 1 sampai 9 lalu 10_01 sampai
  10_05 dijalankan dua kali berturut-turut tanpa galat. Setelah itu struktur semua tabel
  yang berubah sama dengan upstream (kolom dan urutannya; pengecualian 7 tabel penilaian awal
  ranap/kebidanan/bayi: kolom rsam tetap sebelum kolom baru upstream), tabel user berisi 1287
  kolom, dan jumlah nilai pada 1.946 perintah INSERT posisional di kode sama dengan jumlah
  kolom tabel. Jumlah kolom akhir: ranap 257, kebidanan_ranap 237, ranap_bayi 238.

TIDAK DIPAKAI CABANG INI
  Filter kamar ranap (mapping_kelompok_ranap) hanya ada di cabang rsph.
