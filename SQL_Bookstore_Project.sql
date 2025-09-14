--Create Database
Create Database OnlineBookstore


DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Import Data into Books Table
COPY books (Book_ID,	Title, Author,	Genre,	Published_Year,	Price,	Stock)
FROM '‪C:\Users\RUSTUM KHAN\Downloads\All Excel Practice Files\Books.csv'
DELIMITER ','
csv header;

-- Import Data into Customers Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM '‪C:\Users\RUSTUM KHAN\Downloads\All Excel Practice Files\Books.csv' 
CSV HEADER;
--
-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM '‪C:\Users\RUSTUM KHAN\Downloads\All Excel Practice Files\Orders.csv' 
CSV HEADER;

-- 1) Retrieve all books in the "Fiction" genre:
SELECT * FROM Books 
WHERE genre='Fiction';

-- Basic Question
-- Find books published after the year 1950:
SELECT * FROM Books 
WHERE published_year>1950;

-- 3) List all customers from the Canada:
SELECT * FROM Customers 
WHERE country= 'Canada';

---- 4) Show orders placed in November 2023:
SELECT * FROM Orders 
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(stock) AS Total_Stock 
FROM Books;

---- 6) Find the details of the most expensive book:
SELECT * FROM Books 
ORDER BY  price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE Quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders 
WHERE total_amount>20;

---- 9) List all genres available in the Books table:
SELECT DISTINCT genre 
FROM Books;

---- 10) Find the book with the lowest stock:
SELECT * FROM Books 
ORDER BY stock 
asc limit 1;

---- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) AS Revenue
FROM orders;

-- Advance Questions

---- 1) Retrieve the total number of books sold for each genre:
SELECT b.genre, SUM(o.quantity) AS Total_Books_Sold 
FROM Books b
JOIN Orders o 
ON b.book_id = o.book_id
GROUP BY genre;

-- 2) Find the average price of books in the "Fantasy" genre:
SELECT ROUND(AVG(price),2) AS Average_Price 
FROM Books
WHERE genre='Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT c.*,COUNT(o.order_id) AS Total_Orders
FROM customers c
JOIN Orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_id 
HAVING COUNT(o.order_id)>=2

---Find the most frequently ordered book:
SELECT o.Book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT * FROM books 
WHERE genre='Fantasy'
ORDER BY price desc limit 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.Author;

-- 7) List the cities where customers who spent over $30 are located:
SELECT c.city,SUM(o.total_amount)
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.city 
HAVING SUM(o.total_amount)>30;

---- 8) Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent Desc LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id,b.title,b.stock,COALESCE(SUM(o.quantity),0) AS Order_Quantity,
b.stock-COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM Books b
LEFT JOIN Orders o
ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;
