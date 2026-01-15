select * from STU_INFO
select * from result
select * from Employee_master
--Implement SQL Joins 


--Part – (A):


--1. Combine information from student and result table using cross join or Cartesian product.
select * from stu_info as ST
join result as RS
ON ST.Rno=RS.Rno

--2. Perform inner join on Student and Result tables.
select * from stu_info as ST
INNER join result as RS
ON ST.Rno=RS.Rno

--3. Perform the left outer join on Student and Result tables.
select * from stu_info AS ST
LEFT JOIN result AS RS
ON ST.Rno=RS.Rno

--4. Perform the right outer join on Student and Result tables.
select * from stu_info as ST
RIGHT join result as RS
ON ST.Rno=RS.Rno

--5. Perform the full outer join on Student and Result tables.
select * from stu_info as ST
full join result as RS
ON ST.Rno=RS.Rno

--6. Display Rno, Name, Branch and SPI of all students.
select ST.rno,name,branch,spi from STU_INFO as ST
join result as RS
on ST.Rno=RS.Rno

--7. Display Rno, Name, Branch and SPI of CE branch’s student only.
select ST.rno,name,branch,spi from STU_INFO as ST
join result as RS
on ST.Rno=RS.Rno
where branch = 'CE'

--8. Display Rno, Name, Branch and SPI of other than EC branch’s student only.
select ST.rno,name,branch,spi from STU_INFO as ST
join result as RS
on ST.Rno=RS.Rno
where branch != 'EC'

--9. Display average result of each branch.
select AVG(spi),branch from STU_INFO as ST
join result as RS
on ST.Rno=RS.Rno
group by branch

--10. Display average result of CE and ME branch.
select AVG(spi),branch from STU_INFO as ST
join result as RS
on ST.Rno=RS.Rno
where branch = 'ce' or branch = 'me'
group by branch

--11. Display Maximum and Minimum SPI of each branch.
select MAX(spi) as max,MIN(spi)as min,branch from STU_INFO as ST
join result as RS
on ST.Rno=RS.Rno
group by branch

--12. Display branch wise student’s count in descending order.
select branch,COUNT(*) as st_count from STU_INFO 
group by branch 
order by st_count desc


--Part – (B):


--1. Display average result of each branch and sort them in ascending order by SPI.
select st.branch,AVG(SPI) as AVG_SPI from stu_info as st
join result as rs
on st.Rno = rs.Rno
group by branch 
order by AVG_SPI

--2. Display highest SPI from each branch and sort them in descending order.
select st.branch,MAX(spi) as MAX_SPI from stu_info as st
join result as rs
on st.RNo=rs.Rno
group by branch
order by MAX_SPI desc;

--Part – (C):


--1. Retrieve the names of employee along with their manager’s name from the Employee table
SELECT e.Name   AS Employee_Name,
       m.Name   AS Manager_Name
FROM Employee_Master e
LEFT JOIN Employee_Master m
       ON e.ManagerNo = m.EmployeeNo;

SELECT e.Name  AS Employee_Name,
m.Name  AS Manager_Name
FROM Employee_Master e
JOIN Employee_Master m
     ON e.ManagerNo = m.EmployeeNo;