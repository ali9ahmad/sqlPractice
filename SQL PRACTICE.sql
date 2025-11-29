
--CREATE  DATABASE PRACTICE_IS_PART_OF_LEARNING

--USE PRACTICE_IS_PART_OF_LEARNING

--FIRST, CREATING NEEDED TABLES

CREATE TABLE Authors (
	AuthorID INT PRIMARY KEY,
	FirstName VARCHAR(50),
	LastName VARCHAR(50),
	Country VARCHAR(50)
)

--SECOND TABLE TO PRACTICE JOINNING COMMANDS

CREATE TABLE Books (
	BookID INT PRIMARY KEY,
	Title VARCHAR(50),
	PublicationYear INT,
	Genre VARCHAR(50),
	AuthorID INT,
	FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorID)
)

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    BookID INT,
    Price DECIMAL(10, 2),
    SoldCopies INT,
    SaleDate DATETIME,
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);


CREATE TABLE ReturnedBooks (
    ReturnID INT PRIMARY KEY,
    SaleID INT,
    ReturnDate DATETIME,
    Condition VARCHAR(50),
    RefundAmount DECIMAL(10, 2),
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID)
);
--NOW WE ADD DATA TO CREATED TABLES

INSERT INTO Authors (AuthorID, FirstName, LastName, Country) VALUES

(52, 'Otkir', 'Hoshimov', 'Daftar Xoshiasidagi bitiklar'),
(1, 'George', 'Orwell', 'United Kingdom'),
(2, 'Harper', 'Lee', 'United States'),
(3, 'J.K.', 'Rowling', 'United Kingdom'),
(4, 'Stephen', 'King', 'United States'),
(5, 'Mark', 'Twain', 'United States'),
(6, 'Jane', 'Austen', 'United Kingdom'),
(7, 'F. Scott', 'Fitzgerald', 'United States'),
(8, 'Agatha', 'Christie', 'United Kingdom'),
(9, 'Ernest', 'Hemingway', 'United States'),
(10, 'Leo', 'Tolstoy', 'Russia'),
(11, 'H.G.', 'Wells', 'United Kingdom'),
(12, 'Ray', 'Bradbury', 'United States'),
(13, 'Gabriel', 'Garcia Marquez', 'Colombia'),
(14, 'Charles', 'Dickens', 'United Kingdom'),
(15, 'Oscar', 'Wilde', 'United Kingdom'),
(16, 'Paulo', 'Coelho', 'Brazil'),
(17, 'Haruki', 'Murakami', 'Japan'),
(18, 'J.D.', 'Salinger', 'United States'),
(19, 'John', 'Grisham', 'United States'),
(20, 'Margaret', 'Atwood', 'Canada'),
(21, 'Dan', 'Brown', 'United States'),
(22, 'C.S.', 'Lewis', 'United Kingdom'),
(23, 'Jhumpa', 'Lahiri', 'United States'),
(24, 'Chuck', 'Palahniuk', 'United States'),
(25, 'Nicholas', 'Sparks', 'United States'),
(26, 'Thomas', 'Hardy', 'United Kingdom'),
(27, 'Virginia', 'Woolf', 'United Kingdom'),
(28, 'Kurt', 'Vonnegut', 'United States'),
(29, 'Toni', 'Morrison', 'United States'),
(30, 'E. L.', 'James', 'United Kingdom'),
(31, 'Samantha', 'Shannon', 'United Kingdom'),
(32, 'Anne', 'Rice', 'United States'),
(33, 'Jodi', 'Picoult', 'United States'),
(34, 'Cecelia', 'Ahern', 'Ireland'),
(35, 'David', 'Mitchell', 'United Kingdom'),
(36, 'Zadie', 'Smith', 'United Kingdom'),
(37, 'George', 'Eliot', 'United Kingdom'),
(38, 'Ruth', 'Ozeki', 'Canada'),
(39, 'Chimamanda', 'Ngozi Adichie', 'Nigeria'),
(40, 'Scott', 'Turow', 'United States'),
(41, 'David', 'Baldacci', 'United States'),
(42, 'Colson', 'Whitehead', 'United States'),
(43, 'Alice', 'Walker', 'United States'),
(44, 'Liane', 'Moriarty', 'Australia'),
(45, 'Neil', 'Gaiman', 'United Kingdom'),
(46, 'Patricia', 'Highsmith', 'United States'),
(47, 'Carmen', 'Maria Machado', 'United States'),
(48, 'Sophie', 'Kinsella', 'United Kingdom'),
(49, 'Gillian', 'Flynn', 'United States'),
(50, 'Lev', 'Grossman', 'United States');

