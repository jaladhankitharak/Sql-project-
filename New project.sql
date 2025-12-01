CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Insert sample customers
INSERT INTO customers VALUES
(1, 'Ravi', 'Hyderabad'),
(2, 'Anita', 'Bangalore'),
(3, 'Suresh', 'Chennai');

-- Insert sample orders
INSERT INTO orders VALUES
(101, 1, 'Laptop', 55000, '2024-01-10'),
(102, 1, 'Mouse', 700, '2024-01-12'),
(103, 2, 'Keyboard', 1500, '2024-01-15'),
(104, 3, 'Monitor', 8000, '2024-02-02'),
(105, 3, 'Laptop Stand', 1200, '2024-02-05');

-- Query 1: Total spending of each customer
SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;

-- Query 2: Orders above Rs. 5000
SELECT o.order_id, c.name, o.product, o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.amount > 5000;

-- Query 3: Number of orders per city
SELECT c.city, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

-- Query 4: Latest order of each customer
SELECT c.name, o.product, o.order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_date = (
    SELECT MAX(order_date)
    FROM orders o2
    WHERE o2.customer_id = c.customer_id
);
