# VizSLM Pro - Complete Setup Guide

## Prerequisites Installation

### 1. Install Docker Desktop
- **Windows**: Download from [Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/)
- **macOS**: Download from [Docker Desktop for Mac](https://www.docker.com/products/docker-desktop/)
- **Linux**: Follow [Docker Engine installation guide](https://docs.docker.com/engine/install/)

### 2. Install Docker Compose
Docker Compose is usually included with Docker Desktop. Verify installation:
```bash
docker-compose --version
```

### 3. Install Git
- **Windows**: Download from [Git for Windows](https://git-scm.com/download/win)
- **macOS**: `brew install git` or download from [Git website](https://git-scm.com/download/mac)
- **Linux**: `sudo apt install git` (Ubuntu/Debian) or `sudo yum install git` (CentOS/RHEL)

### 4. Install Node.js (for development)
- Download from [Node.js website](https://nodejs.org/) (LTS version 18+)
- Verify installation:
```bash
node --version
npm --version
```

### 5. Install Python (for development)
- Download from [Python website](https://www.python.org/downloads/) (version 3.11+)
- Verify installation:
```bash
python --version
pip --version
```

## Quick Start Deployment

### Option 1: Docker Compose (Recommended for beginners)

1. **Clone the repository**:
```bash
git clone https://github.com/your-org/vizslm-pro.git
cd vizslm-pro
```

2. **Create environment file**:
```bash
# Copy the example environment file
cp .env.example .env

# Edit the environment file with your settings
# Windows: notepad .env
# macOS/Linux: nano .env
```

3. **Start all services**:
```bash
docker-compose up -d
```

4. **Check service status**:
```bash
docker-compose ps
```

5. **View logs**:
```bash
docker-compose logs -f vizslm-app
```

6. **Access the application**:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Documentation: http://localhost:8000/docs

### Option 2: Manual Setup (For development)

1. **Start database services only**:
```bash
docker-compose up -d postgres redis mongodb
```

2. **Install Python dependencies**:
```bash
cd backend
pip install -r requirements.txt
```

3. **Install Node.js dependencies**:
```bash
cd ../src
npm install
```

4. **Set up environment variables**:
```bash
# Create .env file in backend directory
cd ../backend
cp .env.example .env
# Edit .env with your database URLs
```

5. **Run database migrations**:
```bash
python -m alembic upgrade head
```

6. **Start the backend**:
```bash
python main.py
```

7. **Start the frontend** (in a new terminal):
```bash
cd ../src
npm run dev
```

## Environment Configuration

Create a `.env` file in the project root:

```bash
# Database Configuration
DATABASE_URL=postgresql://vizslm:vizslm_password@postgres:5432/vizslm
REDIS_URL=redis://redis:6379
MONGODB_URL=mongodb://vizslm:vizslm_password@mongodb:27017/vizslm

# Security (CHANGE THESE IN PRODUCTION!)
SECRET_KEY=your-super-secret-key-change-in-production
ACCESS_TOKEN_EXPIRE_MINUTES=30
REFRESH_TOKEN_EXPIRE_DAYS=7

# Application
ENVIRONMENT=development
DEBUG=true
LOG_LEVEL=INFO

# CORS
ALLOWED_ORIGINS=http://localhost:3000,http://localhost:3001
ALLOWED_HOSTS=localhost,127.0.0.1

# File Upload
MAX_FILE_SIZE=104857600
UPLOAD_DIR=uploads

# Simulation
MAX_SIMULATION_ITERATIONS=1000000
SIMULATION_TIMEOUT=3600
SIMULATION_WORKERS=4
GPU_ENABLED=false

# Rate Limiting
RATE_LIMIT_REQUESTS=100
RATE_LIMIT_WINDOW=60
```

## Troubleshooting

### Common Issues

1. **Port conflicts**:
```bash
# Check if ports are in use
netstat -an | grep :3000
netstat -an | grep :8000
netstat -an | grep :5432

# Stop conflicting services or change ports in docker-compose.yml
```

2. **Docker not running**:
```bash
# Start Docker Desktop
# On Windows: Start Docker Desktop application
# On macOS: Start Docker Desktop application
# On Linux: sudo systemctl start docker
```

3. **Permission issues**:
```bash
# On Linux/macOS, you might need to fix permissions
sudo chown -R $USER:$USER .
```

4. **Database connection issues**:
```bash
# Check if databases are running
docker-compose ps

# Check database logs
docker-compose logs postgres
docker-compose logs redis
docker-compose logs mongodb
```

5. **Memory issues**:
```bash
# Increase Docker memory limit in Docker Desktop settings
# Recommended: 8GB+ RAM for Docker
```

### Health Checks

1. **Check application health**:
```bash
curl http://localhost:8000/health
```

2. **Check database connections**:
```bash
curl http://localhost:8000/health/db
```

3. **Check Redis connection**:
```bash
curl http://localhost:8000/health/redis
```

## Production Deployment

### For Production Use

1. **Use production environment variables**:
```bash
# Set environment to production
export ENVIRONMENT=production
export DEBUG=false
export SECRET_KEY=$(openssl rand -hex 32)
```

2. **Use external databases**:
```bash
# Update .env with production database URLs
DATABASE_URL=postgresql://user:password@your-db-host:5432/vizslm
REDIS_URL=redis://your-redis-host:6379
MONGODB_URL=mongodb://your-mongo-host:27017/vizslm
```

3. **Enable SSL/TLS**:
```bash
# Add SSL certificates and update nginx configuration
```

4. **Set up monitoring**:
```bash
# Prometheus and Grafana are included in docker-compose.yml
# Access monitoring at:
# - Prometheus: http://localhost:9090
# - Grafana: http://localhost:3001 (admin/admin)
```

## Next Steps

1. **Create admin user**:
```bash
docker-compose exec vizslm-app python scripts/create_admin_user.py
```

2. **Import sample data**:
```bash
docker-compose exec vizslm-app python scripts/import_sample_data.py
```

3. **Access the application**:
- Open http://localhost:3000 in your browser
- Login with admin credentials
- Start exploring the platform!

## Support

If you encounter any issues:

1. **Check the logs**:
```bash
docker-compose logs -f
```

2. **Restart services**:
```bash
docker-compose down
docker-compose up -d
```

3. **Check GitHub issues** for common problems
4. **Contact support** for enterprise assistance

---

**Welcome to VizSLM Pro!** 🚀


