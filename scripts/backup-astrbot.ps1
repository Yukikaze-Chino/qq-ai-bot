Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

$Source = Join-Path $Root "data\astrbot"
if (-not (Test-Path $Source)) {
    throw "No AstrBot data directory found at $Source. Start AstrBot at least once before backing up."
}

$BackupDir = Join-Path $Root "backups"
New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null

$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$Destination = Join-Path $BackupDir "astrbot-data-$Timestamp.zip"

Compress-Archive -Path (Join-Path $Source "*") -DestinationPath $Destination -Force
Write-Host "Backup created: $Destination"

