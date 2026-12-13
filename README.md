# Customer 360 Analytics & Business Intelligence Platform

A SQL Server data warehouse (Bronze, Silver, Gold) that combines CRM and ERP data, with SQL analysis, customer and product reports, and customer segmentation.

## What this project does
- Loads CRM and ERP files into a Bronze layer, cleans them in Silver and models a star schema in Gold
- Analyses sales, customers and products with SQL

<img width="1300" height="768" alt="image" src="https://github.com/user-attachments/assets/d96a2f77-026b-495e-864c-9d86a4b988a0" />

![Data model](docs/data_model.png)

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

## Credits
The datasets, documentation and base SQL scripts are from [Data With Baraa's](https://youtu.be/9GVqKuTVANE) SQL data warehouse and analytics projects. I added the Power BI guide and `scripts/analytics/14_extra_queries.sql`.

<details>
<summary>License notice for that material</summary>

MIT License

Copyright (c) 2024-2025 Baraa Khatib Salkini

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

</details>

## Power BI project
Open `powerbi/Customer360.pbip` in Power BI Desktop, set the `DataFolder` parameter to your data folder, then click Refresh.
