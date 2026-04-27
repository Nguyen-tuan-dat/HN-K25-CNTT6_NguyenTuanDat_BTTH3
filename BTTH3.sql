CREATE DATABASE minimart_btth3;
USE minimart_btth3;

-- ý1.
SELECT SUM(od.total_price) AS total_revenue
FROM orders o
INNER JOIN order_details od
	ON o.order_id = od.order_id
WHERE o.status = 'completed';

-- ý2.
SELECT category, COUNT(*) AS total_products, AVG(product_price) AS avg_price
FROM products
GROUP BY category;

-- ý3.
SELECT c.customer_name, SUM(od.total_price) AS total_spent
FROM customers c
INNER JOIN orders o 
	ON c.customer_id = o.customer_id
INNER JOIN order_details od
	ON o.order_id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(od.total_price) > 500000;

-- ý4.
SELECT product_id, product_name, product_price
FROM products
WHERE product_price > (
    SELECT AVG(product_price) FROM products
);