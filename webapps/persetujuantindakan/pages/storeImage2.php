<?php
    require_once('../../conf/conf.php');
    ini_set("session.cookie_httponly","1");
    ini_set("session.cookie_samesite","Lax");
    ini_set("session.use_strict_mode","1");
    if((!empty($_SERVER["HTTPS"])&&($_SERVER["HTTPS"]!=="off"))||(isset($_SERVER["HTTP_X_FORWARDED_PROTO"])&&($_SERVER["HTTP_X_FORWARDED_PROTO"]==="https"))){
        ini_set("session.cookie_secure","1");
    }
    session_start();
    if(!isset($_SESSION['ses_admin_persetujuantindakan'])){
        exit(header("Location:../index.php"));
    }
    $nopernyataan = validTeks4((isset($_POST["nopernyataan"])?$_POST["nopernyataan"]:""),20);
    // Waktu verifikasi = waktu foto diambil menurut jam server webapp (dikirim halaman kamera); bila tidak valid pakai now() server database.
    $waktuSql    = "now()";
    $waktu_ambil = isset($_POST["waktu_ambil"]) ? trim($_POST["waktu_ambil"]) : "";
    if(preg_match('/^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$/',$waktu_ambil)){
        if(abs(strtotime($waktu_ambil)-strtotime(getOne("select now()"))) <= 3600){
            $waktuSql = "'".$waktu_ambil."'";
        }
    }

    $img            = isset($_POST["image"])?$_POST["image"]:"";
    $folderPath     = "upload/";
    $image_parts    = explode(";base64,", $img);
    $image_base64   = isset($image_parts[1])?base64_decode($image_parts[1],true):false;
    if(($image_base64===false)||(substr($image_base64,0,3)!=="\xFF\xD8\xFF")){
        exit("<center><br><br><font face='tahoma' size='4' color='#545454'>Gambar belum diambil atau tidak valid, silahkan ulangi ..!!</font></center>");
    }
    $fileName       = namaFileAcak("jpeg");
    $file           = $folderPath . $fileName;

    $urlKembali = '../login.php?iyem='.encrypt_decrypt('{"usere":"'.USERHYBRIDWEB.'","passwordte":"'.buatPassHybrid().'"}','e');
    $htmlHead   = "<head><title>SIMKES Khanza</title><link rel='stylesheet' href='../css/bootstrap.min.css'/><style>#results { padding:0px; background:#EEFFEE; width:490; height:390 }</style></head>";

    try {
        // waktu_persetujuan = tanggal & jam foto persetujuan diambil (kolom dibuat oleh sql/05).
        // Bila sql/04 belum dijalankan (jumlah kolom tidak cocok), simpan tanpa jam agar tetap berfungsi.
        try {
            Tambah3("bukti_persetujuan_penolakan_tindakan_saksikeluarga","'".$nopernyataan."','pages/upload/$fileName',".$waktuSql);
        } catch (mysqli_sql_exception $e1) {
            if($e1->getCode() != 1136){
                throw $e1;
            }
            Tambah3("bukti_persetujuan_penolakan_tindakan_saksikeluarga","'".$nopernyataan."','pages/upload/$fileName'");
        }
        if(@file_put_contents($file, $image_base64)===false){
            Hapus2("bukti_persetujuan_penolakan_tindakan_saksikeluarga","photo='pages/upload/$fileName'");
            exit($htmlHead."<body><center>Gagal menyimpan gambar, silahkan ulangi ..!! <br><a href='".$urlKembali."' class='btn btn-secondary'>Kembali</a></center></body>");
        }
        $waktuTampil = ($waktuSql=="now()") ? getOne("select DATE_FORMAT(now(),'%d-%m-%Y %H:%i:%s')") : date('d-m-Y H:i:s',strtotime($waktu_ambil));
        echo $htmlHead."<body><center>Proses Pengambilan Persetujuan Saksi 1 Keluarga Sudah Selesai ..!! <br>Waktu verifikasi : ".$waktuTampil."<br><a href='".$urlKembali."' class='btn btn-secondary'>Kembali</a></center></body>";
    } catch (mysqli_sql_exception $e) {
        if($e->getCode() == 1062){
            echo $htmlHead."<body><center>Gagal, kemungkinan sudah dilakukan pengambilan persetujuan sebelumnya ..!! <br><a href='".$urlKembali."' class='btn btn-secondary'>Kembali</a></center></body>";
        } else {
            echo $htmlHead."<body><center>Gagal, silahkan ulangi ..!! <br><a href='".$urlKembali."' class='btn btn-secondary'>Kembali</a></center></body>";
        }
    }
?>