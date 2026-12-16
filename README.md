# Online Store Database

**Database Systems | Relational Database Design & SQL**

Effat University — Computer Science | Spring 2026

## Project Overview

A collaborative academic database project modeling an online store using SQLite. The project explores how relational databases organize customers, products, categories, orders, and payments, and how SQL can be used to retrieve and manage related data.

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

## Tools

SQLite · DB Browser for SQLite · SQL · ER/EER Modeling

## Project Status

Collaborative coursework for CS2071 (Database Systems). This showcase summarizes the implementation described in the final academic report. The original database file, SQL scripts, and execution screenshots are not yet included in this public repository. The database has not been independently executed or retested for this showcase.

