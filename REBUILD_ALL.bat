@echo off
echo ========================================
echo  Complete Rebuild - Todo Application
echo ========================================
echo.

cd /d %~dp0

echo [1/6] Stopping all containers...
docker-compose down
echo Done.
echo.

echo [2/6] Removing old images...
docker rmi todo-backend:latest todo-frontend:latest 2>nul
echo Done.
echo.

echo [3/6] Building backend image...
cd backend
docker build -t todo-backend:latest .
if %errorlevel% neq 0 (
    echo ERROR: Backend build failed!
    cd ..
    pause
    exit /b 1
)
cd ..
echo Backend built successfully.
echo.

echo [4/6] Building frontend image...
cd frontend
docker build -t todo-frontend:latest .
if %errorlevel% neq 0 (
    echo ERROR: Frontend build failed!
    cd ..
    pause
    exit /b 1
)
cd ..
echo Frontend built successfully.
echo.

echo [5/6] Starting containers...
docker-compose up -d
echo Done.
echo.

echo [6/6] Waiting for services to start...
timeout /t 15 /nobreak >nul
echo Done.
echo.

echo ========================================
echo  Status:
echo ========================================
docker-compose ps
echo.

echo ========================================
echo  Testing Endpoints:
echo ========================================
echo.
echo Testing Backend...
curl -s http://localhost:8000/
echo.
echo.
echo Testing Frontend...
curl -s -o nul -w "HTTP Status: %%{http_code}\n" http://localhost:3000/
echo.

echo ========================================
echo  Access URLs:
echo ========================================
echo Backend:  http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo Frontend: http://localhost:3000
echo.
echo If frontend shows ERR_EMPTY_RESPONSE,
echo check the logs: docker-compose logs frontend
echo.
echo Press any key to exit...
pause >nul
