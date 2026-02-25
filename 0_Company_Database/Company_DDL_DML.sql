use company;
create table department(
DeptNo int primary key,
DeptName nvarchar(20),
location1 nchar(2) default 'NY',
constraint ck_department check (location1 in ('NY','DS','KW'))
)

create table employee(
    empNo int identity(1,1) primary key,
    empFname varchar(10) not null,
    empLname varchar(10) not null,
    DeptNo int,  
    salary int,
    constraint uq_salary unique (salary),
    constraint ch_salary check (salary > 700 and salary < 6000),
    constraint fk_dept foreign key (DeptNo) references department(DeptNo)
)

insert into dbo.employee (empFname, empLname, DeptNo, salary)
values ('asmaa','ahmed', 2, 3000),
       ('mariam','bahgat', 3, 1000) 


select * from department
select * from employee

create table project(
projectNo int primary key,
projectName varchar (20) not null,
budget int
)
select * from project
insert into project
values (2,'yassmin',20000),
       (6,'basmala',3000),
       (7,'younes',5000)
 
 create table  works_on(
 empNo int ,
 projectNo int,
 job varchar(20),
 enter_date date not null default getdate() ,
 constraint PK_works primary key (empNo,projectNo),
 constraint fk_employee foreign key (empNo) references employee(empNo),
 constraint fk_project foreign key (projectNo) references project(projectNo)
 )
 insert into works_on (empNo, projectNo, job)   
 values(6,6,'engineer'),
       (7,7,'doctor')
       

select * from works_on

alter table employee
add telephoneNumber char(11)

select * from employee

alter table employee
drop  column telephoneNumber 

select * from employee