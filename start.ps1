# VizSLM Pro - PowerShell Startup Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   VizSLM Pro - Starting Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "Checking prerequisites..." -ForegroundColor Yellow

# Check if Docker is running
try {
    $dockerVersion = docker --version 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "Docker not found"
    }
    Write-Host "✓ Docker is available" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Docker is not installed or not running!" -ForegroundColor Red
    Write-Host "Please install Docker Desktop from https://www.docker.com/products/docker-desktop/" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if Docker Compose is available
try {
    $composeVersion = docker-compose --version 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "Docker Compose not found"
    }
    Write-Host "✓ Docker Compose is available" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Docker Compose is not available!" -ForegroundColor Red
    Write-Host "Please ensure Docker Desktop is installed with Compose support." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Setting up environment..." -ForegroundColor Yellow

# Copy environment file if it doesn't exist
if (-not (Test-Path ".env")) {
    Write-Host "Creating .env file from template..." -ForegroundColor Yellow
    Copy-Item "env.example" ".env"
    Write-Host "✓ Environment file created" -ForegroundColor Green
} else {
    Write-Host "✓ Environment file already exists" -ForegroundColor Green
}

Write-Host ""
Write-Host "Starting services..." -ForegroundColor Yellow

# Start all services
docker-compose up -d

Write-Host ""
Write-Host "Waiting for services to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

Write-Host ""
Write-Host "Checking service status..." -ForegroundColor Yellow
docker-compose ps

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   VizSLM Pro is starting up!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Services:" -ForegroundColor White
Write-Host "- Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host "- Backend API: http://localhost:8000" -ForegroundColor Cyan
Write-Host "- API Documentation: http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host "- Monitoring: http://localhost:9090 (Prometheus)" -ForegroundColor Cyan
Write-Host "- Grafana: http://localhost:3001 (admin/admin)" -ForegroundColor Cyan
Write-Host ""
Write-Host "To view logs: docker-compose logs -f" -ForegroundColor Yellow
Write-Host "To stop services: docker-compose down" -ForegroundColor Yellow
Write-Host ""

# Check if services are healthy
Write-Host "Checking service health..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Try to check health endpoint
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8000/health" -TimeoutSec 5 -ErrorAction SilentlyContinue
    if ($response.StatusCode -eq 200) {
        Write-Host "✓ Backend is healthy" -ForegroundColor Green
    } else {
        Write-Host "⚠ Backend is still starting up..." -ForegroundColor Yellow
    }
} catch {
    Write-Host "⚠ Backend is still starting up..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Opening application in browser..." -ForegroundColor Yellow

# Open browser
Start-Process "http://localhost:3000"

Write-Host ""
Write-Host "Setup complete! The application should be accessible at:" -ForegroundColor Green
Write-Host "http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "If you encounter any issues, check the logs with:" -ForegroundColor Yellow
Write-Host "docker-compose logs -f" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to continue"


