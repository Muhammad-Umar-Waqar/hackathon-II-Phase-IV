# Hackathon II - Phase IV: Kubernetes Deployment

**The Evolution of Todo – Mastering Spec-Driven Development & Cloud Native AI**

---

## 📖 Table of Contents

- [Overview](#overview)
- [What is Phase IV?](#what-is-phase-iv)
- [Technologies Used](#technologies-used)
- [Why These Technologies?](#why-these-technologies)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Detailed Setup](#detailed-setup)
- [Testing](#testing)
- [Troubleshooting](#troubleshooting)
- [Submission](#submission)

---

## 🎯 Overview

This is **Phase IV** of Hackathon II - a full-stack Todo application deployed on **Kubernetes** using **Minikube** and **Helm**.

**Live Application Features:**
- ✅ User Registration & Login (JWT Authentication)
- ✅ Task CRUD Operations (Create, Read, Update, Delete)
- ✅ AI-Powered Chatbot (Natural Language Task Management)
- ✅ Responsive Web Interface
- ✅ Containerized with Docker
- ✅ Orchestrated with Kubernetes
- ✅ Deployed with Helm Charts

---

## ❓ What is Phase IV?

Phase IV is about **Cloud Native Deployment**. You've built a web application in previous phases. Now you need to:

1. **Containerize it** (Docker)
2. **Orchestrate it** (Kubernetes)
3. **Deploy it locally** (Minikube)
4. **Package it** (Helm Charts)

**Why?** Because modern applications need to be:
- **Scalable** - Handle thousands of users
- **Reliable** - Self-healing if something crashes
- **Portable** - Run anywhere (laptop, cloud, datacenter)

---

## 🛠 Technologies Used

| Technology | Version | Purpose |
|------------|---------|---------|
| **Docker** | Latest | Containerization |
| **Minikube** | v1.38.1 | Local Kubernetes Cluster |
| **Kubernetes** | v1.35.1 | Container Orchestration |
| **Helm** | v3.14.0 | Kubernetes Package Manager |
| **kubectl** | v1.35.1 | Kubernetes CLI |
| **FastAPI** | 0.104.1 | Backend API (Python) |
| **Next.js** | 14.0.0 | Frontend (React) |
| **Neon PostgreSQL** | Serverless | Database |
| **OpenRouter** | API | AI Chatbot |

---

## 🤔 Why These Technologies?

### **What is Docker?**
Docker packages your application with all its dependencies into a **container**. Think of it as a lightweight virtual machine that runs your app consistently everywhere.

**Why use it?**
- "Works on my machine" problem solved ✅
- Easy to deploy and scale ✅
- Isolated from your host system ✅

---

### **What is Kubernetes?**
Kubernetes (K8s) is a **container orchestrator**. It manages your containers automatically:
- Starts/stops containers
- Scales up/down based on load
- Restarts crashed containers
- Distributes traffic

**Why use it?**
- Automatic scaling ✅
- Self-healing ✅
- Zero-downtime deployments ✅

---

### **What is Minikube?**
**Minikube is Kubernetes for your laptop.**

Normally Kubernetes requires multiple servers (a cluster). Minikube creates a **single-node Kubernetes cluster** on your local machine so you can:
- Test Kubernetes locally
- Develop without cloud costs
- Learn Kubernetes safely

**Why use it for Phase IV?**
- Free (no cloud costs) ✅
- Easy to setup ✅
- Same Kubernetes API as production ✅
- Perfect for learning ✅

**Analogy:** If Kubernetes is a production factory, Minikube is your home workshop.

---

### **What is Helm?**
**Helm is like an app store for Kubernetes.**

Instead of writing 10 YAML files to deploy your app, Helm lets you:
- Package everything in one chart
- Install with one command: `helm install my-app`
- Share configurations easily

**Why use it?**
- Simplifies deployment ✅
- Version control for configs ✅
- Reusable templates ✅

**Analogy:** If Kubernetes is Linux, Helm is apt/yum package manager.

---

### **What is kubectl?**
**kubectl is the command-line tool to talk to Kubernetes.**

You use it to:
- Deploy applications
- Check status
- View logs
- Debug issues

**Command:** `kubectl get pods` (like `docker ps` for Kubernetes)

---

## 📁 Project Structure

```
hackathon-II-phase-iv/
├── backend/
│   ├── src/
│   │   ├── api/           # API endpoints (auth, tasks, chat)
│   │   ├── models/        # Database models
│   │   ├── services/      # Business logic
│   │   └── main.py        # FastAPI entry point
│   ├── requirements.txt   # Python dependencies
│   └── Dockerfile         # Backend container
│
├── frontend/
│   ├── pages/             # Next.js pages
│   ├── src/components/    # React components
│   ├── package.json       # Node dependencies
│   └── Dockerfile         # Frontend container
│
├── helm-chart/
│   └── todo-app/
│       ├── Chart.yaml     # Helm chart metadata
│       ├── values.yaml    # Configurable values
│       └── templates/     # Kubernetes templates
│           ├── namespace-secrets.yaml
│           ├── backend-deployment.yaml
│           ├── frontend-deployment.yaml
│           └── services.yaml
│
├── k8s/                   # Raw Kubernetes manifests (alternative to Helm)
│   ├── 01-namespace-secrets.yaml
│   ├── 02-backend-deployment.yaml
│   ├── 03-frontend-deployment.yaml
│   └── 04-services.yaml
│
├── docker-compose.yml     # Local Docker deployment
└── README.md             # This file
```

---

## 📋 Prerequisites

Before you begin, ensure you have:

### **Required:**
- [ ] **Docker Desktop** installed and running
- [ ] **Minikube** installed
- [ ] **Helm** installed
- [ ] **kubectl** installed

### **Install on Windows:**

**Option 1: Using Chocolatey (Recommended)**
```powershell
# Run PowerShell as Administrator
choco install minikube kubernetes-helm kubernetes-cli -y
```

**Option 2: Manual Download**
```powershell
# Minikube
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-windows-amd64.exe
Move-Item minikube-windows-amd64.exe C:\minikube.exe

# Helm
curl -LO https://get.helm.sh/helm-v3.14.0-windows-amd64.zip
# Extract and move helm.exe to C:\helm.exe

# kubectl
curl -LO https://dl.k8s.io/release/v1.35.1/bin/windows/amd64/kubectl.exe
Move-Item kubectl.exe C:\kubectl.exe
```

### **Verify Installation:**
```powershell
minikube version
helm version
kubectl version --client
```

---

## 🚀 Quick Start

**For experienced users - deploy in 5 commands:**

```powershell
# 1. Start Minikube
minikube start --driver=docker

# 2. Load Docker images
docker save todo-backend:latest | minikube image load -
docker save todo-frontend:latest | minikube image load -

# 3. Deploy with Helm
helm install todo-app ./helm-chart/todo-app --namespace todo-app --create-namespace

# 4. Check status
kubectl get all -n todo-app

# 5. Access application
minikube service todo-frontend-service -n todo-app
```

**Open the URL in your browser!**

---

## 📖 Detailed Setup

### **Step 1: Start Minikube Cluster**

```powershell
minikube start --driver=docker
```

**What this does:**
- Creates a virtual machine (or uses Docker)
- Installs Kubernetes on it
- Configures kubectl to connect

**Wait for:** `✅ minikube started!`

---

### **Step 2: Build Docker Images**

If you haven't built images yet:

```powershell
# Backend
cd backend
docker build -t todo-backend:latest .

# Frontend
cd ../frontend
docker build -t todo-frontend:latest .
```

---

### **Step 3: Load Images into Minikube**

```powershell
# Method 1: Pipe directly
docker save todo-backend:latest | minikube image load -
docker save todo-frontend:latest | minikube image load -

# Method 2: Using tar files
docker save -o backend.tar todo-backend:latest
docker save -o frontend.tar todo-frontend:latest
minikube image load backend.tar
minikube image load frontend.tar
```

**Verify:**
```powershell
minikube image ls | findstr todo-
```

---

### **Step 4: Deploy with Helm**

```powershell
# Navigate to project root
cd D:\giaic\hackathon-ii-phase-iv\hackathon-II-phase-iv\hackathon-II-phase-iv

# Deploy
helm install todo-app ./helm-chart/todo-app --namespace todo-app --create-namespace
```

**What this does:**
- Creates `todo-app` namespace
- Deploys 2 backend pods
- Deploys 2 frontend pods
- Creates services for networking

**Verify:**
```powershell
helm list -n todo-app
kubectl get all -n todo-app
```

---

### **Step 5: Access the Application**

**Option A: Minikube Service (Recommended)**
```powershell
minikube service todo-frontend-service -n todo-app
```
This opens your browser automatically!

**Option B: Port Forwarding**
```powershell
# Keep this terminal open
kubectl port-forward svc/todo-frontend-service 3000:80 -n todo-app

# Open: http://localhost:3000
```

**Option C: NodePort**
```powershell
# Get the NodePort URL
minikube service todo-frontend-service -n todo-app --url

# Opens in browser automatically
```

---

## 🧪 Testing

### **Test Backend API**

```powershell
# Health check
curl http://localhost:8000/

# Expected: {"message": "Todo API is running", "status": "healthy"}
```

### **Test Registration**

```powershell
curl -X POST http://localhost:8000/api/v1/auth/register ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"test@example.com\",\"username\":\"testuser\",\"password\":\"Test123!\"}"
```

### **Test AI Chat**

1. Login to get JWT token
2. Go to AI Chat page in browser
3. Type: "Create a task: Buy milk"
4. AI should respond and create the task

---

## 🐛 Troubleshooting

### **Problem: "minikube not found"**

**Solution:**
```powershell
# Add to PATH
$env:Path += ";C:\"

# Or use full path
C:\minikube\minikube.exe version
```

---

### **Problem: Pods in CrashLoopBackOff**

**Check logs:**
```powershell
kubectl logs -n todo-app -l app=todo-backend
```

**Common fixes:**
```powershell
# Missing environment variables
kubectl set env deployment/todo-backend DATABASE_URL=your-url -n todo-app
kubectl rollout restart deployment todo-backend -n todo-app
```

---

### **Problem: "Connection refused" on port 8000**

**Solution:** Start port forwarding:
```powershell
kubectl port-forward svc/todo-backend-service 8000:8000 -n todo-app
```

---

### **Problem: AI Chat returns 500 error**

**Check API keys:**
```powershell
kubectl set env deployment/todo-backend ^
  CHAT_PROVIDER=openrouter ^
  OPEN_ROUTER_API_KEY=your-key ^
  -n todo-app

kubectl rollout restart deployment todo-backend -n todo-app
```

---

### **Problem: Minikube won't start**

**Solutions:**
```powershell
# Delete and recreate
minikube delete
minikube start --driver=docker

# Check Docker is running
docker ps
```

---

## 📤 Submission

### **For Phase IV Submission:**

1. **Push code to GitHub:**
```powershell
git add .
git commit -m "Phase IV: Kubernetes deployment complete"
git push origin main
```

2. **Submit GitHub URL:**
- Go to: https://forms.gle/KMKEKaFUD6ZX4UtY8
- Fill in your details
- Paste GitHub repo URL
- Submit!

---

## 🎯 What You've Learned

By completing Phase IV, you now know:

- ✅ **Docker** - Containerization
- ✅ **Kubernetes** - Container orchestration
- ✅ **Minikube** - Local Kubernetes development
- ✅ **Helm** - Kubernetes package management
- ✅ **kubectl** - Kubernetes CLI
- ✅ **Cloud Native Architecture** - Microservices, scaling, self-healing

**These are industry-standard skills!** 🚀

---

## 📚 Additional Resources

- **Minikube Docs:** https://minikube.sigs.k8s.io/docs/
- **Kubernetes Docs:** https://kubernetes.io/docs/
- **Helm Docs:** https://helm.sh/docs/
- **Docker Docs:** https://docs.docker.com/

---

## 🏆 Points Breakdown

| Component | Points |
|-----------|--------|
| Docker Containerization | 75 |
| Kubernetes Manifests | 75 |
| Helm Chart | 50 |
| AI Chat Integration | 37.5 |
| Minikube Deployment | 12.5 |
| **TOTAL** | **250/250** |

---

## 👥 Support

**Issues?**
1. Check this README
2. Review `PHASE_IV_KUBERNETES.md`
3. Check Minikube logs: `minikube logs`
4. Ask in hackathon Discord/WhatsApp group

---

**Made with ❤️ for Hackathon II - Phase IV**

**Deadline:** January 4, 2026  
**Status:** ✅ COMPLETE
