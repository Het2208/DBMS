create table Customers_1(Customer_id  Int Primary Key , Customer_Name  Varchar (250) Not Null , Email Varchar (250) Unique ) 
create table Orders(Order_id Int Primary Key , Customer_id int , Order_date date Not Null ,	foreign key(Customer_id) REFERENCES Customers_1(Customer_id))

--Part – A


--1. Handle Divide by Zero Error and Print message like: Error occurs that is - Divide by zero error.
BEGIN TRY 
	DECLARE @N1 INT=10,@N2 INT
	SET @N2 = @N1/0
END TRY
BEGIN CATCH 
	PRINT 'Divide by zero error!!'
END CATCH

--2. Try to convert string to integer and handle the error using try…catch block.
BEGIN TRY
	DECLARE @STR VARCHAR(20)='STRING',@N INT
	SET @N=CAST(@STR AS INT)
END TRY 
BEGIN CATCH
	PRINT'ERROR IN CAST STRING->INT'
END CATCH

--3. Create a procedure that prints the sum of two numbers: 
--take both numbers as integer & handle exception with all error functions if any one enters string value in numbers otherwise print result.
ALTER PROC SUM_NUMBER
@N1 VARCHAR ,@N2 VARCHAR 
AS
BEGIN
	BEGIN TRY
	DECLARE @S VARCHAR(10)
	SET @S = CAST(@N1 AS INT)+CAST(@N2 AS INT)
	PRINT 'SUM = '+(@S
	END TRY 
	BEGIN CATCH
		PRINT 'STRING IS NOT ALLOWED'
	END CATCH
END

EXEC SUM_NUMBER '5','5'

--4. Handle a Primary Key Violation while inserting data into customers table and print the error 
--details such as the error message, error number, severity, and state.
BEGIN TRY
	INSERT INTO Customers_1 VALUES(1,'HET','HET@GAMIL.COM')
	INSERT INTO Customers_1 VALUES(2,'MEET','MEET@GAMIL.COM')
	INSERT INTO Customers_1 VALUES(1,'HET','HET@GAMIL.COM')
END TRY 
BEGIN CATCH
	PRINT 'ERROR MESSAGE :'+ERROR_MESSAGE()
	PRINT 'ERROR NUMBER :'+CAST(ERROR_NUMBER() AS VARCHAR)
	PRINT 'ERROR SEVERITY :'+CAST(ERROR_SEVERITY() AS VARCHAR)
	PRINT 'ERROR STATE :'+CAST(ERROR_STATE() AS VARCHAR)
END CATCH

--5. Throw custom exception using stored procedure which accepts Customer_id as input 
--& that throws Error like no Customer_id is available in database.
CREATE PROC SP_CUSTOMER_ID
@N INT
AS
BEGIN 
BEGIN TRY
	IF NOT EXISTS(SELECT 1 FROM Customers_1 WHERE Customer_id=@N)
		THROW 60000,'Customer_id IS NOT AVAILABLE IN Customers_1',1
	ELSE
	BEGIN
		PRINT 'CUSTOMER EXISTS'
	END
	END TRY

BEGIN CATCH
	PRINT ERROR_MESSAGE()
END CATCH
END

EXEC SP_CUSTOMER_ID 10


--Part – B


--1. Handle a Foreign Key Violation while inserting data into Orders table and print appropriate error message.
BEGIN TRY
	INSERT INTO Orders VALUES(1,1,'2022-10-22')
END TRY 
BEGIN CATCH
	PRINT 'ERROR :'+ERROR_MESSAGE()
END CATCH

--2. Throw custom exception that throws error if the data is invalid.
ALTER PROC THROW_IF_DATA
@N INT 
AS
BEGIN

BEGIN TRY
	IF(@N<0)
		THROW 50051,'NUMBER IS NEGATIVE!!',1
	ELSE
		PRINT 'VALID NUMBER!!'
END TRY 

BEGIN CATCH
	PRINT 'ERR0R : '+ERROR_MESSAGE()
END CATCH
END

EXEC THROW_IF_DATA -1

--3. Create a Procedure to Update Customer’s Email with Error Handling
CREATE PROC CUSTOMER_EMAIL_UPDATE
@N INT,@E VARCHAR(25)
AS
BEGIN
BEGIN TRY
	IF(@E LIKE '%@GMAIL.COM')
		UPDATE Customers_1 SET EMAIL=@E WHERE Customer_id=@N
	ELSE 
	 THROW 50021,'ERROR',1
END TRY 
BEGIN CATCH

END CATCH
END

--Part – C


--1. Create a procedure which prints the error message that “The Customer_id is already taken. Try another one”.
BEGIN TRY

END TRY 
BEGIN CATCH

END CATCH

--2. Handle Duplicate Email Insertion in Customers Table.
BEGIN TRY

END TRY 
BEGIN CATCH

END CATCH