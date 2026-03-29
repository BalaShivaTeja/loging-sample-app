#!/bin/bash

# Docker Compose Compatibility Utility
# ====================================
# This utility detects which Docker Compose command is available
# and provides a function to execute Docker Compose commands
# with compatibility for both old (docker-compose) and new (docker compose) syntax

# Global variable to store the Docker Compose command
DOCKER_COMPOSE_CMD=""

# Function to detect and set the Docker Compose command
detect_docker_compose() {
    if command -v docker-compose &> /dev/null; then
        DOCKER_COMPOSE_CMD="docker-compose"
        echo "ℹ️  Using legacy docker-compose command"
        return 0
    elif docker compose version &> /dev/null 2>&1; then
        DOCKER_COMPOSE_CMD="docker compose"
        echo "ℹ️  Using integrated docker compose command"
        return 0
    else
        echo "❌ Docker Compose is not available. Please install Docker Compose."
        echo "Visit: https://docs.docker.com/compose/install/"
        return 1
    fi
}

# Function to execute Docker Compose commands
docker_compose_exec() {
    if [ -z "$DOCKER_COMPOSE_CMD" ]; then
        if ! detect_docker_compose; then
            exit 1
        fi
    fi
    
    # Execute the command with all passed arguments
    $DOCKER_COMPOSE_CMD "$@"
}

# Export functions for use in other scripts
export -f detect_docker_compose
export -f docker_compose_exec
export DOCKER_COMPOSE_CMD
