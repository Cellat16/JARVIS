@echo off
chcp 65001 > nul
title J.A.R.V.I.S. - Kısayol Oluşturucu

echo.
echo  Masaüstü kısayolu oluşturuluyor...

:: Klasörün tam yolunu al
set "JARVIS_DIR=%~dp0"
set "VBS_PATH=%JARVIS_DIR%jarvis-gizli-baslat.vbs"
set "SHORTCUT_PATH=%USERPROFILE%\Desktop\JARVIS.lnk"

:: PowerShell ile .lnk kısayolu oluştur
powershell -Command "$ws = New-Object -ComObject WScript.Shell; $sc = $ws.CreateShortcut('%SHORTCUT_PATH%'); $sc.TargetPath = 'wscript.exe'; $sc.Arguments = '\"%VBS_PATH%\"'; $sc.WorkingDirectory = '%JARVIS_DIR%'; $sc.Description = 'J.A.R.V.I.S. - AI Asistan'; $sc.Save()"

if exist "%SHORTCUT_PATH%" (
    echo.
    echo  [OK] Masaustunde "JARVIS" kisayolu olusturuldu!
    echo.
    echo  Artik masaustundeki JARVIS ikonuna cift tiklayabilirsin.
    echo  CMD penceresi acilmadan arka planda baslar.
    echo.
) else (
    echo.
    echo  [HATA] Kisayol olusturulamadi.
    echo  Manuel olarak masaustune surukle-birak yapabilirsin:
    echo  jarvis-gizli-baslat.vbs dosyasina sag tikla - Kisayol olustur
    echo.
)
pause
