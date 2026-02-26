# Phase IV - Kubernetes Deployment Guide

## Overview
This guide covers Phase IV of the hackathon: Deploying the Todo application on Kubernetes using Minikube.

## Prerequisites
- Docker Desktop with Kubernetes enabled OR Minikube installed
- kubectl command-line tool
- Backend and Frontend Docker images built locally

## Current Status

### ✅ Docker Images Built
- **todo-backend:latest** - Built successfully (256MB)
- **todo-frontend:latest** - Built successfully (811MB)

### ✅ Containers Running Locally
- **Backend**: http://localhost:8000 (healthy)
- **Frontend**: http://localhost:3000

---

## Step 1: Setup Minikube

### Option A: Use Docker Desktop Kubernetes (Easiest)

1. Open Docker Desktop Settings
2. Go to "Kubernetes" tab
3. Check "Enable Kubernetes"
4. Click "Apply & Restart"
5. Wait 2-3 minutes for Kubernetes to start

Verify:
```bash
kubectl version --client
kubectl cluster-info
```

### Option B: Install Minikube Separately

**Install Minikube:**
```powershell
choco install minikube
```

**Start Minikube:**
```bash
minikube start --driver=docker
```

**Verify:**
```bash
kubectl version --client
minikube status
```

---

## Step 2: Load Docker Images into Minikube

```bash
# Load backend image
docker save todo-backend:latest | minikube image load

# Load frontend image
docker save todo-frontend:latest | minikube image load

# Verify images
minikube image list | findstr todo-
```

---

## Step 3: Create Kubernetes Namespace

```bash
kubectl create namespace todo-app
```

---

## Step 4: Deploy Backend

**Create `k8s/backend-deployment.yaml`:**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: todo-backend
  namespace: todo-app
  labels:
    app: todo-backend
spec:
  replicas: 2
  selector:
    matchLabels:
      app: todo-backend
  template:
    metadata:
      labels:
        app: todo-backend
    spec:
      containers:
      - name: backend
        image: todo-backend:latest
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 8000
        env:
        - name: DATABASE_URL
          valueFrom:
            secretKeyRef:
              name: todo-secrets
              key: database-url
        - name: JWT_SECRET
          valueFrom:
            secretKeyRef:
              name: todo-secrets
              key: jwt-secret
        - name: BETTER_AUTH_SECRET
          valueFrom:
            secretKeyRef:
              name: todo-secrets
              key: better-auth-secret
        - name: ALLOWED_ORIGINS
          value: "http://localhost:3000,http://todo-frontend:3000"
        - name: PORT
          value: "8000"
        - name: HOST
          value: "0.0.0.0"
        livenessProbe:
          httpGet:
            path: /
            port: 8000
          initialDelaySeconds: 30
          periodSeconds: 10
        readinessProbe:
          httpGet:
            path: /
            port: 8000
          initialDelaySeconds: 5
          periodSeconds: 5
        resources:
          requests:
            memory: "256Mi"
            cpu: "250m"
          limits:
            memory: "512Mi"
            cpu: "500m"
```

---

## Step 5: Deploy Frontend

**Create `k8s/frontend-deployment.yaml`:**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: todo-frontend
  namespace: todo-app
  labels:
    app: todo-frontend
spec:
  replicas: 2
  selector:
    matchLabels:
      app: todo-frontend
  template:
    metadata:
      labels:
        app: todo-frontend
    spec:
      containers:
      - name: frontend
        image: todo-frontend:latest
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 3000
        env:
        - name: NEXT_PUBLIC_API_BASE_URL
          value: "http://todo-backend:8000"
        - name: NODE_ENV
          value: "production"
        livenessProbe:
          httpGet:
            path: /
            port: 3000
          initialDelaySeconds: 30
          periodSeconds: 10
        readinessProbe:
          httpGet:
            path: /
            port: 3000
          initialDelaySeconds: 5
          periodSeconds: 5
        resources:
          requests:
            memory: "256Mi"
            cpu: "250m"
          limits:
            memory: "512Mi"
            cpu: "500m"
```

---

## Step 6: Create Services

**Create `k8s/services.yaml`:**

```yaml
apiVersion: v1
kind: Service
metadata:
  name: todo-backend-service
  namespace: todo-app
spec:
  selector:
    app: todo-backend
  ports:
  - protocol: TCP
    port: 8000
    targetPort: 8000
  type: ClusterIP

---
apiVersion: v1
kind: Service
metadata:
  name: todo-frontend-service
  namespace: todo-app
spec:
  selector:
    app: todo-frontend
  ports:
  - protocol: TCP
    port: 80
    targetPort: 3000
  type: NodePort
```

---

## Step 7: Create Secrets

**Create `k8s/secrets.yaml`:**

