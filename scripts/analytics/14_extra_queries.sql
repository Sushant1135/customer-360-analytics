-- 1. Profit and margin by country
SELECT c.country,
       SUM(f.sales_amount - p.cost * f.quantity) AS profit,
       ROUND(100.0 * SUM(f.sales_amount - p.cost * f.quantity) / SUM(f.sales_amount), 1) AS margin_pct
FROM gold.fact_sales AS f
JOIN gold.dim_customers AS c ON c.customer_key = f.customer_key
JOIN gold.dim_products AS p ON p.product_key = f.product_key
GROUP BY c.country
ORDER BY profit DESC;

-- 2. Average days from order to shipping, by category
SELECT p.category, AVG(DATEDIFF(day, f.order_date, f.shipping_date) * 1.0) AS avg_days_to_ship
FROM gold.fact_sales AS f
JOIN gold.dim_products AS p ON p.product_key = f.product_key
WHERE f.order_date IS NOT NULL
GROUP BY p.category;

-- 3. Share of customers who ordered more than once
SELECT ROUND(100.0 * SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 1) AS repeat_customer_pct
FROM (SELECT customer_key, COUNT(DISTINCT order_number) AS orders
      FROM gold.fact_sales GROUP BY customer_key) AS t;
