
CREATE TABLE Products (
    Product_id INT PRIMARY KEY,
    Product_Name VARCHAR(250) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
CREATE TABLE NewProducts (
    Product_id INT PRIMARY KEY,
    Product_Name VARCHAR(250) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
CREATE TABLE Archive (
    Product_id INT PRIMARY KEY,
    Product_Name VARCHAR(250) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);

INSERT INTO NewProducts VALUES
(1, 'Smartphone', 35000),

(3, 'Headphones', 5500),
(4, 'Television', 85000),
(5, 'Gaming Console', 32000);

select * from Products
select * from NewProducts
--Part - A 
--1. Create a cursor Product_Cursor to fetch all the rows from a products table.
	declare @id int,@name varchar(20),@price decimal(10,2)
	declare Product_Cursor cursor for select Product_id,Product_Name,Price from Products;
	open Product_Cursor;
	fetch next from Product_Cursor into @id,@name,@price;

	while @@FETCH_STATUS=0
	begin 
		print 'ID: '+cast(@id as varchar)+',Name: '+@name+',Price: '+cast(@price as varchar);
		fetch next from Product_Cursor into @id,@name,@price;
	end
	close Product_Cursor;
	deallocate Product_Cursor;


--2. Create a cursor Product_Cursor_Fetch to fetch the records in form of ProductID_ProductName. 
--(Example: 1_Smartphone) 
	declare @id int,@name varchar(20)
	declare Product_Cursor_Fetch cursor for select Product_id,Product_Name from Products;
	open Product_Cursor_Fetch;
	fetch next from Product_Cursor_Fetch into @id,@name;

	while @@FETCH_STATUS=0
	begin 
		print +cast(@id as varchar)+'_'+@name;
		fetch next from Product_Cursor_Fetch into @id,@name;
	end
	close Product_Cursor_Fetch;
	deallocate Product_Cursor_Fetch;

--3. Create a Cursor to Find and Display Products Above Price 30,000. 
	declare @name varchar(20),@price decimal(10,2)
	declare Product_Cursor_Fetch cursor for select Product_Name,Price from Products where Price>30000;
	open Product_Cursor_Fetch;
	fetch next from Product_Cursor_Fetch into @name,@Price;

	while @@FETCH_STATUS=0
	begin 
		print 'Name: '+@name;
		fetch next from Product_Cursor_Fetch into @name,@Price;
	end
	close Product_Cursor_Fetch;
	deallocate Product_Cursor_Fetch;
--4. Create a cursor Product_CursorDelete that deletes all the data from the Products table. 
	declare @id int
	declare Product_CursorDelete cursor for select Product_id from Products;
	open Product_CursorDelete;
	fetch next from Product_CursorDelete into @id;

	while @@FETCH_STATUS=0
	begin 
		delete from Products where Product_id=@id;
		fetch next from Product_CursorDelete into @id;
	end
	close Product_CursorDelete;
	deallocate Product_CursorDelete;
--Part – B 
--1. Create a cursor Product_CursorUpdate that retrieves all the data from the products table and increases the 
--price by 10%.
	declare @id int,@name varchar(20),@price decimal(10,2)
	declare Product_CursorUpdate cursor for select Product_id,Product_Name,Price from Products;
	open Product_CursorUpdate;
	fetch next from Product_CursorUpdate into @id,@name,@price;

	while @@FETCH_STATUS=0
	begin 
		update Products set Price=@price+(@price*0.1) where Product_id=@id
		fetch next from Product_CursorUpdate into @id,@name,@price;
	end
	close Product_CursorUpdate;
	deallocate Product_CursorUpdate;
--2. Create a Cursor to Rounds the price of each product to the nearest whole number. 
	declare @id int,@name varchar(20),@price decimal(10,2)
	declare Product_CursorUpdate cursor for select Product_id,Product_Name,Price from Products;
	open Product_CursorUpdate;
	fetch next from Product_CursorUpdate into @id,@name,@price;

	while @@FETCH_STATUS=0
	begin 
		update Products set Price=ROUND(@price,0) where Product_id=@id
		fetch next from Product_CursorUpdate into @id,@name,@price;
	end
	close Product_CursorUpdate;
	deallocate Product_CursorUpdate;

--Part – C 
--1. Create a cursor to insert details of Products into the NewProducts table if the product is “Laptop” (Note: 
--Create NewProducts table first with same fields as Products table) 
	declare @id int,@name varchar(20),@price decimal(10,2)
	declare Product_CursorUpdate cursor for select Product_id,Product_Name,Price from Products where Product_Name='Laptop';
	open Product_CursorUpdate;
	fetch next from Product_CursorUpdate into @id,@name,@price;

	while @@FETCH_STATUS=0
	begin 
		insert into NewProducts values(@id,@name,@price)
		fetch next from Product_CursorUpdate into @id,@name,@price;
	end
	close Product_CursorUpdate;
	deallocate Product_CursorUpdate;

--2. Create a Cursor to Archive High-Price Products in a New Table (ArchivedProducts), Moves products with a 
--price above 50000 to an archive table, removing them from the original Products table.
declare @id int,@name varchar(20),@price decimal(10,2)
	declare Product_CursorUpdate cursor for select Product_id,Product_Name,Price from NewProducts where Price>50000;
	open Product_CursorUpdate;
	fetch next from Product_CursorUpdate into @id,@name,@price;

	while @@FETCH_STATUS=0
	begin 
		insert into Archive values(@id,@name,@price)
		delete from Products where Price>50000
		fetch next from Product_CursorUpdate into @id,@name,@price;
	end
	close Product_CursorUpdate;
	deallocate Product_CursorUpdate;

select * from Products
select * from Archive