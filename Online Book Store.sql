Drop Table if exists Books;
Create Table books(
		Book_ID Integer,
		Title Varchar(100),
		Author Varchar(100),
		Genre Varchar(50),
		Published_Year Smallint,
		Price Real,
		Stock integer
);
select * from books;

Drop table if exists customer;
create table customer(
		Customer_ID integer,
		Name varchar(50),
		Email varchar(100) unique,
		Phone bigint,
		City varchar(50),
		Country varchar(100)
);
select * from customer;

Alter table customer Add primary key (Customer_ID);
alter table books add primary key (Book_ID);

drop table if exists orders;
create table orders(
		Order_ID integer,
		Customer_ID integer References customer(Customer_ID),
		Book_ID integer References books(Book_ID),
		Order_Date Date,
		Quantity integer,
		Total_Amount real
);
select * from orders;

--Online Book Store
--Basic SQL Queries

--1. Retrive all Books in the "Fiction" genre.
Select * from books
where genre='Fiction';

--2.Find Books Published after the year 1950.
Select * from books
where published_year>1950;

--3.List all Customers from the Canada.
Select * from customer
where Country='Canada';

--4.Show orders placed in November 2023
Select * from orders
where order_date between '2023-11-01' and '2023-11-30';

--5.Retrive the Total Stock of books avalible.
Select Sum(Stock) as total_stock_of_books
from books;

--6.Find the details of the most expensive book
Select * from books
order by price desc
limit 1;

--7.Show all customers who ordered more than 1 quantity of a book.
Select c.customer_id, c.name,
	o.quantity
from customer c
join orders o
on c.customer_id=o.customer_id
where quantity>1;


--8.Retrive all orders where the total amount exceeds $20.

Select * from orders
where total_amount>20;

--9.List all genres Avalible in book tables.
Select distinct genre from books;

--10.Find the book with the lowest stock
Select title, author, stock from books
order by stock asc
limit 1;

--11.Calculate the total Revenue Genrated from all orders.
Select Sum(Total_amount) as Total_Revenue
from orders;


--Advance Queries.

--1.Retrive the total number of books sold for each genre.
Select b.genre, sum(o.quantity) as total_books_sold
from books b
join orders o on b.book_id=o.book_id
group by b.genre;

--2.Find the Average price of book in the Fantacy Genre.
Select avg(price) as Average_price_of_Fantacy
from books
where genre='Fantasy';

--3.List Customers who have placed at least 2 orders.
Select c.name, Count(o.order_id) as Total_number_of_orders
from customer c
join orders o
on c.customer_id=o.customer_id
group by c.customer_id, c.name
having count(o.order_id)>=2;

--4.Find the most frequently ordered book.
Select b.title, Count(o.book_id) as Most_Used_book
from books b
join orders o
on b.book_id=o.book_id
group by b.book_id, b.title
order by Most_Used_book desc
limit 1;

--5.Show the top 3 most Expensive books of fantasy genre.
Select Title, genre, price
from books
where genre='Fantasy'
order by price desc
limit 3;

--6.Retrive the total quantity of books sold by each author.
select b.author, sum(o.quantity) as Total_quantity_sold
from books b
join orders o
on b.book_id=o.book_id
group by b.author
order by total_quantity_sold desc;

--7.List the city where customers who spent over $30 are located.
Select distinct c.city
from customer c
join orders o
on c.customer_id=o.customer_id
where o.total_amount>30;

--8.Find the Customer who spent the most on orders.
Select c.customer_id, c.name, Sum(o.total_amount) as total_spent
from customer c
join orders o
on c.customer_id=o.customer_id
group by c.customer_id, c.name
order by total_spent desc
limit 1;


--9.Calculate the stock remaining after fullfilling all orders.
Select b.book_id, b.title, b.stock as initial_stock,
		b.stock-COALESCE(SUM(o.quantity),0) as remaining_stock
from books b
Left join orders o
on b.book_id=o.book_id
group by b.book_id, b.title, b.stock
order by b.book_id;



