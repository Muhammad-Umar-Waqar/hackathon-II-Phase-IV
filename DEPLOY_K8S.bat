@echo off
echo ========================================
echo  Phase IV - Kubernetes Deployment
echo ========================================
echo.

cd /d %~dp0

echo [1/6] Checking Minikube status...
minikube status >nul 2>&1
if %errorlevel% neq 0 (
    echo Minikube is not running. Starting Minikube...
    minikube start --driver=docker
    if %errorlevel% neq 0 (
        echo ERROR: Failed to start Minikube!
        pause
        exit /b 1
    )
)
echo Minikube is running.
echo.

echo [2/6] Loading Docker images into Minikube...
docker save todo-backend:latest | minikube image load
if %errorlevel% neq 0 (
    echo WARNING: Failed to load backend image. Rebuilding...
    cd backend
    docker build -t todo-backend:latest .
    cd ..
    docker save todo-backend:latest | minikube image load
)

docker save todo-frontend:latest | minikube image load
if %errorlevel% neq 0 (
    echo WARNING: Failed to load frontend image. Rebuilding...
    cd frontend
    docker build -t todo-frontend:latest .
    cd ..
    docker save todo-frontend:latest | minikube image load
)
echo Images loaded.
echo.

echo [3/6] Applying Kubernetes manifests...
kubectl apply -f k8s/01-namespace-secrets.yaml
kubectl apply -f k8s/02-backend-deployment.yaml
kubectl apply -f k8s/03-frontend-deployment.yaml
kubectl apply -f k8s/04-services.yaml
echo Manifests applied.
echo.

echo [4/6] Waiting for deployments to be ready...
timeout /t 10 /nobreak >nul
kubectl wait --for=condition=available deployment/todo-backend -n todo-app --timeout=120s
kubectl wait --for=condition=available deployment/todo-frontend -n todo-app --timeout=120s
echo Deployments are ready.
echo.

echo [5/6] Deployment status:
kubectl get all -n todo-app
echo.

echo [6/6] Access URLs:
echo.
echo Backend API: http://localhost:8000
echo Frontend:    http://localhost:30080
echo.
echo To access via Minikube service command:
echo   minikube service todo-frontend-service -n todo-app
echo.
echo Or use port-forward:
echo   kubectl port-forward svc/todo-frontend-service 3000:80 -n todo-app
echo.
echo ========================================
echo  Deployment Complete!
echo ========================================
echo.
echo Press any key to exit...
pause >nul
