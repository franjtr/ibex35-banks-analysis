import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "mssql+pyodbc://localhost/ibex35_banks"
    "?driver=ODBC+Driver+17+for+SQL+Server"
    "&trusted_connection=yes"
)

income = pd.read_csv("data/raw/income_statements.csv")
balance = pd.read_csv("data/raw/balance_sheets.csv")

income.to_sql("income_statements", engine, if_exists="append", index=False)
balance.to_sql("balance_sheets", engine, if_exists="append", index=False)

print("Load complete.")