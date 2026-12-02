# E-commerce Sales Data Analysis

## Project overview

This project uses sample online shop sales data to show how Python, SQL, and Power BI can work together. Python prepares the data, SQL answers questions about sales, and Power BI displays the results in charts and a dashboard.

The sample data is fictional and contains orders from January 2026.

## Project workflow

1. The original sales records are stored in `data/sales.csv`.
2. The Python script reads the CSV, removes repeated order IDs, and calculates revenue for each order.
3. Python saves the processed data in two formats: a clean CSV file for Power BI and a SQLite database for SQL queries.
4. The SQL queries summarize the data, such as revenue by category or region.
5. Power BI uses the clean CSV to create charts and report sales patterns.

## Project files

- `data/sales.csv` — the original sample sales data.
- `data/sales_clean.csv` — created by the Python script. It contains the sales data with a calculated Revenue column.
- `src/pipeline.py` — the Python script that reads, processes, and saves the sales data.
- `sql/analysis.sql` — example SQL queries for exploring the sales database.
- `ecommerce_sales.db` — created by the Python script. It is a SQLite database containing a table named `sales`.
- `requirements.txt` — lists the Python package used by the script.
- `.gitignore` — tells Git to leave out temporary Python files and the generated database.

## What the sales data contains

Each row represents one order. The columns are:

- `OrderID` — a unique number for the order.
- `OrderDate` — the date the order was placed.
- `CustomerID` — an ID for the customer who placed the order.
- `Product` — the name of the product purchased.
- `Category` — the product group, such as Electronics, Home, or Stationery.
- `Quantity` — the number of units purchased.
- `UnitPrice` — the price of one unit.
- `Region` — the customer's sales region.
- `PaymentMethod` — how the order was paid for.
- `Revenue` — the order's quantity multiplied by its unit price. This column is added by Python.

## Python part

The script in `src/pipeline.py` uses pandas to work with the table of sales data and Python's built-in SQLite tools to save it in a database. It:

- reads `data/sales.csv`;
- removes rows that have the same `OrderID`, keeping one record per order;
- calculates `Revenue` by multiplying `Quantity` by `UnitPrice`;
- saves the processed records as `data/sales_clean.csv`;
- creates or replaces the `sales` table in `ecommerce_sales.db`.

The script can be run again after changing the original CSV. It will create fresh output files from the current data.

## SQL part

The file `sql/analysis.sql` contains example queries for the `sales` table in the SQLite database. The queries explore:

- overall performance: number of orders, number of customers, total revenue, and average order revenue;
- revenue earned by each product category;
- revenue earned in each region;
- order counts and revenue by month;
- products with the highest number of units sold, along with their revenue.

These queries use SQL operations such as `SELECT`, `SUM`, `COUNT`, `GROUP BY`, and `ORDER BY` to summarize the records.

## Power BI part

Power BI uses `data/sales_clean.csv` as its data source. The dashboard can show:

- total revenue and order count as summary cards;
- revenue by product category;
- revenue by region;
- revenue over time;
- slicers that let someone filter the report by category or region.

The visuals make it easier to compare product groups and regions and see how sales change over time.

## Main questions explored

- Which product categories earn the most revenue?
- Which regions have the highest sales?
- Which products sell the most units?
- How do order counts and revenue change over time?
- How many customers and orders are represented in the data?
