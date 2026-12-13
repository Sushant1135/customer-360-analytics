-- Gold: star schema (two dimensions and one fact table).
SELECT c.customer_id AS customer_key, c.first_name, c.last_name, c.gender,
       COALESCE(l.country, 'Unknown') AS country, c.created_date
INTO gold.dim_customer
FROM silver.crm_customers AS c
LEFT JOIN silver.erp_locations AS l ON l.customer_id = c.customer_id;

SELECT product_id AS product_key, product_name, category, unit_cost
INTO gold.dim_product
FROM silver.erp_products;

SELECT s.order_id, s.order_date, s.customer_id AS customer_key, s.product_id AS product_key,
       s.quantity, s.sales_amount,
       s.sales_amount - s.quantity * p.unit_cost AS profit
INTO gold.fact_sales
FROM silver.crm_sales AS s
JOIN silver.erp_products AS p ON p.product_id = s.product_id;
