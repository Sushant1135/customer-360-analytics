# Customer 360 Analytics & Business Intelligence Platform

A SQL Server data warehouse (Bronze, Silver, Gold) that combines CRM and ERP data, with SQL analysis, customer and product reports, and customer segmentation.

## What this project does
- Loads CRM and ERP files into a Bronze layer, cleans them in Silver and models a star schema in Gold
- Analyses sales, customers and products with SQL

<img width="1300" height="768" alt="image" src="https://github.com/user-attachments/assets/d96a2f77-026b-495e-864c-9d86a4b988a0" />

<img width="1504" height="668" alt="image" src="https://github.com/user-attachments/assets/7c9e5bf5-3ff8-4e73-871c-59848ac862a2" />


## Run on SQL Server
1. Run `scripts/init_database.sql`. **It drops any existing database named DataWarehouse.**
2. Run `scripts/bronze/ddl_bronze.sql` and `proc_load_bronze.sql` (change the CSV paths to your `datasets` folder), then `EXEC bronze.load_bronze;`
3. Run the two `scripts/silver` files, then `EXEC silver.load_silver;`
4. Run `scripts/gold/ddl_gold.sql`, then the checks in `tests/`.
5. Run `scripts/analytics/01` to `14` on the same database.

## Reports
`reports/` holds the gold tables and the customer and product reports.

## Dashboard

**Overview**

![Overview](images/dashboard_overview.png)

**Customers**

![Customers](images/dashboard_customers.png)

**Products**

![Products](images/dashboard_products.png)


<details>


## Power BI project
Open `powerbi/Customer360.pbip` in Power BI Desktop, set the `DataFolder` parameter to your data folder, then click Refresh.
