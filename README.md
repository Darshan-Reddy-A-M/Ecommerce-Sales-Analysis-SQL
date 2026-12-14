# E-Commerce Data Analysis Using SQL

**Elevate Labs | Data Analyst Internship — Task 3**

![SQL](https://img.shields.io/badge/SQL-025E8C?style=flat-square)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=flat-square&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=flat-square&logo=jupyter&logoColor=white) 

## Project Overview

This project demonstrates the application of SQL to analyze a sample e-commerce database. It explores customer purchasing behavior, order status, product performance, sales trends and revenue distribution using relational database concepts and analytical queries.

The project includes database creation, 35 numbered SQL queries, a reusable sales view, index creation, query plan inspection and a consolidated business KPI report. Python's built-in `sqlite3` module and Pandas are used to execute SQL and display results in a Jupyter notebook.

## Business Objectives

- Explore customer, product, order and order-item records.
- Identify customers with and without orders.
- Evaluate product and category performance.
- Calculate revenue, units sold, average order value and average revenue per user.
- Analyze monthly sales and city-wise revenue.
- Identify missing customer email addresses.
- Demonstrate SQL views, indexing and query execution plans.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| SQL | Data retrieval, transformation and analysis |
| SQLite | Relational database management |
| Python (`sqlite3`) | Database connection and SQL execution |
| Pandas | Displaying SQL results as DataFrames |
| Jupyter Notebook | Interactive implementation and query outputs |
| GitHub | Source code and project documentation |

## Database Structure

The supplied database contains four related tables covering January–June 2025.

| Table | Records | Description |
|---|---:|---|
| `Customers` | 11 | Customer identifiers, names, cities and emails |
| `Products` | 10 | Product names, categories and prices |
| `Orders` | 15 | Customer orders, dates and delivery status |
| `Order_Items` | 26 | Products and quantities associated with each order |

### Entity Relationship Diagram

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Orders ||--o{ Order_Items : contains
    Products ||--o{ Order_Items : appears_in
    Customers {
        int customer_id PK
        text customer_name
        text city
        text email
    }
    Products {
        int product_id PK
        text product_name
        text category
        real price
    }
    Orders {
        int order_id PK
        int customer_id FK
        text order_date
        text status
    }
    Order_Items {
        int item_id PK
        int order_id FK
        int product_id FK
        int quantity
    }
```

The schema uses primary keys, foreign keys, `NOT NULL` constraints and a `CHECK (quantity > 0)` constraint on order quantities.

## SQL Concepts Implemented

| Concept | Implementation |
|---|---|
| Basic SQL | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT` |
| Aggregation | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `ROUND` |
| Grouping | `GROUP BY`, `HAVING` |
| Joins | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN` |
| Subqueries | Scalar subqueries and `IN` subqueries |
| Set operations | `UNION ALL` for table record counts |
| NULL handling | `IS NULL`, `COALESCE` |
| Date analysis | `STRFTIME` for monthly sales aggregation |
| Views | `Sales_Analysis` for reusable delivered-order reporting |
| Optimization | Four indexes and `EXPLAIN QUERY PLAN` |

## Analysis Workflow

```mermaid
flowchart LR
    A[Database creation] --> B[Data exploration]
    B --> C[SQL joins and aggregation]
    C --> D[Sales and customer analysis]
    D --> E[Views and indexing]
    E --> F[Business KPI report]
```

## Business KPIs

The following results were calculated from the supplied `ecommerce.db` database. Revenue and sales-related KPIs include delivered orders only; customer, product and total order counts cover their full tables.

| KPI | Result |
|---|---:|
| Total customers | 11 |
| Total products | 10 |
| Total orders | 15 |
| Delivered orders | 11 |
| Pending orders | 2 |
| Cancelled orders | 2 |
| Units sold (delivered) | 45 |
| Total revenue | 368,100.00 |
| Average order value | 33,463.64 |
| Average revenue per user | 33,463.64 |
| Customers without orders | 3 |
| Customers with missing email | 1 |

Monetary values are shown in the database's price units; the supplied schema does not specify a currency.

### KPI Definitions

- **Revenue:** Sum of product price multiplied by quantity for delivered orders.
- **Average order value (AOV):** Delivered revenue divided by the number of distinct delivered orders.
- **Average revenue per user (ARPU):** Delivered revenue divided by all registered customers.

### Revenue by Category

| Category | Units Sold | Revenue |
|---|---:|---:|
| Electronics | 17 | 295,000 |
| Furniture | 9 | 50,000 |
| Clothing | 19 | 23,100 |
| **Total** | **45** | **368,100** |

### Monthly Revenue

| Month | Delivered Orders | Revenue |
|---|---:|---:|
| January 2025 | 2 | 86,400 |
| February 2025 | 1 | 28,000 |
| March 2025 | 2 | 68,500 |
| April 2025 | 2 | 59,000 |
| May 2025 | 2 | 38,000 |
| June 2025 | 2 | 88,200 |

## Key Insights

- **Top-performing category:** Electronics generated 295,000, approximately 80.14% of delivered revenue.
- **Highest-revenue product:** Laptop generated 165,000 in revenue.
- **Highest-spending customer:** Ananya contributed 132,000 in delivered-order spending.
- **Highest-revenue city:** Hyderabad generated 132,000.
- **Best-performing month:** June 2025 recorded the highest monthly revenue of 88,200.
- **Order delivery rate:** 11 of 15 orders were delivered (73.33%).
- **Data quality:** One customer has a missing email address; `COALESCE` displays a fallback without changing the underlying data.

These findings describe the supplied sample dataset and should not be generalized to a real e-commerce business without additional data.

## Example SQL Query — Revenue by Category

```sql
SELECT
    category,
    SUM(revenue) AS total_revenue
FROM Sales_Analysis
GROUP BY category
ORDER BY total_revenue DESC;
```

The `Sales_Analysis` view joins all four tables and filters for delivered orders. It calculates line-item revenue as `price * quantity`.

## Query Optimization

The project creates indexes on:

- `Orders(customer_id)` — `idx_orders_customer`
- `Orders(order_date)` — `idx_orders_date`
- `Order_Items(order_id)` — `idx_items_order`
- `Order_Items(product_id)` — `idx_items_product`

The saved notebook demonstrates a change from `SCAN Orders` to `SEARCH Orders USING INDEX idx_orders_customer` for a customer-ID filter. This shows a change in the query execution plan, not a measured runtime improvement. Queries 33 and 34 in the standalone SQL file are identical plan checks; the notebook performs index creation between them.

## Repository Structure

```text
Task-3-SQL-Data-Analysis/
├── ecommerce.db                     # Populated SQLite database
├── ecommerce_database.sql           # Schema, records, view and indexes
├── SQL_Analysis_Queries.sql          # 35 numbered analysis queries
├── Task_3_SQL_Data_Analysis.ipynb     # Implementation and saved outputs
└── README.md                        # Project documentation
```

## How to Run

### Option 1 — Run SQL directly against the supplied database

Open a terminal in the repository folder. With the SQLite command-line tool installed (SQLite 3.39 or newer for `RIGHT JOIN`), run:

```bash
sqlite3 -header -column ecommerce.db < SQL_Analysis_Queries.sql
```

Alternatively, open `ecommerce.db` in a SQLite database browser and execute individual queries from `SQL_Analysis_Queries.sql`.

### Option 2 — Restore the database from the SQL script

Use a new database filename that does not already exist:

```bash
sqlite3 ecommerce_restored.db < ecommerce_database.sql
sqlite3 -header -column ecommerce_restored.db < SQL_Analysis_Queries.sql
```

This reproduces the supplied database, including its view and indexes.

### Option 3 — Explore the Jupyter notebook

Install the required Python packages in a virtual environment:

```bash
python -m pip install pandas notebook
```

Start Jupyter:

```bash
jupyter notebook
```

Open `Task_3_SQL_Data_Analysis.ipynb` and review the saved outputs. To rerun analysis against the supplied database, execute the connection cell and the read-only analysis cells, skipping table population and export cells. The supplied database already contains records, and rerunning the plain `INSERT` statements can cause primary-key conflicts.

If running the notebook's complete database creation workflow, use an isolated working folder and a fresh database. The notebook inserts 10 customers, while the supplied database and SQL dump include an additional existing sample customer (ID 1). A fresh notebook run can therefore produce different customer counts and ARPU. Use the supplied database or SQL dump for the exact KPI results in this README.

## Key Learnings

- Designing relational database schemas and relationships.
- Writing analytical SQL queries using joins, subqueries and aggregations.
- Translating business questions into measurable KPIs.
- Handling missing values in SQL query results.
- Creating reusable views and inspecting index usage.
- Integrating SQLite with Python and Pandas.

## Conclusion

This internship project demonstrates how SQL can transform relational e-commerce data into actionable business insights. The analysis covers customer behavior, product performance, revenue trends, business KPIs and basic database optimization.

## Author

**Darshan Reddy AM **  
Data Analyst Intern — Elevate Labs  
Task 3: SQL Data Analysis
