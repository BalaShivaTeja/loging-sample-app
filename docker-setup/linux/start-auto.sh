#!/bin/bash

# Auto-detect OS and run appropriate startup script
echo "🔍 Auto-detecting operating system..."

# Change to project root directory (from docker-setup/linux)
cd ../..

# Detect OS
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OSTYPE" == "win32" ]]; then
    OS="windows"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
else
    OS="unknown"
fi

echo "🖥️  Detected OS: $OS"

case $OS in
    "windows")
        echo "🪟 Starting Windows-optimized setup..."
        if [ -f "docker-setup/windows/start-windows.bat" ]; then
            cd docker-setup/windows
            cmd.exe /c start-windows.bat
        else
            echo "🔄 Using Docker Compose directly..."
            docker-compose -f docker-setup/windows/docker-compose.windows.yml up --build
        fi
        ;;
    "macos")
        echo "🍎 Starting macOS-optimized setup..."
        if [ -f "docker-setup/macos/start-macos.sh" ]; then
            cd docker-setup/macos
            chmod +x start-macos.sh
            ./start-macos.sh
        else
            echo "🔄 Using Docker Compose directly..."
            docker-compose -f docker-setup/macos/docker-compose.macos.yml up --build
        fi
        ;;
    "linux")
        echo "🐧 Starting Linux-optimized setup..."
        if [ -f "docker-setup/linux/start-linux.sh" ]; then
            cd docker-setup/linux
            chmod +x start-linux.sh
            ./start-linux.sh
        else
            echo "🔄 Using Docker Compose directly..."
            docker-compose -f docker-setup/linux/docker-compose.linux.yml up --build
        fi
        ;;
    *)
        echo "❓ Unknown OS detected. Using default cross-platform setup..."
        docker-compose -f docker-setup/docker-compose.yml up --build
        ;;
esac

echo ""
echo "🎉 Application should be running!"
echo "Frontend: http://localhost:3000"
echo "Backend API: http://localhost:8000"
echo "API Docs: http://localhost:8000/docs"
