CREATE TABLE PersonInfo (
    PersonID INT PRIMARY KEY,
    PersonName VARCHAR(100) NOT NULL,
    Salary DECIMAL(8,2) NOT NULL,
    JoiningDate DATETIME NULL,
    City VARCHAR(100) NOT NULL,
    Age INT NULL,
    BirthDate DATETIME NOT NULL
);

CREATE TABLE PersonLog (
    PLogID INT PRIMARY KEY IDENTITY(1,1),
    PersonID INT NOT NULL,
    PersonName VARCHAR(250) NOT NULL,
    Operation VARCHAR(50) NOT NULL,
    UpdateDate DATETIME NOT NULL
);


--Part – A


--1. Create a trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table to display a message “Record is Affected.”
CREATE TRIGGER IDU_TRIGGER
ON PERSONINFO
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    PRINT 'RECORD IS AFFECTED';
END

INSERT INTO PERSONINFO VALUES(101,'DRUVIL',5000,'2017-06-30','RAJKOT',18,'2007-08-21')
UPDATE PERSONINFO
SET PersonName='DHRUVIL'
WHERE PERSONNAME='DRUVIL'

SELECT * FROM PERSONINFO

--2. Create a trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table. For that, log all operations performed on the person table into PersonLog.
create TRIGGER LOG_TRIGGER_PERSONLOG_10
ON PERSONinfo
AFTER INSERT , UPDATE , DELETE
AS 
BEGIN
    INSERT INTO PERSONLOG(PersonID,PersonName,OPERATION,UPDATEDATE)
    SELECT PERSONID,PersonName,'INSERT',GETDATE() FROM INSERTED

    INSERT INTO PERSONLOG(PERSONID,PERSONNAME,OPERATION,UPDATEDATE)
    SELECT PERSONID,PersonName,'Update',GETDATE() FROM INSERTED
    WHERE EXISTS (SELECT 1 FROM DELETED WHERE INSERTED.PERSONID = DELETED.PERSONID)

    INSERT INTO PERSONLOG(PersonID,PersonName,OPERATION,UPDATEDATE)
    SELECT PERSONID,PersonName,'DELETE',GETDATE() FROM DELETED

END

INSERT INTO PERSONLOG (PersonName,OPERATION,UPDATEDATE) VALUES(101,'MEET','INSERT','2018-07-22');

INSERT INTO PERSONLOG VALUES(102,'rohannn','INSERT','2018-07-22');
UPDATE PERSONLOG SET PersonName='HET' WHERE PERSONNAME='MEET'

DELETE PERSONLOG WHERE PersonID='101'AND PersonID='102'

SELECT * FROM PERSONLOG


--3. Create an INSTEAD OF trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table. For that, log all operations performed on the person table into PersonLog.
CREATE TRIGGER LOG_TRIGGER_PERSONLOG_INSTEAD
ON PERSONLOG
INSTEAD OF INSERT , UPDATE , DELETE
AS 
BEGIN
    INSERT INTO PERSONLOG(PersonID,PersonName,OPERATION,UPDATEDATE)
    SELECT PERSONID,PERSONID,'INSERT',GETDATE() FROM INSERTED

    INSERT INTO PERSONLOG(PERSONID,PERSONNAME,OPERATION,UPDATEDATE)
    SELECT PERSONID,PERSONID,'INSERT',GETDATE() FROM INSERTED
    WHERE EXISTS (SELECT 1 FROM DELETED WHERE INSERTED.PERSONID = DELETED.PERSONID)

    INSERT INTO PERSONLOG(PersonID,PersonName,OPERATION,UPDATEDATE)
    SELECT PERSONID,PERSONID,'DELETE',GETDATE() FROM DELETED

END

--4. Create a trigger that fires on INSERT operation on the PersonInfo table to convert person name into uppercase whenever the record is inserted.
CREATE TRIGGER ONE_TRIGGER_PERSONINFO_UPPPER_
ON PERSONLOG
INSTEAD OF INSERT , UPDATE , DELETE
AS 
BEGIN
DECLARE @A VARCHAR(20)
    SELECT @A=UPPER(PERSONNAME) FROM INSERTED
    
    UPDATE PERSONINFO SET PERSONNAME=@A WHERE PERSONID=(SELECT PERSONID FROM INSERTED)
END

INSERT INTO PERSONINFO VALUES(101,'DRUVIL',5000,'2017-06-30','RAJKOT',18,'2007-08-21')
UPDATE PERSONINFO
SET PersonName='DHRUVIL'
WHERE PERSONNAME='DRUVIL'

SELECT * FROM PERSONINFO

--5. Create trigger that prevent duplicate entries of person name on PersonInfo table.


--6. Create trigger that prevent Age below 18 years.


--Part – B


--1. Create a trigger that fires on INSERT operation on person table, which calculates the age and update that age in Person table.


--2. Create a Trigger to Limit Salary Decrease by a 10%.


--Part – C


--1. Create Trigger to Automatically Update JoiningDate to Current Date on INSERT if JoiningDate is NULL during an INSERT.


--2. Create DELETE trigger on PersonLog table, when we delete any record of PersonLog table it prints ‘Record deleted successfully from PersonLog’.