# Agent Apprenticeship Platform
A platform that enables AI agents to complete tasks through workflow loops, improve through iterative execution, and turn completed work into reusable work experience and data to improve future agents.

## Project Overview
The Agent Apprenticeship Platform is built using FastAPI, PostgreSQL, Python, HTML/CSS/JS, and showcases the Agent Framework trend topic. The platform provides a robust and scalable architecture for AI agents to learn and improve through iterative execution.

## Architecture Diagram
```mermaid
graph TD
    User([User Browser]) -->|Interacts| UI[HTML/CSS/JS Frontend :8000]
    User -->|API Calls| FastAPI[FastAPI Backend :8000]
    UI -->|Fetch API| FastAPI
    FastAPI -->|psycopg2 SQL| PostgreSQL[(PostgreSQL Database)]
```


## Setup Instructions
To set up the project, follow these steps:

1. Clone the repository: `git clone https://github.com/your-repo/agent-apprenticeship-platform.git`
2. Install dependencies: `pip install -r requirements.txt`
3. Set environment variables:
	* `DB_USER`: PostgreSQL database username
	* `DB_PASSWORD`: PostgreSQL database password
	* `DB_NAME`: PostgreSQL database name
	* `DB_HOST`: PostgreSQL database host
	* `DB_PORT`: PostgreSQL database port
4. Run the database setup script: `psql -U $DB_USER -d $DB_NAME -f schema.sql`
5. Start the FastAPI server: `uvicorn app:app --host 0.0.0.0 --port 8000`

## Database Configuration
The platform uses PostgreSQL as the database management system. The database schema is defined in `schema.sql` and includes tables for agents, tasks, and workflow loops.

To configure the database, update the environment variables `DB_USER`, `DB_PASSWORD`, `DB_NAME`, `DB_HOST`, and `DB_PORT` to match your PostgreSQL database credentials.

## API Endpoints
The platform provides the following API endpoints:

* `GET /`: Returns the index.html page
* `GET /agents`: Returns a list of all agents
* `GET /tasks`: Returns a list of all tasks
* `GET /workflow-loops`: Returns a list of all workflow loops
* `POST /agents`: Creates a new agent
* `POST /tasks`: Creates a new task
* `POST /workflow-loops`: Creates a new workflow loop

## Testing
The platform includes a comprehensive test suite using pytest. To run the tests, execute `pytest test_app.py`.

## Trend Topic: Agent Framework
The Agent Apprenticeship Platform showcases the Agent Framework trend topic by providing a platform for AI agents to learn and improve through iterative execution. The platform demonstrates how agents can be designed to complete tasks through workflow loops and turn completed work into reusable work experience and data to improve future agents.

## Contributing
Contributions are welcome! To contribute to the project, please fork the repository and submit a pull request with your changes.

## License
The Agent Apprenticeship Platform is licensed under the MIT License. See `LICENSE` for details.