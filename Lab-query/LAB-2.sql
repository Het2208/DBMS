/*
select * from DEPOSIT;
select * from BRANCH;
select * from CUSTOMERS;
select * from BORROW;
*/

--LAB 2 (Update Operation):


--Part : (A)


--1. Update deposit amount of all customers from 3000 to 5000. (Use Deposit Table)
update  deposit 
set amount=5000
where amount=3000;

--2. Change branch name of ANIL from VRCE to C.G. ROAD. (Use Borrow Table)
update BORROW 
set BNAME='C.G ROAD'
where CNAME='ANIL';

--3. Update Account No of SANDIP to 111 & Amount to 5000. (Use Deposit Table)
update DEPOSIT
set ACTNO=111 , AMOUNT=5000
where CNAME='SANDIP';

--4. Update amount of KRANTI to 7000. (Use Deposit Table)
update DEPOSIT
set AMOUNT=7000
where CNAME='KRANTI';

--5. Update branch name from ANDHERI to ANDHERI WEST. (Use Branch Table)
update BRANCH
set BNAME='ANDHERI WEST'
where BNAME='ANDHERI';

--6. Update branch name of MEHUL to NEHRU PALACE. (Use Deposit Table)
update DEPOSIT
set BNAME='NEHRU PALACE'
where CNAME='MEHUL';

--7. Update deposit amount of all depositors to 5000 whose account no between 103 & 107. (Use Deposit Table)
update DEPOSIT
set AMOUNT=5000
where ACTNO BETWEEN 103 AND 107;

--8. Update ADATE of ANIL to 1-4-95. (Use Deposit Table)
update DEPOSIT
set ADATE='1995-04-01'
where CNAME='ANIL';

--9. Update the amount of MINU to 10000. (Use Deposit Table)
update DEPOSIT
set AMOUNT=10000
where CNAME='MINU';

--10. Update deposit amount of PRAMOD to 5000 and ADATE to 1-4-96 (Use Deposit Table)
update DEPOSIT
set AMOUNT=5000,ADATE='1996-04-01'
where CNAME='PRAMOD';


--Part : (B)


--1. Give 10% Increment in Loan Amount. (Use Borrow Table)
update BORROW
set AMOUNT=AMOUNT*1.1;

--2. Customer deposits additional 20% amount to their account, update the same. (Use Deposit Table)
update DEPOSIT
set AMOUNT=AMOUNT*1.2;

--3. Increase Amount by 1000 in all the account. (Use Deposit Table)
update DEPOSIT
set AMOUNT=AMOUNT+1000;

--4. Update the BORROW table to set the amount to 7000 and the branch name to 'CENTRAL' where the customer name is ‘MEHUL’ and the loan number is even.
update BORROW
set AMOUNT=7000 , BNAME='CENTRAl'
where CNAME='MEHUL' AND LOANNO %2=0;

--5. Update the DEPOSIT table to set the date to '2022-05-15' and the amount to 2500 for all accounts in ‘VRCE’ and with an account number less than 105.
update DEPOSIT 
set ADATE='2022-05-15', AMOUNT=2500 
where BNAME='VRCE' AND ACTNO<105;


--Part : (C)


--1. Update amount of loan no 321 to NNULL. (Use Borrow Table)
update BORROW 
set AMOUNT=NULL
where LOANNO=321;

--2. Update branch name of KRANTI to NULL (Use Borrow Table)
update BORROW
set BNAME=NULL
where CNAME='KRANTI';

--3. Display the name of borrowers whose Loan number is NULL. (Use Borrow Table)
select CNAME from BORROW 
where LOANNO=NULL;

--4. Display the Borrowers whose having branch. (Use Borrow Table)
select * from BORROW 
where Bname IS NOT NULL;


--5. Update the Loan Amount to 5000, Branch to VRCE & Customer Name to Darshan whose loan no is 481.(Use Borrow Table)
update BORROW
set AMOUNT=5000 , BNAME='VRCE' , CNAME='DARSAHN'
where LOANNO=481;

--6. Update the Deposit table and set the date to 01-01-2021 for all the depositor whose amount is less than 2000.
update DEPOSIT
set ADATE='2021-01-01'
where AMOUNT<2000;

--7. Update the Deposit table and set the date to NULL & Branch name to ‘ANDHERI whose Account No is 110.
update DEPOSIT
set ADATE=NULL , BNAME='ANDHERI'
where ACTNO=110;


--(Alter, Rename Operation)


--Part – (A):


--1. Add two more columns City VARCHAR (20) and Pincode INT.
ALTER TABLE DEPOSIT 
ADD CITY VARCHAR(20) , PINCODE INT;

--2. Add column state VARCHAR(20).
ALTER TABLE DEPOSIT
ADD STATE VARCHAR(20);

--3. Change the size of CNAME column from VARCHAR (50) to VARCHAR (35).
ALTER TABLE DEPOSIT
ALTER COLUMN CNAME VARCHAR(35);

--4. Change the data type DECIMAL to INT in amount Column.
ALTER TABLE DEPOSIT
ALTER COLUMN AMOUNT INT;

