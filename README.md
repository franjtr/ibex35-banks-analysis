# IBEX 35 Financial Performance Analysis

A financial analytics dashboard analyzing the performance of Spain's three largest banks (Santander, BBVA, and CaixaBank) from 2022 to 2025.

## Business Questions

1. Which bank delivers the best return for shareholders? (ROE)
2. Who manages assets most efficiently? (ROA)
3. How does net interest income translate into net profit? (Net Profit Margin)
4. What is the size and financial structure of each bank? (Balance Sheet)

## Tech Stack

- **Python** (yfinance, pandas, sqlalchemy) — data extraction and loading
- **SQL Server** — data storage and transformation
- **Power BI** — dashboard and visualization

## Dashboard Preview

| Executive Overview | Individual Bank Overview |
|---|---|
| ![Executive Overview](assets/dashboard_overview.png) | ![CaixaBank](assets/caixabank_overview.png) |

| Profitability Analysis | Balance Sheet |
|---|---|
| ![Profitability](assets/dashboard_profitability.png) | ![Balance Sheet](assets/dashboard_balance.png) |


## Key Insights

1. **Shareholder Returns (ROE):** BBVA delivers the highest ROE across the period, 
making it the most lucrative choice for shareholders.

2. **Asset Efficiency (ROA):** CaixaBank consistently extracts more value per euro 
of assets despite being the smallest of the three.

3. **Profitability Margins:** CaixaBank leads in net profit margin throughout 
2022-2025. Santander's global diversification compresses its margins compared 
to its domestic peers.

4. **Balance Sheet Structure:** Santander leads in total assets by a significant 
margin. A closer look reveals a structural difference: while Santander and 
CaixaBank operate with equity ratios below 6%, BBVA maintains a higher capital 
cushion close to 7% during this period, suggesting greater resilience against market stress.

## Project Pipeline

```text
Yahoo Finance API (yfinance)
       │
       ▼ [Data Extraction & Long-Format Transformation]
Python (pandas & sqlalchemy)
       │
       ▼ [Raw Data Storage]
SQL Server (Relational Database)
       │
       ▼ [KPI Calculation & Data Modeling]
SQL View (v_analytics_banks)
       │
       ▼ [Dashboard & Visualization]
Power BI Dashboard
```
## Data Source

Financial data extracted via [yfinance](https://pypi.org/project/yfinance/) 
from Yahoo Finance. Covers annual financial statements for Santander (SAN.MC), 
BBVA (BBVA.MC) and CaixaBank (CABK.MC) from 2022 to 2025.

## Setup

1. Execute `sql/create_tables.sql` in SSMS
2. Run `pip install -r requirements.txt`
3. Run `python scripts/extract.py`
4. Run `python scripts/load.py`
5. Execute `sql/views.sql` in SSMS
6. Open `powerbi/ibex35_dashboard.pbix` in Power BI Desktop