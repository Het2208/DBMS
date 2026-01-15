CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    ManagerID INT NOT NULL,
    Location VARCHAR(100) NOT NULL
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    DoB DATETIME NOT NULL,
    Gender VARCHAR(50) NOT NULL,
    HireDate DATETIME NOT NULL,
    DeptID INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (DeptID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    StartDate DATETIME NOT NULL,
    EndDate DATETIME NOT NULL,
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments (DepartmentID, DepartmentName, ManagerID, Location) VALUES
(1, 'IT', 101, 'New York'),
(2, 'HR', 102, 'San Francisco'),
(3, 'Finance', 103, 'Los Angeles'),
(4, 'Admin', 104, 'Chicago'),
(5, 'Marketing', 105, 'Miami');

INSERT INTO Employee (EmployeeID, FirstName, LastName, DoB, Gender, HireDate, DeptID, Salary) VALUES
(101, 'John', 'Doe', '1985-04-12', 'Male', '2010-06-15', 1, 75000.00),
(102, 'Jane', 'Smith', '1990-08-24', 'Female', '2015-03-10', 2, 60000.00),
(103, 'Robert', 'Brown', '1982-12-05', 'Male', '2008-09-25', 3, 82000.00),
(104, 'Emily', 'Davis', '1988-11-11', 'Female', '2012-07-18', 4, 58000.00),
(105, 'Michael', 'Wilson', '1992-02-02', 'Male', '2018-11-30', 5, 67000.00);

INSERT INTO Projects (ProjectID, ProjectName, StartDate, EndDate, DepartmentID) VALUES
(201, 'Project Alpha', '2022-01-01', '2022-12-31', 1),
(202, 'Project Beta', '2023-03-15', '2024-03-14', 2),
(203, 'Project Gamma', '2021-06-01', '2022-05-31', 3),
(204, 'Project Delta', '2020-10-10', '2021-10-09', 4),
(205, 'Project Epsilon', '2024-04-01', '2025-03-31', 5);

select * from Departments
select * from employee
select * from Projects

--Part – A


--1. Create Stored Procedure for Employee table As User enters either First Name or Last Name and based on this you must give EmployeeID, DOB, Gender & Hiredate.
Alter proc SP_Employee_Fname_Lname
@FirstName varchar(20) , @LastName varchar(20)
as
begin
select EmployeeID , DOB , Gender , Hiredate from Employee
where FirstName = @FirstName or LastName = @Lastname
end

EXEC SP_Employee_Fname_Lname 'JOHN' , 'DEO'

--2. Create a Procedure that will accept Department Name and based on that gives employees list who belongs to that department. 
create proc SP_Employee_DEPT
@DEPTNAME varchar(20)
as
begin
select e.FirstName from Employee e
join Departments d
on e.DEPTID = d.Departmentid
where DepartmentName = @DEPTNAME
end

EXEC SP_Employee_DEPT IT

--3. Create a Procedure that accepts Project Name & Department Name and based on that you must give all the project related details.
Alter proc SP_Employee_projectdetail
@PNAME varchar(20) , @Dname varchar(20)
as
begin
select * from Projects p
join Departments d
on p.Departmentid = d.Departmentid
where ProjectName = @PNAME AND DepartmentName = @Dname
end

EXEC SP_Employee_projectdetail 'Project Alpha' , 'IT'

--4. Create a procedure that will accepts any integer and if salary is between provided integer, then those employee list comes in output.
create proc SP_Employee_Salary
@num1 int , @num2 int
as
begin
select Firstname , LastName from Employee
where Salary BETWEEN @num1 and @num2
end

EXEC SP_Employee_Salary '50000' , '75000'

--5. Create a Procedure that will accepts a date and gives all the employees who all are hired on that date.
alter proc SP_Employee_HireDate
@date date
as
begin
select Firstname , LastName from Employee
where Hiredate = @date
end

EXEC SP_Employee_HireDate '2008-09-25'


--Part – B


--1. Create a Procedure that accepts Gender’s first letter only and based on that employee details will be served.
alter proc SP_Employee_Gender
@Gen char
as
begin
select * from Employee
where LEFT(Gender,1) = @Gen
end

EXEC SP_Employee_Gender 'M'

--2. Create a Procedure that accepts First Name or Department Name as input and based on that employee data will come.
alter proc SP_DEPT_EMP
@FirstName varchar(20) , @DEPTNAME varchar(20)
as
begin
select * from Employee e
join Departments d
on e.DEPTID = d.Departmentid
where firstname = @FirstName or DepartmentName = @DEPTNAME 
end

EXEC SP_DEPT_EMP 'JOHN' , 'IT'

--3. Create a procedure that will accepts location, if user enters a location any characters, then he/she will get all the departments with all data.
alter proc SP_Dept_Location
@loc varchar(20)
as
begin
select * from departments
where Location like '%'+@loc+'%'
end

EXEC SP_Dept_Location 'San'


--Part – C


--1. Create a procedure that will accepts From Date & To Date and based on that he/she will retrieve Project related data.
create proc SP_project_start_end
@date1 date , @date2 date
as
begin
select * from Projects
where StartDate = @date1 and EndDate = @date2
end

EXEC SP_project_start_end '2022-01-01' , '2022-12-31'

--2. Create a procedure in which user will enter project name & location and based on that you must provide all data with Department Name, Manager Name with Project Name & Starting Ending Dates. 
create proc SP_projectname_location
@pname varchar(20) , @loc varchar(20)
as
begin
select d.departmentname , e.FirstName , p.ProjectName , p.StartDate , p.EndDate from departments d
join Employee e 
on d.DepartmentID = e.DeptID
join Projects p
on d.DepartmentID = p.DepartmentID
where Projectname = @pname and Location = @loc
end

EXEC SP_projectname_location 'Project Gamma' , 'Los Angeles'

