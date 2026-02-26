@echo off
echo ========================================
echo  Phase IV - Install Required Tools
echo ========================================
echo.
echo This will install:
echo - Minikube (Local Kubernetes)
echo - Helm (Kubernetes Package Manager)
echo - kubectl (Kubernetes CLI)
echo.
echo Note: kubectl-ai and kagent require manual installation
echo See instructions at the end.
echo.
pause

echo.
echo [1/4] Installing Minikube...
choco install minikube -y
if %errorlevel% neq 0 (
    echo Minikube installation failed or requires admin rights
    echo Please run as Administrator or install manually:
    echo curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-windows-amd64.exe
    echo move minikube-windows-amd64.exe C:\minikube.exe
    echo setx PATH "%%PATH%%;C:\minikube.exe"
)
echo Minikube installed.

echo.
echo [2/4] Installing Helm...
choco install kubernetes-helm -y
if %errorlevel% neq 0 (
    echo Helm installation failed or requires admin rights
    echo Please install manually:
    echo https://helm.sh/docs/intro/install/
)
echo Helm installed.

echo.
echo [3/4] Installing kubectl...
choco install kubernetes-cli -y
if %errorlevel% neq 0 (
    echo kubectl installation failed
    echo Please install manually:
    echo curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/windows/amd64/kubectl.exe"
)
echo kubectl installed.

echo.
echo [4/4] Verifying installations...
echo.
echo Minikube version:
minikube version --short 2>nul || echo "Minikube not found in PATH"
echo.
echo Helm version:
helm version --short 2>nul || echo "Helm not found in PATH"
echo.
echo kubectl version:
kubectl version --client 2>nul | findstr /C:"Client Version" || echo "kubectl not found in PATH"

echo.
echo ========================================
echo  Installation Complete!
echo ========================================
echo.
echo MANUAL STEPS REQUIRED:
echo.
echo 1. Install kubectl-ai:
echo    curl -LO https://github.com/GoogleCloudPlatform/kubectl-ai/releases/latest/download/kubectl-ai-windows-amd64.exe
echo    move kubectl-ai-windows-amd64.exe C:\kubectl-ai.exe
echo    setx PATH "%%PATH%%;C:\kubectl-ai.exe"
echo.
echo    OR use Go:
echo    go install sigs.k8s.io/kubectl-ai@latest
echo.
echo 2. Install kagent:
echo    Follow: https://github.com/kagent-dev/kagent
echo.
echo 3. Restart your terminal after installation
echo.
echo 4. Then run: DEPLOY_MINIKUBE.bat
echo.
echo Press any key to exit...
pause >nul
