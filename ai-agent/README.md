# AI Database Assistant & MCP Service (Epic 7)

An intelligent database assistant and Model Context Protocol (MCP) service designed for Azure Platform Engineering. It connects to the High-Availability PostgreSQL cluster managed by CloudNativePG on AKS.

## Features
- **MCP Integration**: Exposes standard MCP tools (`get_table_schema`, `query_database`, `explain_query_plan`).
- **Safe SQL Execution**: Enforces strict read-only query execution (SELECT, WITH, EXPLAIN).
- **FastAPI Endpoints**: REST API endpoints for schema introspection and AI query handling.

## Environment Variables
- `DB_HOST`: Hostname of PostgreSQL service (Default: `postgres-ha-cluster-rw.database.svc.local`)
- `DB_PORT`: Database port (Default: `5432`)
- `DB_NAME`: Database name (Default: `platformdb`)
- `DB_USER`: Database user (Default: `appuser`)
- `DB_PASSWORD`: Database password

## Running Locally

```bash
cd ai-agent
pip install -r requirements.txt
python main.py
```

Access API docs at `http://localhost:8000/docs`.
