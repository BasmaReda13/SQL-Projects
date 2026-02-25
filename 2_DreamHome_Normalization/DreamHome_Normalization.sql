--task  1.	DreamHome Company
--step 1: create database
use DreamHome
-- الجدول الاصلي 
--step2: create the original table 
create table Customer_Rental(
 Customer_No VARCHAR(10),
    Customer_Name VARCHAR(50),
    Property_No VARCHAR(10),
    Property_Address VARCHAR(100),
    RentStart DATE,
    RentFinish DATE,
    Rent int,
    Owner_No VARCHAR(10),
    Owner_Name VARCHAR(50)
)
-- step 3 : inser the data
INSERT INTO Customer_Rental VALUES
('CR76', 'John Kay',     'PG4',  '6 Lawrence St, Glasgow', '1994-07-01', '1996-08-31', 350, 'CO40', 'Tina Murphy'),
('CR76', 'John Kay',     'PG16', '5 Novar Dr, Glasgow',    '1996-09-01', '1998-09-01', 450, 'CO93', 'Tony Shaw'),
('CR56', 'Aline Stewart','PG4',  '6 Lawrence St, Glasgow', '1992-09-01', '1994-06-10', 350, 'CO40', 'Tina Murphy'),
('CR56', 'Aline Stewart','PG36', '2 Manor Rd, Glasgow',    '1994-10-10', '1995-12-01', 375, 'CO93', 'Tony Shaw'),
('CR56', 'Aline Stewart','PG16', '5 Novar Dr, Glasgow',    '1996-01-01', '1996-08-10', 450, 'CO93', 'Tony Shaw')

select * from Customer_Rental

--step 4 : هنقسمه لاربع جداول عشان نحقق ال 3FN

-- جدول العملاء
CREATE TABLE Customers (
    Customer_No VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(50)
)
select * from Customers
-- جدول الملاك
CREATE TABLE Owners (
    Owner_No VARCHAR(10) PRIMARY KEY,
    Owner_Name VARCHAR(50)
)
select * from Owners
-- جدول العقارات
CREATE TABLE Properties (
    Property_No VARCHAR(10) PRIMARY KEY,
    Property_Address VARCHAR(100),
    Owner_No VARCHAR(10),
    FOREIGN KEY (Owner_No) REFERENCES Owners(Owner_No)
)
select * from Properties

-- جدول الإيجارات (العلاقة بين العميل والعقار)
CREATE TABLE Rentals (
    Customer_No VARCHAR(10),
    Property_No VARCHAR(10),
    RentStart DATE,
    RentFinish DATE,
    Rent int,
    PRIMARY KEY (Customer_No, Property_No, RentStart), -- لان ممكن العميل يأجر نفس الشقة في وقت تاني
    FOREIGN KEY (Customer_No) REFERENCES Customers(Customer_No),
    FOREIGN KEY (Property_No) REFERENCES Properties(Property_No)
)
select * from Rentals

--step 5 : insert into data for tables 
INSERT INTO Customers
SELECT DISTINCT Customer_No, Customer_Name
FROM Customer_Rental

select * from Customers   -- العملا دخلوا من غير تكرار 

INSERT INTO Owners
SELECT DISTINCT Owner_No, Owner_Name
FROM Customer_Rental

select * from Owners  

-- العقارات بدون تكرار
INSERT INTO Properties
SELECT DISTINCT Property_No, Property_Address, Owner_No
FROM Customer_Rental

select * from Properties

-- بيانات الإيجارات
INSERT INTO Rentals
SELECT Customer_No, Property_No, RentStart, RentFinish, Rent
FROM Customer_Rental

select * from Rentals