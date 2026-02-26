@echo off
echo ========================================
echo  Docker Desktop WSL Repair Script
echo ========================================
echo.
echo This script will:
echo 1. Shutdown WSL
echo 2. Restart Docker services
echo 3. Verify Docker is running
echo.
echo Starting repair...
echo.

echo [1/3] Shutting down WSL...
wsl --shutdown
timeout /t 3 /nobreak >nul
echo Done.

echo [2/3] Waiting for Docker Desktop to restart...
echo Please wait 10 seconds...
timeout /t 10 /nobreak >nul
echo Done.

echo [3/3] Verifying Docker...
docker ps >nul 2>&1
if %errorlevel% equ 0 (
    echo SUCCESS: Docker is running!
    echo.
    echo You can now build Docker images.
) else (
    echo ERROR: Docker is still not running.
    echo.
    echo Please try:
    echo 1. Quit Docker Desktop from system tray
    echo 2. Restart Docker Desktop from Start menu
    echo 3. Wait for whale icon to be steady
)

echo.
echo Press any key to exit...
pause >nul
