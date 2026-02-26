@echo off
echo ========================================
echo  Run Docker Containers
echo ========================================
echo.

cd /d %~dp0

echo [1/3] Starting containers...
docker-compose up -d

if %errorlevel% neq 0 (
    echo ERROR: Failed to start containers!
    echo.
    echo Try rebuilding images first:
    echo   BUILD_DOCKER_IMAGES.bat
    pause
    exit /b 1
)

echo Done!
echo.

echo [2/3] Waiting for services to start...
timeout /t 10 /nobreak >nul
echo Done!
echo.

echo [3/3] Container Status:
echo.
docker-compose ps

echo.
echo ========================================
echo  Services Running
echo ========================================
echo.
echo Backend API:  http://localhost:8000
echo API Docs:     http://localhost:8000/docs
echo Frontend:     http://localhost:3000
echo.
echo To view logs:
echo   docker-compose logs -f
echo.
echo To stop:
echo   docker-compose down
echo.
echo Press any key to exit...
pause >nul
