#!/bin/bash

echo "🛑 Stopping all containers..."

# Determine which Docker Compose command to use
DOCKER_COMPOSE_CMD=""
if command -v docker-compose &> /dev/null; then
    DOCKER_COMPOSE_CMD="docker-compose"
elif docker compose version &> /dev/null 2>&1; then
    DOCKER_COMPOSE_CMD="docker compose"
else
    echo "❌ Docker Compose is not available"
    exit 1
fi

# Stop development containers (cross-platform)
$DOCKER_COMPOSE_CMD -f docker-setup/docker-compose.yml down

# Stop production containers
$DOCKER_COMPOSE_CMD -f docker-setup/docker-compose.prod.yml down

# Stop OS-specific containers
$DOCKER_COMPOSE_CMD -f docker-setup/windows/docker-compose.windows.yml down 2>/dev/null || true
$DOCKER_COMPOSE_CMD -f docker-setup/linux/docker-compose.linux.yml down 2>/dev/null || true
$DOCKER_COMPOSE_CMD -f docker-setup/macos/docker-compose.macos.yml down 2>/dev/null || true

# Remove unused containers, networks, and images
echo "🧹 Cleaning up..."
docker system prune -f

echo "✅ All containers stopped and cleaned up!"
