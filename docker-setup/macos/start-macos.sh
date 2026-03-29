#!/bin/bash

echo "🍎 Starting LoginSampleApp for macOS"
echo "====================================="

# Check if Docker is running
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker Desktop for Mac first."
    exit 1
fi

if ! docker info &> /dev/null; then
    echo "❌ Docker is not running. Please start Docker Desktop first."
    exit 1
fi

echo "✅ Docker is running"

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

# Change to project root directory (from docker-setup/macos)
cd ../..

# Stop any existing containers
echo "🛑 Stopping existing containers..."
$DOCKER_COMPOSE_CMD -f docker-setup/macos/docker-compose.macos.yml down 2>/dev/null || true

# Start the application
echo "🚀 Starting LoginSampleApp..."
$DOCKER_COMPOSE_CMD -f docker-setup/macos/docker-compose.macos.yml up --build

echo "🎉 Application is running!"
echo "Frontend: http://localhost:3000"
echo "Backend API: http://localhost:8000"
echo "API Docs: http://localhost:8000/docs"
