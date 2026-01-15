--Part – A:
--Create below table with following constraints
--1. Do not allow SPI more than 10
--2. Do not allow Bklog less than 0.
--3. Enter the default value as ‘General’ in branch to all new records IF no other value is specified.
--4. Try to update SPI of Raju from 8.80 to 12.
--5. Try to update Bklog of Neha from 0 to -1create table STU_MASTER(	Rno int primary key,	Name varchar(30),	Branch varchar(20) Default('General'),	SPI decimal(8,2) Check (SPI<10),	Bklog int Check (Bklog > 0))select * from STU_MASTERupdate STU_MASTERset SPI = 11where name = 'Raju'update STU_MASTERset Bklog = -1where name = 'Neha'--Part – B: Create table as per following schema with proper validation and try to insert data which violate your
--validation.
--1. Emp_details(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_details(Did, Dname)
--City_details(Cid, Cname)create table Emp_details(	Eid int,	Ename varchar(30),	Did int Foreign key references Dept_details(Did),	Cid int Foreign key references City_details(Cid),	Salary decimal(8,2),	Experience int)create table Dept_details(	Did int primary key,	Dname varchar(30))create table City_details(	Cid int primary key,	Cname varchar(30))--Part – C: Create table as per following schema with proper validation and try to insert data which violate your
--validation.
--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_info(Did, Dname)
--City_info(Cid, Cname, Did))
--District(Did, Dname, Sid)
--State(Sid, Sname, Cid)
--Country(Cid, Cname)
--2. Insert 5 records in each table.
--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all
--employees.

create table Emp_info_1(	Eid int,	Ename varchar(30),	Did int Foreign key references Dept_info(Did),	Cid int Foreign key references City_info(Cid),	Salary decimal(8,2),	Experience int)create table Dept_info(	Did int primary key,	Dname varchar(30))create table City_info(	Cid int primary key,	Cname varchar(30),	Did int Foreign key references District(Did))create table District(	Did int primary key,	Dname varchar(30),	Sid int Foreign key references States(Sid)) create table States(	Sid int primary key,	Sname varchar(30),	Cid int Foreign key references Country(Cid) ) create table Country(	Cid int primary key,	Cname varchar(30) )
INSERT INTO Country VALUES
(1, 'India'),
(2, 'USA'),
(3, 'UK'),
(4, 'Canada'),
(5, 'Australia');

INSERT INTO States VALUES
(1, 'Gujarat', 1),
(2, 'Maharashtra', 1),
(3, 'California', 2),
(4, 'Ontario', 4),
(5, 'Queensland', 5);

INSERT INTO District VALUES
(1, 'Ahmedabad', 1),
(2, 'Pune', 2),
(3, 'Los Angeles', 3),
(4, 'Toronto', 4),
(5, 'Brisbane', 5);

INSERT INTO City_info VALUES
(1, 'Ahmedabad City', 1),
(2, 'Pune City', 2),
(3, 'LA City', 3),
(4, 'Toronto City', 4),
(5, 'Brisbane City', 5);

INSERT INTO Dept_info VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Sales'),
(5, 'Marketing');

INSERT INTO Emp_info_1 VALUES
(1, 'Rajesh', 3, 1, 55000.00, 5),
(2, 'Priya', 2, 2, 48000.00, 3),
(3, 'John', 1, 3, 65000.00, 7),
(4, 'Alice', 5, 4, 72000.00, 8),
(5, 'David', 4, 5, 60000.00, 6);

select e.Ename , d.dname , e.salary , e.Experience , c.Cname , d1.Dname , s.Sname , c1.Cname from Emp_info_1 e
join Dept_info d on e.Did = d.Did
join City_info c on e.Did = c.Did
join District d1 on d1.Did = c.Did
join States s on s.Sid = d1.Sid
join Country c1 on c1.Cid = s.Cid