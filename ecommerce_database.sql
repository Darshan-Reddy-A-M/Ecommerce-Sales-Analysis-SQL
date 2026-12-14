BEGIN TRANSACTION;
CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT,
    email TEXT
);
INSERT INTO "Customers" VALUES(1,'Alice Smith','New York','alice@example.com');
INSERT INTO "Customers" VALUES(101,'Rahul','Bengaluru','rahul@example.com');
INSERT INTO "Customers" VALUES(102,'Priya','Chennai','priya@example.com');
INSERT INTO "Customers" VALUES(103,'Arjun','Hyderabad','arjun@example.com');
INSERT INTO "Customers" VALUES(104,'Sneha','Mumbai','sneha@example.com');
INSERT INTO "Customers" VALUES(105,'Kiran','Bengaluru','kiran@example.com');
INSERT INTO "Customers" VALUES(106,'Divya','Delhi','divya@example.com');
INSERT INTO "Customers" VALUES(107,'Rohit','Chennai','rohit@example.com');
INSERT INTO "Customers" VALUES(108,'Ananya','Hyderabad','ananya@example.com');
INSERT INTO "Customers" VALUES(109,'Vikram','Mumbai',NULL);
INSERT INTO "Customers" VALUES(110,'Meera','Bengaluru','meera@example.com');
CREATE TABLE Order_Items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);
INSERT INTO "Order_Items" VALUES(1,1001,201,1);
INSERT INTO "Order_Items" VALUES(2,1001,205,2);
INSERT INTO "Order_Items" VALUES(3,1002,202,1);
INSERT INTO "Order_Items" VALUES(4,1002,204,3);
INSERT INTO "Order_Items" VALUES(5,1003,208,1);
INSERT INTO "Order_Items" VALUES(6,1004,203,2);
INSERT INTO "Order_Items" VALUES(7,1005,206,1);
INSERT INTO "Order_Items" VALUES(8,1005,203,4);
INSERT INTO "Order_Items" VALUES(9,1006,207,2);
INSERT INTO "Order_Items" VALUES(10,1006,210,1);
INSERT INTO "Order_Items" VALUES(11,1007,201,1);
INSERT INTO "Order_Items" VALUES(12,1007,208,2);
INSERT INTO "Order_Items" VALUES(13,1008,209,1);
INSERT INTO "Order_Items" VALUES(14,1009,202,2);
INSERT INTO "Order_Items" VALUES(15,1009,205,1);
INSERT INTO "Order_Items" VALUES(16,1010,204,5);
INSERT INTO "Order_Items" VALUES(17,1010,207,2);
INSERT INTO "Order_Items" VALUES(18,1011,206,1);
INSERT INTO "Order_Items" VALUES(19,1012,209,2);
INSERT INTO "Order_Items" VALUES(20,1012,203,2);
INSERT INTO "Order_Items" VALUES(21,1013,208,3);
INSERT INTO "Order_Items" VALUES(22,1013,205,2);
INSERT INTO "Order_Items" VALUES(23,1014,210,2);
INSERT INTO "Order_Items" VALUES(24,1014,204,4);
INSERT INTO "Order_Items" VALUES(25,1015,201,1);
INSERT INTO "Order_Items" VALUES(26,1015,202,1);
CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    status TEXT,
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);
INSERT INTO "Orders" VALUES(1001,101,'2025-01-10','Delivered');
INSERT INTO "Orders" VALUES(1002,102,'2025-01-12','Delivered');
INSERT INTO "Orders" VALUES(1003,101,'2025-02-15','Pending');
INSERT INTO "Orders" VALUES(1004,103,'2025-02-20','Cancelled');
INSERT INTO "Orders" VALUES(1005,104,'2025-02-25','Delivered');
INSERT INTO "Orders" VALUES(1006,105,'2025-03-05','Delivered');
INSERT INTO "Orders" VALUES(1007,106,'2025-03-10','Delivered');
INSERT INTO "Orders" VALUES(1008,107,'2025-03-15','Cancelled');
INSERT INTO "Orders" VALUES(1009,108,'2025-04-02','Delivered');
INSERT INTO "Orders" VALUES(1010,102,'2025-04-10','Delivered');
INSERT INTO "Orders" VALUES(1011,104,'2025-04-15','Pending');
INSERT INTO "Orders" VALUES(1012,105,'2025-05-05','Delivered');
INSERT INTO "Orders" VALUES(1013,101,'2025-05-12','Delivered');
INSERT INTO "Orders" VALUES(1014,106,'2025-06-08','Delivered');
INSERT INTO "Orders" VALUES(1015,108,'2025-06-20','Delivered');
CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    price REAL NOT NULL
);
INSERT INTO "Products" VALUES(201,'Laptop','Electronics',55000.0);
INSERT INTO "Products" VALUES(202,'Smartphone','Electronics',25000.0);
INSERT INTO "Products" VALUES(203,'Chair','Furniture',5000.0);
INSERT INTO "Products" VALUES(204,'T-Shirt','Clothing',800.0);
INSERT INTO "Products" VALUES(205,'Headphones','Electronics',2000.0);
INSERT INTO "Products" VALUES(206,'Table','Furniture',8000.0);
INSERT INTO "Products" VALUES(207,'Jeans','Clothing',1500.0);
INSERT INTO "Products" VALUES(208,'Smartwatch','Electronics',4000.0);
INSERT INTO "Products" VALUES(209,'Bookshelf','Furniture',6000.0);
INSERT INTO "Products" VALUES(210,'Shoes','Clothing',2500.0);
CREATE VIEW Sales_Analysis AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    c.city,
    p.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    p.price,
    (p.price * oi.quantity) AS revenue
FROM Orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';
CREATE INDEX idx_orders_customer
ON Orders(customer_id);
CREATE INDEX idx_orders_date
ON Orders(order_date);
CREATE INDEX idx_items_order
ON Order_Items(order_id);
CREATE INDEX idx_items_product
ON Order_Items(product_id);
COMMIT;
