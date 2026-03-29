#!/bin/bash

echo "🔍 Auto-detecting operating system and starting LoginSampleApp..."
echo

# Cleanup any existing containers to avoid conflicts
echo "🧹 Cleaning up existing containers..."
docker compose down --remove-orphans 2>/dev/null || true

# Detect OS
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OSTYPE" == "win32" ]]; then
    OS="windows"
    echo "🪟 Detected: Windows (Git Bash/WSL)"
    echo "🚀 Delegating to Windows-optimized setup..."
    cd docker-setup/windows
    ./start-auto.bat
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
    echo "🍎 Detected: macOS"
    echo "🚀 Delegating to macOS-optimized setup..."
    cd docker-setup/macos
    chmod +x start-auto.sh
    ./start-auto.sh
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
    echo "🐧 Detected: Linux"
    echo "🚀 Delegating to Linux-optimized setup..."
    cd docker-setup/linux
    chmod +x start-auto.sh
    ./start-auto.sh
else
    echo "❓ Unknown OS: $OSTYPE"
    echo "🌐 Falling back to cross-platform default..."
    docker-compose -f docker-setup/docker-compose.yml up --build
fi

echo
echo "✅ Auto-detection complete!"