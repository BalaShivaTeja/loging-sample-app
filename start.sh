#!/bin/bash

echo "🎓 LoginSampleApp - BOOTCAMP Edition"
echo "===================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Please install Docker first."
    echo "Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is available and determine which command to use
DOCKER_COMPOSE_CMD=""
if command -v docker-compose &> /dev/null; then
    DOCKER_COMPOSE_CMD="docker-compose"
    print_status "Using legacy docker-compose command"
elif docker compose version &> /dev/null 2>&1; then
    DOCKER_COMPOSE_CMD="docker compose"
    print_status "Using integrated docker compose command"
else
    print_error "Docker Compose is not available. Please install Docker Compose."
    echo "Visit: https://docs.docker.com/compose/install/"
    exit 1
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

print_success "Docker is installed and running!"

# Stop any existing containers
print_status "Stopping any existing containers..."
$DOCKER_COMPOSE_CMD down --remove-orphans

# Remove any conflicting containers that might be running from other scripts
print_status "Removing any conflicting containers..."
docker rm -f loginapp_postgres loginapp_backend loginapp_frontend loginapp_backend_macos loginapp_frontend_macos 2>/dev/null || true

# Clean up any dangling images (optional)
print_status "Cleaning up dangling Docker images..."
docker image prune -f

# Build and start all services
print_status "Building and starting all services..."
print_warning "This may take a few minutes on first run..."

if $DOCKER_COMPOSE_CMD up --build -d; then
    print_success "All services started successfully!"
else
    print_error "Failed to start services. Check the logs above."
    exit 1
fi

# Wait for services to be ready
print_status "Waiting for services to be ready..."
sleep 15

# Check service health
print_status "Checking service health..."

# Check backend health
if curl -s http://localhost:8000/ > /dev/null; then
    print_success "✅ Backend is healthy (http://localhost:8000)"
else
    print_warning "⚠️  Backend may still be starting up..."
fi

# Check frontend health
if curl -s http://localhost:3000/ > /dev/null; then
    print_success "✅ Frontend is healthy (http://localhost:3000)"
else
    print_warning "⚠️  Frontend may still be starting up..."
fi

# Show container status
echo ""
print_status "Container Status:"
$DOCKER_COMPOSE_CMD ps

echo ""
echo "🎉 LoginSampleApp is now running!"
echo ""
echo "📱 Frontend Application: ${GREEN}http://localhost:3000${NC}"
echo "🔧 Backend API:          ${GREEN}http://localhost:8000${NC}"
echo "📚 API Documentation:    ${GREEN}http://localhost:8000/docs${NC}"
echo "🗄️  Database:             ${GREEN}localhost:5432${NC}"
echo ""
echo "🎯 BOOTCAMP Instructions:"
echo "1. Open http://localhost:3000 in your browser"
echo "2. Register a new account or login"
echo "3. Explore the application features"
echo "4. Check the API docs at http://localhost:8000/docs"
echo ""
echo "📊 Useful Commands:"
echo "  View logs:        ${YELLOW}$DOCKER_COMPOSE_CMD logs -f${NC}"
echo "  Stop application: ${YELLOW}$DOCKER_COMPOSE_CMD down${NC}"
echo "  Restart:          ${YELLOW}./start.sh${NC}"
echo ""
print_success "Happy coding! 🚀"
