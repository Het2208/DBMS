--Perform SQL queries for Subqueries


--Part – A:

select * from student_data
select * from department
select * from academic


--1. Display details of students who are from computer department.
select * from student_data 
where DID=(select DID from department where DNAME='Computer')

--2. Displays name of students whose SPI is more than 8.
select name from student_data 
where RNo IN (select Rno from Academic where SPI>8)

--3. Display details of students of computer department who belongs to Rajkot city.
select * from student_data 
where DID = (select DID from department where DNAME='Computer' AND city='Rajkot')

--4. Find total number of students of electrical department.
select count(name) as Total_Student from student_data 
where DID = (select DID from department where DNAME='Electrical')

--5. Display name of student who is having maximum SPI.
select name from student_data 
where RNO=(select Rno from academic where SPI=(select max(spi) from academic))

--6. Display details of students having more than 1 backlog.
select * from student_data
where RNO IN (select RNO from academic where bklog>1)


--Part – B:


--1. Display name of students who are either from computer department or from mechanical department.
select name from student_data 
where DID in (select DID from department where DNAME='computer' or DNAME='mechanical')

--2. Display name of students who are in same department as 102 studying in.
select name from student_data 
where DID =(select DID from student_data where RNO=102)


--Part – C:


--1. Display name of students whose SPI is more than 9 and who is from electrical department.
select name from student_data
where RNo in(select RNO from ACADEMIC where SPI > 9) and 
DID = (select DID from Department where dname='electrical')

--2. Display name of student who is having second highest SPI.
select name from student_data
where RNO IN(select RNO from academic where spi=(select MAX(SPI)from academic where
SPI<(select max(spi) from academic)))

--3. Display city names whose students SPI is 9.2
select city from student_data
where RNo In(select RNO from academic where SPI=9.2)

--4. Find the names of students who have more than the average number of backlogs across all students.
select name from student_data
where RNO in(select rno from academic where bklog>(select avg(bklog) from academic))

--5. Display the names of students who are in the same department as the student with the highest SPI.
select name from student_data 
where DID=(select DID from student_data where RNO in(select RNO from academic where spi=(select max(spi) from academic)))


