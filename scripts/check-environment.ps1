Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

function Test-PortFree {
    param([int]$Port)

    $connection = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
    return -not $connection
}

Write-Host "Checking Docker..."
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw "Docker was not found. Install and start Docker Desktop first."
}

$dockerVersion = docker version --format "{{.Server.Version}}" 2>$null
if (-not $dockerVersion) {
    throw "Docker is installed but the daemon is not running. Start Docker Desktop first."
}
Write-Host "Docker server version: $dockerVersion"

Write-Host "Checking docker compose..."
$composeVersion = docker compose version --short 2>$null
if (-not $composeVersion) {
    throw "docker compose is unavailable. Update Docker Desktop."
}
Write-Host "Docker Compose version: $composeVersion"

Write-Host "Checking .env..."
if (-not (Test-Path ".env")) {
    Write-Warning ".env does not exist. Copy .env.example to .env before starting."
} else {
    Write-Host ".env found."
}

Write-Host "Checking ports..."
foreach ($port in @(6185, 6199)) {
    if (Test-PortFree -Port $port) {
        Write-Host "Port $port is free."
    } else {
        Write-Warning "Port $port is already listening. Stop the conflicting service or change .env."
    }
}

Write-Host "Environment check finished."

