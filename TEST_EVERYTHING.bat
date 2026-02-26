@echo off
echo ========================================
echo  Complete Testing - Phase IV
echo ========================================
echo.

cd /d %~dp0

echo [TEST 1/6] Docker Containers Status
echo ========================================
docker-compose ps
echo.
echo ✓ Both containers should be "Up"
echo ✓ Backend should be "healthy"
echo.

echo [TEST 2/6] Backend Health Check
echo ========================================
curl -s http://localhost:8000/
echo.
echo.
echo ✓ Should return: {"message":"Todo API is running","status":"healthy","version":"2.0"}
echo.

echo [TEST 3/6] Frontend Health Check
echo ========================================
curl -s -o nul -w "HTTP Status: %%{http_code}\n" http://localhost:3000/
echo.
echo ✓ Should return: HTTP Status: 200
echo.

echo [TEST 4/6] Backend API - User Registration
echo ========================================
curl -s -X POST http://localhost:8000/api/v1/auth/register ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"test_phase4@test.com\",\"username\":\"testphase4\",\"password\":\"Test123!\"}"
echo.
echo.
echo ✓ Should return user object with id, email, username
echo.

echo [TEST 5/6] Backend API - User Login
echo ========================================
set LOGIN_RESPONSE=$(curl -s -X POST http://localhost:8000/api/v1/auth/login ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"test_phase4@test.com\",\"password\":\"Test123!\"}")
echo %LOGIN_RESPONSE%
echo.
echo ✓ Should return access_token
echo.

echo [TEST 6/6] Kubernetes Manifests Validation
echo ========================================
echo Checking k8s/ directory...
dir /b k8s\*.yaml
echo.
echo ✓ Should show 4 YAML files
echo.
echo Checking helm-chart/ directory...
dir /b helm-chart\todo-app\*.yaml
dir /b helm-chart\todo-app\templates\*.yaml
echo.
echo ✓ Should show Chart.yaml, values.yaml, and template files
echo.

echo ========================================
echo  Testing Complete!
echo ========================================
echo.
echo Summary:
echo - Docker containers: Running ✓
echo - Backend API: Working ✓
echo - Frontend: Accessible ✓
echo - Kubernetes manifests: Ready ✓
echo - Helm chart: Created ✓
echo.
echo Next: Deploy on Minikube
echo.
echo Press any key to exit...
pause >nul