--ENTERING DATA TO SECOND TABLE

INSERT INTO Books (BookID, Title, PublicationYear, Genre, AuthorID) VALUES
(258, 'yoq kitob', 2500, 'Adabiyot', 52),

(52, 'Ikki Eshik Orasi', 1949, 'Adabiyot', 52),
(1, '1984', 1949, 'Dystopian', 1),
(2, 'To Kill a Mockingbird', 1960, 'Fiction', 2),
(3, 'Harry Potter and the Philosophers Stone', 1997, 'Fantasy', 3),
(4, 'The Shining', 1977, 'Horror', 4),
(5, 'Adventures of Huckleberry Finn', 1884, 'Fiction', 5),
(6, 'Pride and Prejudice', 1813, 'Romance', 6),
(7, 'The Great Gatsby', 1925, 'Fiction', 7),
(8, 'Murder on the Orient Express', 1934, 'Mystery', 8),
(9, 'The Old Man and the Sea', 1952, 'Literature', 9),
(10, 'War and Peace', 1869, 'Historical', 10),
(11, 'The Time Machine', 1895, 'Science Fiction', 11),
(12, 'Fahrenheit 451', 1953, 'Dystopian', 12),
(13, 'One Hundred Years of Solitude', 1967, 'Literature', 13),
(14, 'A Tale of Two Cities', 1859, 'Historical', 14),
(15, 'The Picture of Dorian Gray', 1890, 'Fiction', 15),
(16, 'The Alchemist', 1988, 'Philosophical', 16),
(17, 'Norwegian Wood', 1987, 'Literature', 17),
(18, 'The Catcher in the Rye', 1951, 'Fiction', 18),
(19, 'The Firm', 1991, 'Thriller', 19),
(20, 'The Handmaids Tale', 1985, 'Dystopian', 20),
(21, 'Inferno', 2013, 'Thriller', 21),
(22, 'The Chronicles of Narnia', 1950, 'Fantasy', 22),
(23, 'Interpreter of Maladies', 1999, 'Fiction', 23),
(24, 'Fight Club', 1996, 'Fiction', 24),
(25, 'The Notebook', 1996, 'Romance', 25),
(26, 'Tess of the Urbervilles', 1891, 'Fiction', 26),
(27, 'Mrs. Dalloway', 1925, 'Literature', 27),
(28, 'Slaughterhouse-Five', 1969, 'Science Fiction', 28),
(29, 'Beloved', 1987, 'Fiction', 29),
(30, 'Fifty Shades of Grey', 2011, 'Romance', 30),
(31, 'The Priory of the Orange Tree', 2019, 'Fantasy', 31),
(32, 'Interview with the Vampire', 1976, 'Horror', 32),
(33, 'My Sisters Keeper', 2003, 'Drama', 33),
(34, 'P.S. I Love You', 2004, 'Romance', 34),
(35, 'Cloud Atlas', 2004, 'Science Fiction', 35),
(36, 'White Teeth', 2000, 'Literature', 36),
(37, 'Middlemarch', 1871, 'Fiction', 37),
(38, 'A Tale for the Time Being', 2013, 'Literature', 38),
(39, 'Americanah', 2013, 'Fiction', 39),
(40, 'Presumed Innocent', 1987, 'Legal Thriller', 40),
(41, 'Absolute Power', 1996, 'Thriller', 41),
(42, 'The Underground Railroad', 2016, 'Fiction', 42),
(43, 'The Color Purple', 1982, 'Fiction', 43),
(44, 'Big Little Lies', 2014, 'Drama', 44),
(45, 'American Gods', 2001, 'Fantasy', 45),
(46, 'Strangers on a Train', 1950, 'Thriller', 46),
(47, 'Her Body and Other Parties', 2017, 'Fiction', 47),
(48, 'Can You Keep a Secret?', 2003, 'Romance', 48),
(49, 'Gone Girl', 2012, 'Mystery', 49),
(50, 'The Goldfinch', 2013, 'Fiction', 50);


