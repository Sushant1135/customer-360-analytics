-- Silver: trimmed, standardised, de-duplicated, validated.
SELECT customer_id,
       TRIM(first_name) AS first_name,
       TRIM(last_name)  AS last_name,
       CASE WHEN UPPER(gender) IN ('M', 'MALE') THEN 'Male'
            WHEN UPPER(gender) IN ('F', 'FEMALE') THEN 'Female'
            ELSE 'Unknown' END AS gender,
       created_date
INTO silver.crm_customers
FROM (SELECT *, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY created_date DESC) AS rn
      FROM bronze.crm_customers) AS t
WHERE rn = 1;

SELECT customer_id,
       CASE WHEN country IN ('India', 'IN') THEN 'India'
            WHEN country IN ('Germany', 'DE') THEN 'Germany'
            WHEN country IN ('United States', 'US') THEN 'United States'
            ELSE 'Unknown' END AS country
INTO silver.erp_locations
FROM bronze.erp_locations;

SELECT product_id, product_name, category, unit_cost
INTO silver.erp_products
FROM bronze.erp_products;

SELECT order_id, order_date, customer_id, product_id, quantity, unit_price,
       quantity * unit_price AS sales_amount
INTO silver.crm_sales
FROM bronze.crm_sales
WHERE quantity > 0 AND unit_price > 0;
