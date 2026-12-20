@echo off
setlocal EnableExtensions
title SIMRS Khanza - simulasi sifat JDK 17+/18+ memakai JDK 15
rem ====================================================================
rem  Uji pendahuluan TANPA memasang JDK 25: jalankan aplikasi dengan
rem  JDK 15 yang sudah ada, tetapi dengan dua sifat JDK baru:
rem    --illegal-access=deny   refleksi ke bagian dalam JDK DITOLAK
rem                            (JDK 15 hanya memberi peringatan; JDK 17+ menolak)
rem    -Dfile.encoding=UTF-8   encoding bawaan UTF-8 (JDK 18+)
rem  Bila ada fitur yang rusak di sini, fitur itu akan rusak di JDK 25.
rem  Catatan: manifest.mf pada jar sudah membuka java.lang, sama seperti
rem  pada JALANKAN_JDK25.bat, sehingga yang terlihat adalah masalah SELAIN java.lang.
rem  Berkas ini hanya untuk JDK 15 (opsi --illegal-access dihapus di JDK 17).
rem ====================================================================

rem ------------------------- PENGATURAN -------------------------------
rem Folder JDK 15 (folder yang berisi bin\java.exe).
set "JDK15=C:\Program Files\Java\jdk-15"
set "MEM="
set "SIMPAN_LOG=1"
rem --------------------------------------------------------------------

set "JAVA_EXE=%JDK15%\bin\java.exe"
if not exist "%JAVA_EXE%" goto :tidakadajdk

set "ROOT=%~dp0.."
if exist "%~dp0SIMRSKhanza.jar" set "ROOT=%~dp0."
pushd "%ROOT%"
set "JAR="
if exist "dist\SIMRSKhanza.jar" set "JAR=dist\SIMRSKhanza.jar"
if not defined JAR if exist "SIMRSKhanza.jar" set "JAR=SIMRSKhanza.jar"
if not defined JAR goto :tidakadajar

set "FLAG=%MEM% -Dfile.encoding=UTF-8 --illegal-access=deny"
set "LOG=%~dp0log_simulasi_jdk15.txt"
echo Java   : %JAVA_EXE%
echo Berkas : %JAR%
"%JAVA_EXE%" -version
echo.

if "%SIMPAN_LOG%"=="1" goto :kelog
"%JAVA_EXE%" %FLAG% -jar "%JAR%" %*
goto :selesai

:kelog
echo Keluaran disimpan ke: %LOG%
echo ===== %DATE% %TIME% ===== > "%LOG%"
"%JAVA_EXE%" -version >> "%LOG%" 2>&1
echo Flag: %FLAG% >> "%LOG%"
"%JAVA_EXE%" %FLAG% -jar "%JAR%" %* >> "%LOG%" 2>&1

:selesai
set "KODE=%ERRORLEVEL%"
popd
if not "%KODE%"=="0" (
  echo.
  echo Aplikasi berhenti dengan kode %KODE%. Kirim isi jdk25\log_simulasi_jdk15.txt bila perlu.
  pause
)
exit /b %KODE%

:tidakadajdk
echo JDK 15 tidak ditemukan di: %JAVA_EXE%
echo Perbaiki baris  set "JDK15=..."  di berkas ini.
pause
exit /b 1

:tidakadajar
echo SIMRSKhanza.jar tidak ditemukan (dicari di dist\ dan di folder ini).
echo Jalankan Clean and Build di NetBeans dahulu.
popd
pause
exit /b 1