INSERT INTO Sales (SaleID, BookID, Price, SoldCopies, SaleDate) VALUES
(51, 52, 10, 0, NULL),
(1, 1, 15.99, 100, '2023-10-01'),
(2, 2, 22.99, 120, '2023-10-03'),
(3, 3, 29.99, 150, '2023-10-05'),
(4, 4, 19.99, 90, '2023-10-07'),
(5, 5, 12.99, 80, '2023-10-09'),
(6, 6, 24.99, 110, '2023-10-11'),
(7, 7, 10.99, 200, '2023-10-13'),
(8, 8, 12.49, 50, '2023-10-15'),
(9, 9, 15.49, 75, '2023-10-17'),
(10, 10, 25.00, 60, '2023-10-19'),
(11, 11, 18.50, 95, '2023-10-21'),
(12, 12, 13.99, 130, '2023-10-23'),
(13, 13, 17.25, 140, '2023-10-25'),
(14, 14, 21.75, 85, '2023-10-27'),
(15, 15, 16.49, 70, '2023-10-29'),
(16, 16, 20.99, 65, '2023-10-31'),
(17, 17, 14.99, 130, '2023-11-02'),
(18, 18, 29.99, 45, '2023-11-04'),
(19, 19, 27.50, 120, '2023-11-06'),
(20, 20, 22.50, 160, '2023-11-08'),
(21, 21, 11.99, 130, '2023-11-10'),
(22, 22, 29.99, 55, '2023-11-12'),
(23, 23, 15.00, 100, '2023-11-14'),
(24, 24, 10.00, 140, '2023-11-16'),
(25, 25, 19.99, 75, '2023-11-18'),
(26, 26, 13.50, 90, '2023-11-20'),
(27, 27, 11.50, 80, '2023-11-22'),
(28, 28, 22.25, 150, '2023-11-24'),
(29, 29, 12.00, 60, '2023-11-26'),
(30, 30, 25.99, 50, '2023-11-28'),
(31, 31, 18.00, 95, '2023-11-30'),
(32, 32, 23.99, 110, '2023-12-02'),
(33, 33, 16.75, 120, '2023-12-04'),
(34, 34, 9.99, 130, '2023-12-06'),
(35, 35, 20.00, 85, '2023-12-08'),
(36, 36, 14.75, 80, '2023-12-10'),
(37, 37, 11.25, 90, '2023-12-12'),
(38, 38, 15.99, 70, '2023-12-14'),
(39, 39, 19.50, 60, '2023-12-16'),
(40, 40, 24.95, 50, '2023-12-18'),
(41, 41, 10.50, 100, '2023-12-20'),
(42, 42, 19.89, 65, '2023-12-22'),
(43, 43, 8.99, 170, '2023-12-24'),
(44, 44, 22.50, 120, '2023-12-26'),
(45, 45, 27.00, 75, '2023-12-28'),
(46, 46, 17.99, 80, '2023-12-30'),
(47, 47, 14.25, 90, '2023-01-01'),
(48, 48, 12.50, 130, '2023-01-03'),
(49, 49, 21.00, 65, '2023-01-05'),
(50, 50, 15.49, 100, '2023-01-07');

