# Docker Desktop Fix Script - Run in PowerShell as Administrator
# Right-click PowerShell → Run as Administrator, then: .\FIX_DOCKER.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Docker Desktop Complete Reset" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "WARNING: This will delete all Docker containers and images!" -ForegroundColor Yellow
Write-Host "Press Y to continue, any other key to cancel..." -ForegroundColor Yellow
$response = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
if ($response.Character -ne 'Y' -and $response.Character -ne 'y') {
    Write-Host "Cancelled." -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "[1/6] Stopping Docker processes..." -ForegroundColor Green
taskkill /F /IM "Docker Desktop.exe" 2>$null
taskkill /F /IM "com.docker.backend.exe" 2>$null
taskkill /F /IM "com.docker.frontend.exe" 2>$null
taskkill /F /IM "docker-proxy.exe" 2>$null
Start-Sleep -Seconds 2

Write-Host "[2/6] Shutting down WSL..." -ForegroundColor Green
wsl --shutdown
Start-Sleep -Seconds 3

Write-Host "[3/6] Removing Docker WSL data..." -ForegroundColor Green
if (Test-Path "$env:LOCALAPPDATA\Docker\wsl\data") {
    Remove-Item -Recurse -Force "$env:LOCALAPPDATA\Docker\wsl\data" -ErrorAction SilentlyContinue
    Write-Host "  - Removed WSL data" -ForegroundColor Gray
}
if (Test-Path "$env:LOCALAPPDATA\Docker\wsl\docker-data") {
    Remove-Item -Recurse -Force "$env:LOCALAPPDATA\Docker\wsl\docker-data" -ErrorAction SilentlyContinue
    Write-Host "  - Removed docker-data" -ForegroundColor Gray
}

Write-Host "[4/6] Unregistering Docker WSL distributions..." -ForegroundColor Green
wsl --unregister docker-desktop 2>$null
wsl --unregister docker-desktop-data 2>$null
Write-Host "  - Unregistered distributions" -ForegroundColor Gray

Write-Host "[5/6] Backing up settings..." -ForegroundColor Green
if (Test-Path "$env:APPDATA\Docker\settings.json") {
    Rename-Item "$env:APPDATA\Docker\settings.json" "settings.json.backup" -ErrorAction SilentlyContinue
    Write-Host "  - Settings backed up" -ForegroundColor Gray
}

Write-Host "[6/6] Waiting before restart..." -ForegroundColor Green
Start-Sleep -Seconds 5

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Reset Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "NEXT STEPS:" -ForegroundColor Yellow
Write-Host "1. Start Docker Desktop from Start menu" -ForegroundColor White
Write-Host "2. Wait 2-3 minutes for initialization" -ForegroundColor White
Write-Host "3. Test with: docker ps" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to test Docker now..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

Write-Host ""
Write-Host "Testing Docker..." -ForegroundColor Cyan
try {
    $result = docker ps 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "SUCCESS: Docker is running!" -ForegroundColor Green
        docker --version
    } else {
        Write-Host "Docker returned error (may need restart):" -ForegroundColor Yellow
        Write-Host $result
    }
} catch {
    Write-Host "Docker not ready yet - please restart Docker Desktop manually" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Done!" -ForegroundColor Green
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
