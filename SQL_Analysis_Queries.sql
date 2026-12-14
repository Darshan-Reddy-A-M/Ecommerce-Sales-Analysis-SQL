-- Query 1
SELECT * FROM Customers;

-- Query 2
SELECT * FROM Products;

-- Query 3
SELECT * FROM Orders;

-- Query 4
SELECT * FROM Order_Items;

-- Query 5
SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM Customers

UNION ALL

SELECT 'Products', COUNT(*)
FROM Products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'Order_Items', COUNT(*)
FROM Order_Items;

-- Query 6
SELECT customer_id, customer_name, city
FROM Customers;

-- Query 7
SELECT *
FROM Customers
WHERE city = 'Bengaluru';

-- Query 8
SELECT product_name, category, price
FROM Products
ORDER BY price DESC;

-- Query 9
SELECT product_name, price
FROM Products
ORDER BY price DESC
LIMIT 5;

-- Query 10
SELECT DISTINCT category
FROM Products;

-- Query 11
SELECT
    (SELECT COUNT(*) FROM Customers) AS total_customers,
    (SELECT COUNT(*) FROM Products) AS total_products,
    (SELECT COUNT(*) FROM Orders) AS total_orders;

-- Query 12
SELECT
    SUM(price) AS total_catalog_price,
    ROUND(AVG(price), 2) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM Products;

-- Query 13
SELECT
    category,
    COUNT(*) AS total_products,
    ROUND(AVG(price), 2) AS average_price
FROM Products
GROUP BY category
ORDER BY total_products DESC;

-- Query 14
SELECT
    status,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY status
ORDER BY total_orders DESC;

-- Query 15
SELECT
    city,
    COUNT(*) AS total_customers
FROM Customers
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY total_customers DESC;

-- Query 16
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id;

-- Query 17
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;

-- Query 18
SELECT
    c.customer_name,
    o.order_id,
    o.status
FROM Orders o
RIGHT JOIN Customers c
    ON o.customer_id = c.customer_id;

-- Query 19
SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Query 20
SELECT
    SUM(p.price * oi.quantity) AS total_revenue
FROM Order_Items oi
INNER JOIN Products p
    ON oi.product_id = p.product_id
INNER JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Delivered';

-- Query 21
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(p.price * oi.quantity) AS revenue
FROM Products p
INNER JOIN Order_Items oi
    ON p.product_id = oi.product_id
INNER JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- Query 22
SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(p.price * oi.quantity) AS revenue
FROM Products p
INNER JOIN Order_Items oi
    ON p.product_id = oi.product_id
INNER JOIN Orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

-- Query 23
SELECT
    c.customer_name,
    SUM(p.price * oi.quantity) AS total_spending
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- Query 24
SELECT
    STRFTIME('%Y-%m', o.order_date) AS month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(p.price * oi.quantity) AS monthly_revenue
FROM Orders o
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY STRFTIME('%Y-%m', o.order_date)
ORDER BY month;

-- Query 25
SELECT
    c.city,
    SUM(p.price * oi.quantity) AS revenue
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.city
ORDER BY revenue DESC;

-- Query 26
SELECT
    ROUND(
        SUM(p.price * oi.quantity) /
        COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM Orders o
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- Query 27
SELECT
    product_name,
    category,
    price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
)
ORDER BY price DESC;

-- Query 28
SELECT
    customer_id,
    customer_name,
    city
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE status = 'Delivered'
);

-- Query 29
SELECT *
FROM Customers
WHERE email IS NULL;

-- Query 30
SELECT
    customer_id,
    customer_name,
    COALESCE(email, 'Not Available') AS email
FROM Customers;

-- Query 31
SELECT * FROM Sales_Analysis;

-- Query 32
SELECT
    category,
    SUM(revenue) AS total_revenue
FROM Sales_Analysis
GROUP BY category
ORDER BY total_revenue DESC;

-- Query 33
EXPLAIN QUERY PLAN
SELECT *
FROM Orders
WHERE customer_id = 101;

-- Query 34
EXPLAIN QUERY PLAN
SELECT *
FROM Orders
WHERE customer_id = 101;

-- Query 35
SELECT
    (SELECT COUNT(*) FROM Customers) AS total_customers,
    (SELECT COUNT(*) FROM Products) AS total_products,
    (SELECT COUNT(*) FROM Orders) AS total_orders,
    COUNT(DISTINCT order_id) AS delivered_orders,
    SUM(quantity) AS units_sold,
    SUM(revenue) AS total_revenue,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value,
    ROUND(
        SUM(revenue) /
        (SELECT COUNT(*) FROM Customers), 2
    ) AS average_revenue_per_user
FROM Sales_Analysis;

