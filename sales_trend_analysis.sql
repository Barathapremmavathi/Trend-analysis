
SELECT
    EXTRACT(YEAR FROM order_date)  AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(amount)                    AS total_revenue,
    COUNT(DISTINCT order_id)       AS total_orders,
    ROUND(SUM(amount) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
ORDER BY sales_year, sales_month;


SELECT
    EXTRACT(YEAR FROM order_date)  AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(amount)                    AS total_revenue,
    COUNT(DISTINCT order_id)       AS total_orders
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
ORDER BY total_revenue DESC
LIMIT 5;



SELECT
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(amount)                    AS total_revenue,
    COUNT(DISTINCT order_id)       AS total_orders
FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2024
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY sales_month;



WITH monthly_sales AS (
    SELECT
        EXTRACT(YEAR FROM order_date)  AS sales_year,
        EXTRACT(MONTH FROM order_date) AS sales_month,
        SUM(amount)                    AS total_revenue
    FROM orders
    GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
)
SELECT
    sales_year,
    sales_month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY sales_year, sales_month) AS prev_month_revenue,
    ROUND(
        ( (total_revenue - LAG(total_revenue) OVER (ORDER BY sales_year, sales_month))
          / LAG(total_revenue) OVER (ORDER BY sales_year, sales_month) ) * 100, 2
    ) AS revenue_growth_pct
FROM monthly_sales
ORDER BY sales_year, sales_month;



SELECT
    EXTRACT(YEAR FROM order_date)  AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(amount)                    AS total_revenue,
    COUNT(DISTINCT order_id)       AS total_orders
FROM orders
WHERE order_date >= (SELECT MAX(order_date) FROM orders) - INTERVAL '6 months'
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
ORDER BY sales_year, sales_month;


