DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Books_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
	
);


CREATE TABLE Customers(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);


DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders(
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Books_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);








SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;










--1) Retrieve all books in the "Fiction" genre:

SELECT *  FROM  books
where Genre= 'Fiction';

--2) Find books published after the year 1950:

SELECT * FROM books
where published_year>1950;

--3) List all the customers from the Canada:

SELECT * FROM customers
where country='Canada';

--4) Show orders placed in November 2023:

select * from Orders
where order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5) Retrieve the total stock of books available;

select sum(stock) as total_stock
from books;

--6) Find the details of the most expensive book:

select * from books
order by price DESC;



--7) Show all customers who orders who ordered more than 1 quantity of a book:

SELECT * FROM ORDERS
WHERE quantity>1;




--8) Retrieve all orders where the total amount exceeds $20:

select * from Orders 
where total_amount>20;


--9) List all the genres avaliable in the books table:
select DISTINCT  genre
FROM books;

--10) Find the book with the lowest stock:

SELECT * FROM books 
order by stock
limit 1;

--11) Calculate the total revenue generated from all orders;

select sum (total_amount) as total_revenue
from orders;

--12) Retrieve the total number of books sold for each genre:
select * from orders; 

select b.Genre, SUM (o.Quantity) AS total_Books_sold
from Orders o
JOIN Books b on o.book_id  =  b.books_id
GROUP BY b.Genre;

--13) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) AS Average_Price
FROM Books
WHERE Genre = 'Fantasy';


--14) List customers who have placed at least 2 orders:
SELECT O.customer_id, c.name, COUNT(o.Order_id) AS ORDER_COUNT
FROM orders o
JOIN customers c ON o.customer_id=C.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT (Order_id) >=2;


--15) Find the most frequently ordered book:
Select o.Book_id, b.title, COUNT (o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id = b.books_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;


--16) Show the top 3 most expensive books of 'Fantasy' Genre:
SELECT * FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;



--17) Retrieve the total quantity of the books sold by each author

SELECT b.author, SUM (o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b ON o.book_id = b. books_id
GROUP BY b. Author;


--18) list the cities where customers who spent over $30 are located

SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount > 30;



--19) Find the customer who spent the most on orders


SELECT c.customer_id, c.name, SUM (o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent Desc limit 1;
















