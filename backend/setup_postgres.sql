-- PostgreSQL Database Setup for LoginSampleApp
-- Run these commands as a PostgreSQL superuser (usually postgres)

-- Create the database only if it doesn't exist
SELECT 'CREATE DATABASE loginapp'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'loginapp')\gexec

-- Grant all privileges on the database to postgres user
DO $$
BEGIN
    IF EXISTS (SELECT FROM pg_database WHERE datname = 'loginapp') THEN
        EXECUTE 'GRANT ALL PRIVILEGES ON DATABASE loginapp TO postgres';
    END IF;
END $$;

-- Connect to the loginapp database (only if it exists)
\c loginapp;

-- Grant schema permissions (with error handling)
DO $$
BEGIN
    -- Grant schema permissions
    GRANT ALL ON SCHEMA public TO postgres;
    
    -- Grant privileges on existing tables and sequences
    GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO postgres;
    GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO postgres;
    
    -- Set default privileges for future objects
    ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO postgres;
    ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
    
    RAISE NOTICE 'Database setup completed successfully';
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Error during setup: %', SQLERRM;
END $$;

-- Verify the setup (optional - shows database and user info)
-- \l loginapp
-- \du postgres

-- Final status message
SELECT 'Database setup completed successfully' as message;
