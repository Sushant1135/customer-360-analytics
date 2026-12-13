"""Run the pipeline without SQL Server: translate the T-SQL to DuckDB and export the gold tables."""
from pathlib import Path
import duckdb
import sqlglot

root = Path(__file__).parent
db = duckdb.connect()
for schema in ("bronze", "silver", "gold"):
    db.execute(f"CREATE SCHEMA {schema}")
for name in ("crm_customers", "crm_sales", "erp_locations", "erp_products"):
    path = (root / "data" / "raw" / f"{name}.csv").as_posix()
    db.execute(f"CREATE TABLE bronze.{name} AS SELECT * FROM read_csv_auto('{path}', nullstr='__none__')")
for script in ("03_silver.sql", "04_gold.sql", "05_analytics.sql", "06_reports.sql", "07_quality_checks.sql", "08_analysis.sql"):
    for stmt in sqlglot.transpile((root / "sql" / script).read_text(), read="tsql", write="duckdb"):
        result = db.execute(stmt)
        if script in ("05_analytics.sql", "07_quality_checks.sql", "08_analysis.sql"):
            print(result.df().head(10), "\n")
(root / "data" / "gold").mkdir(exist_ok=True)
for name in ("dim_customer", "dim_product", "fact_sales", "report_customers", "report_products"):
    db.execute(f"SELECT * FROM gold.{name}").df().to_csv(root / "data" / "gold" / f"{name}.csv", index=False)
