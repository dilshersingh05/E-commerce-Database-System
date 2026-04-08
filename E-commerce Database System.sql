-- Database Creation 
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- Removing existing tables
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Table creation
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price > 0),
    stock_quantity INT CHECK (stock_quantity >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


-- Inserting Data into each tables
-- Inserting Data into Customers
INSERT INTO Customers VALUES
(1, 'Amit Sharma', 'amit.sharma@gmail.com', '9876543210', 'Delhi'),
(2, 'Priya Verma', 'priya.verma@gmail.com', '9876543211', 'Mumbai'),
(3, 'Rahul Das', 'rahul.das@gmail.com', '9876543212', 'Kolkata'),
(4, 'Sneha Kapoor', 'sneha.k@gmail.com', '9876543213', 'Pune'),
(5, 'Arjun Singh', 'arjun.s@gmail.com', '9876543214', 'Chennai'),
(6, 'Neha Gupta', 'neha.g@gmail.com', '9876543215', 'Bangalore'),
(7, 'Rohit Mehta', 'rohit.m@gmail.com', '9876543216', 'Ahmedabad'),
(8, 'Ananya Roy', 'ananya.r@gmail.com', '9876543217', 'Hyderabad'),
(9, 'Karan Malhotra', 'karan.m@gmail.com', '9876543218', 'Jaipur'),
(10, 'Pooja Nair', 'pooja.n@gmail.com', '9876543219', 'Kochi');

-- Inserting Data into Products
INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 60000, 20),
(2, 'Smartphone', 'Electronics', 30000, 50),
(3, 'Headphones', 'Accessories', 2000, 100),
(4, 'Keyboard', 'Accessories', 1500, 80),
(5, 'Mouse', 'Accessories', 800, 120),
(6, 'Smartwatch', 'Electronics', 5000, 40),
(7, 'Tablet', 'Electronics', 25000, 30),
(8, 'Camera', 'Electronics', 45000, 15),
(9, 'Speaker', 'Accessories', 3500, 60),
(10, 'Charger', 'Accessories', 700, 150);

-- Inserting Data into Orders
INSERT INTO Orders VALUES
(1, 1, '2026-03-01', 62000),
(2, 2, '2026-03-02', 30000),
(3, 3, '2026-03-03', 4500),
(4, 4, '2026-03-04', 8000),
(5, 5, '2026-03-05', 25000),
(6, 6, '2026-03-06', 60000),
(7, 7, '2026-03-07', 1500),
(8, 8, '2026-03-08', 3500),
(9, 9, '2026-03-09', 5000),
(10, 10, '2026-03-10', 700);

-- Inserting Data into Order_Items
INSERT INTO Order_Items VALUES
(1, 1, 1, 1, 60000),
(2, 1, 3, 1, 2000),
(3, 2, 2, 1, 30000),
(4, 3, 3, 2, 4000),
(5, 4, 6, 1, 5000),
(6, 4, 4, 2, 3000),
(7, 5, 7, 1, 25000),
(8, 6, 1, 1, 60000),
(9, 7, 4, 1, 1500),
(10, 8, 9, 1, 3500);

-- Inserting Data into Payments
INSERT INTO Payments VALUES
(1, 1, '2026-03-01', 'Credit Card', 62000),
(2, 2, '2026-03-02', 'Debit Card', 30000),
(3, 3, '2026-03-03', 'UPI', 4500),
(4, 4, '2026-03-04', 'Net Banking', 8000),
(5, 5, '2026-03-05', 'UPI', 25000),
(6, 6, '2026-03-06', 'Credit Card', 60000),
(7, 7, '2026-03-07', 'Debit Card', 1500),
(8, 8, '2026-03-08', 'UPI', 3500),
(9, 9, '2026-03-09', 'Net Banking', 5000),
(10, 10, '2026-03-10', 'UPI', 700);


-- Viewing data from each tables
SELECT * FROM Customers;

SELECT * FROM Products;

SELECT * FROM Orders;

SELECT * FROM Order_Items;

SELECT * FROM Payments;


-- Queries for CRUD Operations
-- Inserting a new customer
INSERT INTO Customers (customer_id, name, email, phone, address)
VALUES (11, 'Vikram Joshi', 'vikram.j@gmail.com', '9876543220', 'Delhi');
SELECT * FROM Customers;

-- Updating product price
UPDATE Products
SET price = 32000
WHERE product_id = 2;
SELECT * FROM Products;

-- Deleting an order
DELETE FROM Products
WHERE product_id = 10;
SELECT * FROM Products;


-- Join Queries
-- Showing customers with their orders
SELECT c.name, o.order_id, o.order_date, o.total_amount
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

-- Showing order details with product names
SELECT o.order_id, p.name AS product_name, oi.quantity, oi.price
FROM Order_Items oi
JOIN Orders o ON oi.order_id = o.order_id
JOIN Products p ON oi.product_id = p.product_id;


-- Aggregation Queries
-- Total revenue
SELECT SUM(amount) AS total_revenue
FROM Payments;

-- Average order value
SELECT AVG(total_amount) AS avg_order_value
FROM Orders;


-- Group By Queries
-- Total spending per customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- Number of orders per customer
SELECT c.name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


-- Complex Queries
-- Top spending customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 1;

-- Top selling product
SELECT p.name, SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.name
ORDER BY total_sold DESC
LIMIT 1;

-- Customers who spent more than 20000
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING total_spent > 20000;

-- Orders with payment method UPI
SELECT o.order_id, p.payment_method, p.amount
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
WHERE p.payment_method = 'UPI';





