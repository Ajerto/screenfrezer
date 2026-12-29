# ==========================================
# VUL HIER JOUW EIGEN GEGEVENS IN
# ==========================================
$AppNaam = "app1"
$DownloadUrl = "https://github.com/Ajerto/screenfrezer/releases/download/release/Screenfrezer.exe"


# ==========================================
# HIERONDER HOEF JE NIETS AAN TE PASSEN
# ==========================================
$ErrorActionPreference = "Stop"
$DoelMap = "$env:LOCALAPPDATA\$AppNaam"
$AppPad = "$DoelMap\$AppNaam.exe"

Write-Host "Installation of $AppNaam starting" -ForegroundColor Cyan

# 1. Maak de installatiemap aan
if (!(Test-Path $DoelMap)) {
    New-Item -ItemType Directory -Force -Path $DoelMap | Out-Null
}

# 2. Download het .exe bestand
Write-Host "Bestand downloaden..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $DownloadUrl -OutFile $AppPad

# 3. Voeg de map toe aan Windows PATH (zodat '$AppNaam' overal als commando werkt)
$HuidigePath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($HuidigePath -notlike "*$DoelMap*") {
    [Environment]::SetEnvironmentVariable("Path", "$HuidigePath;$DoelMap", "User")
    $env:Path += ";$DoelMap"
    Write-Host "Commando '$AppNaam' is registered in windows" -ForegroundColor Green
}

# 4. Start de app direct op
Write-Host "$AppNaam loading..." -ForegroundColor Green
Start-Process -FilePath $AppPad