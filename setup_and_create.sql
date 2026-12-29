-- Online Store project (MySQL 8.0+). Run this whole file first.
CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;
DROP VIEW IF EXISTS sales;
DROP TABLE IF EXISTS order_items, orders, products, customers;

CREATE TABLE customers (id INT PRIMARY KEY, name VARCHAR(50) NOT NULL, city VARCHAR(50), joined DATE);
CREATE TABLE products (id INT PRIMARY KEY, name VARCHAR(50) NOT NULL, category VARCHAR(50), price INT CHECK (price > 0), stock INT);
CREATE TABLE orders (id INT PRIMARY KEY, customer_id INT, order_date DATE, status VARCHAR(20),
  FOREIGN KEY (customer_id) REFERENCES customers(id));
CREATE TABLE order_items (order_id INT, product_id INT, qty INT, PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(id), FOREIGN KEY (product_id) REFERENCES products(id));

INSERT INTO customers VALUES
(1,'Aarav','Delhi','2025-01-10'),(2,'Diya','Mumbai','2025-02-15'),(3,'Kabir','Pune','2025-03-01'),
(4,'Meera','Delhi','2025-04-20'),(5,'Rohan','Jaipur','2025-06-05'),(6,'Sara',NULL,'2025-07-12');
INSERT INTO products VALUES
(1,'Laptop','Electronics',55000,10),(2,'Headphones','Electronics',2000,50),(3,'Keyboard','Electronics',1500,30),
(4,'Notebook','Stationery',80,500),(5,'Pen Set','Stationery',150,300),(6,'Backpack','Bags',1200,40),(7,'Desk Lamp','Home',900,25);
INSERT INTO orders VALUES
(1,1,'2026-01-05','delivered'),(2,2,'2026-01-18','delivered'),(3,1,'2026-02-02','delivered'),
(4,3,'2026-02-20','cancelled'),(5,4,'2026-03-08','delivered'),(6,2,'2026-03-25','delivered'),
(7,5,'2026-04-11','pending'),(8,1,'2026-04-30','delivered');
INSERT INTO order_items VALUES
(1,1,1),(1,2,1),(2,4,10),(2,5,2),(3,3,1),(4,6,1),(5,1,1),(5,6,2),(6,2,2),(7,4,5),(8,5,4),(8,2,1);