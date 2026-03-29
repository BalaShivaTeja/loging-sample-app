-- LoginSampleApp Database Initialization Script
-- This script will be executed when the PostgreSQL container starts for the first time

\echo '🚀 Initializing LoginSampleApp Database...'

-- Create database (if not exists)
\echo '📊 Setting up database and user...'

-- Grant privileges to the user
GRANT ALL PRIVILEGES ON DATABASE loginapp TO loginapp_user;

-- Connect to the loginapp database
\c loginapp

-- Grant schema privileges
GRANT ALL ON SCHEMA public TO loginapp_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO loginapp_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO loginapp_user;

-- Create extension for UUID generation (if needed)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

\echo '✅ Database initialization completed!'
\echo '📝 Database: loginapp'
\echo '👤 User: loginapp_user'
\echo '🔐 Password: loginapp_password'
\echo '🏠 Host: postgres (internal) / localhost:5432 (external)'
