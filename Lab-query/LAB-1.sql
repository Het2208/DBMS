--LAB 1

--PART : (A)

--1. Retrieve all data from table DEPOSIT.
select * from DEPOSIT;

--2. Retrieve all data from table BORROW.
select * from BORROW;

--3. Display Account No, Customer Name & Amount from DEPOSIT.
select ACTNO,CNAME,AMOUNT from DEPOSIT;

--4. Display Loan No, Amount from BORROW.
select LOANNO,AMOUNT from BORROW;

--5. Display loan details of all customers who belongs to ‘ANDHERI’ branch from borrow table.able.
select * from BORROW
where BNAME='ANDHERI';

--6. Give account no and amount of depositor, whose account no is equals to 106 from deposit table.
select ACTNO,AMOUNT from DEPOSIT
where ACTNO=106;

--7. Give name of borrowers having amount greater than 5000 from borrow table.
select CNAME from BORROW
where AMOUNT>5000;

--8. Give name of customers who opened account after date '1-12-95' from deposit table.
select CNAME from DEPOSIT
where ADATE>'1995-12-01';

--9. Display name of customers whose account no is less than 105 from deposit table.
select CNAME from DEPOSIT
where ACTNO<105;

--10. Display name of customer who belongs to either ‘NAGPUR’ or ‘DELHI’ from customer table. (USE OR & IN)
select CNAME from CUSTOMERS 
where CITY='NAGPUR' OR CITY='DELHI';

select CNAME from CUSTOMERS
where CITY IN('NAGPUR','DELHI');

--11. Display name of customers with branch whose amount is greater than 4000 and account no is less than 105 from deposit table.
select CNAME,BNAME from DEPOSIT 
where AMOUNT>4000 AND ACTNO<105;

--12. Find all borrowers whose amount is greater than equals to 3000 & less than equals to 8000 from borrow table. (USE AND & BETWEEN)
select CNAME from BORROW
where AMOUNT>=3000 AND AMOUNT<8000;

select CNAME from BORROW
where AMOUNT BETWEEN 3000 AND 8000;

--13. Find all depositors who do not belongs to ‘ANDHERI’ branch from deposit table.
select CNAME from DEPOSIT
where BNAME !='ANDHERI';

select CNAME from DEPOSIT
where BNAME <> 'ANDHERI';

--14. Display Account No, Customer Name & Amount of such customers who belongs to ‘AJNI’, ‘KAROLBAGH’Or ‘M.G. ROAD’ and Account No is less than 104 from deposit table.
select ACTNO,CNAME,AMOUNT from Deposit 
where BNAME='AJNI' OR BNAME='KAROLBAGH'OR BNAME='M.G. ROAD';

SELECT ACTNO,CNAME,AMOUNT FROM DEPOSIT
WHERE BNAME = 'AJNI' OR BNAME = 'KAROLBAGH' OR BNAME = 'M.G. ROAD';

--15. Display all loan no, customer from borrow table does not belong to ‘VIRAR’ or ‘AJNI’ branch. (use NOT IN)
select LOANNO,CNAME from BORROW
where BNAME !='VIRAR' OR BNAME !='AJNI';

select LOANNO,CNAME from BORROW
where BNAME NOT IN('VIRAR' , 'AJNI' );

--16. Display all the customer’s name other than ‘MINU’ from deposit table (Use: NOT, <>, !=)
select CNAME from DEPOSIT 
where CNAME NOT IN('MINU');

select CNAME from DEPOSIT 
where CNAME !='MINU';

select CNAME from DEPOSIT 
where CNAME <>'MINU';

--17. Display customer name from deposit table whose branch name is not available. (NULL)
select CNAME from DEPOSIT 
where BNAME='\0'

--18. Retrieve all unique branches using DISTINCT. (Use Branch Table)
select distinct BNAME FROM branch;

--19. Retrieve first 50% record from borrow table.
SELECT TOP 50 PERCENT * from BORROW;

--20. Retrieve first five account number from deposit
select TOP 5 ACTNO from DEPOSIT;


--PART : (B)


--1. Display all the details of first five customers from deposit table.
select TOP 5 * from DEPOSIT;

--2. Display all the details of first three depositors from deposit table whose amount is greater than 1000.
select TOP 3 * from DEPOSIT 
where AMOUNT>1000;

--3. Display Loan No, Customer Name of first five borrowers whose branch name does not belongs to ‘ANDHERI’ from borrow table.
select TOP 5 LOANNO,CNAME from BORROW 
where BNAME!='ANDHERI';

--4. Select all details with account numbers not in the range 105 to 109 in deposit table.
select * from DEPOSIT 
where ACTNO NOT BETWEEN 105 AND 109;

select * from DEPOSIT
where ACTNO < 105 OR ACTNO > 109;

--5. Select all records from BORROW where the amount is greater than 1000 and less than or equal to 7000,and the loan number is between 250 and 600
select * from BORROW 
where AMOUNT >= 1000 AND AMOUNT<=7000 AND
LOANNO BETWEEN 250 AND 600;

select * from BORROW 
where AMOUNT BETWEEN 999 AND 6999 AND
LOANNO BETWEEN 250 AND 600;



--PART : (C)


--1. Display all the detail of customer who deposited more than 5000 without using * from deposit table.
select ACTNO,CNAME,BNAME,AMOUNT,ADATE from DEPOSIT 
where AMOUNT>5000;

--2. Retrieve all unique customer names with city. (Use Customer table)
select DISTINCT CNAME,CITY from CUSTOMERS;
select DISTINCT CNAME,CITY from CUSTOMERS;

--3. Retrieve records from the BORROW table where the loan amount is greater than 3000 and the loan number is not a multiple of 3.
SELECT * FROM BORROW
WHERE AMOUNT > 3000
AND LOANNO % 3 != 0;


--4. Retrieve records from the DEPOSIT table where amount is greater than 2000 also account number is between 100 and 110 and date is after '1-MAR-1995' or before '27-MAR-1996'.
SELECT * FROM DEPOSIT
WHERE AMOUNT > 2000
AND ACTNO BETWEEN 100 AND 110
AND (ADATE > '1995-03-01' OR ADATE < '1996-03-27');


--5. Retrieve all odd/even value loan number from Borrow table
SELECT * FROM BORROW
WHERE LOANNO % 2 = 0;

SELECT * FROM BORROW
WHERE LOANNO % 2 = 1;


/*
select * from DEPOSIT;
select * from BRANCH;
select * from CUSTOMERS;
select * from BORROW;
*/