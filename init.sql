-- HyperManager Database Initialization
-- This file sets up the initial database state for local deployments

-- Create database (if using this script directly)
-- Note: This is handled by docker-compose environment variables

-- The actual table creation is handled by Drizzle ORM via npm run db:push
-- This file is primarily for any additional setup that might be needed

-- Create extensions if needed
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Any additional initialization SQL can go here
-- For example: creating indexes, setting up triggers, etc.

-- This file is kept minimal since Drizzle handles schema creation