INSERT INTO Sales (SaleID, BookID, Price, SoldCopies, SaleDate) VALUES
(55, 1, 14.99, 60, '2023-01-10'),
(56, 2, 23.49, 90, '2023-01-12'),
(57, 3, 28.99, 120, '2023-01-14'),
(58, 4, 20.99, 45, '2023-01-16'),
(59, 5, 13.49, 75, '2023-01-18'),
(60, 6, 25.50, 130, '2023-01-20'),
(61, 7, 11.49, 85, '2023-01-22'),
(62, 8, 13.99, 55, '2023-01-24'),
(63, 9, 16.99, 90, '2023-01-26'),
(64, 10, 26.99, 70, '2023-01-28'),
(65, 11, 19.00, 50, '2023-01-30'),
(66, 12, 15.75, 160, '2023-02-01'),
(67, 13, 17.50, 55, '2023-02-03'),
(68, 14, 22.25, 100, '2023-02-05'),
(69, 15, 18.75, 130, '2023-02-07'),
(70, 16, 21.25, 70, '2023-02-09'),
(71, 17, 13.99, 110, '2023-02-11'),
(72, 18, 32.00, 45, '2023-02-13'),
(73, 19, 26.50, 90, '2023-02-15'),
(74, 20, 24.99, 55, '2023-02-17'),
(75, 21, 10.00, 130, '2023-02-19'),
(76, 22, 27.99, 65, '2023-02-21'),
(77, 23, 19.49, 120, '2023-02-23'),
(78, 24, 11.00, 140, '2023-02-25'),
(79, 25, 20.00, 75, '2023-02-27'),
(80, 26, 12.75, 50, '2023-03-01'),
(81, 27, 15.00, 80, '2023-03-03'),
(82, 28, 23.75, 150, '2023-03-05'),
(83, 29, 13.50, 60, '2023-03-07'),
(84, 30, 27.00, 90, '2023-03-09'),
(85, 31, 19.99, 95, '2023-03-11'),
(86, 32, 29.99, 110, '2023-03-13'),
(87, 33, 18.25, 120, '2023-03-15'),
(88, 34, 12.50, 130, '2023-03-17'),
(89, 35, 23.00, 60, '2023-03-19'),
(90, 36, 17.00, 70, '2023-03-21'),
(91, 37, 14.00, 90, '2023-03-23'),
(92, 38, 16.25, 140, '2023-03-25'),
(93, 39, 22.75, 75, '2023-03-27'),
(94, 40, 21.50, 80, '2023-03-29'),
(95, 41, 11.99, 85, '2023-03-31'),
(96, 42, 20.25, 130, '2023-04-02'),
(97, 43, 15.99, 170, '2023-04-04'),
(98, 44, 24.75, 120, '2023-04-06'),
(99, 45, 30.00, 75, '2023-04-08'),
(100, 46, 16.85, 80, '2023-04-10'),
(101, 47, 13.99, 90, '2023-04-12'),
(102, 48, 22.00, 130, '2023-04-14'),
(103, 49, 20.50, 65, '2023-04-16'),
(104, 50, 14.00, 100, '2023-04-18');

INSERT INTO ReturnedBooks (ReturnID, SaleID, ReturnDate, Condition, RefundAmount) VALUES
(1, 1, '2023-10-10', 'New', 10.99),
(2, 4, '2023-10-15', 'Used', 15.00),
(3, 8, '2023-10-20', 'Damaged', 8.00),
(4, 10, '2023-10-25', 'New', 25.00),
(5, 12, '2023-10-30', 'Used', 13.00);

--AND NOW IT IS TIME TO REPEAT MOST OF THE COMMANDS

SELECT * FROM Authors

--1 FIND DUPLICATE RECORDS IN A TABLE

SELECT FirstName, LastName, COUNT(*) AS REPEATED_DATA
FROM Authors
GROUP BY FirstName, LastName
HAVING COUNT(*) > 1;

SELECT FirstName, LastName, count(*) as Repeated_dat
FROM Authors
GROUP BY FirstName, LastName
HAVING COUNT(*) > 1

--2 RETRIEVE THE SECOND HIGHEST SOLD BOOKS FROM EMPLOEE TABLE

SELECT * FROM Sales

SELECT MAX(Price * SoldCopies) as SecondHighestSale
FROM Sales
WHERE Price * SoldCopies < (
SELECT MAX(Price * SoldCopies)
FROM Sales
); 

SELECT MAX(Price * SoldCopies) as SecondHighestSale
FROM Sales
WHERE Price * SoldCopies < (
SELECT MAX(Price * SoldCopies)
FROM Sales
);

SELECT b.BookID, title, Price * SoldCopies as Revenue
FROM Sales s
JOIN Books b on b.BookID = s.BookID

--3 FIND THE BOOK WITHOUT SALES

select * from Books

SELECT b.*
FROM Books b
LEFT JOIN Sales s
ON b.BookID = s.BookID
WHERE s.SoldCopies = 0

SELECT b.Title
FROM Books b
LEFT JOIN Sales s
ON b.BookID = s.BookID
WHERE s.SoldCopies = 0
--WHERE s.SoldCopies IS NULL

--4 Calculate Total Income from the Books

select * from Sales;

SELECT BookID,
SUM(Price * SoldCopies) as total_revenue
FROM Sales
GROUP BY BookID

