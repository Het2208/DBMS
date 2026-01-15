--Implement Complex Joins 

--Part – (A):

select * from person
select * from dept
--1. Combine information from Person and Department table using cross join or Cartesian product.
select * from person as p
join dept as d
ON p.departmentid=d.departmentid

--2. Find all persons with their department name
select personname as name, departmentname as dept from person as p
join dept as d
ON p.departmentid=d.departmentid

--3. Find all persons with their department name & code.
select personname as name, departmentname as dept, departmentcode DC from person as p
join dept as d
ON p.departmentid=d.departmentid

--4. Find all persons with their department code and location.
select personname as name, departmentcode as DC,location  from person as p
join dept as d
ON p.departmentid=d.departmentid

--5. Find the detail of the person who belongs to Mechanical department.
select personname as name, departmentname as dept, departmentcode DC from person as p
join dept as d
ON p.departmentid=d.departmentid
where departmentname = 'Mechanical'

--6. Final person’s name, department code and salary who lives in Ahmedabad city. 
select personname as name,salary, departmentcode from person as p
left join dept as d
ON p.departmentid=d.departmentid
where city = 'Ahmedabad' 

--7. Find the person's name whose department is in C-Block.
select personname as name, departmentcode,location DC from person as p
join dept as d
ON p.departmentid=d.departmentid
where Location = 'C-block'

--8. Retrieve person name, salary & department name who belongs to Jamnagar city.
select personname as name,salary, departmentname,location from person as p
join dept as d
ON p.departmentid=d.departmentid
where city = 'Jamnagar'

--9. Retrieve person’s detail who joined the Civil department after 1-Aug-2001.
select * from person as p
join dept as d
ON p.departmentid=d.departmentid
where departmentname = 'Civil' AND joiningdate > '1-Aug-2001'

--10. Display all the person's name with the department whose joining date difference with the current date is more than 365 days.
select personname,departmentname from person as p
left join dept as d
ON p.departmentid=d.departmentid
where DATEDIFF(day,joiningdate,GETDATE())>365

--11. Find department wise person counts.
select count(*),departmentname from person as p
join dept as d
ON p.departmentid=d.departmentid
group by departmentname

--12. Give department wise maximum & minimum salary with department name.
select MAX(salary) AS MAX,MIn(salary) AS MIN,departmentname from person as p
join dept as d
ON p.departmentid=d.departmentid
group by departmentname

--13. Find city wise total, average, maximum and minimum salary.
select city,MAX(salary) AS MAX , MIN(salary) AS MIN, AVG(salary) as AVG, SUM(salary) As TOTAl  from person as p
group by city

--14. Find the average salary of a person who belongs to Ahmedabad city.
select AVG(salary) as avg_ahmedabad from person 
where city='Ahmedabad';

--15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In single column)
select CONCAT(p.personname , ' lives in ' , p.city , ' and works in ' , d.departmentname, ' department') from person p
join dept d
on d.departmentid=p.departmentid

--Part – (B):


--1. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In single column)
select CONCAT(p.personname , ' earns ' , p.salary , ' from ' , d.departmentname, ' department monthly') from person p
join dept d
on d.departmentid=p.departmentid

--2. Find city & department wise total, average & maximum salaries.
select p.city , d.departmentname , MAX(salary) as Maximum , AVG(salary) as Average , Sum(salary) as Total from person p
join dept d
on d.departmentid=p.departmentid
group by city,departmentname

--3. Find all persons who do not belong to any department.
select p.personname from person p
where p.departmentid is null

--4. Find all departments whose total salary is exceeding 100000.
select d.departmentname , sum(salary) from person p 
join dept d
on d.departmentid=p.departmentid
group by d.departmentname


--Part – (C):


--1. List all departments who have no person.
SELECT
    d.DepartmentName
FROM
    dept d
LEFT JOIN
    Person p ON d.DepartmentID = p.DepartmentID
WHERE
    p.PersonID IS NULL;

--2. List out department names in which more than two persons are working
SELECT
    d.DepartmentName
FROM
    Person p
JOIN
    dept d ON p.DepartmentID = d.DepartmentID
GROUP BY
    d.DepartmentName
HAVING
    COUNT(p.PersonID) > 2;

--3. Give a 10% increment in the computer department employee’s salary. (Use Update)
UPDATE
    Person
SET
    Salary = Salary * 1.10
WHERE
    DepartmentID = (
        SELECT DepartmentID FROM dept WHERE DepartmentName = 'Computer'
    );