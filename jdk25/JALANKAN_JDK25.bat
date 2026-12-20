@echo off
setlocal EnableExtensions
title SIMRS Khanza - uji JDK 25
rem ====================================================================
rem  SIMRS Khanza - jalankan dengan JDK 25 (cabang rsam-jdk25)
rem  Letakkan berkas ini di folder "jdk25" di dalam folder proyek,
rem  atau di samping SIMRSKhanza.jar hasil deploy. Edit hanya bagian
rem  PENGATURAN di bawah. Baca BACA_DULU_JDK25.txt.
rem ====================================================================

rem ------------------------- PENGATURAN -------------------------------
rem Folder JDK 25 (folder yang berisi bin\java.exe).
rem Kosongkan ("") bila perintah "java" di PATH sudah JDK 25.
set "JDK25=C:\Program Files\Java\jdk-25"

rem Memori maksimum. Kosong = bawaan JVM. Contoh: set "MEM=-Xmx2g"
set "MEM="

rem Encoding berkas. UTF-8 = bawaan JDK 18+ (jadi sama di semua PC).
rem Untuk meniru perilaku lama Windows (Cp1252) ganti menjadi COMPAT:
rem   set "ENC=-Dfile.encoding=COMPAT"
set "ENC=-Dfile.encoding=UTF-8"

rem 1 = simpan semua keluaran ke jdk25\log_jdk25.txt, 0 = tampil di jendela ini.
set "SIMPAN_LOG=1"

rem ------------------------- FLAG JDK 25 ------------------------------
rem Pustaka lama di lib\ memakai refleksi ke java.lang. Sejak JDK 16/17
rem hal itu ditolak kecuali dibuka dengan --add-opens.
set "BUKA=--add-opens java.base/java.lang=ALL-UNNAMED"
rem Hapus "rem " di baris berikut HANYA bila di log muncul
rem InaccessibleObjectException untuk paket selain java.lang:
rem set "BUKA=%BUKA% --add-opens java.base/java.util=ALL-UNNAMED --add-opens java.base/java.io=ALL-UNNAMED --add-opens java.base/java.net=ALL-UNNAMED --add-opens java.base/java.text=ALL-UNNAMED --add-opens java.base/java.lang.reflect=ALL-UNNAMED --add-opens java.desktop/java.awt=ALL-UNNAMED --add-opens java.desktop/javax.swing=ALL-UNNAMED"

rem JDK 24+ memberi peringatan untuk pustaka yang memuat kode native
rem (JavaFX, JNA, SQLite, dll). Flag ini mengizinkannya tanpa peringatan.
set "NATIF=--enable-native-access=ALL-UNNAMED"
rem --------------------------------------------------------------------

set "JAVA_EXE=java"
if "%JDK25%"=="" goto :cariberkas
set "JAVA_EXE=%JDK25%\bin\java.exe"
if not exist "%JAVA_EXE%" goto :tidakadajdk

:cariberkas
set "ROOT=%~dp0.."
if exist "%~dp0SIMRSKhanza.jar" set "ROOT=%~dp0."
pushd "%ROOT%"
set "JAR="
if exist "dist\SIMRSKhanza.jar" set "JAR=dist\SIMRSKhanza.jar"
if not defined JAR if exist "SIMRSKhanza.jar" set "JAR=SIMRSKhanza.jar"
if not defined JAR goto :tidakadajar

set "LOG=%~dp0log_jdk25.txt"
echo Java   : %JAVA_EXE%
echo Berkas : %JAR%
echo Folder : %CD%
"%JAVA_EXE%" -version
echo.

if "%SIMPAN_LOG%"=="1" goto :kelog
"%JAVA_EXE%" %MEM% %ENC% %BUKA% %NATIF% -jar "%JAR%" %*
goto :selesai

:kelog
echo Keluaran disimpan ke: %LOG%
echo ===== %DATE% %TIME% ===== > "%LOG%"
"%JAVA_EXE%" -version >> "%LOG%" 2>&1
echo Flag: %MEM% %ENC% %BUKA% %NATIF% >> "%LOG%"
"%JAVA_EXE%" %MEM% %ENC% %BUKA% %NATIF% -jar "%JAR%" %* >> "%LOG%" 2>&1

:selesai
set "KODE=%ERRORLEVEL%"
popd
if not "%KODE%"=="0" (
  echo.
  echo Aplikasi berhenti dengan kode %KODE%. Kirim isi jdk25\log_jdk25.txt bila perlu.
  pause
)
exit /b %KODE%

:tidakadajdk
echo JDK 25 tidak ditemukan di: %JAVA_EXE%
echo Perbaiki baris  set "JDK25=..."  di berkas ini.
pause
exit /b 1

:tidakadajar
echo SIMRSKhanza.jar tidak ditemukan (dicari di dist\ dan di folder ini).
echo Jalankan Clean and Build di NetBeans dahulu.
popd
pause
exit /b 1