--5. Delete Column City from the DEPOSIT table.
ALTER TABLE DEPOSIT
DROP COLUMN CITY;

--6. Rename Column ActNo to ANO.
EXEC sp_rename 'DEPOSIT.ACTNO', 'AN0' , 'COLUMN';

--7. Change name of table DEPOSIT to DEPOSIT_DETAIL.
EXEC sp_rename 'DEPOSIT' , 'DEPOSIT_DETAIL';


--Part – (B):


--1. Rename Column ADATE to AOPENDATE OF DEPOSIT_DETAIL table.
EXEC sp_rename 'ADATE', 'AOPENDATE' , 'COLUMN';

--2. Delete Column AOPENDATE from the DEPOSIT_DETAIL table.
ALTER TABLE DEPOSIT_DETAIL
DROP AOPENDATE;

--3. Rename Column CNAME to CustomerName.
EXEC sp_rename 'CNAME', 'CUSTOMERNAME' , 'COLUMN';

--4. Add Column country.
ALTER TABLE DEPOSIT 
ADD COUNTRY VARCHAR;

--Part – (C):

--SELECT * FROM STUDENT_DETAIL

--SELECT * FROM STUDENT_MASTER

--1. Add two more columns City VARCHAR (20) (Not null) and Backlog INT (Null).
ALTER TABLE STUDENT_DETAIL
ADD CITY VARCHAR(20) NOT NULL , BACKLOG INT;

--2. Add column department VARCHAR (20) Not Null.
ALTER TABLE STUDENT_DETAIL
ADD DEPARTMENT VARCHAR(20) NOT NULL;

--3. Change the size of NAME column of student_detail from VARCHAR (25) to VARCHAR (35).
ALTER TABLE STUDENT_DETAIL
ALTER COLUMN NAME VARCHAR(35);

--4. Change the data type DECIMAL to INT in CPI Column.
ALTER TABLE STUDENT_DETAIL 
ALTER COLUMN CPI DECIMAL;

--5. Delete Column City from the student_detail table.
ALTER TABLE STUDENT_DETAIL
DROP COLUMN CITY;

--6. Rename Column Enrollment_No to ENO.
EXEC sp_rename 'STUDENT_DETAIL.ENROLLMENT_NO', 'ENO' , 'COLUMN';

--7. Change name of table student_detail to STUDENT_MASTER.
EXEC sp_rename 'STUDENT_DETAIL', 'STUDENT_MASTER';


--DELETE, Truncate, Drop Operation


--Part – (A):


SELECT * FROM DEPOSIT_DETAIL;
SELECT * FROM BRANCH;
--1. Delete all the records of DEPOSIT_DETAIL table having amount less than and equals to 4000.
DELETE FROM DEPOSIT_DETAIL
WHERE AMOUNT<4000;

--2. Delete all the accounts CHANDI BRANCH.
DELETE FROM BRANCH
WHERE BNAME='CHANDI';

--3. Delete all the accounts having account number (ANO) is greater than 102 and less than 105.
DELETE FROM DEPOSIT_DETAIL
WHERE ANO>=102 AND ANO<=105;

--4. Delete all the accounts whose branch is ‘AJNI’ or ‘POWAI’
DELETE FROM BRANCH
WHERE BNAME='AJNI' OR BNAME='POWAI';

--5. Delete all the accounts whose account number is NULL.
DELETE FROM DEPOSIT_DETAIL
WHERE ANO=NULL;

--6. Delete all the remaining records using Delete command.
DELETE DEPOSIT_DETAIL;

--7. Delete all the records of Deposit_Detail table. (Use Truncate)
TRUNCATE TABLE DEPOSITE_DETAIL;

--8. Remove Deposit_Detail table. (Use Drop)
DROP TABLE DEPOSIT_DETAIL;


--Part – (B):


SELECT * FROM EMPLOYEE_MASTER;
--1. Delete all the records of Employee_MASTER table having salary greater than and equals to 14000.
DELETE FROM EMPLOYEE_MASTER
WHERE SALARY>=14000;

--2. Delete all the Employees who belongs to ‘RAJKOT’ city.
DELETE FROM EMPLOYEE_MASTER
WHERE CITY='RAJKOT';

--3. Delete all the Employees who joined after 1-1-2007.
DELETE FROM EMPLOYEE_MASTER
WHERE JOININGDATE > '1-1-2007';

--4. Delete the records of Employees whose joining date is null and Name is not null.
DELETE FROM EMPLOYEE_MASTER
WHERE JOININGDATE IS NULL AND EMPNAME IS NOT NULL;

--5. Delete the records of Employees whose salary is 50% of 20000.
DELETE FROM EMPLOYEE_MASTER
WHERE SALARY = 20000*0.5;

--6. Delete the records of Employees whose City Name is not empty.
DELETE FROM EMPLOYEE_MASTER
WHERE CITY IS NOT NULL;

--7. Delete all the records of Employee_MASTER table. (Use Truncate)
TRUNCATE TABLE EMPLOYEE_MASTER;

--8. Remove Employee_MASTER table. (Use Drop)
DROP TABLE EMPLOYEE_MASTER;


--Part – (C):


--1. Summarize Delete, Truncate and Drop

