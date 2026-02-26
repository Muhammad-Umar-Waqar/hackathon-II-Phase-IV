# Docker Setup Guide

## Overview
This guide will help you build and run the Todo application using Docker containers.

## Prerequisites
- Docker Desktop installed and running
- Environment variables configured

## Project Structure
```
.
├── backend/
│   ├── Dockerfile
│   └── .dockerignore
├── frontend/
│   ├── Dockerfile
│   └── .dockerignore
├── docker-compose.yml
└── .env.docker (template)
```

## Step 1: Start Docker Desktop

**Windows:**
- Open Docker Desktop from the Start menu
- Wait for Docker to fully start (whale icon in system tray should be steady)

**Verify Docker is running:**
```bash
docker ps
```

## Step 2: Configure Environment Variables

1. Copy the environment template:
```bash
cp .env.docker .env
```

2. Edit `.env` and fill in your actual values:
   - `DATABASE_URL`: Your PostgreSQL connection string
   - `JWT_SECRET` and `BETTER_AUTH_SECRET`: Strong secret keys
   - `GEMINI_API_KEY`: Your Gemini API key (get from https://aistudio.google.com/app/apikey)
   - `OPENAI_API_KEY`: (Optional) Your OpenAI API key

## Step 3: Build Docker Images

### Option A: Build Both Services with Docker Compose
```bash
docker-compose build
```

### Option B: Build Services Individually

**Backend:**
```bash
cd backend
docker build -t todo-backend:latest .
cd ..
```

**Frontend:**
```bash
cd frontend
docker build -t todo-frontend:latest .
cd ..
```

## Step 4: Run the Application

### Start all services:
```bash
docker-compose up -d
```

### View logs:
```bash
# All services
docker-compose logs -f

# Backend only
docker-compose logs -f backend

# Frontend only
docker-compose logs -f frontend
```

### Check service status:
```bash
docker-compose ps
```

## Step 5: Access the Application

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8000
- **API Documentation:** http://localhost:8000/docs

## Step 6: Stop the Application

```bash
# Stop services
docker-compose stop

# Stop and remove containers
docker-compose down

# Stop and remove containers, volumes, and images
docker-compose down -v --rmi all
```

## Troubleshooting

### Docker Desktop not starting
1. Restart Docker Desktop
2. Check if WSL 2 is properly installed (Windows)
3. Check Docker Desktop settings

### Build failures
1. Ensure you're in the project root directory
2. Check that all Dockerfiles are present
3. Verify internet connection for downloading dependencies

### Container crashes
1. Check logs: `docker-compose logs <service-name>`
2. Verify environment variables in `.env`
3. Ensure database is accessible

### Port conflicts
If ports 3000 or 8000 are already in use, modify `docker-compose.yml`:
```yaml
ports:
  - "3001:3000"  # Change host port
```

## Useful Docker Commands

```bash
# List all containers
docker ps -a

# List all images
docker images

# Remove stopped containers
docker container prune

# Remove unused images
docker image prune

# View container logs
docker logs <container-name>

# Execute command in running container
docker exec -it <container-name> bash

# Rebuild without cache
docker-compose build --no-cache

# Restart a specific service
docker-compose restart backend
```

## Health Checks

Both services include health checks:
- Backend: Checks if API responds at root endpoint
- Frontend: Checks if Next.js server responds

View health status:
```bash
docker-compose ps
```

## Production Considerations

1. **Security:**
   - Use strong, unique secrets for JWT_SECRET and BETTER_AUTH_SECRET
   - Never commit `.env` file to version control
   - Use Docker secrets for sensitive data in production

2. **Performance:**
   - Consider using multi-stage builds (already implemented)
   - Use volume mounts for development
   - Configure resource limits in docker-compose.yml

3. **Monitoring:**
   - Set up logging aggregation
   - Monitor container health and resource usage
   - Configure alerts for service failures

## Development Mode

For development with hot-reload:

1. Create `docker-compose.dev.yml`:
```yaml
version: '3.8'
services:
  backend:
    volumes:
      - ./backend:/app
    command: uvicorn src.main:app --host 0.0.0.0 --port 8000 --reload

  frontend:
    volumes:
      - ./frontend:/app
      - /app/node_modules
    command: npm run dev
```

2. Run with:
```bash
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up
```
