@echo off
echo ========================================
echo    VizSLM Pro - Starting Application
echo ========================================

echo.
echo Checking prerequisites...

REM Check if Docker is running
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not installed or not running!
    echo Please install Docker Desktop from https://www.docker.com/products/docker-desktop/
    pause
    exit /b 1
)

REM Check if Docker Compose is available
docker-compose --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker Compose is not available!
    echo Please ensure Docker Desktop is installed with Compose support.
    pause
    exit /b 1
)

echo ✓ Docker and Docker Compose are available

echo.
echo Setting up environment...

REM Copy environment file if it doesn't exist
if not exist .env (
    echo Creating .env file from template...
    copy env.example .env
    echo ✓ Environment file created
) else (
    echo ✓ Environment file already exists
)

echo.
echo Starting services...

REM Start all services
docker-compose up -d

echo.
echo Waiting for services to start...
timeout /t 10 /nobreak >nul

echo.
echo Checking service status...
docker-compose ps

echo.
echo ========================================
echo    VizSLM Pro is starting up!
echo ========================================
echo.
echo Services:
echo - Frontend: http://localhost:3000
echo - Backend API: http://localhost:8000
echo - API Documentation: http://localhost:8000/docs
echo - Monitoring: http://localhost:9090 (Prometheus)
echo - Grafana: http://localhost:3001 (admin/admin)
echo.
echo To view logs: docker-compose logs -f
echo To stop services: docker-compose down
echo.

REM Check if services are healthy
echo Checking service health...
timeout /t 5 /nobreak >nul

REM Try to check health endpoint
curl -s http://localhost:8000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Backend is healthy
) else (
    echo ⚠ Backend is still starting up...
)

echo.
echo Opening application in browser...
start http://localhost:3000

echo.
echo Setup complete! The application should be accessible at:
echo http://localhost:3000
echo.
echo If you encounter any issues, check the logs with:
echo docker-compose logs -f
echo.
pause


