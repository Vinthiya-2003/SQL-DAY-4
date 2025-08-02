create database DAY_4;
USE DAY_4;
-- Customers
CREATE TABLE customers (customer_id INT PRIMARY KEY, name VARCHAR(50));
INSERT INTO customers VALUES (1, 'Alice'), (2, 'Bob'), (3, 'Charlie'), (4, 'David');

-- Products
CREATE TABLE products (product_id INT PRIMARY KEY, name VARCHAR(50), price DECIMAL(10,2));
INSERT INTO products VALUES (1, 'Laptop', 1000.00), (2, 'Phone', 600.00), (3, 'Tablet', 400.00), (4, 'Monitor', 200.00);

-- Orders
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT, order_date DATE, FOREIGN KEY (customer_id) REFERENCES customers(customer_id));
INSERT INTO orders VALUES (101, 1, '2025-08-01'), (102, 1, '2025-08-02'), (103, 2, '2025-08-01'), (104, 3, '2025-08-02');

-- Order Items
CREATE TABLE order_items (order_item_id INT PRIMARY KEY, order_id INT, product_id INT, quantity INT, FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));
INSERT INTO order_items VALUES (1, 101, 1, 1), (2, 101, 2, 2), (3, 102, 3, 1), (4, 103, 4, 3), (5, 104, 2, 1);

-- 1. Total Amount Spent Per Customer
SELECT c.name, SUM(oi.quantity * p.price) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY c.name;

-- 2. Product Sold Count and Revenue
SELECT p.name, COUNT(oi.order_item_id) AS units_sold, SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name;

-- 3. Products with Revenue > 1000
SELECT p.name, SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name
HAVING SUM(oi.quantity * p.price) > 1000;

-- 4. INNER JOIN orders ↔ order_items
SELECT o.order_id, oi.order_item_id, oi.product_id
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id;

-- 5. INNER JOIN order_items ↔ products
SELECT oi.order_item_id, p.name, oi.quantity
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id;

-- 6. LEFT JOIN to show customers without orders
SELECT c.customer_id, c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 7. RIGHT JOIN to show products never sold
SELECT p.product_id, p.name, oi.order_item_id
FROM order_items oi
RIGHT JOIN products p ON oi.product_id = p.product_id;

-- 8. Total quantity sold per product
SELECT p.name, SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name;

-- 9. Average quantity sold per product
SELECT p.name, AVG(oi.quantity) AS avg_quantity
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name;

-- 10. Orders with more than 2 items
SELECT o.order_id, COUNT(oi.order_item_id) AS item_count
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
HAVING COUNT(oi.order_item_id) > 2;

-- 11. Products sold in more than one order
SELECT p.name, COUNT(DISTINCT oi.order_id) AS order_count
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name
HAVING COUNT(DISTINCT oi.order_id) > 1;

-- 12. Customers who ordered tablets
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE p.name = 'Tablet';

-- 13. Latest order per customer
SELECT c.name, MAX(o.order_date) AS latest_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 14. Top 2 products by total revenue
SELECT p.name, SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name
ORDER BY revenue DESC
LIMIT 2;

-- 15. Customers and total number of orders
SELECT c.name, COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 16. Products never sold
SELECT p.name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

-- 17. Orders without items
SELECT o.order_id
FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
WHERE oi.order_item_id IS NULL;

-- 18. Most expensive product
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 1;

-- 19. Least purchased product
SELECT p.name, SUM(oi.quantity) AS total_purchased
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name
ORDER BY total_purchased ASC
LIMIT 1;

-- 20. Total revenue per day
SELECT o.order_date, SUM(oi.quantity * p.price) AS daily_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_date;
