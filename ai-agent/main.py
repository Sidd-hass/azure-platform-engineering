import os
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Dict, Any, Optional
from mcp_server import DatabaseAssistant

app = FastAPI(
    title="Azure Platform AI Database Assistant & MCP Service",
    description="Provides Natural Language to SQL generation, schema introspection, and Model Context Protocol (MCP) tool bindings for PostgreSQL on CloudNativePG.",
    version="1.0.0"
)

db_assistant = DatabaseAssistant()

class SQLQueryRequest(BaseModel):
    query: str

class MCPCallRequest(BaseModel):
    name: str
    arguments: Optional[Dict[str, Any]] = {}

@app.get("/")
def read_root():
    return {
        "service": "Azure Platform AI Database Assistant",
        "status": "running",
        "mcp_enabled": True
    }

@app.get("/health")
def health_check():
    return {"status": "healthy"}

@app.get("/api/v1/schema")
async def get_schema():
    try:
        schema = await db_assistant.get_schema_summary()
        return {"status": "success", "schema": schema}
    except Exception as e:
        # Fallback when DB is not reachable in offline validation mode
        return {"status": "offline_mode", "message": str(e), "tables": ["users", "orders", "metrics"]}

@app.post("/api/v1/query")
async def run_sql_query(request: SQLQueryRequest):
    try:
        result = await db_assistant.execute_query(request.query)
        return result
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))

@app.get("/mcp/tools")
def list_mcp_tools():
    return {
        "tools": [
            {
                "name": "get_table_schema",
                "description": "Fetches the full database schema including tables, columns, and data types.",
                "inputSchema": {
                    "type": "object",
                    "properties": {}
                }
            },
            {
                "name": "query_database",
                "description": "Executes a safe read-only SQL query against the CloudNativePG PostgreSQL cluster.",
                "inputSchema": {
                    "type": "object",
                    "properties": {
                        "sql_query": {
                            "type": "string",
                            "description": "Read-only SQL query string starting with SELECT, WITH, or EXPLAIN."
                        }
                    },
                    "required": ["sql_query"]
                }
            },
            {
                "name": "explain_query_plan",
                "description": "Generates an EXPLAIN ANALYZE execution plan for a SQL query.",
                "inputSchema": {
                    "type": "object",
                    "properties": {
                        "sql_query": {
                            "type": "string",
                            "description": "SQL query to analyze."
                        }
                    },
                    "required": ["sql_query"]
                }
            }
        ]
    }

@app.post("/mcp/call")
async def call_mcp_tool(request: MCPCallRequest):
    try:
        if request.name == "get_table_schema":
            res = await db_assistant.get_schema_summary()
            return {"result": res}
        elif request.name == "query_database":
            sql = request.arguments.get("sql_query")
            if not sql:
                raise HTTPException(status_code=400, detail="Missing required argument 'sql_query'")
            res = await db_assistant.execute_query(sql)
            return {"result": res}
        elif request.name == "explain_query_plan":
            sql = request.arguments.get("sql_query")
            if not sql:
                raise HTTPException(status_code=400, detail="Missing required argument 'sql_query'")
            res = await db_assistant.explain_query_plan(sql)
            return {"result": res}
        else:
            raise HTTPException(status_code=404, detail=f"Tool '{request.name}' not found")
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
