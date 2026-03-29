#!/bin/bash

echo "🏥 Health Check for LoginSampleApp"
echo "=================================="

# Function to check if a service is responding
check_service() {
    local name=$1
    local url=$2
    local expected_status=${3:-200}
    
    echo -n "Checking $name... "
    
    if response=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null); then
        if [ "$response" = "$expected_status" ]; then
            echo "✅ OK (HTTP $response)"
            return 0
        else
            echo "⚠️  HTTP $response (expected $expected_status)"
            return 1
        fi
    else
        echo "❌ No response"
        return 1
    fi
}

# Wait for services to be ready
echo "Waiting for services to start..."
sleep 5

# Check backend health
check_service "Backend API" "http://localhost:8000/docs" 200

# Check frontend
check_service "Frontend" "http://localhost:3000" 200

# Check database connectivity (through backend)
check_service "Database (via backend)" "http://localhost:8000/health" 200

echo ""
echo "🔍 Container Status:"
docker ps --filter "name=loginapp" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "📊 Resource Usage:"
docker stats --no-stream --filter "name=loginapp" --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}"
