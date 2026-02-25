# Company Database - Task 0

## Overview

This project demonstrates **basic SQL Server skills** for creating and managing a company database.  
It covers **DDL, DML, table relationships, constraints, and basic data manipulation**.

---

## Tables

1. **department**
   - Columns: `DeptNo` (PK), `DeptName`, `location1` (default 'NY', check constraint)
2. **employee**
   - Columns: `empNo` (PK, identity), `empFname`, `empLname`, `DeptNo` (FK → department), `salary` (unique, check constraint)
3. **project**
   - Columns: `projectNo` (PK), `projectName`, `budget`
4. **works_on**
   - Columns: `empNo`, `projectNo` (composite PK), `job`, `enter_date` (default getdate())
   - Relationships: many-to-many between employees and projects

---

## Skills Demonstrated

- **DDL:** CREATE TABLE, PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, DEFAULT
- **DML:** INSERT, SELECT
- **ALTER TABLE:** add/drop column
- **Relationships:** 1:N (department → employee), N:M (employee ↔ project via works_on)
- Understanding **constraints** and **data integrity**

---

## How to Use

1. Open **SQL Server Management Studio (SSMS)**.
2. Execute `Company_DDL_DML.sql` to create the database and tables.
3. Insert sample data using the provided INSERT statements.
4. Test queries with `SELECT` statements or add your own.

---

## Outcome

- Hands-on experience with **creating databases from scratch**
- Understanding of **table relationships, constraints, and data integrity**
- Foundation for more advanced projects in DML/DQL and normalization
