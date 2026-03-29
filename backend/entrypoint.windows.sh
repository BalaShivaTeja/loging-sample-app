#!/bin/bash
set -e

echo "🚀 Starting LoginSampleApp Backend (Windows)"
echo "=============================================="

echo "⏳ Waiting for PostgreSQL database..."
while ! pg_isready -h postgres -p 5432 -U postgres -d loginapp; do
    echo "Database is unavailable - sleeping for 1 second"
    sleep 1
done

echo "✅ Database is ready!"

echo "🔄 Running database migrations..."
if [ -f "alembic.ini" ]; then
    alembic upgrade head
    echo "✅ Migrations completed!"
else
    echo "⚠️  No alembic.ini found, skipping migrations"
fi

echo "🌐 Starting FastAPI server..."
# Fixed path: since main.py is in app/main.py, we need app.app.main:app
exec uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload