CREATE database Online_Bookstore;

select * from orders;
select * from customers;
select * from books;


-- Basic Queries

-- 1) Retrieve all books in the "Fiction" genre
select *
 from books
 where Genre = 'Fiction';
 
-- 2) Find books published after the year 1950
select * 
from books
where Published_Year > '1950';

-- 3) List all customers from the Canada
select * from customers
where Country = 'Canada';

-- 4) Show orders placed in November 2023
select * from orders
where Order_Date between '2023-11-01' and '2023-11-30';

-- 5) Retrieve the total stock of books available
select sum(Stock) as Total_stock
 from books;
 
-- 6) Find the details of the most expensive book
select * from books
order by Price desc
limit 1;

-- 7) Show all customers who ordered more than 1 quantity of a book
select * from orders
where quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20
select * from orders
where Total_Amount > 20;

-- 9) List all genres available in the Books table
select  distinct Genre from books;

-- 10) Find the book with the lowest stock
select * from books
order by Stock 
limit 1;

-- 11) Calculate the total revenue generated from all orders
select sum(Total_Amount ) as Total_Revenue 
from orders;

-- Advance Queries

-- 1) Retrieve the total number of books sold for each genre
select b.Genre, sum(o.Quantity) as Total_Books_sold
from orders o 
join books b on o.book_id = b.book_id
group by b.Genre;

-- 2) Find the average price of books in the "Fantasy" genre
select avg(price) as Avg_price
from books
where Genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders
select customer_id, count(Order_id) as Order_count
from orders
group by customer_id
having count(Order_id) >= 2;
 
-- 4) Find the most frequently ordered book
select o.Book_id, b.title, count(o.order_id) as Order_count
from orders o
join books b on o.book_id = b.book_id
group by o.book_id, b.title
order by Order_count desc
limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre
select * from books
where Genre = 'Fantasy'
order by Price desc
limit 3;

-- 6) Retrieve the total quantity of books sold by each author
select b.Author, sum(o.quantity) as Total_Books_sold
from orders o
join books b on o.book_ID  = b.book_id
group by b.Author;

-- 7) List the cities where customers who spent over $30 are located
select  distinct c.city, Total_Amount
from orders o
join customers c on o.customer_id = c.customer_id
where o.total_amount > 30;

-- 8) Find the customer who spent the most on orders
SELECT 
    c.customer_id, 
    c.name, 
    SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c 
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Spent DESC
LIMIT 2;

-- 9) Calculate the stock remaining after fulfilling all orders
select b.book_id, b.title, b.stock, coalesce(sum(o.quantity), 0) as order_quantity, b.stock - coalesce(sum(o.quantity), 0) as Remaining_Qty
from books b
left join orders o on b.book_id = o.book_id
group by b.book_id,b.title, b.stock
order by b.Book_ID;



