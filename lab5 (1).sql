DROP DATABASE IF EXISTS Lab05_Joins;
CREATE DATABASE Lab05_Joins;
USE Lab05_Joins;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


INSERT INTO Customers (customer_id, customer_name, city) VALUES
(1, 'A', 'Bangalore'),
(2, 'B', 'Delhi'),
(3, 'C', 'Mumbai'),
(4, 'D', 'Chennai');

INSERT INTO Orders (order_id, customer_id, product_name, order_date) VALUES
(101, 1, 'Laptop', '2023-12-15'),
(102, 2, 'Smartphone', '2024-01-10'),
(103, 1, 'Headphones', '2024-02-20'),
(104, 3, 'Tablet', '2024-03-05');


SELECT c.customer_id, c.customer_name, c.city, 
       o.order_id, o.product_name, o.order_date
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
WHERE c.city = 'Bangalore';


SELECT c.customer_id, c.customer_name, c.city,
       o.order_id, o.product_name, o.order_date
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;



SELECT c.customer_id, c.customer_name, c.city,
       o.order_id, o.product_name, o.order_date
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT c.customer_id, c.customer_name, c.city,
       o.order_id, o.product_name, o.order_date
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id

UNION

SELECT c.customer_id, c.customer_name, c.city,
       o.order_id, o.product_name, o.order_date
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT *
FROM Customers
NATURAL JOIN Orders;
