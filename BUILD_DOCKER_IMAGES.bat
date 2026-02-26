@echo off
echo ========================================
echo  Build Docker Images Manually
echo ========================================
echo.

cd /d %~dp0

echo [1/4] Building Backend Image...
echo This may take 5-10 minutes on first build...
echo.

cd backend
docker build -t todo-backend:latest .
if %errorlevel% neq 0 (
    echo ERROR: Backend build failed!
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo Backend image built successfully!
echo.

echo [2/4] Building Frontend Image...
echo This may take 10-15 minutes on first build...
echo.

cd frontend
docker build -t todo-frontend:latest .
if %errorlevel% neq 0 (
    echo ERROR: Frontend build failed!
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo Frontend image built successfully!
echo.

echo [3/4] Listing all images...
echo.
docker images | findstr "todo-"

echo.
echo [4/4] Build Complete!
echo.
echo ========================================
echo  Images Ready
echo ========================================
echo.
echo Backend:  todo-backend:latest
echo Frontend: todo-frontend:latest
echo.
echo Next steps:
echo 1. Run: docker-compose up -d
echo 2. Or use: RUN_DOCKER.bat
echo.
echo Press any key to exit...
pause >nul
