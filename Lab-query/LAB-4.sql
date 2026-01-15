select * from EMP;

--Part (A);


--1. Display the Highest, Lowest, Label the columns Maximum, Minimum respectively.
select MAX(salary) AS maximum, 
MIN(salary) AS minimum 
from emp; 

--2. Display Total, and Average salary of all employees. Label the columns Total_Sal and Average_Sal,respectively.
select SUM(salary) as Total_Sal,AVG(salary) as Average_Sal
from emp;

--3. Find total number of employees of EMPLOYEE table.
select COUNT(salary) from emp;

--4. Find highest salary from Rajkot city.
select MAX(salary) from emp where city='rajkot';

--5. Give maximum salary from IT department.
select MAX(salary) from emp where Department='it';

--6. Count employee whose joining date is after 8-feb-91.
select count(EID) from emp where joiningdate > '8-2-91';

--7. Display average salary of Admin department.
select AVG(salary) from emp where department='Admin';

--8. Display total salary of HR department.
select SUM(salary) from emp where department='HR';

--9. Count total number of cities of employee without duplication.
select count(distinct city) from emp;

--10. Count unique departments.
select count(distinct department) from emp;

--11. Give minimum salary of employee who belongs to Ahmedabad.
select MIN(salary) from emp where city='Ahmedabad';

--12. Find city wise highest salary.
select MAX(salary),city from emp
group by city;

--13. Find department wise lowest salary.
select MIN(salary),department from emp
group by department;

--14. Display city with the total number of employees belonging to each city.
select Count(EID),city from emp
group by city;

--15. Give total salary of each department of EMP table.
select SUM(salary),department from emp
group by department;

--16. Give average salary of each department of EMP table without displaying the respective department name.
select AVG(salary) from emp
group by department;

--17. Count the number of employees for each department in every city.
select department,city, Count(*)  from emp
group by city,department;

--18. Calculate the total salary distributed to male and female employees.
select sum(salary),gender from emp
group by gender;

--19. Give city wise maximum and minimum salary of female employees.
select MAX(salary),MIN(salary),city from emp
where gender = 'Female'
group by city;

--20. Calculate department, city, and gender wise average salary.
select department,city,gender,avg(salary) as average from emp
group by department,city,gender;

--Part – (B):


--1. Count the number of employees living in Rajkot.
select count(EID),city from emp 
where city='rajkot'
group by city;

--2. Display the difference between the highest and lowest salaries. Label the column DIFFERENCE.
select MAX(salary)-MIN(salary) as DIFFRENCE from emp;


--3. Display the total number of employees hired before 1st January, 1991.
select COUNT(EID) from emp
where joiningdate <'1991-01-01';


--Part – (C):


--1. Count the number of employees living in Rajkot or Baroda.
select COUNT(EID) from emp
where city='rajkot' or city='baroda';

--2. Display the total number of employees hired before 1st January, 1991 in IT department.
select COUNT(EID) from emp 
where Department='it' and joiningdate<'1991-01-01';

--3. Find the Joining Date wise Total Salaries.
select joiningdate,SUM(salary) from emp
group by joiningdate;

--4. Find the Maximum salary department & city wise in which city name starts with ‘R’.
select department,city,MAX(salary) from emp
where city like 'R%'
group by department,city;