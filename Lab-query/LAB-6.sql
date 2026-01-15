--Implement SQL In-built functions (Math, String, and Date Functions)

--(Math functions)


--Part – (A):


--1. Display the result of 5 multiply by 30.
select 5*30 As result;

--2. Find out the absolute value of -25, 25, -50 and 50.
select abs(-25),abs(25),abs(-50),abs(50) 

--3. Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2.
select CEILING(25.2),CEILING(25.2),CEILING(-25.2)

--4. Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2.
select FLOOR(25.2),FLOOR(25.7),FLOOR(-25.2)

--5. Find out remainder of 5 divided 2 and 5 divided by 3.
select 5%2 , 5%3

--6. Find out value of 3 raised to 2nd power and 4 raised 3rd power.
select POWER(3,2), POWER(2,4)

--7. Find out the square root of 25, 30 and 50.
select sqrt(25),sqrt(30),sqrt(50)

--8. Find out the square of 5, 15, and 25.
select POWER(5,2) , POWER(15,2) , POWER(25,2)

--9. Find out the value of PI.
select PI()

--10. Find out round value of 157.732 for 2, 0 and -2 decimal points.
select ROUND(157.732,2) , ROUND(0,-2)

--11. Find out exponential value of 2 and 3.
select EXP(2),EXP(3)

--12. Find out logarithm having base e of 10 and 2.
select LOG(10) , LOG(2)

--13. Find out logarithm having base b having value 10 of 5 and 100.
select LOG10(5) , LOG10(100)

--14. Find sine, cosine and tangent of 3.1415.
select SIN(3.1415) , COS(3.1415) , TAN(3.1415)

--15. Find sign of -25, 0 and 25.
select sign(-25),sign(0),sign(25)

--16. Generate random number using function.
select RAND() --(0-1)
select FLOOR(RAND()*100)+1

---- Create a table to store employee data
--CREATE TABLE EMP_MASTER (
--    EmpNo INT,
--    EmpName VARCHAR(50),
--    JoiningDate DATE,
--    Salary DECIMAL(10,2),
--    Commission DECIMAL(10,2),
--    City VARCHAR(50),
--    DeptCode VARCHAR(10)
--);

---- Insert employee records
--INSERT INTO EMP_MASTER (EmpNo, EmpName, JoiningDate, Salary, Commission, City, DeptCode) VALUES
--(101, 'Keyur', '2002-01-05', 12000.00, 4500, 'Rajkot', '3@g'),
--(102, 'Hardik', '2004-02-15', 14000.00, 2500, 'Ahmedabad', '3@'),
--(103, 'Kajal', '2006-03-14', 15000.00, 3000, 'Baroda', '3-GD'),
--(104, 'Bhoomi', '2005-06-23', 12500.00, 1000, 'Ahmedabad', '1A3D'),
--(105, 'Harmit', '2004-02-15', 14000.00, 2000, 'Rajkot', '312A');


--Part– (B):


--1. Display the result of Salary plus Commission.
select salary+commission AS result from EMP_MASTER


--2. Find smallest integer value that is greater than or equal to 55.2, 35.7 and -55.2.
select FLOOR(55.2),FLOOR(35.7),FLOOR(-55.2)

--3. Find largest integer value that is smaller than or equal to 55.2, 35.7 and -55.2.
select CEILING(55.2),CEILING(35.7),CEILING(-55.2)

--4. Find out remainder of 55 divided 2 and 55 divided by 3.
select 55%2 , 55%3 

--5. Find out value of 23 raised to 2nd power and 14 raised 3rd power.
select POWER(23,2) , POWER(14,3)


--Part – C:


--1. Retrieve the details of employees whose total earnings (Salary + Commission) are greater than 15000.
select EMPNAME AS TOTAL from EMP_MASTER
where salary+commission > 15000

--2. Find the details of employees whose commission is more than 25% of their salary.
select * from EMP_MASTER
where salary * 0.25 > Commission

--3. List the employees who joined before 2005 and whose total earnings (Salary + Commission) are greater than 15000.
select EMPNAME from EMP_MASTER
where Joiningdate < '2005-01-01'
AND salary+Commission>15000

--4. Find employees whose total earnings (Salary + Commission) are at least double their salary.
select EMPNAME from EMP_MASTER
where salary+Commission>(2*salary)



--(String functions)


--Part – (A):


--1. Find the length of following. (I) NULL (II) ‘ hello ’ (III) Blank
select LEN(NULL) , LEN('hello') , LEN('')

