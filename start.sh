#!/bin/bash

echo "========================================"
echo "   VizSLM Pro - Starting Application"
echo "========================================"

echo ""
echo "Checking prerequisites..."

# Check if Docker is running
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker is not installed!"
    echo "Please install Docker from https://www.docker.com/products/docker-desktop/"
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null; then
    echo "ERROR: Docker Compose is not available!"
    echo "Please ensure Docker Desktop is installed with Compose support."
    exit 1
fi

echo "✓ Docker and Docker Compose are available"

echo ""
echo "Setting up environment..."

# Copy environment file if it doesn't exist
if [ ! -f .env ]; then
    echo "Creating .env file from template..."
    cp env.example .env
    echo "✓ Environment file created"
else
    echo "✓ Environment file already exists"
fi

echo ""
echo "Starting services..."

# Start all services
docker-compose up -d

echo ""
echo "Waiting for services to start..."
sleep 10

echo ""
echo "Checking service status..."
docker-compose ps

echo ""
echo "========================================"
echo "   VizSLM Pro is starting up!"
echo "========================================"
echo ""
echo "Services:"
echo "- Frontend: http://localhost:3000"
echo "- Backend API: http://localhost:8000"
echo "- API Documentation: http://localhost:8000/docs"
echo "- Monitoring: http://localhost:9090 (Prometheus)"
echo "- Grafana: http://localhost:3001 (admin/admin)"
echo ""
echo "To view logs: docker-compose logs -f"
echo "To stop services: docker-compose down"
echo ""

# Check if services are healthy
echo "Checking service health..."
sleep 5

# Try to check health endpoint
if curl -s http://localhost:8000/health > /dev/null 2>&1; then
    echo "✓ Backend is healthy"
else
    echo "⚠ Backend is still starting up..."
fi

echo ""
echo "Opening application in browser..."

# Open browser (works on macOS and Linux with GUI)
if command -v open &> /dev/null; then
    open http://localhost:3000
elif command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:3000
else
    echo "Please open http://localhost:3000 in your browser"
fi

echo ""
echo "Setup complete! The application should be accessible at:"
echo "http://localhost:3000"
echo ""
echo "If you encounter any issues, check the logs with:"
echo "docker-compose logs -f"
echo ""


