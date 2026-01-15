--Lab 13 Implement UDF


--Part – A


--1. Write a function to print "hello world".
create function PrintHelloWorld()
returns varchar(20)
as
begin
	return 'Hello World';
end;

select dbo.PrintHelloWorld();

--2. Write a function which returns addition of two numbers.
create function AddTwoNumber(@num1 int , @num2 int)
returns int
as
begin
	return @num1 + @num2;
end;

select dbo.AddTwoNumber(2,222);

--3. Write a function to check whether the given number is ODD or EVEN.
create function ODDEVEN(@num1 int)
returns varchar(5)
as
begin
	if(@num1%2=0) return 'even'
	else return 'odd'
	return 'xyx'
end;

select dbo.ODDEVEN(1);

--4. Write a function which returns a table with details of a person whose first name starts with B.
alter function PersonB()
returns table 
as
	return (select * from EMP_MASTER where EmpName like 'B%')

select * from dbo.PersonB();

--5. Write a function which returns a table with unique first names from the person table.
create function Personunique()
returns table 
as
	return (select distinct(empname) from EMP_MASTER)

select * from dbo.Personunique();

--6. Write a function to print number from 1 to N. (Using while loop)
alter function Loop(@num int)
returns varchar(100)
as 
begin
	DECLARE  @ans varchar(100)='';
	DECLARE @i int=1;
	while(@i<=@num)
	BEGIN
		set @ans+=' '+CAST(@i as varchar)
		set @i+=1
	End
	Return @ans
end

select dbo.Loop(5);

--7. Write a function to find the factorial of a given integer.
create function facty(@num int)
returns int
as 
begin
	DECLARE @FACT int=1;
	DECLARE @i int=1;
	while(@i<=@num)
	BEGiN
		set @FACT *= @i;
		set @i += 1;
	END
	return @FACT
end

select dbo.facty(5);


--Part – B


--1. Write a function to compare two integers and return the comparison result. (Using Case statement)
create function CompareResult (@a int , @b int)
returns varchar(200)
as 
begin
	return case
	when @a>@b then 'num 1 is maximum number'
	when @a<@b then 'num 2 is maximum number'
	when @a=@b then 'num1=num2'
	end
end

select dbo.CompareResult(1,2)


--2. Write a function to print the sum of even numbers between 1 to 20.
alter function evenprint()
returns int
as 
begin
	DECLARE @a int=1;
	DECLARE @b int=20;
	DECLARE @sums int=0;
	while(@a<=@b)
	BEGIN
		if(@a%2 = 0)
		begin
		set @sums += @a;
		end
		set @a += 1;
	END
	return @sums
end

select dbo.evenprint();


--3. Write a function that checks if a given string is a palindrome
ALTER function PALINDROM(@str varchar)
returns varchar(20)
as
begin
return
	CASE
	WHEN @str = REVERSE(@str) THEN 'palindrome'
	else 'not palindrome'
	end
end

select PALINDROM('naman')

--Part – C


--1. Write a function to check whether a given number is prime or not.


--2. Write a function which accepts two parameters start date & end date, and returns a difference in days.


--3. Write a function which accepts two parameters year & month in integer and returns total days each year.


--4. Write a function which accepts departmentID as a parameter & returns a detail of the persons.


--5. Write a function that returns a table with details of all persons who joined after 1-1-1991.