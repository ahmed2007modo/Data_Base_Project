# Football Database (SQL project)
CREATED BY AHMED — demonstration data (budgets, fees, results are illustrative).

Six tables: Clubs, Players, European_Competitions, Matches, Transfers, Club_Competitions (3NF).

## Run it
**SQLite** (tested): `sqlite3 football.db ".read sql/schema.sql" ".read sql/data.sql"` then `PRAGMA foreign_keys=ON;` and `.read sql/queries.sql`

**MySQL 8** (same syntax, not run here): `CREATE DATABASE football_db; USE football_db;` then run `sql/schema.sql`, `sql/data.sql`, `sql/queries.sql` in that order. Drop and recreate with `DROP DATABASE football_db;`.

## Files
- `sql/schema.sql` tables, keys, constraints, indexes
- `sql/data.sql` demonstration data
- `sql/queries.sql` Q1–Q13 queries, D1–D3 INSERT/UPDATE/DELETE, E1–E3 constraint tests
- `docs/ER_diagram.png`, `docs/Football_Database_Report.pdf`, `outputs/query_results.txt`
- `tools/build_report.py` rebuilds the diagram and report (set student ID / GitHub link at the top)

Report links: GitHub: [add] · Video: [optional]
