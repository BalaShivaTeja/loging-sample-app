@echo off
echo Starting LoginSampleApp on Windows...
echo.

REM Check if Docker is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not running. Attempting to start Docker Desktop...
    start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    echo Please wait: Docker Desktop is starting (this may take 1-2 minutes)...
    timeout /t 60 /nobreak >nul
    
    REM Check again after waiting
    docker info >nul 2>&1
    if %errorlevel% neq 0 (
        echo ERROR: Docker Desktop is still starting. Please wait a moment and try again.
        echo INFO: You can also manually start Docker Desktop from the Start Menu.
        pause
        exit /b 1
    )
)

echo SUCCESS: Docker is running!

REM Change to project root directory (from docker-setup/windows)
cd ..\..

REM Stop any existing containers to avoid conflicts
echo INFO: Stopping any existing containers...
docker-compose -f docker-setup\windows\docker-compose.windows.yml down >nul 2>&1

REM Start the application with Windows-specific configuration
echo INFO: Building and starting containers with Windows optimizations...
docker-compose -f docker-setup\windows\docker-compose.windows.yml up --build

echo.
echo SUCCESS: Application is ready!
echo Frontend: http://localhost:3000
echo Backend: http://localhost:8000
echo Database: postgresql://postgres:manager@localhost:5432/loginapp
pause
