-- Every check should return 0.
SELECT 'duplicate customers' AS check_name, COUNT(*) - COUNT(DISTINCT customer_key) AS failures FROM gold.dim_customer
UNION ALL
SELECT 'non-positive sales', COUNT(*) FROM gold.fact_sales WHERE sales_amount <= 0
UNION ALL
SELECT 'sales without a customer', COUNT(*) FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customer AS c ON c.customer_key = f.customer_key
WHERE c.customer_key IS NULL;
