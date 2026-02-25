# AdventureWorksLT2022 - DML & DQL Queries

## Overview

This project demonstrates practical use of **SQL Server queries** on the **AdventureWorksLT2022 (Light Version)** database.  
Since the light version has limited tables, the queries were applied to available tables such as `Customer`, `Product`, `SalesOrderHeader`, and `ProductCategory`.

The focus is on **Data Manipulation Language (DML)** and **Data Query Language (DQL)** operations, practicing data retrieval, filtering, aggregation, and formatting.

---

## Tables Used

- **SalesLT.Customer**: customer information
- **SalesLT.Product**: product information
- **SalesLT.SalesOrderHeader**: order details
- **SalesLT.ProductCategory**: product category information

---

## Skills Demonstrated

- **Basic SELECT queries** to retrieve all or specific columns
- **Filtering data** using `WHERE`, `AND`, `OR`, `IN`, `BETWEEN`, `LIKE`
- **Aggregation functions**: `SUM`, `DISTINCT`
- **JOIN operations** to combine data from multiple tables (`INNER JOIN`)
- **String concatenation and casting** (`CAST`)
- **Date formatting** using `CONVERT` in multiple styles
- **Ordering results** with `ORDER BY`

---

## Examples of Queries

### Customer Queries

```sql
SELECT * FROM SalesLT.Customer;

SELECT CustomerID, FirstName, Phone, EmailAddress
FROM SalesLT.Customer;

SELECT FirstName, LastName, Title
FROM SalesLT.Customer
WHERE Title = 'Ms.' OR LastName = 'Antrim';
```
