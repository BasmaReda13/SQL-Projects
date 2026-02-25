----DML:Data Manipulation Language and DQL
-- استخدمت داتا بيز AdventureWorksLT2022 نسخة ال light فمفيش جداول معينة موجوده في النسخة دي فطبقت علي اللي موجود
use AdventureWorksLT2022

select * from SalesLT.Customer

select CustomerID, FirstName,Phone,EmailAddress
from SalesLT.Customer

select FirstName,LastName ,Title
from SalesLT.Customer
where Title='Ms.' or LastName='Antrim'

select FirstName,LastName ,Title
from SalesLT.Customer
where Title != 'Ms.' or Title is null

select *
from SalesLT.Customer
where (Title = 'Ms.' and FirstName ='Catherine') or LastName ='Adams' 

select * from SalesLT.SalesOrderHeader

select SalesOrderID , ShipDate 
from SalesLT.SalesOrderHeader
where ShipDate between 7/28/2002 and 7/29/2002

select * from SalesLT.Product

select ProductID, [Name]
from SalesLT.Product
where StandardCost < 110.00

select ProductID, [Name]
from SalesLT.Product
where Weight is null


select p.Name 'productName' , pc.Name 'cateoryName'
from SalesLT.Product p join SalesLT.ProductCategory pc
on p.ProductCategoryID = p.ProductID;


select *
from SalesLT.Product
where Color in ('Silver' , 'Black' ,'Red')

select *
from SalesLT.Product
where [Name] like 'B%'

select *
from SalesLT.Product
where ProductID in (select ProductID      -- استخدمنا in عشان لو هيرجع اكتر من قيمة فمش هينفع = عشان بتساوي بقيمة واحدة
                   from SalesLT.Product    -- استخدنا الid كبريمري كي وقيمة ترجع والشرط كان بالاسم 
                   where [Name] like 'B%')

select * from SalesLT.SalesOrderHeader

select SUM(TotalDue)  'sumTotalDue'   -- لازم في الجمع يكون قيمة عددية مش تاريخ او حروف
from SalesLT.SalesOrderHeader
where OrderDate between 7/1/2001 and 7/31/2001
 
SELECT DISTINCT ModifiedDate
FROM SalesLT.Customer;

select * from SalesLT.Product

select 'The' + [Name] + 'is only!' + CAST(ListPrice AS VARCHAR) AS ProductInfo
from SalesLT.Product
where ListPrice between 100 and 120
order by ListPrice 


--20
SELECT CONVERT(VARCHAR, GETDATE(), 101) AS TodayDateStyle -- mm/dd/yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 103) -- dd/mm/yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 104) -- dd.mm.yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 105) -- dd-mm-yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 120) -- yyyy-mm-dd hh:mi:ss
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 1)   -- mm/dd/yy



select * from SalesLT.Customer --
