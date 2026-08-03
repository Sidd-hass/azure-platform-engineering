import os
import asyncpg
from typing import Dict, Any, List

class DatabaseAssistant:
    def __init__(self):
        self.db_host = os.getenv("DB_HOST", "localhost")
        self.db_port = int(os.getenv("DB_PORT", "5432"))
        self.db_name = os.getenv("DB_NAME", "platformdb")
        self.db_user = os.getenv("DB_USER", "appuser")
        self.db_password = os.getenv("DB_PASSWORD", "SuperSecretDatabasePassword123!")

    async def get_connection(self):
        return await asyncpg.connect(
            host=self.db_host,
            port=self.db_port,
            database=self.db_name,
            user=self.db_user,
            password=self.db_password
        )

    async def get_schema_summary(self) -> List[Dict[str, Any]]:
        query = """
            SELECT table_schema, table_name, column_name, data_type 
            FROM information_schema.columns 
            WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
            ORDER BY table_schema, table_name, ordinal_position;
        """
        conn = await self.get_connection()
        try:
            records = await conn.fetch(query)
            return [dict(r) for r in records]
        finally:
            await conn.close()

    async def execute_query(self, sql_query: str) -> Dict[str, Any]:
        # Basic safety validation: only allow SELECT / EXPLAIN read operations
        clean_sql = sql_query.strip().upper()
        if not (clean_sql.startswith("SELECT") or clean_sql.startswith("EXPLAIN") or clean_sql.startswith("WITH")):
            raise ValueError("Only read-only SQL queries (SELECT/EXPLAIN/WITH) are allowed for security.")

        conn = await self.get_connection()
        try:
            records = await conn.fetch(sql_query)
            columns = list(records[0].keys()) if records else []
            data = [dict(r) for r in records]
            return {
                "status": "success",
                "row_count": len(data),
                "columns": columns,
                "rows": data
            }
        finally:
            await conn.close()

    async def explain_query_plan(self, sql_query: str) -> Dict[str, Any]:
        explain_sql = f"EXPLAIN ANALYZE {sql_query}"
        return await self.execute_query(explain_sql)
