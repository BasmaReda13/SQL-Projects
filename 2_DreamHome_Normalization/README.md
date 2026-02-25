# DreamHome Company - Task 1

## Overview
This project demonstrates **database normalization** in SQL Server using a rental company scenario.  
The original table `Customer_Rental` contained all customer, property, owner, and rental data in a single table.  
The goal was to **apply the 3rd Normal Form (3NF)** to organize the data efficiently, remove redundancy, and maintain data integrity.

---

## Original Table
**Customer_Rental**: combined all data in one table.

| Column           | Description                           |
|-----------------|---------------------------------------|
| Customer_No      | Customer ID                            |
| Customer_Name    | Customer Name                          |
| Property_No      | Property ID                            |
| Property_Address | Property Address                       |
| RentStart        | Rental start date                       |
| RentFinish       | Rental end date                         |
| Rent             | Rent amount                             |
| Owner_No         | Owner ID                                |
| Owner_Name       | Owner Name                              |

**Sample Data Inserted:**

```sql
INSERT INTO Customer_Rental VALUES
('CR76', 'John Kay', 'PG4', '6 Lawrence St, Glasgow', '1994-07-01', '1996-08-31', 350, 'CO40', 'Tina Murphy'),
('CR76', 'John Kay', 'PG16', '5 Novar Dr, Glasgow', '1996-09-01', '1998-09-01', 450, 'CO93', 'Tony Shaw'),
('CR56', 'Aline Stewart', 'PG4', '6 Lawrence St, Glasgow', '1992-09-01', '1994-06-10', 350, 'CO40', 'Tina Murphy');