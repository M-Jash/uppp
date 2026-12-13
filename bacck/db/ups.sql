CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE products (
    pid INT PRIMARY KEY,
    pname VARCHAR(50),
    price INT,
    stock INT
);

CREATE TABLE orders (
    oid INT PRIMARY KEY,
    pid INT,
    quantity INT,
    order_date DATE
);

INSERT INTO products VALUES
(1, 'Mouse', 500, 20),
(2, 'Keyboard', 1000, 15),
(3, 'Monitor', 5000, 10),
(4, 'USB', 300, 30),
(5, 'Headphones', 1500, 12);

INSERT INTO orders VALUES
(101, 1, 2, '2026-12-01'),
(102, 2, 3, '2026-12-02'),
(103, 3, 1, '2026-12-03');

-- Products under 2000
SELECT * FROM products
WHERE price < 2000;

-- Total order value per product
SELECT products.pname,
SUM(products.price * orders.quantity) AS total
FROM products
JOIN orders ON products.pid = orders.pid
GROUP BY products.pid, products.pname;