SELECT  BookID,
SUM(Price * SoldCopies) as Total_Revenue
FROM  Sales
GROUP BY  BookID
HAVING BookID > 40
--HAVING Total_Revenue > 1000

--5 GET THE TOP 3 MOST SOLD BOOKS

SELECT TOP (3) BookID, SUM(Price * SoldCopies) AS total_revenue
FROM Sales
GROUP BY BookID
ORDER BY total_revenue DESC

SELECT TOP 3 BookID, SUM(Price * SoldCopies) AS total_revenue
FROM Sales
GROUP BY BookID
ORDER BY total_revenue DESC

--6 SALES WITH NO RETURN AND WITH RETURN

SELECT b.title
FROM Books b
JOIN Sales s 
ON s.BookID = b.BookID
WHERE s.SaleID IN (
SELECT SaleID 
FROM ReturnedBooks
)

SELECT b.title
FROM Books b
JOIN Sales s
ON s.BookID = b.BookID 
WHERE s.SaleID NOT IN (
SELECT SaleID
FROM ReturnedBooks
)

--7 SHOW THE COUNT OF SALES PER BOOK

SELECT BookID,
COUNT(*) AS ORDER_COUNT
FROM Sales
GROUP BY BookID

SELECT BookID,
COUNT(*) as SaleCount
FROM Sales
GROUP BY BookID

--CHECK THE SALES MADE ON


SELECT BookID, YEAR(SaleDate)
FROM Sales
WHERE YEAR(SaleDate) = 2023

select bookID, YEAR(SaleDate)
from Sales
where year(SaleDate) = 2023

--9 calculate average price per book

SELECT * FROM Sales

Select BookID,
AVG(Price)
From sales
Group by bookid

Select bookID, AVG(Price) as avg_price
From Sales
Group by BookID


--10 Get the lates sale by each book

select bookId,
--saledate
MAX(SaleDate) as LatestOrder
from sales
group by bookID

Select BookID,
MAX(SaleDate) as LatestOrder
From Sales
Group by BookID

--11 find the book that was never sold

select bookID 
From Books
where bookID NOt In(
select bookID
from sales
)

select bookID
from books
where BookID not in (
select BookID
from sales
)

--12 find the most sold book

select * from sales

select top 1 bookID,
sum(SoldCopies) as total_sales
from sales
group by bookID
order by total_sales DESC

select top 1 bookID,
sum(soldcopies) as total_sales
from sales
group by  bookID
order by total_sales Desc

--13 get the total sales and revenye by books

select bookID,
sum(price * soldcopies) as total_revenue,
sum(soldcopies) as Order_count
from sales
group by bookID
order by bookID


select bookID,
sum(price * soldcopies) as total_revenue,
sum(soldcopies) as order_count
from sales
group by bookID
order by BookID

--14 how many books were sold more than 20 copies

select COUNT(*) AS TOTAL_BOOKS_SOLD_MORE_THAN_100_COPIES
FROM (
	SELECT bookID
	from sales
	where soldCopies > 20
) AS SUBQUERY

select count(*) sold_books_count
from (
	select bookID
	from sales
	where soldcopies > 10
) as sq

--select * from sales

--SELECT bookID
--from sales
--where soldCopies > 20

--retrieve books with sales above the average sale value

select sum(price * soldcopies )as total_revenue
from sales

select avg(price * soldcopies )as total_revenue
from sales

select bookID, price * soldcopies as total_revenue 
from sales
where price * soldcopies > (
	select avg(price * soldcopies)
	from sales
)

select bookID, 
		price * soldcopies as total_revenue
from sales
where price * soldcopies > (
	select avg(price * soldcopies)
	from sales
)

-- 16 find all books sold on weekends

select * from sales

select *, DATENAME(weekday, saleDate)
from sales
where DATENAME(weekday, saleDate) in ('Saturday', 'Sunday')

select *, DATENAME(weekday, saledate)
from sales
where DATENAME(weekday, saledate) IN ('Saturday','Sunday')


-- 17 find the books that brought revenue between 1000 and 1500

select top 15 *, price * soldcopies as total_revenue
from sales
where price * soldcopies  between 1000 and 1500
order by price * soldcopies  desc

select bookID, price, soldcopies, price * soldcopies as total_revenue
from sales
where price * soldcopies 
between 1000
and 1500


