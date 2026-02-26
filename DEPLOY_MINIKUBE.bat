@echo off
echo ========================================
echo  Phase IV - Deploy on Minikube
echo ========================================
echo.

cd /d %~dp0

echo [1/6] Starting Minikube...
minikube start --driver=docker
if %errorlevel% neq 0 (
    echo ERROR: Failed to start Minikube!
    echo Make sure Docker Desktop is running.
    pause
    exit /b 1
)
echo Minikube started.
echo.

echo [2/6] Loading Docker images into Minikube...
echo Loading backend image...
docker save todo-backend:latest | minikube image load -
echo Loading frontend image...
docker save todo-frontend:latest | minikube image load -
echo Images loaded.
echo.

echo [3/6] Creating namespace...
kubectl apply -f k8s/01-namespace-secrets.yaml
echo Namespace created.
echo.

echo [4/6] Deploying backend...
kubectl apply -f k8s/02-backend-deployment.yaml
kubectl apply -f k8s/04-services.yaml
echo Backend deployed.
echo.

echo [5/6] Deploying frontend...
kubectl apply -f k8s/03-frontend-deployment.yaml
echo Frontend deployed.
echo.

echo [6/6] Waiting for deployments to be ready...
timeout /t 10 /nobreak >nul
echo.
echo Deployment Status:
kubectl get all -n todo-app
echo.

echo ========================================
echo  Access Your Application
echo ========================================
echo.
echo Option 1: Use Minikube Service (opens browser)
echo   minikube service todo-frontend-service -n todo-app
echo.
echo Option 2: Port Forward
echo   kubectl port-forward svc/todo-frontend-service 3000:80 -n todo-app
echo   Then open: http://localhost:3000
echo.
echo Option 3: Minikube IP
echo   minikube service todo-frontend-service -n todo-app --url
echo.
echo To view logs:
echo   kubectl logs -n todo-app deployment/todo-backend
echo   kubectl logs -n todo-app deployment/todo-frontend
echo.
echo To cleanup:
echo   kubectl delete namespace todo-app
echo   minikube stop
echo.
echo Press any key to exit...
pause >nul
