-- Runs automatically on first container start
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Example table
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
    );

