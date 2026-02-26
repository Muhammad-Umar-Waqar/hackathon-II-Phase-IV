# Hackathon Phase II - Quick Start Script
# Run this in PowerShell: .\START.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Hackathon Phase II - Quick Start" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Set location to script directory
Set-Location $PSScriptRoot

# Start Backend
Write-Host "[1/3] Starting Backend Server..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", @"
    Set-Location '$PSScriptRoot\backend'
    .'.\venv\Scripts\Activate.ps1'
    Write-Host 'Starting FastAPI backend on port 8000...' -ForegroundColor Yellow
    uvicorn src.main:app --host 0.0.0.0 --port 8000 --reload
"@

# Wait for backend to initialize
Start-Sleep -Seconds 5

# Start Frontend
Write-Host "[2/3] Starting Frontend Server..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", @"
    Set-Location '$PSScriptRoot\frontend'
    Write-Host 'Starting Next.js frontend on port 3000...' -ForegroundColor Yellow
    npm run dev
"@

Write-Host ""
Write-Host "[3/3] Servers Starting..." -ForegroundColor Green
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Access Points:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Backend API:   http://localhost:8000" -ForegroundColor White
Write-Host " API Docs:      http://localhost:8000/docs" -ForegroundColor White
Write-Host " Frontend:      http://localhost:3000" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to exit this window..." -ForegroundColor Gray

$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
