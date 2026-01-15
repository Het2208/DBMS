CREATE TABLE EmployeeDetails (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    ContactNo VARCHAR(100) NOT NULL,
    Department VARCHAR(100) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    JoiningDate DATETIME NULL,
    Bonus DECIMAL(10,2) DEFAULT 0.0
);

CREATE TABLE EmployeeLogs (
    LogID INT PRIMARY KEY IDENTITY(1,1),
    EmployeeID INT NOT NULL,
    EmployeeName VARCHAR(100) NOT NULL,
    ActionPerformed VARCHAR(100) NOT NULL,
    ActionDate DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Movies (
    MovieID INT PRIMARY KEY,
    MovieTitle VARCHAR(255) NOT NULL,
    ReleaseYear INT NOT NULL,
    Genre VARCHAR(100) NOT NULL,
    Rating DECIMAL(3,1) NOT NULL,
    Duration INT NOT NULL
);

CREATE TABLE MoviesLog (
    LogID INT PRIMARY KEY IDENTITY(1,1),
    MovieID INT NOT NULL,
    MovieTitle VARCHAR(255) NOT NULL,
    ActionPerformed VARCHAR(100) NOT NULL,
    ActionDate DATETIME NOT NULL DEFAULT GETDATE()
);

--[1] : After 
--Part – A


--1. Create a trigger that fires AFTER INSERT, UPDATE, and DELETE operations on the EmployeeDetails table to display the message "Employee record affected.”
alter Trigger IUD_EmployeeDetail
on EmployeeDetails
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    PRINT 'Employee Record Is Affected';
END

--2. Create a trigger that fires AFTER INSERT, UPDATE, and DELETE operations on the EmployeeDetails table to log all operations into the EmployeeLog table.
CREATE Trigger IDU_EmployeeLogs_2
on EmployeeDetails
after INSERT , DELETE , UPDATE
As
Begin

    INSERT INTO EmployeeLogs(EmployeeID,EmployeeName,ActionPerformed,ActionDate)
    SELECT EmployeeID,EmployeeName,'INSERT',GETDATE() FROM INSERTED

    INSERT INTO EmployeeLogs(EmployeeID,EmployeeName,ActionPerformed,ActionDate)
    SELECT EmployeeID,EmployeeName,'UPDATE',GETDATE() FROM INSERTED
    WHERE EXISTS (SELECT 1 FROM DELETED WHERE INSERTED.EmployeeID = DELETED.EmployeeID)

    INSERT INTO EmployeeLogs(EmployeeID,EmployeeName,ActionPerformed,ActionDate)
    SELECT EmployeeID,EmployeeName,'DELETE',GETDATE() FROM DELETED

End

SELECT * FROM EmployeeLogs
SELECT * FROM EmployeeDetails

INSERT INTO EmployeeDetails VALUES(104,'rohan','123456789','ec',30000,'2025-07-21',50)

--3. Create a trigger that fires AFTER INSERT to automatically calculate the joining bonus (10% of the salary) for new employees and update a bonus column in the EmployeeDetails table.
ALTER TRIGGER CAL_BONUS_EMPLOYEEDETAIL
ON EmployeeDetails
AFTER INSERT
AS
BEGIN
    
    UPDATE EmployeeDetails
    SET BONUS = SALARY*(0.1)
    WHERE EmployeeID=(SELECT EmployeeID FROM INSERTED)

END

INSERT INTO EmployeeDetails VALUES(108,'PREET','123456789','ec',70000,'2025-07-21',100)


--Part – B


--1. Create a trigger to ensure that the JoiningDate is automatically set to the current date if it is NULL.


--Part – C


--1. Create a trigger that ensure that ContactNo is valid during insert and update (ContactNo length is 10


--[2] : Insted of


--Part – A


--1. Create an INSTEAD OF trigger that fires on INSERT, UPDATE and DELETE operation on the Movies table. For that, log all operations performed on the Movies table into MoviesLog.
CREATE Trigger IDU_Movies
on Movies
INSTEAD OF INSERT , DELETE , UPDATE
As
Begin

    INSERT INTO MoviesLog(MovieID,MovieTitle,ActionPerformed,ActionDate)
    SELECT MovieID,MovieTitle,'INSERT',GETDATE() FROM INSERTED

    INSERT INTO MoviesLog(MovieID,MovieTitle,ActionPerformed,ActionDate)
    SELECT MovieID,MovieTitle,'UPDATE',GETDATE() FROM INSERTED
    WHERE EXISTS (SELECT 1 FROM DELETED WHERE INSERTED.MOVIEID = DELETED.MOVIEID)

    INSERT INTO MoviesLog(MovieID,MovieTitle,ActionPerformed,ActionDate)
    SELECT MovieID,MovieTitle,'DELETE',GETDATE() FROM DELETED

End

SELECT * FROM MoviesLog
SELECT * FROM Movies



--2. Create a trigger that only allows to insert movies for which Rating is greater than 5.5 .
CREATE TRIGGER RATINGGREATER
ON MOVIES
INSTEAD OF INSERT 
AS 
BEGIN
    DECLARE @R INT = (SELECT Rating FROM inserted)

    IF(@R > 5.5) 
    BEGIN 
        INSERT INTO MOVIES SELECT * FROM INSERTED 
    END
    ELSE
    BEGIN
       PRINT 'NOT VALID RATING , IT SHOULD >= 5.5'
    END 
END

INSERT INTO MOVIES VALUES(101,'ABC',2000,'ACT','5.2',2)
SELECT * FROM Movies

--3. Create trigger that prevent duplicate 'MovieTitle' of Movies table and log details of it in MoviesLog table.


--Part – B


--1. Create trigger that prevents to insert pre-release movies.


--Part – C


--1. Develop a trigger to ensure that the Duration of a movie cannot be updated to a value greater than 120 minutes (2 hours) to prevent unrealistic entries.

