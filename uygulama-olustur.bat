@echo off
chcp 65001 >nul
title Kontrol Hizmetleri Puantaj Cetveli - Derleme

echo.
echo ==========================================
echo   KONTROL HIZMETLERI PUANTAJ CETVELI
echo   Uygulama Olusturucu
echo ==========================================
echo.

REM Proje klasorune gec
cd /d "%~dp0"

REM Go kontrolu
where go >nul 2>&1
if errorlevel 1 (
    echo HATA: Go bilgisayarda bulunamadi.
    echo https://go.dev/dl/ adresinden Go kurmalisin.
    pause
    exit /b 1
)

echo [1/4] Go bulundu.
echo.

REM icon.ico kontrolu
if not exist "icon.ico" (
    echo HATA: icon.ico dosyasi proje klasorunde bulunamadi.
    echo Mavi ikon dosyasinin adini icon.ico yapip bu klasore koy.
    pause
    exit /b 1
)

echo [2/4] icon.ico bulundu.
echo.

REM GOPATH konumunu al
for /f "delims=" %%i in ('go env GOPATH') do set "GOPATH_DIR=%%i"

REM rsrc kurulu degilse kur
if not exist "%GOPATH_DIR%\bin\rsrc.exe" (
    echo rsrc bulunamadi. Otomatik kuruluyor...
    go install github.com/akavel/rsrc@latest

    if errorlevel 1 (
        echo.
        echo HATA: rsrc kurulumu basarisiz.
        pause
        exit /b 1
    )
)

REM Eski ikon kaynagini sil
if exist "rsrc_windows_amd64.syso" (
    del /q "rsrc_windows_amd64.syso"
)

REM Yeni ikonu EXE kaynagina gom
"%GOPATH_DIR%\bin\rsrc.exe" -arch amd64 -ico "icon.ico" -o "rsrc_windows_amd64.syso"

if errorlevel 1 (
    echo.
    echo HATA: Ikon dosyasi hazirlanamadi.
    pause
    exit /b 1
)

echo [3/4] Mavi ikon hazirlandi.
echo.

REM Testleri calistir
echo Kod test ediliyor...
go test ./...

if errorlevel 1 (
    echo.
    echo HATA: Testler basarisiz.
    echo EXE olusturulmadi.
    pause
    exit /b 1
)

echo Testler basarili.
echo.

REM Eski EXE varsa sil
if exist "Kontrol-Hizmetleri-Puantaj-Cetveli.exe" (
    del /q "Kontrol-Hizmetleri-Puantaj-Cetveli.exe"
)

REM Yeni EXE olustur
go build -trimpath -ldflags="-H=windowsgui -s -w" -o "Kontrol Hizmetleri Puantaj Cetveli.exe" .

if errorlevel 1 (
    echo.
    echo HATA: Uygulama derlenemedi.
    pause
    exit /b 1
)

echo.
echo [4/4] Uygulama basariyla olusturuldu.
echo.
echo ==========================================
echo DOSYA:
echo %CD%\Kontrol Hizmetleri Puantaj Cetveli.exe
echo ==========================================
echo.

pause