--create table
CREATE TABLE sales_data (
    order_id INT PRIMARY KEY,
    order_date DATE,
    city VARCHAR(50),
    product VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    unit_price NUMERIC(10,2),
    total_sales NUMERIC(12,2)
);
select * from sales_data;
--creat table
CREATE TABLE customer_table (
    customer_id INT PRIMARY KEY,
    city VARCHAR(50)
);
select * from customer_table limit 10;
--1. Total Sales
SELECT SUM(total_sales) AS total_revenue
FROM sales_data;
--2. Total Orders
SELECT COUNT(*) AS total_orders
FROM sales_data;
--3. Average Sales
SELECT AVG(total_sales) AS avg_sales
FROM sales_data;
--4. Top 10 Highest Sales Orders
SELECT * FROM sales_data
ORDER BY total_sales DESC
LIMIT 10;
--5. Category Wise Sales
SELECT category, SUM(total_sales) AS revenue
FROM sales_data
GROUP BY category
ORDER BY revenue DESC;
--6. Product Wise Sales
SELECT product, SUM(total_sales) AS revenue
FROM sales_data
GROUP BY product
ORDER BY revenue DESC;
--7. City Wise Revenue
SELECT city, SUM(total_sales) AS revenue
FROM sales_data
GROUP BY city
ORDER BY revenue DESC;
--8. Top 5 Cities
SELECT city, SUM(total_sales) AS revenue
FROM sales_data
GROUP BY city
ORDER BY revenue DESC
LIMIT 5;
--9. Top item Quantity Sold
SELECT product,
SUM(quantity) AS qty FROM sales_data
GROUP BY product
ORDER BY qty DESC
LIMIT 1;
--10. Category Performance
SELECT category, COUNT(*) AS orders,
SUM(quantity) AS quantity,
SUM(total_sales) AS revenue
FROM sales_data
GROUP BY category;
--11. Rank Products
SELECT product, SUM(total_sales) AS revenue,
RANK() OVER(
ORDER BY SUM(total_sales) DESC
) AS rank_no
FROM sales_data
GROUP BY product;
--12. Sales Above Average
SELECT * FROM sales_data
WHERE total_sales >(
SELECT AVG(total_sales)
FROM sales_data);
--13 Revenue More Than 50,000
SELECT city,SUM(total_sales) AS revenue FROM sales_data
GROUP BY city
HAVING SUM(total_sales) > 50000;
--14 Customer Density Analysis
SELECT s.city, COUNT(DISTINCT c.customer_id) AS customers, SUM(s.quantity) AS products_sold
FROM sales_data s
JOIN customer_table c
ON s.city = c.city
GROUP BY s.city
ORDER BY products_sold DESC;
--15. Cities Having Customers But No Sales
SELECT c.city, COUNT(c.customer_id) AS customers FROM customer_table c
LEFT JOIN sales_data s
ON c.city = s.city
WHERE s.order_id IS NULL
GROUP BY c.city;