```yaml
apiVersion: v1
kind: Secret
metadata:
  name: todo-secrets
  namespace: todo-app
type: Opaque
stringData:
  database-url: "postgresql://neondb_owner:npg_rM9kaQEf8UuT@ep-wispy-lake-a1ygpmrm-pooler.ap-southeast-1.aws.neon.tech/neondb?sslmode=require&channel_binding=require"
  jwt-secret: "your-super-secret-jwt-key-change-in-production"
  better-auth-secret: "your-super-secret-better-auth-key-change-in-production"
```

**Apply secrets:**
```bash
kubectl apply -f k8s/secrets.yaml
```

---

## Step 8: Deploy Everything

```bash
# Apply all manifests
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/services.yaml

# Check deployment status
kubectl get all -n todo-app

# Watch pods coming up
kubectl get pods -n todo-app -w
```

---

## Step 9: Access the Application

### Get Minikube URL:
```bash
minikube service todo-frontend-service -n todo-app --url
```

Or use:
```bash
minikube service todo-frontend-service -n todo-app
```

This will open your browser automatically.

### Port Forward (Alternative):
```bash
# Forward backend
kubectl port-forward svc/todo-backend-service 8000:8000 -n todo-app

# Forward frontend (in new terminal)
kubectl port-forward svc/todo-frontend-service 3000:80 -n todo-app
```

Then access:
- Frontend: http://localhost:3000
- Backend: http://localhost:8000
- API Docs: http://localhost:8000/docs

---

## Step 10: Verify Deployment

```bash
# Check pods
kubectl get pods -n todo-app

# Check services
kubectl get svc -n todo-app

# Check deployments
kubectl get deployments -n todo-app

# View logs
kubectl logs -n todo-app deployment/todo-backend
kubectl logs -n todo-app deployment/todo-frontend

# Test backend
curl http://$(minikube ip):$(kubectl get svc todo-frontend-service -n todo-app -o jsonpath='{.spec.ports[0].nodePort}')/
```

---

## Step 11: Create Helm Chart (Bonus Points)

**Create Helm chart structure:**
```
helm-chart/
├── Chart.yaml
├── values.yaml
├── templates/
│   ├── backend-deployment.yaml
│   ├── frontend-deployment.yaml
│   ├── backend-service.yaml
│   ├── frontend-service.yaml
│   └── secrets.yaml
```

**Install Helm:**
```bash
choco install kubernetes-helm
```

**Deploy with Helm:**
```bash
helm install todo-app ./helm-chart --namespace todo-app --create-namespace
```

---

## Troubleshooting

### Pods not starting:
```bash
kubectl describe pod <pod-name> -n todo-app
kubectl logs <pod-name> -n todo-app
```

### Image pull errors:
```bash
# Make sure images are loaded
minikube image list

# Rebuild if needed
docker build -t todo-backend:latest ./backend
docker build -t todo-frontend:latest ./frontend

# Reload into minikube
docker save todo-backend:latest | minikube image load
docker save todo-frontend:latest | minikube image load
```

### Database connection issues:
```bash
# Check secrets
kubectl get secret todo-secrets -n todo-app -o yaml

# Verify DATABASE_URL is correct
kubectl exec -it <backend-pod> -n todo-app -- env | grep DATABASE
```

---

## Cleanup

```bash
# Delete namespace
kubectl delete namespace todo-app

# Stop minikube
minikube stop

# Or delete everything
minikube delete
```

---

## Phase IV Submission Checklist

- [ ] Minikube cluster running
- [ ] Backend deployment with 2+ replicas
- [ ] Frontend deployment with 2+ replicas
- [ ] Services configured (ClusterIP for backend, NodePort/LoadBalancer for frontend)
- [ ] Secrets managed securely
- [ ] Health checks configured (liveness/readiness probes)
- [ ] Application accessible via Minikube service URL
- [ ] Helm chart created (bonus points)
- [ ] Demo video showing Kubernetes deployment (90 seconds)

---

## Commands Quick Reference

```bash
# Start Minikube
minikube start

# Load images
docker save todo-backend:latest | minikube image load
docker save todo-frontend:latest | minikube image load

# Deploy
kubectl apply -f k8s/

# Check status
kubectl get all -n todo-app

# Access app
minikube service todo-frontend-service -n todo-app

# View logs
kubectl logs -n todo-app -l app=todo-backend
kubectl logs -n todo-app -l app=todo-frontend

# Cleanup
kubectl delete namespace todo-app
```

---

## Next Steps: Phase V (DigitalOcean Kubernetes)

After completing Phase IV with Minikube, Phase V involves:
1. Creating DigitalOcean Kubernetes cluster (DOKS)
2. Setting up Kafka for event-driven architecture
3. Integrating Dapr for distributed application runtime
4. Deploying to cloud

See `PHASE_V_GUIDE.md` for Phase V instructions.
