# JARVIS Masaüstü Kısayolu Oluşturucu
$jarvisDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$vbsPath   = Join-Path $jarvisDir "jarvis-gizli-baslat.vbs"
$shortcut  = "$env:USERPROFILE\Desktop\JARVIS.lnk"

$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($shortcut)
$sc.TargetPath      = "wscript.exe"
$sc.Arguments       = "`"$vbsPath`""
$sc.WorkingDirectory = $jarvisDir
$sc.Description     = "J.A.R.V.I.S. - AI Asistan"
$sc.Save()

Write-Host ""
Write-Host "  [OK] Masaüstünde JARVIS kısayolu oluşturuldu!" -ForegroundColor Cyan
Write-Host "  Artık masaüstündeki JARVIS ikonuna çift tıklayabilirsin." -ForegroundColor Green
Write-Host ""
Start-Sleep -Seconds 3
