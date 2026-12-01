# Data Digger --- E-Commerce SQL Database Project

> A MySQL database project for exploring customers, orders, products,
> and order details using SQL.

![Database](https://img.shields.io/badge/Database-MySQL-blue?logo=mysql)
![Language](https://img.shields.io/badge/Language-SQL-orange)
![Project](https://img.shields.io/badge/Project-Data%20Digger-success)

## 1. Project Overview

**Data Digger** is a relational database project built in MySQL
Workbench. It models a small e-commerce workflow: customers place
orders, orders contain products, and order details record the products
and quantities associated with each order.

The project is intended to practise SQL database design, data
manipulation, filtering, aggregation, joins, and reporting queries.

## 2. Database Structure

The database contains four main tables:

  -----------------------------------------------------------------------
  Table                   Purpose                 Key fields used in the
                                                  project
  ----------------------- ----------------------- -----------------------
  `Customers`             Stores customer         `CustomerID`, `Name`,
                          information             `Email`, `Address`

  `Orders`                Stores customer orders  `OrderID`,
                                                  `CustomerID`,
                                                  `OrderDate`,
                                                  `TotalAmount`

  `Products`              Stores product          `ProductID`,
                          catalogue and stock     `ProductName`, `Price`,
                                                  `Stock`

  `OrderDetails`          Connects orders to      `OrderID`, `ProductID`,
                          products and records    `Quantity`
                          quantities              
  -----------------------------------------------------------------------

> **Schema note:** Confirm the exact column names in your final MySQL
> schema before submission. In particular, include any additional
> `OrderDetails` columns (such as a detail ID or line subtotal) only if
> they exist in your database.

## 3. Database Relationship Flowchart

The following ER-style flowchart shows the logical relationship between
the four tables.

``` mermaid
flowchart TD
    C["Customers<br/>PK: CustomerID"] -->|"1 to many"| O["Orders<br/>PK: OrderID<br/>FK: CustomerID"]
    O -->|"1 to many"| D["OrderDetails<br/>FK: OrderID<br/>FK: ProductID"]
    P["Products<br/>PK: ProductID"] -->|"1 to many"| D

    classDef main fill:#e8f1ff,stroke:#2563eb,color:#102a43,stroke-width:1.5px
    classDef bridge fill:#fff4d6,stroke:#d97706,color:#713f12,stroke-width:1.5px
    class C,O,P main
    class D bridge
```

### Relationship explanation

-   One customer can have multiple orders. `Orders.CustomerID` refers to
    `Customers.CustomerID`.
-   One order can contain multiple order-detail rows.
    `OrderDetails.OrderID` refers to `Orders.OrderID`.
-   One product can appear in multiple order-detail rows.
    `OrderDetails.ProductID` refers to `Products.ProductID`.
-   `OrderDetails` acts as the linking table between `Orders` and
    `Products`.

## 4. Project Workflow

``` mermaid
flowchart LR
    A["Create database"] --> B["Create 4 tables"]
    B --> C["Define primary & foreign keys"]
    C --> D["Insert sample data"]
    D --> E["Run SQL queries"]
    E --> F["Check result grids"]
    F --> G["Save SQL script & screenshots"]
```

## 5. SQL Concepts Practised

The work completed during the project includes the following SQL
concepts:

### Data definition and manipulation

-   Creating tables and defining keys
-   `INSERT` for adding records
-   `UPDATE` for modifying records
-   `DELETE` for removing records
-   `SELECT` for retrieving records

### Filtering and sorting

-   `WHERE`
-   `AND`, `OR`, `NOT`
-   `IN`, `BETWEEN`, `LIKE`
-   `ORDER BY`
-   `DISTINCT`

### Aggregate functions and grouping

-   `COUNT()`, `SUM()`, `AVG()`, `MAX()`, `MIN()`
-   `GROUP BY`
-   `HAVING`

### Joins and subqueries

-   `INNER JOIN`
-   `LEFT JOIN`
-   `RIGHT JOIN`
-   Subqueries using `IN` and `NOT IN`
-   Correlated checks using `EXISTS` and `NOT EXISTS`

### Additional SQL practice

-   `CASE` expressions
-   `UNION` and `UNION ALL`
-   Views
-   Indexes

## 6. Example Queries

The examples below illustrate the query patterns practised in the
project. Adjust IDs and values to match the records in your own
database.

### Show all products ordered by price (highest first)

``` sql
SELECT *
FROM Products
ORDER BY Price DESC;
```

### Find products in a price range

``` sql
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;
```

### Find products priced above the average price

``` sql
SELECT *
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);
```

### Show products with their order details

``` sql
SELECT
    P.ProductName,
    OD.OrderID,
    OD.Quantity
FROM Products AS P
LEFT JOIN OrderDetails AS OD
    ON P.ProductID = OD.ProductID;
```

### Categorise products by price

``` sql
SELECT
    ProductName,
    Price,
    CASE
        WHEN Price >= 10000 THEN 'Expensive'
        WHEN Price >= 1000 THEN 'Medium'
        ELSE 'Cheap'
    END AS PriceCategory
FROM Products;
```

### Count products

``` sql
SELECT COUNT(*) AS TotalProducts
FROM Products;
```

## 7. Running the Project

1.  Open **MySQL Workbench** and connect to your local MySQL server.
2.  Select the project database (for example, `ECommerce` if that is the
    database name in your setup).
3.  Open the saved `.sql` script.
4.  Execute the table creation and data insertion statements if setting
    up the project from scratch.
5.  Run the required queries individually and inspect the Result Grid
    and Action Output.
6.  Save the final SQL script and screenshots of important outputs.

## 8. Suggested Submission Files

Keep these files together for a clean submission:

``` text
Data-Digger/
├── README.md
├── Data-Digger.sql
└── screenshots/
    ├── table-structures/
    ├── sample-records/
    ├── query-results/
    └── relationships/
```

Use your actual exported SQL filename if it differs from
`Data-Digger.sql`.

## 9. Notes on Flowchart Animation

The Mermaid diagrams in this README provide clear, renderable flowcharts
on platforms that support Mermaid (including GitHub). Standard README
Markdown does **not** reliably support CSS or JavaScript animations. For
a genuinely animated presentation, add a separate GIF or create a slide
presentation; keep the README flowcharts static so they remain readable
and portable.

## 10. Project Outcome

This project demonstrates a practical relational database workflow and
hands-on use of MySQL queries for data retrieval, updates, analysis, and
reporting across related e-commerce tables.

------------------------------------------------------------------------
---

👨‍💻 Author

Created & Developed by: DHARA PADHARIYA

**Project:** Data Digger\
**Database:** MySQL\
**Tool:** MySQL Workbench

Thank you for exploring my project!

