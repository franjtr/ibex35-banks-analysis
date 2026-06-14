CREATE DATABASE ibex35_banks;

USE ibex35_banks;

CREATE TABLE income_statements (
    financial_year INT,
    company NVARCHAR(50),
    ticker NVARCHAR(20),
    metric_name NVARCHAR(100),
    amount FLOAT
);

CREATE TABLE balance_sheets (
    financial_year INT,
    company NVARCHAR(50),
    ticker NVARCHAR(20),
    metric_name NVARCHAR(100),
    amount FLOAT
);