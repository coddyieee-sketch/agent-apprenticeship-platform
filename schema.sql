-- Create the database schema for the agent-apprenticeship-platform

-- Create the agents table
CREATE TABLE IF NOT EXISTS agents (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create the tasks table
CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    agent_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (agent_id) REFERENCES agents (id)
);

-- Create the workflows table
CREATE TABLE IF NOT EXISTS workflows (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    agent_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (agent_id) REFERENCES agents (id)
);

-- Create the workflow_loops table
CREATE TABLE IF NOT EXISTS workflow_loops (
    id SERIAL PRIMARY KEY,
    workflow_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (workflow_id) REFERENCES workflows (id),
    FOREIGN KEY (task_id) REFERENCES tasks (id)
);

-- Create the work_experience table
CREATE TABLE IF NOT EXISTS work_experience (
    id SERIAL PRIMARY KEY,
    agent_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    workflow_id INTEGER NOT NULL,
    experience TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (agent_id) REFERENCES agents (id),
    FOREIGN KEY (task_id) REFERENCES tasks (id),
    FOREIGN KEY (workflow_id) REFERENCES workflows (id)
);

-- Create the data table
CREATE TABLE IF NOT EXISTS data (
    id SERIAL PRIMARY KEY,
    agent_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    workflow_id INTEGER NOT NULL,
    data JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (agent_id) REFERENCES agents (id),
    FOREIGN KEY (task_id) REFERENCES tasks (id),
    FOREIGN KEY (workflow_id) REFERENCES workflows (id)
);

-- Create indexes for faster queries
CREATE INDEX IF NOT EXISTS idx_agents_name ON agents (name);
CREATE INDEX IF NOT EXISTS idx_tasks_name ON tasks (name);
CREATE INDEX IF NOT EXISTS idx_workflows_name ON workflows (name);
CREATE INDEX IF NOT EXISTS idx_workflow_loops_workflow_id ON workflow_loops (workflow_id);
CREATE INDEX IF NOT EXISTS idx_workflow_loops_task_id ON workflow_loops (task_id);
CREATE INDEX IF NOT EXISTS idx_work_experience_agent_id ON work_experience (agent_id);
CREATE INDEX IF NOT EXISTS idx_work_experience_task_id ON work_experience (task_id);
CREATE INDEX IF NOT EXISTS idx_work_experience_workflow_id ON work_experience (workflow_id);
CREATE INDEX IF NOT EXISTS idx_data_agent_id ON data (agent_id);
CREATE INDEX IF NOT EXISTS idx_data_task_id ON data (task_id);
CREATE INDEX IF NOT EXISTS idx_data_workflow_id ON data (workflow_id);