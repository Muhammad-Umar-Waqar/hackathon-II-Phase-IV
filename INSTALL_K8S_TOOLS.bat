@echo off
echo ========================================
echo  Install Minikube, Helm, kubectl
echo ========================================
echo.
echo This script will download and install:
echo - Minikube
echo - Helm
echo - kubectl
echo.
echo NOTE: Run this as Administrator!
echo.
pause

cd /d %~dp0

echo [1/3] Downloading Minikube...
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-windows-amd64.exe
move minikube-windows-amd64.exe C:\minikube.exe
setx PATH "%PATH%;C:\" /M
echo Minikube installed at C:\minikube.exe

echo.
echo [2/3] Downloading Helm...
curl -LO https://get.helm.sh/helm-v3.14.0-windows-amd64.zip
powershell -Command "Expand-Archive -Force helm-v3.14.0-windows-amd64.zip -DestinationPath C:\helm"
move C:\helm\windows-amd64\helm.exe C:\helm.exe
rmdir /s /q C:\helm
del helm-v3.14.0-windows-amd64.zip
echo Helm installed at C:\helm.exe

echo.
echo [3/3] Downloading kubectl...
curl -LO https://dl.k8s.io/release/v1.35.1/bin/windows/amd64/kubectl.exe
move kubectl.exe C:\kubectl.exe
echo kubectl installed at C:\kubectl.exe

echo.
echo ========================================
echo  Installation Complete!
echo ========================================
echo.
echo IMPORTANT: Close this window and open a NEW terminal
echo Then verify with:
echo   minikube version
echo   helm version
echo   kubectl version
echo.
echo Press any key to exit...
pause >nul
