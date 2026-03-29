@echo off
echo 🔍 Auto-detecting environment and starting LoginSampleApp...
echo.

REM Check if this is Windows (which it is, since we're running a .bat file)
echo 🪟 Detected: Windows
echo 🚀 Starting Windows-optimized setup...
echo.

REM Check if Docker Desktop is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Desktop is not running.
    echo 🔄 Attempting to start Docker Desktop...
    
    REM Try to start Docker Desktop
    start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    
    echo ⏳ Waiting for Docker Desktop to start...
    timeout /t 10 /nobreak >nul
    
    REM Check again
    docker info >nul 2>&1
    if %errorlevel% neq 0 (
        echo ❌ Please start Docker Desktop manually and try again.
        pause
        exit /b 1
    )
)

echo ✅ Docker Desktop is running
echo.

REM Change to project root directory (from docker-setup/windows)
cd ..\..

REM Stop any existing containers
echo 🛑 Stopping existing containers...
docker-compose -f docker-setup\windows\docker-compose.windows.yml down 2>nul

REM Start the application
echo 🚀 Starting LoginSampleApp with Windows optimization...
docker-compose -f docker-setup\windows\docker-compose.windows.yml up --build

echo.
echo 🎉 Application is running!
echo Frontend: http://localhost:3000
echo Backend API: http://localhost:8000
echo API Docs: http://localhost:8000/docs
pause
