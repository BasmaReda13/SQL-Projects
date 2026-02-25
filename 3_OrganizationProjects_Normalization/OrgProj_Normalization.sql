-- task 2: normalization
use OrganizationProjects
--step 2: create The original table
CREATE TABLE Project_Report (
    Project_Num INT,
    Project_Name VARCHAR(100),
    Emp_Num INT,
    Emp_Name VARCHAR(100),
    Job_Class VARCHAR(100),
    CHG_Hour INT,
    Hours_Billed INT,
    Total_Charge INT
)
-- step 3:insert some data
INSERT INTO Project_Report VALUES
-- Project 15 - Evergreen
(15, 'Evergreen', 103, 'June E. Arbough', 'Elec. Engineer',     85, 23, 2011),
(15, 'Evergreen', 101, 'John C. News',    'Database Designer', 105, 19, 2037),
(15, 'Evergreen', 105, 'Alice K. Johnson','Database Designer', 105, 20, 2131),
(15, 'Evergreen', 106, 'William Smithfield','Programmer',       35, 12, 450),
(15, 'Evergreen', 102, 'David H. Senior', 'Systems Analyst',    96, 23, 2302),

-- Project 18 - Amber Wave
(18, 'Amber Wave', 114, 'Annelise Jones', 'Application Designer', 48, 25, 1181),
(18, 'Amber Wave', 112, 'Darlene M. Smithson','DSS Analyst',     45, 31, 1442),
(18, 'Amber Wave', 104, 'Anne K. Ramoras', 'Systems Analyst',    96, 32, 3139),
(18, 'Amber Wave', 115, 'James J. Frommer','General Support',    45, 25, 1129);

select * from Project_Report
-- step 4: Create tables normalization
--1. Jobs Table
CREATE TABLE Jobs (
    Job_Class VARCHAR(100) PRIMARY KEY,
    CHG_Hour int
)
--2. Employees Table
CREATE TABLE Employees (
    Emp_Num INT PRIMARY KEY,
    Emp_Name VARCHAR(100),
    Job_Class VARCHAR(100),
    FOREIGN KEY (Job_Class) REFERENCES Jobs(Job_Class)
)

--3. Projects Table
CREATE TABLE Projects (
    Project_Num INT PRIMARY KEY,
    Project_Name VARCHAR(100)
)

--4. Project_Assignments Table (العلاقة بين المشاريع والموظفين)
CREATE TABLE Project_Assignments (
    Project_Num INT,
    Emp_Num INT,
    Hours_Billed INT,
    Total_Charge INT,  -- هندخلها يدويًا بدل ما تتحسب تلقائي
    PRIMARY KEY (Project_Num, Emp_Num),
    FOREIGN KEY (Project_Num) REFERENCES Projects(Project_Num),
    FOREIGN KEY (Emp_Num) REFERENCES Employees(Emp_Num)
)
-- step 5: ادخال البيانات للجداول الاربعة
INSERT INTO Jobs VALUES
('Elec. Engineer',      85),
('Database Designer',  105),
('Programmer',          35),
('Systems Analyst',     96),
('Application Designer',48),
('General Support',     45),
('DSS Analyst',         45),
('Clerical Support',    26);


select * from Jobs

INSERT INTO Employees VALUES
(103, 'June E. Arbough',     'Elec. Engineer'),
(101, 'John C. News',        'Database Designer'),
(105, 'Alice K. Johnson',    'Database Designer'),
(106, 'William Smithfield', 'Programmer'),
(102, 'David H. Senior',     'Systems Analyst'),
(114, 'Annelise Jones',      'Application Designer'),
(115, 'James J. Frommer',    'General Support'),
(104, 'Anne K. Ramoras',     'Systems Analyst'),
(112, 'Darlene M. Smithson', 'DSS Analyst')

select * from Employees

INSERT INTO Projects VALUES
(15, 'Evergreen'),
(18, 'Amber Wave')

select * from Projects

-- Project 15 - Evergreen
INSERT INTO Project_Assignments VALUES (15, 103, 24, 2011); -- June E. Arbough
INSERT INTO Project_Assignments VALUES (15, 101, 19, 2037); -- John C. News
INSERT INTO Project_Assignments VALUES (15, 105, 20, 2131); -- Alice K. Johnson
INSERT INTO Project_Assignments VALUES (15, 106, 13, 450);  -- William Smithfield
INSERT INTO Project_Assignments VALUES (15, 102, 24, 2302); -- David H. Senior

-- Project 18 - Amber Wave
INSERT INTO Project_Assignments VALUES (18, 114, 26, 1181); -- Annelise Jones
INSERT INTO Project_Assignments VALUES (18, 112, 31, 1442); -- Darlene M. Smithson
INSERT INTO Project_Assignments VALUES (18, 104, 32, 3139); -- Anne K. Ramoras
INSERT INTO Project_Assignments VALUES (18, 115, 25, 1129); -- James J. Frommer

select * from Project_Assignments

