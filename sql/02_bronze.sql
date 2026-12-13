-- Bronze: raw data exactly as received.
USE Customer360;
GO
CREATE TABLE bronze.crm_customers (customer_id INT, first_name VARCHAR(50), last_name VARCHAR(50), gender VARCHAR(10), created_date DATE);
CREATE TABLE bronze.crm_sales (order_id INT, order_date DATE, customer_id INT, product_id INT, quantity INT, unit_price DECIMAL(10,2));
CREATE TABLE bronze.erp_locations (customer_id INT, country VARCHAR(50));
CREATE TABLE bronze.erp_products (product_id INT, product_name VARCHAR(100), category VARCHAR(50), unit_cost DECIMAL(10,2));
GO
-- Change C:\customer360 to the folder where you cloned this repository.
BULK INSERT bronze.crm_customers FROM 'C:\customer360\data\raw\crm_customers.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2);
BULK INSERT bronze.crm_sales     FROM 'C:\customer360\data\raw\crm_sales.csv'     WITH (FORMAT = 'CSV', FIRSTROW = 2);
BULK INSERT bronze.erp_locations FROM 'C:\customer360\data\raw\erp_locations.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2);
BULK INSERT bronze.erp_products  FROM 'C:\customer360\data\raw\erp_products.csv'  WITH (FORMAT = 'CSV', FIRSTROW = 2);
GO
