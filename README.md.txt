# SQL_Bookstore_Project

## Description
The project illustrates SQL queries on a minimal online bookstore database with three tables: **Books**, **Customers**, and **Orders**. It encompasses **table creation, importing data, JOINs, aggregate functions, and queries to fetch insights**.

### Tables
1. **Books** – has book information such as title, author, genre, price, and stock.
2. **Customers** – has customer details such as name, email, city, and country.
3. **Orders** – keeps records of customer orders such as book, quantity, total price, and order date.

### Queries
**Basic Queries:**
- Get all books in a particular genre (e.g., Fiction)
- List customers from a particular country
- Display orders made during a particular month
- Identify the most expensive book
- Get total stock and revenue

**Advanced Queries:**
- Get total books sold by genre
- Mean book price per genre
- Customers with 2 or more orders
- Most ordered book
- Top 3 most costly books in a category
- Total number of books sold by an author
- Cities where customers spent more than $30
- Customer who spent the highest
- Compute remaining stock after all orders

### How to Use
1. Generate the tables with `Books.sql`, `Customers.sql`, and `Orders.sql`.
2. Load sample data via the `COPY` commands.
3. Execute queries from `Queries.sql` for viewing results and insights.
