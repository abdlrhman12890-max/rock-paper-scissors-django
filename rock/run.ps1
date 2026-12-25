$ErrorActionPreference = "Stop"

$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectDir

$VenvDir = Join-Path $ProjectDir "venv"

if (Test-Path $VenvDir) {
    Write-Host "[*] Removing existing venv..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force $VenvDir
}

Write-Host "[*] Creating new venv..." -ForegroundColor Cyan
if (Get-Command py -ErrorAction SilentlyContinue) {
    py -m venv $VenvDir
} else {
    python -m venv $VenvDir
}

$VenvPython = Join-Path $VenvDir "Scripts\python.exe"

Write-Host "[*] Installing Django..." -ForegroundColor Cyan
& $VenvPython -m pip install --upgrade pip
& $VenvPython -m pip install django

Write-Host "[*] Applying migrations..." -ForegroundColor Cyan
& $VenvPython manage.py migrate

Write-Host "[*] Starting server..." -ForegroundColor Green
& $VenvPython manage.py runserver
