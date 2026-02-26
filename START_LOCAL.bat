@echo off
echo ========================================
echo  Hackathon Phase II - Quick Start
echo ========================================
echo.

echo [1/3] Starting Backend Server...
start cmd /k "cd /d %~dp0backend && .\venv\Scripts\activate && uvicorn src.main:app --host 0.0.0.0 --port 8000 --reload"
timeout /t 5 /nobreak >nul

echo [2/3] Starting Frontend Server...
start cmd /k "cd /d %~dp0frontend && npm run dev"
timeout /t 3 /nobreak >nul

echo.
echo ========================================
echo  Servers Starting...
echo ========================================
echo.
echo Backend API: http://localhost:8000
echo API Docs:    http://localhost:8000/docs
echo Frontend:    http://localhost:3000
echo.
echo Press any key to exit this window...
pause >nul
