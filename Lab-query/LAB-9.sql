--Implement Advanced level Joins


--Part – A:

select * from Author
select * from Publisher
select * from Book

--1. List all books with their authors.
select b.Title , a.Authorname from Author As a
join Book As b
on a.AuthorID = b.AuthorId

--2. List all books with their publishers.
select b.Title , p.publishername from Publisher As p
join Book As b
on p.PublisherID = b.PublisherID

--3. List all books with their authors and publishers.
select b.Title , a.Authorname , p.publishername from Author As a
join Book As b 
on a.AuthorID=b.AuthorId 
join publisher As p
on p.publisherID=b.PublisherID

--4. List all books published after 2010 with their authors and publisher and price.
select b.Title ,b.publicationyear , a.Authorname , p.publishername from Author As a
join Book As b 
on a.AuthorID=b.AuthorId 
join publisher As p
on p.publisherID=b.PublisherID
where publicationyear > 2010

--5. List all authors and the number of books they have written.
select a.Authorname , count(bookid) as Book_Count from Author As a
left join Book As b
on b.AuthorID = a.AuthorID
group by a.Authorname

--6. List all publishers and the total price of books they have published.
select p.publishername , SUM(b.price) as Total_books from Publisher As p
left join Book As b
on p.PublisherID = b.PublisherID
group by p.Publishername

--7. List authors who have not written any books.
select a.Authorname from Author As a
left join Book As b
on b.AuthorID = a.AuthorID
where b.bookID is null

--8. Display total number of Books and Average Price of every Author.
select a.authorname , COUNT(b.bookid) as Total_books , AVG(b.price) as AVERAGE_price from Author a
left join Book As b
on b.AuthorID = a.AuthorID
group by a.authorname

--9. lists each publisher along with the total number of books they have published, sorted from highest to lowest.
select p.publishername , COUNT(b.bookid) as Total_books from publisher As p
left join Book as b
on p.publisherid = b.publisherid
group by p.publishername
order by(Total_books) desc

--10. Display number of books published each year.
select count(b.bookid) as Total_books , b.publicationyear from book as b
group by publicationyear


--Part – (B):


--1. List the publishers whose total book prices exceed 500, ordered by the total price.
select p.publishername , SUM(b.price) as total_price from publisher p
join book as b
on p.publisherID=b.publisherID 
group by p.publishername 
having sum(b.price) > 500
order by (total_price) 


--2. List most expensive book for each author, sort it with the highest price.
select b.Title,(select a.authorname ,MAX(b.price) as 'total_price' from author a
join book as b
on a.authorID=b.authorID 
group by a.authorname 
order by max(price) desc)


--Part – (C): Create table as per following schema with proper validation and try to insert data which violate your validation.


--1.Emp_info(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_info(Did, Dname)
--City_info(Cid, Cname, Did))
--District(Did, Dname, Sid)
--State(Sid, Sname, Cid)
--Country(Cid, Cname)


--2. Insert 5 records in each table.


--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all employees.