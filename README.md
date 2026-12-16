# Online Store Database

**Database Systems | Relational Database Design & SQL**

Effat University — Computer Science | Spring 2026

## Project Overview

A collaborative academic database project modeling an online store using SQLite. The project explores how relational databases organize customers, products, categories, orders, and payments, and how SQL can be used to retrieve and manage related data.

## ER/EER Diagram

<p align="center">
  <img src="screenshots/01-er-eer-diagram.png" alt="Original coursework ER/EER diagram" width="720">
</p>

The conceptual model includes payment subtypes; the SQL demonstration uses the six-table relational implementation documented in the report.

## Database Structure

| Table | Purpose |
| --- | --- |
| Customer | Customer records and contact information |
| Category | Product categories |
| Product | Product information, prices, stock, and category references |
| Orders | Customer orders and order totals |
| Order_Product | Junction table linking orders and products, including quantities |
| Payment | Payment information associated with orders |

## Database Design

- ER/EER modeling and relational schema design
- Primary and foreign keys
- Composite primary key in the Order_Product junction table
- Unique customer email constraint
- Non-negative product stock constraint

The project also identifies business rules that require additional enforcement, such as the daily order limit. Not all conceptual constraints are claimed to be enforced by the implemented schema.

## SQL Features

- Table creation and sample data insertion
- SELECT, INSERT, UPDATE, and DELETE operations
- JOIN queries connecting customers and orders
- Aggregate functions: COUNT and AVG
- Advanced product filtering using a nested query, category JOIN, and ascending price sorting

The advanced query identifies products priced below the overall average and displays their categories.

## SQL Execution Evidence

Original coursework screenshots, arranged in the order of the database demonstration.

| Step | Operation | Evidence |
| --- | --- | --- |
| 02 | Retrieve products (SELECT) | [View screenshot](screenshots/02-select-products.png) |
| 03 | Update a product (UPDATE) | [View screenshot](screenshots/03-update-product.png) |
| 04 | Delete a product (DELETE) | [View query](screenshots/04-delete-query.png) |
| 05 | Verify deletion | [View result](screenshots/05-delete-result.png) |
| 06 | Aggregate functions (COUNT and AVG) | [View results](screenshots/06-aggregate-results.png) |
| 07 | Advanced filtering | [View result](screenshots/07-advanced-filter.png) |

### Featured Result — Advanced Product Filtering

<p align="center">
  <img src="screenshots/07-advanced-filter.png" alt="Products below the average price, sorted by price with category names" width="640">
</p>

The original report demonstrates an average product price of 550 and returns Keyboard (200) and Laptop (250) as the below-average products.

[Browse all screenshots](screenshots/)

## Tools

SQLite · DB Browser for SQLite · SQL · ER/EER Modeling

## Project Status

Collaborative coursework for CS2071 (Database Systems). This showcase summarizes the implementation described in the final academic report. The original database file is not included. The SQL scripts below were reconstructed from the final academic report, with formatting normalized and customer details replaced with synthetic values. They are not the original submitted source files. The original ER/EER diagram and selected execution screenshots are available in the numbered screenshots folder and linked above.

## SQL Scripts

- [setup.sql](setup.sql) — creates the six tables and inserts demonstration data.
- [queries.sql](queries.sql) — demonstrates retrieval, updates, deletion, joins, aggregates, and advanced filtering.

To reproduce the demonstration, create a fresh SQLite database, execute `setup.sql`, and then run the statements in `queries.sql` in sequence. The update and delete examples modify the demonstration data. These reconstructed scripts have not been independently retested for this showcase.

