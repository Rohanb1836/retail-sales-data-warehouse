-- Revenue and units by month
SELECT date_trunc('month', date_key)::date AS month, sum(quantity) AS units, sum(revenue) AS revenue FROM sales_detail GROUP BY 1 ORDER BY 1;
-- Product performance
SELECT product, category, sum(quantity) AS units, sum(revenue) AS revenue FROM sales_detail GROUP BY product,category ORDER BY revenue DESC;
-- Customers active in consecutive calendar months, divided by previous month's active customers.
WITH active AS (SELECT DISTINCT customer_key, date_trunc('month',date_key)::date AS month FROM fact_sales), months AS (SELECT DISTINCT month FROM active)
SELECT m.month, count(p.customer_key) AS previous_customers, count(a.customer_key) AS retained_customers, round(count(a.customer_key)::numeric / NULLIF(count(p.customer_key),0), 3) AS retention_rate FROM months m LEFT JOIN active p ON p.month=(m.month - interval '1 month')::date LEFT JOIN active a ON a.month=m.month AND a.customer_key=p.customer_key GROUP BY m.month ORDER BY m.month;