--2. Display your name in lower & upper case.
select UPPER('het')
select LOWER('HET')

--3. Display first three characters of your name.
select LEFT('HET' , 3)

--4. Display 3rd to 10th character of your name.
select SUBSTRING('HET' , 3, 10 )

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE.
select REPLACE('abc123efg' , '123' , 'XYZ') ,
       REPLACE('abcabcabc' , 'abc' , 'ab5')

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9.
select ASCII('a'),
ASCII('A'),
ASCII('z'),
ASCII('Z'),
ASCII('0'),
ASCII('9')

--7. Write a query to display character based on number 97, 65,122,90,48,57.
select CHAR(97),
CHAR(65),
CHAR(122),
CHAR(90),
CHAR(48),
CHAR(57)

--8. Write a query to remove spaces from left of a given string ‘hello world ‘.
select LTRIM('      hello world')

--9. Write a query to remove spaces from right of a given string ‘ hello world ‘.
select RTRIM('hello world      ')

--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’.
select LEFT('SQL Server' ,4) , 
RIGHT('SQL Sever' , 5)

--11. Write a query to convert a string ‘1234.56’ to number (Use cast and convert function).
select CAST('1234.56' AS float) , CONVERT(FLOAT ,'1234.56');

--12. Write a query to convert a float 10.58 to integer (Use cast and convert function).
select CAST(10.58 AS INT) , CONVERT(INT , 10.58)

--13. Put 10 space before your name using function.
select SPACE(10) + 'HET'

--14. Combine two strings using + sign as well as CONCAT ().
SELECT CONCAT('HET ' , 'KAASAGARA')
SELECT 'HET'+' KANASAGARA'

--15. Find reverse of “Darshan”.
select REVERSE('Darshan')

--16. Repeat your name 3 times.
select REPLICATE('HET ', 3)


--Part – B: Perform following queries on EMP_MASTER table.


--1. Find the length of EMP Name and City columns.
select LEN(EMPNAME) from EMP_MASTER;

--2. Display EMP Name and City columns in lower & upper case.
select LOWER(EMPNAME),LOWER(CITY) from EMP_MASTER
select UPPER(EMPNAME),UPPER(CITY) from EMP_MASTER

--3. Display first three characters of EMP Name column.
select LEFT(EMPNAME , 3) from EMP_MASTER

--4. Display 3rd to 10th character of city column.
select SUBSTRING(CITY , 3 , 10) from EMP_MASTER

--5. Write a query to display first 4 & Last 5 characters of EMP Name column.
select LEFT(EMPNAME , 4 ) from EMP_MASTER
select RIGHT(EMPNAME , 5 ) from EMP_MASTER


--Part –(C):


--1. Put 10 space before EMP Name using function.
select SPACE(10) + EMPNAME from EMP_MASTER

--2. Combine EMP Name and city columns using + sign as well as CONCAT ().
select CONCAT(EMPNAME,' ',CITY) from EMP_MASTER
select EMPNAME+' '+CITY from EMP_MASTER

--3. Combine all columns using + sign as well as CONCAT ().
select * from EMP_MASTER
select CONCAT(empno,' ',empname,' ',joiningdate,' ',salary,' ',commission,' ',city,' ',deptcode) from EMP_MASTER
--NOT Working select (empno+empname+joiningdate+salary+commission+city+deptcode) from EMP_MASTER
select 
    CAST(empno AS VARCHAR) + ' ' +
    empname + ' ' +
    CAST(joiningdate AS VARCHAR) + ' ' +
    CAST(salary AS VARCHAR) + ' ' +
    CAST(commission AS VARCHAR) + ' ' +
    city + ' ' +
    CAST(deptcode AS VARCHAR) AS CombinedData
from EMP_MASTER;

--4. Combine the result as < EMP Name > Lives in <City>.
select EMPNAME+' '+City As result from EMP_MASTER

--5. Combine the result as ‘EMP no of < EMP Name> is <EmpNo> .
select CAST(empno AS VARCHAR)+' '+EMPNAME As result from EMP_MASTER

--6. Retrieve the names of all employee where the third character of the Name is a vowel.
select EMPNAME
from EMP_MASTER
where SUBSTRING(EMPNAME, 3,1) IN ('a','e','i','o','u','A','E','I','O','U');

