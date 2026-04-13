@echo off
chcp 65001 > nul
title J.A.R.V.I.S. - EXE Oluşturucu

echo.
echo  ╔══════════════════════════════════════════╗
echo  ║       J.A.R.V.I.S. EXE BUILDER          ║
echo  ╚══════════════════════════════════════════╝
echo.
echo  Bu işlem birkaç dakika sürebilir...
echo.

if not exist node_modules (
    echo  [..] Önce bağımlılıklar yükleniyor...
    npm install --silent
)

echo  [..] EXE oluşturuluyor...
npm run build

if errorlevel 1 (
    echo.
    echo  [HATA] EXE oluşturulamadı.
) else (
    echo.
    echo  [OK] EXE hazır! dist\ klasörüne bakın.
    explorer dist
)

pause
