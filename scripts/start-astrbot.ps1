Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created .env from .env.example."
}

docker compose --env-file .env -f compose.yml up -d

Write-Host ""
Write-Host "AstrBot is starting."
Write-Host "WebUI:  http://127.0.0.1:6185"
Write-Host "OneBot: ws://127.0.0.1:6199/ws"
Write-Host ""
Write-Host "Use .\scripts\logs-astrbot.ps1 to watch logs."

