from pathlib import Path
import duckdb

PROJECT_DIR = Path(__file__).resolve().parent.parent
EXPORT_DIR = PROJECT_DIR / "exports"
EXPORT_DIR.mkdir(exist_ok=True)

con = duckdb.connect(str(PROJECT_DIR / "warehouse.duckdb"), read_only=True)

for table in [
    "dim_date", "dim_customer", "dim_product", "dim_seller",
    "fact_orders", "fact_order_items", "fact_payments", "fact_reviews",
    "mart_commandes_synthese",]:
    path = (EXPORT_DIR / f"{table}.csv").as_posix().replace("'", "''")
    con.execute(f"COPY main.{table} TO '{path}' (HEADER, DELIMITER ',')")
    print(f"OK : {table}.csv")

con.close()