--7. Concatenate the name and city of students who have a name that ends with the letter 'r' and a city that starts with 'R'.
select EMPNAME + ' ' + CITY AS NameCity
from EMP_MASTER
where SUBSTRING(EMPNAME, LEN(EMPNAME), 1) = 'r'
AND SUBSTRING(CITY, 1, 1) = 'R';

select  EMPNAME+' '+CITY from EMP_MASTER
where EMPNAME like '%r' AND CITY like 'r%'



--(Date Functions) : 


--Part – (A):


--1. Write a query to display the current date & time. Label the column Today_Date.
select GETDATE()

--2. Write a query to find new date after 365 day with reference to today.
select DATEADD(day , 365, GETDATE())

--3. Display the current date in a format that appears as may 5 1994 12:00AM.
select FORMAT(GETDATE() , 'MMM dd yyyy hh:mm tt')

--4. Display the current date in a format that appears as 03 Jan 1995.
select FORMAT(GETDATE() , 'dd MMM yyyy')

--5. Display the current date in a format that appears as Jan 04, 96.
select FORMAT(GETDATE() , 'MMM dd, yy')

--6. Write a query to find out total number of months between 31-Dec-08 and 31-Mar-09.
select DATEDIFF(MONTH , '31-Dec-08' , '31-Mar-09') 

--7. Write a query to find out total number of hours between 25-Jan-12 7:00 and 26-Jan-12 10:30.
select DATEDIFF(HOUR , '25-Jan-12 7:00' , '26-Jan-12 10:30')

--8. Write a query to extract Day, Month, Year from given date 12-May-16.
select DATENAME(DAY,'12-May-16'),
DATENAME(MONTH,'12-May-16'),
DATENAME(YEAR,'12-May-16')

--9. Write a query that adds 5 years to current date.
select DATEADD(YEAR , 5 , GETDATE())

--10. Write a query to subtract 2 months from current date.
select DATEADD(MONTH , -2 , GETDATE())

--11. Extract month from current date using datename () and datepart () function.
select DATENAME(MONTH , GETDATE()) --August
select DATEPART(MONTH , GETDATE()) --8

--12. Write a query to find out last date of current month.
select EOMONTH(GETDATE())

--13. Calculate your age in years and months.
SELECT DATEDIFF(YEAR, '2006-08-22', GETDATE()) AS AgeInYears,
       DATEDIFF(MONTH, '2006-08-22', GETDATE()) % 12 AS AgeInMonths


--Part – (B): Perform following queries on EMP_MASTER table.

select * from EMP_MASTER
--1. Write a query to find new date after 365 days with reference to JoiningDate.
select DATEADD( DAY, 365 , joiningdate) from EMP_MASTER

--2. Write a query to find out total number of months between JoiningDate and 31-Mar-09.
select DATEDIFF( MONTH , joiningdate , '31-mar-09') from EMP_MASTER

--3. Write a query to find out total number of years between JoiningDate and 14-Sep-10.
select DATEDIFF( YEAR , joiningdate , '14-sep-10') from EMP_MASTER


--Part – (C): Perform following queries on EMP_MASTER table.


--1. Write a query to extract Day, Month, Year from JoiningDate.
select FORMAT(joiningdate , 'dd-MM-yyyy' ) from EMP_MASTER

--2. Write a query that adds 5 years to JoiningDate.
select DATEADD(YEAR , 5 , joiningdate) from EMP_MASTER

--3. Write a query to subtract 2 months from JoiningDate.
select EMPNAME, JoiningDate, 
DATEADD(MONTH, -2, JoiningDate) AS NewDate
from EMP_MASTER;

--4. Extract month from JoiningDate using datename () and datepart () function.
select DATENAME(MONTH , joiningdate) from EMP_MASTER
select DATEPART(MONTH , joiningdate) from EMP_MASTER 

--5. Select employee who joined between the 1st and 15th of any month in any year.
select EMPNAME, JoiningDate from EMP_MASTER
where DAY(JoiningDate) BETWEEN 1 AND 15;

--6. Find employee whose JoiningDate is the last day of any month.
select EOMONTH(joiningdate) from EMP_MASTER

--7. List employee whose JoiningDate is during a leap year.
select EMPNAME, JoiningDate from EMP_MASTER
where ((DATEPART(YEAR, JoiningDate) % 4 = 0 AND DATEPART(YEAR, JoiningDate) % 100 <> 0)
   OR (DATEPART(YEAR, JoiningDate) % 400 = 0)); 
   

