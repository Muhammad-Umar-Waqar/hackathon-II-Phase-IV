@echo off
echo ========================================
echo  Phase IV - Complete Setup and Deploy
echo ========================================
echo.

cd /d %~dp0

echo [1/5] Checking if Helm is installed...
helm version --short >nul 2>&1
if %errorlevel% neq 0 (
    echo Helm not found. Installing...
    choco install kubernetes-helm -y
) else (
    echo Helm is already installed.
)
echo.

echo [2/5] Checking if Minikube is installed...
minikube version --short >nul 2>&1
if %errorlevel% neq 0 (
    echo Minikube not found. Installing...
    choco install minikube -y
) else (
    echo Minikube is already installed.
)
echo.

echo [3/5] Validating Helm chart...
helm lint helm-chart/todo-app
if %errorlevel% neq 0 (
    echo ERROR: Helm chart validation failed!
    pause
    exit /b 1
)
echo Helm chart is valid.
echo.

echo [4/5] Starting Minikube...
minikube status >nul 2>&1
if %errorlevel% neq 0 (
    minikube start --driver=docker
) else (
    echo Minikube is already running.
)
echo.

echo [5/5] Loading images and deploying...
echo Loading backend image...
docker save todo-backend:latest | minikube image load -
echo Loading frontend image...
docker save todo-frontend:latest | minikube image load -

echo.
echo Deploying with Helm...
helm upgrade --install todo-app helm-chart/todo-app --namespace todo-app --create-namespace --timeout 10m
if %errorlevel% neq 0 (
    echo ERROR: Helm deployment failed!
    echo Trying with kubectl...
    kubectl apply -f k8s/
)

echo.
echo ========================================
echo  Deployment Status
echo ========================================
kubectl get all -n todo-app
echo.

echo ========================================
echo  Access Your Application
echo ========================================
echo.
echo Run this command to access the app:
echo   minikube service todo-frontend-service -n todo-app
echo.
echo Or use port-forward:
echo   kubectl port-forward svc/todo-frontend-service 3000:80 -n todo-app
echo.
echo Then open: http://localhost:3000
echo.
echo Press any key to exit...
pause >nul