-- 18 get weekly sales monthly and soldcopies

select 
format(saledate, 'yyyy-MM') as month,
sum(price * soldcopies) as total_revenue,
count(saleID) as sales_count
from sales
group by format(saledate, 'yyyy-MM')
HAVING format(saledate, 'yyyy-MM') is not null

select 
format(saledate, 'MMMM') as month,
sum(price * soldcopies) as total_revenue,
count(saleID) as sales_count
from sales
group by format(saledate, 'MMMM')
having format(saledate, 'MMMM') is not null
order by sales_count desc

-- 19 rank the books by sales with each category

select * from books
select * from sales;

SELECT 
    b.BookID,
    SUM(s.Price * s.SoldCopies) AS Total_Sales,
    RANK() OVER (ORDER BY SUM(s.Price * s.SoldCopies) ASC) AS Sales_Rank
FROM 
    Books b
JOIN 
    Sales s ON b.BookID = s.BookID
GROUP BY 
    b.BookID;


select 
b.bookID,
sum(s.price * s.soldcopies),
rank() over (order by sum(s.price * s.soldcopies) desc) as sales_rank
from books b
join sales s
on s.bookID = b.bookID
group by b.bookID

-- 20 find books that was sold once month

select bookID
from sales
where year(saleDate) = 2023
group by bookID
having count(distinct format(saledate, 'yyyy-mm')) = 1

select bookID
from sales
where year(saledate) = 2023
group by bookID
having count(distinct format(saledate, 'yyyy-mm')) = 1

--21 find moving sum sales for the last 3 days

select saleId, sum(price * soldcopies) from sales group by saleID

select saleID,
sum(price * soldcopies) over (order by saledate rows between 2 preceding and current row) as moving_SUM
from sales

select saleID,
sum(price * soldCopies) over (order by saledate rows between 2 preceding and current row) as moving_sum
from sales


--22 find the first and last sales for each book

select bookID,
min(saledate) as first_sale,
max(saledate) as last_sale
from sales
group by bookID


select bookID,
MIN(SaleDate) as first_Sale,
MAX(SaleDate) as Last_Sale
from sales
group by bookID

--23 show percent of total sales

with total_sales as (
	select 
	sum(price * soldcopies) as total_sales
	from sales
)

Select s.saleID,
sum(s.price * s.soldcopies) as total_sales,
sum(s.price * s.soldcopies) * 100 / t.total_sales as sales_percent
from sales s
cross join total_sales t
group by s.saleID, t.total_sales

with totalSales as(
	select 
	sum(price * soldcopies) as TotalSalesAmount
	from sales
)

select format(s.saleDate, 'MMMM'),
sum(s.price * s.soldcopies) as total_revenue,
sum(s.price * s.soldcopies) * 100 / t.TotalSalesAmount as SalesPercentage
from sales s
cross join totalSales t
group by format(s.saleDate, 'MMMM'), t.TotalSalesAmount
having format(s.saleDate, 'MMMM') is not null


--24 
with cte as (
select bookID, saleDate,
lag(saleDate) over (partition by bookID order by saleDate) as prev_sale_date
from sales
)

select bookID, saleDate, prev_sale_date
from cte
where DATEDIFF(day, prev_sale_date, SaleDate) = 1

-- 25 find the unsold books for the last 6 month

select bookID, SaleDate
from sales
group by bookID, SaleDate
having max(saleDate) < DATEADD(month, -6, '2024-01-10')

--26 CALCULATE CUMULATIVE SALES BY DAY

select saleDate,
sum(price * soldcopies) over (order by saledate) as cumulative_sales
from sales

select saledate,
sum(price * soldcopies) over (order by saleDate) as runnig_sales
from sales

--27 find the tops sold book

select bookID,
avg(price * SoldCopies) as avg_sales
from sales
group by bookID
order by avg_sales desc


select bookID,
avg(price * soldCopies) as avg_sales
from sales
group by bookID
order by avg_sales desc

--28 find the book that was sold more than average sales

with avg_sales as (
	select bookID, 
	sum(soldcopies) as salesCount
	from sales
	group by bookID
)

select * from avg_sales
where salesCount > (
	select 
	avg(soldcopies) from sales
)

with CTE AS (
	SELECT bookID,
	SUM(SoldCopies) AS AVG_SALES
	FROM sales
	group by bookID
)

