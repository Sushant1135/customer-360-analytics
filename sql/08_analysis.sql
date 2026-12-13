-- 1. Monthly sales with month-on-month change
WITH m AS (
    SELECT YEAR(order_date) AS yr, MONTH(order_date) AS mth, SUM(sales_amount) AS sales
    FROM gold.fact_sales GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT yr, mth, sales, sales - LAG(sales) OVER (ORDER BY yr, mth) AS change_vs_prev
FROM m ORDER BY yr, mth;

-- 2. Running total of sales within each year
WITH m AS (
    SELECT YEAR(order_date) AS yr, MONTH(order_date) AS mth, SUM(sales_amount) AS sales
    FROM gold.fact_sales GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT yr, mth, sales, SUM(sales) OVER (PARTITION BY yr ORDER BY mth) AS running_total
FROM m ORDER BY yr, mth;

-- 3. Each category's share of total sales
SELECT p.category, SUM(f.sales_amount) AS sales,
       ROUND(100.0 * SUM(f.sales_amount) / SUM(SUM(f.sales_amount)) OVER (), 1) AS share_pct
FROM gold.fact_sales AS f
JOIN gold.dim_product AS p ON p.product_key = f.product_key
GROUP BY p.category ORDER BY sales DESC;

-- 4. Top 3 products in each category
SELECT category, product_name, total_sales, rank_in_category
FROM gold.report_products WHERE rank_in_category <= 3
ORDER BY category, rank_in_category;

-- 5. Yearly product sales compared with the previous year
WITH y AS (
    SELECT product_key, YEAR(order_date) AS yr, SUM(sales_amount) AS sales
    FROM gold.fact_sales GROUP BY product_key, YEAR(order_date)
)
SELECT product_key, yr, sales, LAG(sales) OVER (PARTITION BY product_key ORDER BY yr) AS prev_year_sales
FROM y ORDER BY product_key, yr;

-- 6. Customers grouped by number of orders
SELECT order_band, COUNT(*) AS customers, SUM(total_sales) AS sales
FROM (
    SELECT total_sales,
           CASE WHEN total_orders >= 20 THEN 'Frequent'
                WHEN total_orders >= 5 THEN 'Regular'
                ELSE 'Occasional' END AS order_band
    FROM gold.report_customers
) AS t
GROUP BY order_band ORDER BY sales DESC;

-- 7. Profit margin by country
SELECT c.country, SUM(f.profit) AS profit,
       ROUND(100.0 * SUM(f.profit) / SUM(f.sales_amount), 1) AS margin_pct
FROM gold.fact_sales AS f
JOIN gold.dim_customer AS c ON c.customer_key = f.customer_key
GROUP BY c.country ORDER BY profit DESC;
