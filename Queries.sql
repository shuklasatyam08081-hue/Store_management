-- Run one query at a time (Ctrl+Enter)
USE sql_practice;

-- Q1
SELECT * FROM customers WHERE city = 'Delhi';
-- Q2
SELECT name, price FROM products ORDER BY price DESC LIMIT 3;
-- Q3
SELECT name FROM customers WHERE city IS NULL;
-- Q4
SELECT category, COUNT(*) AS total FROM products GROUP BY category;
-- Q5
SELECT category, AVG(price) AS avg_price FROM products GROUP BY category HAVING AVG(price) > 1000;
-- Q6
SELECT o.id, c.name, o.order_date, o.status FROM orders o JOIN customers c ON c.id = o.customer_id;
-- Q7
SELECT c.name FROM customers c LEFT JOIN orders o ON o.customer_id = c.id WHERE o.id IS NULL;
-- Q8
SELECT o.id, SUM(i.qty * p.price) AS total FROM orders o
JOIN order_items i ON i.order_id = o.id JOIN products p ON p.id = i.product_id
WHERE o.status = 'delivered' GROUP BY o.id;
-- Q9
SELECT name, price FROM products WHERE price > (SELECT AVG(price) FROM products);
-- Q10
SELECT name, CASE WHEN price < 500 THEN 'Budget' WHEN price < 5000 THEN 'Mid' ELSE 'Premium' END AS tier FROM products;
-- Q11
WITH spend AS (
  SELECT o.customer_id, SUM(i.qty * p.price) AS total FROM orders o
  JOIN order_items i ON i.order_id = o.id JOIN products p ON p.id = i.product_id
  WHERE o.status = 'delivered' GROUP BY o.customer_id)
SELECT c.name, s.total FROM spend s JOIN customers c ON c.id = s.customer_id ORDER BY s.total DESC LIMIT 1;
-- Q12
SELECT category, name, price, RANK() OVER (PARTITION BY category ORDER BY price DESC) AS rnk FROM products;
-- Q13
WITH m AS (
  SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month, SUM(i.qty * p.price) AS revenue FROM orders o
  JOIN order_items i ON i.order_id = o.id JOIN products p ON p.id = i.product_id
  WHERE o.status = 'delivered' GROUP BY month)
SELECT month, revenue, SUM(revenue) OVER (ORDER BY month) AS running_total FROM m;
-- Q14 (the view uses current product prices)
CREATE OR REPLACE VIEW sales AS
SELECT o.id AS order_id, o.order_date, p.name AS product, i.qty, i.qty * p.price AS amount FROM orders o
JOIN order_items i ON i.order_id = o.id JOIN products p ON p.id = i.product_id
WHERE o.status = 'delivered';
-- Q15
CREATE INDEX idx_orders_customer ON orders(customer_id);
EXPLAIN SELECT * FROM orders WHERE customer_id = 1;
-- Q16
START TRANSACTION;
INSERT INTO orders VALUES (9, 4, '2026-05-01', 'pending');
INSERT INTO order_items VALUES (9, 3, 2);
UPDATE products SET stock = stock - 2 WHERE id = 3;
COMMIT;