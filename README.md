# Jaffles Shop (WIP)
- This a data transformation project using dbt. Raw data is a synthetic data that simulates the warehouse of a sandwich shop.
- I loaded the raw data into BigQuery, connected my dbt project to it and apply transformations to feed a data mart that serves a dashboard.

### Raw data
- raw_customers
- raw_items
- raw_orders
- raw_products
- raw_stores
- raw_supplies

### Output data
Star schema type data mart
- Dimension tables (dim_store, dim_customers, etc)
- Fact table

### Dashboard
- Power BI dashboard