import yfinance as yf
import pandas as pd

banks = {"SAN.MC": "Santander", "BBVA.MC": "BBVA", "CABK.MC": "CaixaBank"}

income_all = []
balance_all = []

for ticker, name in banks.items():
    print(f"Downloading {name}...")
    stock = yf.Ticker(ticker)
    
    income = stock.financials.T.reset_index()
    income["company"] = name
    income["ticker"] = ticker
    income_all.append(income)
    
    balance = stock.balance_sheet.T.reset_index()
    balance["company"] = name
    balance["ticker"] = ticker
    balance_all.append(balance)

# Income statement melted
income_melted = pd.concat(income_all, ignore_index=True)
income_melted = income_melted.rename(columns={"index": "financial_year"})
income_melted = income_melted.melt(
    id_vars=["financial_year", "company", "ticker"],
    var_name="metric_name",
    value_name="amount"
)
income_melted["financial_year"] = pd.to_datetime(income_melted["financial_year"]).dt.year
income_melted.to_csv("data/raw/income_statements.csv", index=False)

# Balance sheet melted
balance_melted = pd.concat(balance_all, ignore_index=True)
balance_melted = balance_melted.rename(columns={"index": "financial_year"})
balance_melted = balance_melted.melt(
    id_vars=["financial_year", "company", "ticker"],
    var_name="metric_name",
    value_name="amount"
)
balance_melted["financial_year"] = pd.to_datetime(balance_melted["financial_year"]).dt.year
balance_melted.to_csv("data/raw/balance_sheets.csv", index=False)

print("Done.")

