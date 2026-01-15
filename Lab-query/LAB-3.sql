SELECT * FROM STUDENT;

--Perform SQL queries for Like operator


--Part – (A):


--1. Display the name of students whose name starts with ‘k’.
select firstname from student 
where FirstName like 'k%';

--2. Display the name of students whose name consists of five characters.
select firstname from student 
where firstname like '_____';

--3. Retrieve the first name & last name of students whose city name ends with ‘a’ & contains six characters.
select firstname,lastname from student
where city like '_____a';

--4. Display all the students whose last name ends with ‘tel’.
select firstname from student 
where lastname like '%tel';

--5. Display all the students whose first name starts with ‘ha’ & ends with‘t’.
select firstname from student 
where firstname like 'ha%t'

--6. Display all the students whose first name starts with ‘k’ and third character is ‘y’.
select firstname from student
where firstname like 'k_y%'

--7. Display the name of students having no website and name consists of five characters.
select firstname from student 
where firstname like  '_____' and website is null;

--8. Display all the students whose last name consist of ‘jer’.
select firstname from student
where lastname like '%jer%';

--9. Display all the students whose city name starts with either ‘r’ or ‘b’.
select firstname from student 
where city like 'r%' or city like 'b%';

--10. Display all the name students having websites.
select firstname from student 
where website is not null;

--11. Display all the students whose name starts from alphabet A to H.
SELECT firstname 
FROM student 
WHERE firstname LIKE '[A-H]%' 


--12. Display all the students whose name’s second character is vowel.
SELECT firstname FROM student 
WHERE firstname LIKE '_[a,e,i,o,u]%' 

--13. Display the name of students having no website and name consists of minimum five characters.
select firstname from student 
where website is null AND firstname like '_____';

--14. Display all the students whose last name starts with ‘Pat’.
select firstname from student
where lastname like 'pat%';

--15. Display all the students whose city name does not starts with ‘b’.
select firstname from student
where city not like 'b%'; 

--16. Display all the students whose student ID ends with digit.
select firstname from student 
where stuid like '%[0-9]';

--17. Display all the students whose address does not contain any digit.
select firstname from student 
where address not like '%[0-9]%';

--18. Find students whose first name starts with 'B', last name ends with 'A', and their website contains either'math' or 'science'. Ensure that their city does not start with 'B'.
select firstname from student 
where firstname like 'B%' and  lastname like '%A' and (website  like '%math%' or website like '%science%') and city not like 'B%';

--19. Retrieve students who have 'Shah' in their last name and whose city ends with 'd'. Additionally, their website should be either null or contain 'com'.
select firstname from student 
where lastname like 'shah' and city like '%d' and (website like null or website like '%com%');  

--20. Select students whose first and second character is a vowel. Their city should start with 'R' and they must have a website containing '.com'.
select firstname from student 
where (firstname like '[a,e,i,o,u]%' and firstname like '_[a,e,i,o,u]%') and city like 'r%' and website like '%.com%';

--Part – (B):


--1. Display all the students whose name’s second character is vowel and of and start with H.
select firstname from student 
where firstname like '_[a,e,i,o,u]%' and firstname like 'H%';

--2. Display all the students whose last name does not ends with ‘a’.
select firstname,lastname from student
where lastname not like '%a';

--3. Display all the students whose first name starts with consonant.
select firstname from student 
where firstname not like '[a,e,i,o,u]%';

--4. Retrieve student details whose first name starts with 'K', last name ends with 'tel', and either their website contains 'tech' or they live in a city starting with 'R'.
select firstname,lastname,website,city from student
where firstname like 'K%' AND lastname like '%tel' AND (website like '%tech%' or city like 'R%');

--5. Retrieve students whose address contains a hyphen '-' and whose city starts with either 'R' or 'B'. They must have a website that ends with '.com' and their first name should not start with 'A'.
select * from student 
where Address like '%-%' AND (city like 'R%' or city like 'B%') AND website like '%.com' and firstname not like 'A%';

--Part – (C):


--1. Display all the students whose address contains single quote or double quote.
select * from student 
where address like '%''%' or address like '%""%'

SELECT *
FROM student
WHERE address LIKE '%''%' 
   OR address LIKE '%"%' ;

--2. Find students whose city does not contain the letter 'S' and their address contains either single or double quotes. Their last name should start with 'P' and they must have a website that contains 'on'.
SELECT *
FROM student
WHERE city NOT LIKE '%s%' 
  AND (address LIKE '%''%' OR address LIKE '%"%' )
  AND lastname LIKE 'P%' 
  AND website LIKE '%on%';