USE ibex35_banks;
GO

CREATE OR ALTER VIEW v_analytics_banks AS
SELECT 
    i.financial_year,
    i.company,
    i.ticker,
    -- Income
    MAX(CASE WHEN i.metric_name = 'Total Revenue' THEN ISNULL(i.amount, 0) END) AS total_revenue,
    MAX(CASE WHEN i.metric_name = 'Net Interest Income' THEN ISNULL(i.amount, 0) END) AS net_interest_income,
    MAX(CASE WHEN i.metric_name = 'Net Income' THEN ISNULL(i.amount, 0) END) AS net_income,
    -- Balance
    MAX(CASE WHEN b.metric_name = 'Total Assets' THEN b.amount END) AS total_assets,
    MAX(CASE WHEN b.metric_name = 'Total Liabilities Net Minority Interest' THEN b.amount END) AS total_liabilities,
    MAX(CASE WHEN b.metric_name = 'Common Stock Equity' THEN b.amount END) AS total_equity,
    -- KPI
    ROUND((MAX(CASE WHEN i.metric_name = 'Net Income' THEN ISNULL(i.amount, 0) END) / 
    NULLIF(MAX(CASE WHEN i.metric_name = 'Total Revenue' THEN ISNULL(i.amount, 0) END), 0)) * 100, 2) AS net_profit_margin_pct,
    
    ROUND((MAX(CASE WHEN i.metric_name = 'Net Income' THEN ISNULL(i.amount, 0) END) / 
    NULLIF(MAX(CASE WHEN b.metric_name = 'Common Stock Equity' THEN b.amount END), 0)) * 100, 2) AS roe_pct,

    ROUND((MAX(CASE WHEN i.metric_name = 'Net Income' THEN ISNULL(i.amount, 0) END) / 
    NULLIF(MAX(CASE WHEN b.metric_name = 'Total Assets' THEN b.amount END), 0)) * 100, 2) AS roa_pct
FROM income_statements i
LEFT JOIN balance_sheets b 
    ON i.company = b.company 
   AND i.financial_year = b.financial_year
GROUP BY i.financial_year, i.company, i.ticker
HAVING MAX(CASE WHEN i.metric_name = 'Total Revenue' THEN ISNULL(i.amount, 0) END) > 0;
GO
