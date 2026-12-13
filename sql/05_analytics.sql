-- Headline KPIs
SELECT SUM(sales_amount) AS total_sales, SUM(profit) AS total_profit,
       COUNT(DISTINCT order_id) AS orders,
       SUM(sales_amount) / COUNT(DISTINCT order_id) AS avg_order_value
FROM gold.fact_sales;

-- Sales by country and category
SELECT c.country, p.category, SUM(f.sales_amount) AS sales
FROM gold.fact_sales AS f
JOIN gold.dim_customer AS c ON c.customer_key = f.customer_key
JOIN gold.dim_product AS p ON p.product_key = f.product_key
GROUP BY c.country, p.category
ORDER BY sales DESC;

-- Top 10 customers
SELECT TOP 10 customer_key, SUM(sales_amount) AS sales
FROM gold.fact_sales
GROUP BY customer_key
ORDER BY sales DESC;
