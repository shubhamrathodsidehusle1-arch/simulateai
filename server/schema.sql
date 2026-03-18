-- SimulateAI Database Schema

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users
CREATE TABLE IF NOT EXISTS profiles (
    id UUID PRIMARY KEY,
    email TEXT UNIQUE,
    username TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Simulations
CREATE TABLE IF NOT EXISTS simulations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    description TEXT,
    category TEXT DEFAULT 'Decision Making',
    status TEXT DEFAULT 'pending',
    agent_count INT DEFAULT 5,
    steps_completed INT DEFAULT 0,
    total_steps INT DEFAULT 10,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    completed_at TIMESTAMPTZ
);

-- Simulation Agents
CREATE TABLE IF NOT EXISTS simulation_agents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    simulation_id UUID NOT NULL REFERENCES simulations(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    personality TEXT,
    role TEXT,
    attributes JSONB DEFAULT '{}'
);

-- Simulation Variables
CREATE TABLE IF NOT EXISTS simulation_variables (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    simulation_id UUID NOT NULL REFERENCES simulations(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    value TEXT
);

-- Results
CREATE TABLE IF NOT EXISTS simulation_results (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    simulation_id UUID NOT NULL REFERENCES simulations(id) ON DELETE CASCADE,
    summary TEXT,
    insights JSONB,
    predictions JSONB,
    generated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_simulations_user_id ON simulations(user_id);
CREATE INDEX idx_simulations_status ON simulations(status);
CREATE INDEX idx_agents_simulation_id ON simulation_agents(simulation_id);
CREATE INDEX idx_results_simulation_id ON simulation_results(simulation_id);
