# run-chrome.ps1
$chromeUrl = "https://dl.google.com/chrome/install/latest/chrome_installer.exe"
$installer = "$env:TEMP\chrome_installer.exe"

Write-Host "[*] Descargando Google Chrome..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $chromeUrl -OutFile $installer -UseBasicParsing

Unblock-File -Path $installer

Write-Host "[*] Instalando Google Chrome..." -ForegroundColor Green
Start-Process $installer -ArgumentList "/silent", "/install" -Wait

Write-Host "[+] Google Chrome instalado correctamente." -ForegroundColor Green