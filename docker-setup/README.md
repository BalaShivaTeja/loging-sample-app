# Docker Setup Directory

This directory contains organized Docker configurations for cross-platform development.

## 📁 Directory Structure

```
docker-setup/
├── docker-compose.yml              # Cross-platform default
├── docker-compose.prod.yml         # Production configuration
├── DOCKER_SETUP.md                 # Complete Docker documentation
├── windows/
│   ├── docker-compose.windows.yml  # Windows-optimized
│   ├── entrypoint.windows.sh       # Windows backend entrypoint
│   ├── start-windows.bat           # Windows startup script
│   └── start-auto.bat              # Windows auto-detection
├── linux/
│   ├── docker-compose.linux.yml    # Linux-optimized
│   ├── entrypoint.linux.sh         # Linux backend entrypoint
│   ├── start-linux.sh              # Linux startup script
│   └── start-auto.sh               # Unix auto-detection
└── macos/
    ├── docker-compose.macos.yml    # macOS-optimized
    ├── entrypoint.macos.sh         # macOS backend entrypoint
    ├── start-macos.sh              # macOS startup script
    └── start-auto.sh               # Unix auto-detection
```

## � Ubuntu/Linux Quick Reference

### Prerequisites Check
```bash
# Verify Docker installation
docker --version && docker-compose --version

# Check Docker service
sudo systemctl status docker

# Verify user permissions
groups $USER | grep docker
```

### Common Ubuntu Issues
- **Port 5432 conflict**: PostgreSQL uses port 5433 externally
- **Permission denied**: Ensure user is in docker group
- **Script not executable**: Run `chmod +x docker-setup/linux/start-linux.sh`
- **Path issues**: Always run from project root directory

### Quick Start for Ubuntu
```bash
# Clone and start (one-time setup)
git clone <repository>
cd LoginSampleApp
chmod +x docker-setup/linux/start-linux.sh
./docker-setup/linux/start-linux.sh

# Subsequent starts
./docker-setup/linux/start-linux.sh
```

---

## 🚀 Quick Start

### From Project Root
```bash
# OS-specific startup (recommended)
.\start-windows.bat      # Windows
./docker-setup/linux/start-linux.sh         # Linux
./docker-setup/macos/start-macos.sh         # macOS

# Auto-detection
.\start-auto.bat         # Windows
./start-auto.sh          # Unix-like systems

# Cross-platform default
docker-compose -f docker-setup/docker-compose.yml up --build
```

> **Linux/Ubuntu Note**: PostgreSQL runs on port 5433 to avoid conflicts with local installations.

### From This Directory
```bash
# Windows
cd windows && start-windows.bat

# Linux (ensure you're in project root first)
cd linux && chmod +x start-linux.sh && ./start-linux.sh

# macOS
cd macos && chmod +x start-macos.sh && ./start-macos.sh
```

> **Important**: Linux scripts use absolute paths to ensure they work from any location.

## 🎯 Benefits of This Structure

### ✅ **Organization**
- Clean separation of OS-specific configurations
- Easy to find and maintain platform-specific files
- Reduced clutter in project root

### ✅ **Maintainability**
- Each OS configuration is self-contained
- Changes to one OS don't affect others
- Clear file relationships and dependencies

### ✅ **Team Collaboration**
- Team members can focus on their OS-specific setup
- Easier onboarding for new team members
- Consistent development environment across different platforms

### ✅ **Scalability**
- Easy to add new OS-specific optimizations
- Can extend to support additional platforms
- Configuration versioning and testing per OS

## 🔧 Usage Guidelines

### For Developers
1. **Use OS-specific configurations** for daily development
2. **Test with cross-platform default** before committing
3. **Update all OS configs** when making Docker changes
4. **Use cleanup procedures** when troubleshooting or starting fresh
5. **Linux users**: Be aware that PostgreSQL uses port 5433 for external access

### For DevOps
1. **Use default configurations** for CI/CD and production
2. **Test OS-specific builds** in platform-specific pipelines
3. **Keep production configs** in the main docker-setup directory
4. **Implement cleanup automation** in deployment pipelines

### For Team Leads
1. **Onboard new members** with their OS-specific setup
2. **Ensure consistency** across different development environments
3. **Document OS-specific quirks** in the appropriate subdirectories
4. **Provide cleanup instructions** for troubleshooting

## 📝 File Relationships

### Path References
All Docker Compose files use relative paths from the project root:
- **Backend**: `../../backend`
- **Frontend**: `../../frontend`  
- **Entrypoints**: `./entrypoint.{os}.sh`

### Startup Scripts
Startup scripts automatically navigate to project root before running Docker Compose commands using absolute path resolution.

### Environment Variables
Each OS can have specific environment configurations while maintaining cross-platform compatibility.

### Port Mappings
- **Frontend**: 3000 → 5173 (host → container)
- **Backend**: 8000 → 8000 (host → container)  
- **Database**: 5433 → 5432 (host → container) - *Note: 5433 used to avoid local PostgreSQL conflicts*

## 🛠️ Adding New Platforms

To add support for a new platform:

1. **Create directory**: `mkdir docker-setup/new-platform`
2. **Copy base files**: Copy from similar existing platform
3. **Customize configuration**: Update OS-specific settings
4. **Create startup script**: Add platform-specific startup script
5. **Update documentation**: Add to this README and main docs
6. **Test thoroughly**: Verify all services work correctly

