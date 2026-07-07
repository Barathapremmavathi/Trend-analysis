# Task 6: Sales Trend Analysis Using Aggregations

## Objective
Analyze monthly revenue and order volume from the `online_sales.orders` table to identify sales trends, seasonality, and growth patterns.

## Dataset
`orders` table with columns:
- `order_id`
- `order_date`
- `amount`
- `product_id`

## Approach
1. Extracted year/month from `order_date` using `EXTRACT()`.
2. Grouped orders by year and month.
3. Calculated `SUM(amount)` for total revenue and `COUNT(DISTINCT order_id)` for order volume.
4. Ranked months by revenue to find peak sales periods.
5. Added a month-over-month growth % calculation using the `LAG()` window function.
6. Filtered results to a specific year and a rolling 6-month window.

## Files
- `sales_trend_analysis.sql` — all queries (monthly summary, top months, yearly filter, MoM growth, rolling window)
- `results/monthly_sales_summary.csv` — sample output table (replace with your real query export)

## How to Run
1. Load your `orders` data into PostgreSQL / MySQL / SQLite.
2. Run `sales_trend_analysis.sql` against the `online_sales` database.
3. Export the result of Query 1 to `results/monthly_sales_summary.csv` (or update it with your real numbers).

## Key Insight (example — update with your real findings)
Revenue peaked in December, consistent with holiday shopping season, with a ~38% month-over-month increase from November.
