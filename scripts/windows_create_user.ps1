# windows_create_user.ps1
# Crée un utilisateur local et l'ajoute au groupe Administrators
# Génère des events 4720 / 4732 visibles dans Wazuh

param(
    [string]$UserName = "labuser",
    [string]$Password = "P@ssw0rd!2025"
)

Write-Host "[*] Création de l'utilisateur local $UserName..."

$securePass = ConvertTo-SecureString $Password -AsPlainText -Force

New-LocalUser -Name $UserName -Password $securePass -FullName "Lab User" -Description "User created for Wazuh demo" -PasswordNeverExpires:$true

Write-Host "[*] Ajout de l'utilisateur au groupe Administrators..."
Add-LocalGroupMember -Group "Administrators" -Member $UserName

Write-Host ""
Write-Host "=============================================="
Write-Host "[✓] Utilisateur créé et ajouté au groupe Administrators."
Write-Host "  - UserName : $UserName"
Write-Host "  - Events attendus : 4720, 4722, 4732 (Security log)"
Write-Host "=============================================="
