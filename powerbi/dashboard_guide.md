# Power BI dashboard (build in Power BI Desktop)

1. Get data: the three gold tables (from SQL Server, or `data/gold/*.csv`) and `customer_segments.csv`.
2. Relationships: `fact_sales[customer_key]` and `customer_segments[customer_key]` to `dim_customer`; `fact_sales[product_key]` to `dim_product`.
3. Measures:

```
Total Sales = SUM(fact_sales[sales_amount])
Total Profit = SUM(fact_sales[profit])
Orders = DISTINCTCOUNT(fact_sales[order_id])
Avg Order Value = DIVIDE([Total Sales], [Orders])
Profit Margin = DIVIDE([Total Profit], [Total Sales])
```

4. Pages: Overview (KPI cards, monthly sales line, sales by category and country); Customers (sales by segment, top 10 customers); Products (sales and margin by product).