## 🧹 Docker Cleanup & Fresh Start Commands

### 🪟 Windows

#### Step 1: Stop and Remove All Project Containers
```powershell
# Stop and remove containers defined in your docker-compose file
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml down

# Remove any orphaned containers
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml down --remove-orphans
```

#### Step 2: Remove Your Project Images
```powershell
# Remove your specific project images
docker rmi windows-backend windows-frontend
# Force remove if needed
docker rmi -f windows-backend windows-frontend
```

#### Step 3: Clean Up Everything Docker Related
```powershell
# Remove all stopped containers
docker container prune -f

# Remove all unused images
docker image prune -a -f

# Remove all unused volumes
docker volume prune -f

# Remove all unused networks
docker network prune -f

# Nuclear option - remove everything unused (containers, networks, images, cache)
docker system prune -a -f
```

#### Step 4: Verify Everything is Clean
```powershell
# Check containers (should be empty)
docker ps -a

# Check images (should only show postgres:15 and welcome-to-docker if you want to keep them)
docker images

# Check volumes (should be clean)
docker volume ls
```

#### Step 5: Optional - Remove PostgreSQL Image Too
```powershell
# Remove PostgreSQL image
docker rmi postgres:15

# Remove welcome image too if you want
docker rmi docker/welcome-to-docker
```

#### Step 6: Fresh Build and Start
```powershell
# Build and start everything fresh
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml up --build
```

#### Step 7: Check Logs
```powershell
# Check logs for a specific service
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml logs backend
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml logs frontend
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml logs postgres

# Or check all logs
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml logs
```

#### Clean Start (if needed)
```powershell
# Remove the old containers
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml down

# Start fresh
docker-compose -f .\docker-setup\windows\docker-compose.windows.yml up --build
```

---

### 🐧 Linux

#### Step 1: Stop and Remove All Project Containers
```bash
docker-compose -f docker-setup/linux/docker-compose.linux.yml down
docker-compose -f docker-setup/linux/docker-compose.linux.yml down --remove-orphans
```

#### Step 2: Remove Your Project Images
```bash
docker rmi linux-backend linux-frontend
docker rmi -f linux-backend linux-frontend
```

#### Step 3: Clean Up Everything Docker Related
```bash
docker container prune -f
docker image prune -a -f
docker volume prune -f
docker network prune -f
docker system prune -a -f
```

#### Step 4: Verify Everything is Clean
```bash
docker ps -a
docker images
docker volume ls
```

#### Step 5: Optional - Remove PostgreSQL Image Too
```bash
docker rmi postgres:15
docker rmi docker/welcome-to-docker
```

#### Step 6: Fresh Build and Start
```bash
docker-compose -f docker-setup/linux/docker-compose.linux.yml up --build
```

#### Step 7: Check Logs
```bash
docker-compose -f docker-setup/linux/docker-compose.linux.yml logs backend
docker-compose -f docker-setup/linux/docker-compose.linux.yml logs frontend
docker-compose -f docker-setup/linux/docker-compose.linux.yml logs postgres
docker-compose -f docker-setup/linux/docker-compose.linux.yml logs
```

---

### 🍎 macOS

#### Step 1: Stop and Remove All Project Containers
```bash
docker-compose -f docker-setup/macos/docker-compose.macos.yml down
docker-compose -f docker-setup/macos/docker-compose.macos.yml down --remove-orphans
```

#### Step 2: Remove Your Project Images
```bash
docker rmi macos-backend macos-frontend
docker rmi -f macos-backend macos-frontend
```

#### Step 3: Clean Up Everything Docker Related
```bash
docker container prune -f
docker image prune -a -f
docker volume prune -f
docker network prune -f
docker system prune -a -f
```

#### Step 4: Verify Everything is Clean
```bash
docker ps -a
docker images
docker volume ls
```

#### Step 5: Optional - Remove PostgreSQL Image Too
```bash
docker rmi postgres:15
docker rmi docker/welcome-to-docker
```

#### Step 6: Fresh Build and Start
```bash
docker-compose -f docker-setup/macos/docker-compose.macos.yml up --build
```

#### Step 7: Check Logs
```bash
docker-compose -f docker-setup/macos/docker-compose.macos.yml logs backend
docker-compose -f docker-setup/macos/docker-compose.macos.yml logs frontend
docker-compose -f docker-setup/macos/docker-compose.macos.yml logs postgres
docker-compose -f docker-setup/macos/docker-compose.macos.yml logs
```

---

## 🛠️ Troubleshooting

- **Check running containers:**
  ```powershell
  docker ps -a
  ```
- **Check images:**
  ```powershell
  docker images
  ```
- **Live logs for all services:**
  ```powershell
  docker-compose -f .\docker-setup\windows\docker-compose.windows.yml logs -f
  ```
- **Access a running container shell:**
  ```powershell
  docker exec -it loginapp-backend /bin/bash
  ```
- **Rebuild only the backend service:**
  ```powershell
  docker-compose -f .\docker-setup\windows\docker-compose.windows.yml up --build backend
  ```
- **If you encounter port conflicts:**  
  Make sure no other process is using the same port on your host.

---

**For detailed Docker setup instructions, see [DOCKER_SETUP.md](DOCKER_SETUP.md)**
