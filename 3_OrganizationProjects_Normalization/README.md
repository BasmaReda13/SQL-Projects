# OrganizationProjects - Task 2 (Normalization)

## Overview

This project demonstrates **database normalization** using a project management scenario in SQL Server.  
The original table `Project_Report` contained combined data about projects, employees, job classes, hours worked, and total charges.  
The goal was to **apply 3rd Normal Form (3NF)** to remove redundancy, organize data efficiently, and maintain data integrity.

---

## Original Table

**Project_Report**: combined all project, employee, job, and billing data in one table.

| Column       | Description                   |
| ------------ | ----------------------------- |
| Project_Num  | Project ID                    |
| Project_Name | Name of the project           |
| Emp_Num      | Employee ID                   |
| Emp_Name     | Employee Name                 |
| Job_Class    | Employee job role             |
| CHG_Hour     | Charge per hour               |
| Hours_Billed | Number of hours billed        |
| Total_Charge | Total charge for the employee |

**Sample Data Inserted:**

```sql
INSERT INTO Project_Report VALUES
(15, 'Evergreen', 103, 'June E. Arbough', 'Elec. Engineer', 85, 23, 2011),
(15, 'Evergreen', 101, 'John C. News', 'Database Designer', 105, 19, 2037),
(18, 'Amber Wave', 114, 'Annelise Jones', 'Application Designer', 48, 25, 1181);
```
