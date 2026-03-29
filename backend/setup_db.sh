#!/bin/bash

# Activate virtual environment
source venv/bin/activate

# Set environment variables
export PYTHONPATH="${PYTHONPATH}:$(pwd)"

echo "Setting up database..."

# Check if PostgreSQL is running
if ! pgrep -x "postgres" > /dev/null; then
    echo "PostgreSQL is not running. Please start PostgreSQL first."
    echo "You can start it with: sudo systemctl start postgresql"
    exit 1
fi

# Create database if it doesn't exist
echo "Creating database if it doesn't exist..."
psql -h localhost -U postgres -c "CREATE DATABASE loginapp;" 2>/dev/null || echo "Database might already exist or connection failed"

# Generate initial migration
echo "Generating initial migration..."
alembic revision --autogenerate -m "Initial migration"

# Run migrations
echo "Running migrations..."
alembic upgrade head

echo "Database setup complete!"
echo "You can now start the server with: ./start.sh"
