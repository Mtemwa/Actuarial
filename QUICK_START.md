# 🚀 VizSLM Pro - Quick Start Guide

## Prerequisites (5 minutes)

### 1. Install Docker Desktop
- **Windows**: Download from [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- **macOS**: Download from [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- **Linux**: Follow [Docker Engine guide](https://docs.docker.com/engine/install/)

### 2. Verify Installation
```bash
docker --version
docker-compose --version
```

## 🎯 One-Click Deployment

### Option 1: Windows (PowerShell)
```powershell
# Run the PowerShell script
.\start.ps1
```

### Option 2: Windows (Command Prompt)
```cmd
# Run the batch file
start.bat
```

### Option 3: macOS/Linux
```bash
# Run the shell script
./start.sh
```

### Option 4: Manual (Any OS)
```bash
# 1. Copy environment file
cp env.example .env

# 2. Start all services
docker-compose up -d

# 3. Wait for services to start
# 4. Open http://localhost:3000
```

## 🌐 Access Points

Once deployed, access the application at:

- **🎨 Frontend**: http://localhost:3000
- **🔧 Backend API**: http://localhost:8000
- **📚 API Docs**: http://localhost:8000/docs
- **📊 Monitoring**: http://localhost:9090 (Prometheus)
- **📈 Grafana**: http://localhost:3001 (admin/admin)

## 🔧 Troubleshooting

### Common Issues

1. **Port conflicts**:
   - Check if ports 3000, 8000, 5432, 6379, 27017 are free
   - Stop conflicting services or change ports in `docker-compose.yml`

2. **Docker not running**:
   - Start Docker Desktop application
   - Wait for Docker to fully start

3. **Services not starting**:
   ```bash
   # Check logs
   docker-compose logs -f
   
   # Restart services
   docker-compose down
   docker-compose up -d
   ```

4. **Memory issues**:
   - Increase Docker memory limit to 8GB+ in Docker Desktop settings

### Health Checks

```bash
# Check application health
curl http://localhost:8000/health

# Check service status
docker-compose ps

# View logs
docker-compose logs -f vizslm-app
```

## 🎉 Success!

If everything is working, you should see:

1. **Frontend** loads at http://localhost:3000
2. **API Documentation** at http://localhost:8000/docs
3. **All services** running in `docker-compose ps`

## 🛑 Stopping the Application

```bash
# Stop all services
docker-compose down

# Stop and remove volumes (clean slate)
docker-compose down -v
```

## 📞 Need Help?

- **Check logs**: `docker-compose logs -f`
- **Restart**: `docker-compose down && docker-compose up -d`
- **Full reset**: `docker-compose down -v && docker-compose up -d`

---

**Welcome to VizSLM Pro!** 🎯


