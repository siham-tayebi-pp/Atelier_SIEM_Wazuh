# install_sysmon_windows.ps1
# Installation rapide de Sysmon (EDR enrichi) avec une config par défaut

$sysmonUrl = "https://download.sysinternals.com/files/Sysmon.zip"
$dest = "C:\Temp\Sysmon.zip"
$extractPath = "C:\Temp\Sysmon"

Write-Host "[*] Téléchargement de Sysmon..."
Invoke-WebRequest -Uri $sysmonUrl -OutFile $dest

Write-Host "[*] Extraction..."
Expand-Archive -Path $dest -DestinationPath $extractPath -Force

$sysmonExe = Join-Path $extractPath "Sysmon64.exe"

Write-Host "[*] Installation de Sysmon avec config basique (log complet)..."
& $sysmonExe -i -accepteula -n

Write-Host ""
Write-Host "=============================================="
Write-Host "[✓] Sysmon installé."
Write-Host "Les events Sysmon seront visibles dans le journal Windows (Applications and Services Logs > Microsoft > Windows > Sysmon)."
Write-Host "Puis collectés par Wazuh si la configuration est en place."
Write-Host "=============================================="
