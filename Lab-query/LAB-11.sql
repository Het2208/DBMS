--LAB - 11 Implement Stored Procedure

CREATE TABLE Department1 (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Designation (
    DesignationID INT PRIMARY KEY,
    DesignationName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Person1 (
    PersonID INT IDENTITY(101,1) PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Salary DECIMAL(8,2) NOT NULL,
    JoiningDate DATETIME NOT NULL,
    DepartmentID INT NULL,
    DesignationID INT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Department1(DepartmentID),
    FOREIGN KEY (DesignationID) REFERENCES Designation(DesignationID)
);

INSERT INTO Department1 VALUES 
(1, 'Admin'), 
(2, 'IT'), 
(3, 'HR'), 
(4, 'Account');

INSERT INTO Designation VALUES 
(11, 'Jobber'), 
(12, 'Welder'), 
(13, 'Clerk'), 
(14, 'Manager'), 
(15, 'CEO');

INSERT INTO Person1 (FirstName, LastName, Salary, JoiningDate, DepartmentID, DesignationID) VALUES
('Rahul', 'Anshu', 56000, '1990-01-01', 1, 12),
('Hardik', 'Hinsu', 18000, '1990-09-25', 2, 11),
('Bhavin', 'Kamani', 25000, '1991-05-14', NULL, 11),
('Bhoomi', 'Patel', 39000, '2014-02-20', 1, 13),
('Rohit', 'Rajgor', 17000, '1990-07-23', 2, 15),
('Priya', 'Mehta', 25000, '1990-10-18', 2, NULL),
('Neha', 'Trivedi', 18000, '2014-02-20', 3, 15);

--Part – (A)

select * from department1
select * from Designation
select * from person1

--1. Department, Designation & Person Table’s INSERT, UPDATE & DELETE Procedures.
create proc deptatment_1_Insert
@departmentID int , @departmentname varchar(10)
as
begin
insert into department1 values(@departmentID,@departmentname)
end

exec deptatment_1_Insert 5 , 'Finance';

create proc deptatment_1_update
@departmentID int , @departmentname varchar(10)
as
begin
update Department1 set departmentname=@departmentname where departmentID = @departmentID
end

exec deptatment_1_update 5,'marketing';

alter proc deptatment_1_Delete
@departmentID int 
as
begin
delete from department1 where departmentID=@departmentID
end

exec deptatment_1_delete 5;

alter proc designation_insert
@designationid int , @designationname varchar(10)
as
begin
insert into designation values(@designationid,@designationname)
end

exec designation_insert 16 , 'CFO';

alter proc designation_update
@designationid int , @designationname varchar(10)
as
begin
update designation set designationname=@designationname where designationid = @designationid
end

exec designation_update 16,'carpenter';

create proc designationt_Delete
@designationid int 
as
begin
delete from designation where designationid=@designationid
end

exec designationt_Delete 16;

create proc person_1_Insert
@firstname varchar(20),@lastname varchar(20),@salary int,@joiningdate date,@departmentid int,@designation int
as
begin
insert into person1 values(@firstname,@lastname,@salary,@joiningdate,@departmentid,@designation)
end

exec person_1_Insert 'Het' ,'kanasagara' ,200000 ,'2006-08-20' ,4,  15

create proc person_1_update
@personid int , @designationid int
as
begin
update person1 set designationid=@designationid where personid = @personid
end

exec person_1_update 108,11;


create proc person_1_Delete
@personid int 
as
begin
delete from person1 where personid=@personid
end

exec person_1_Delete 108


select * from department1
select * from Designation
select * from person1

--2. Department, Designation & Person Table’s SELECTBYPRIMARYKEY
create procedure select_department1_primary
@dept_id int
as 
begin
select * from department1  where DepartmentID = @dept_id
end

exec select_department1_primary 4;

create procedure select_designation_primary
@designation_id int
as 
begin
select * from designation where designationid=@designation_id
end

exec select_designation_primary 11;

create procedure select_person1_primary
@person_id int
as 
begin
select * from person1 where personid=@person_id 
end

exec select_person1_primary 107;

--3. Department, Designation & Person Table’s (If foreign key is available then do write join and take columns on select list)
create procedure DEPT_JOIN
as 
begin
select * from DEPARTMENT1 d
join person1 p
on d.departmentid = p.departmentid
end

exec DEPT_JOIN;

create procedure DESIGNATION_JOIN
as 
begin
select * from DESIGNATION de
join person1 p
on de.designationid = p.designationid
end

exec DESIGNATION_JOIN;

--4. Create a Procedure that shows details of the first 3 persons.
create procedure first3_person1
as
begin
select top 3 *  from person1 
end

exec first3_person1


--Part – (B)


--1. Create a Proc that takes the dept name as input and returns a table with all workers working in that dept.


--2. Create Procedure that takes department name & designation name as input and returns a table with worker’s first name, salary, joining date & department name.


--3. Create a Procedure that takes the first name as an input parameter and display all the details of the worker with their department & designation name.


--4. Create Procedure which displays department wise maximum, minimum & total salaries.


--5. Create Procedure which displays designation wise average & total salaries.


--Part – (C)


--1. Create Procedure that Accepts Department Name and Returns Person Count.


--2. Create a procedure that takes a salary value as input and returns all workers with a salary greater than input salary value along with their department and designation details.


--3. Create a procedure to find the department(s) with the highest total salary among all departments.


--4. Create a procedure that takes a designation name as input and returns a list of all workers under that designation who joined within the last 10 years, along with their department.


--5. Create a procedure to list the number of workers in each department who do not have a designation assigned.


--6. Create a procedure to retrieve details of workers in departments where the average salary is above 12000.