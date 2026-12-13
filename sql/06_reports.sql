-- Customer report: one row per buying customer.
SELECT c.customer_key, c.first_name, c.last_name, c.country,
       COUNT(DISTINCT f.order_id) AS total_orders,
       SUM(f.sales_amount) AS total_sales,
       SUM(f.quantity) AS total_quantity,
       MIN(f.order_date) AS first_order,
       MAX(f.order_date) AS last_order,
       SUM(f.sales_amount) / COUNT(DISTINCT f.order_id) AS avg_order_value
INTO gold.report_customers
FROM gold.fact_sales AS f
JOIN gold.dim_customer AS c ON c.customer_key = f.customer_key
GROUP BY c.customer_key, c.first_name, c.last_name, c.country;

-- Product report: sales, profit and rank inside each category.
SELECT p.product_key, p.product_name, p.category,
       COUNT(DISTINCT f.order_id) AS total_orders,
       COUNT(DISTINCT f.customer_key) AS total_customers,
       SUM(f.sales_amount) AS total_sales,
       SUM(f.profit) AS total_profit,
       RANK() OVER (PARTITION BY p.category ORDER BY SUM(f.sales_amount) DESC) AS rank_in_category
INTO gold.report_products
FROM gold.fact_sales AS f
JOIN gold.dim_product AS p ON p.product_key = f.product_key
GROUP BY p.product_key, p.product_name, p.category;
