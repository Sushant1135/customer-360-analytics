# Power BI report (build in Power BI Desktop)

Load `reports/gold.dim_customers.csv`, `gold.dim_products.csv`, `gold.fact_sales.csv`, `gold.report_customers.csv` and `gold.report_products.csv`.

Relationships: `fact_sales`, `report_customers` to `dim_customers` on `customer_key`; `fact_sales`, `report_products` to `dim_products` on `product_key`.

```
Total Sales = SUM('gold fact_sales'[sales_amount])
Orders = DISTINCTCOUNT('gold fact_sales'[order_number])
Avg Order Value = DIVIDE([Total Sales], [Orders])
```

Pages: Overview (KPIs, sales over time, by category and country), Customers (segments, age groups), Products (performance segments, top and bottom products).
