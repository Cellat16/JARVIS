@echo off
chcp 65001 > nul
title J.A.R.V.I.S. Kurulum

echo.
echo  ╔══════════════════════════════════════════╗
echo  ║         J.A.R.V.I.S. KURULUM            ║
echo  ║      Stark Industries - v9.4.1           ║
echo  ╚══════════════════════════════════════════╝
echo.

node --version > nul 2>&1
if errorlevel 1 (
    echo  [HATA] Node.js bulunamadi!
    echo  https://nodejs.org adresinden LTS surumu indirin.
    start https://nodejs.org
    pause
    exit
)
echo  [OK] Node.js bulundu.

if not exist node_modules (
    echo  [..] Bagimliliklar yukleniyor...
    npm install --silent
    echo  [OK] Bagimliliklar yuklendi.
)

set "SHORTCUT=%USERPROFILE%\Desktop\JARVIS.lnk"
if not exist "%SHORTCUT%" (
    echo.
    choice /C EH /M "Masaustu kisayolu olusturulsun mu"
    if errorlevel 1 if not errorlevel 2 call masaustu-kisayolu-olustur.bat
)

echo.
echo  [OK] JARVIS baslatiliyor...
npm start
pause

