#!/bin/bash

echo "🚀 Starting Login Sample App Frontend"
echo "====================================="

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
fi

echo "🌐 Starting development server..."
echo "Frontend will be available at: http://localhost:5173"
echo "Backend should be running at: http://localhost:8000"
echo ""

# Start the development server
npm run dev