select *
from cte
where AVG_SALES > (
	select 
	avg(soldcopies)
	from sales
)

--29 find the revenue from first_time sold books

with firsttime as (
	select bookID,
	MIN(saleDate) as firsttimeOrder
	from sales
	group by BookID
)

select 
sum(s.price * s.soldcopies) as first_revenue
from sales s
join firsttime f
on f.bookID = s.bookid
where s.SaleDate = f.firsttimeOrder

with firstSaleDate as(
select bookID,
min(saleDate) as fistSaleDate
from sales
group by BookID
)

select 
s.bookID,
sum(s.price * s.Soldcopies) as firstTimeRevenue
from sales s
join firstSaleDate f
on f.bookId = s.BookID
where f.fistSaleDate = s.saledate
group by s.bookID

--30 find percentage of books for each genre

select 
genre,
count(genre) as genre_count,
count(genre) * 100 / (select count(*) from books) as pct 
from books
group by Genre

select genre,
count(*) as genre_count,
CONCAT(count(*) * 100 / (select count(*) from books), '%') as prc
from books
group by genre


--31 retrive the max sales within each genre

select b.genre,
max(s.price * s.soldcopies) - min(s.price * s.soldcopies) as sales_diff
from books b
join sales s
on s.bookID = b.bookID
group by b.genre

select b.genre,
max(s.price * s.soldcopies) - MIN(s.price * s.soldcopies) as sales_diff
from books b
join sales s
on s.bookID = b.bookID
group by b.genre

--32 find the book that brings 80% off sales 
with sales_cte as(
	select bookID, sum(price * soldcopies) as revenue
	from sales
	group by bookID
),
total_revenue as (
select 
	sum(revenue) as total_revenue 
	from sales_cte
)

select sc.bookID, sc.revenue,
SUM(sc.revenue) over (order by s.revenue desc rows between unbounded preceding and current row) as running_total
from sales_cte sc, total_revenue t
where sum(sc.revenue) over (order by sc.revenue desc rows between unbounded preceding and current row) <= t.total_revenue * 0.8


--did not work bcoz Msg 4108, Level 15, State 1, Line 813
--Windowed functions can only appear in the SELECT or ORDER BY clauses. 

--33 calculate average time between two sales for each book

with cte as(
	select bookID, saleDate,
	LAG(saledate) over (partition by bookID order by saleDate) as prev_date
	from sales
)

select bookID, avg(datediff(day, prev_date, saleDate)) as avg_gap_days 
from cte
where prev_date is not null
group by bookID

--34 show the last sale for each book along with sale amount

with ranked_sales as (
	select bookID, saleID, saleDate,
	sum(price * soldcopies) as total_amount,
	ROW_NUMBER() over (partition by bookID order by saleDate desc) as rn 
	from sales
	group by bookID, saleID,saleDate
)

select bookID, saleID, total_amount
from ranked_sales
where rn = 1

--35 calculate yoy growth in revenue

select format(saledate, 'yyyy') as year,
sum(price * soldcopies) as revenue,
sum(price * soldcopies) - LAG(sum(price * soldcopies)) over (order by format(saledate, 'yyyy')) as yoy_growth
from sales
group by format(saledate, 'yyyy')

--36 find the books that sales is higher than hisotrical 90th purcahse

with ranked_sales as (
	select bookID, saleID, sum(price * soldcopies) as total_amount,
	ntile(10) over (partition by bookID order by sum(price * soldcopies)) as decile
	from sales
	group by bookID, saleID
)

select bookID, saleID, total_amount
from ranked_sales
where decile = 10

--37 retrive longest gap between sales for each book

with cte as (
	select bookID, saledate,
	lag(saledate) over (partition by bookID order by saledate) as prev_sale
	from sales
)	

select bookID, MAX(DATEDIFF(day, prev_sale, saledate)) as max_gap
from cte
where prev_sale is not null
group by bookID


-- 38 identify books with sale below 10th percentile

with cte as (
 select bookID, sum(price * soldcopies) as total_sales
 from sales
 group by bookID
)

select bookID, total_sales
from cte
where total_sales < (
select PERCENTILE_CONT(0.1) 
within group (order by sum(price * soldcopies)) from cte
)

--did not fully work still workign on it