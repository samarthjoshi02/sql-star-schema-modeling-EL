# Task 9: SQL Data Modeling – Build a Star Schema

## Objective
Design and implement a Star Schema data model using an E-commerce Orders dataset to support analytical queries and BI-style reporting.

## Dataset
E-commerce Orders Dataset (List of Orders.csv)

## Tools Used
- MySQL Workbench  
- dbdiagram.io  

## Schema Design

### Dimension Tables
- dim_customer (customer_id, customer_name)
- dim_location (location_id, state, city)
- dim_date (date_id, order_date)

### Fact Table
- fact_orders (fact_id, order_id, customer_id, location_id, date_id)

## Steps Performed
1. Imported raw dataset into MySQL.
2. Created dimension tables.
3. Created fact table with foreign keys.
4. Inserted distinct values into dimensions.
5. Loaded fact table using joins.
6. Validated record counts.
7. Ran analytical queries.
8. Generated star schema diagram.

## Sample Analysis
- Orders per State
- Orders per Customer
- Orders by Date

## Files Included
- task9_star_schema.sql  
- star_schema_diagram.png  
- analysis_outputs.csv  
- README.md  

## Outcome
Successfully built a Star Schema warehouse model suitable for business intelligence and reporting.
