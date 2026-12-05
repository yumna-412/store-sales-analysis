-- ============================================================
-- Quest 3: Store Sales & Customer Analysis Using SQL
-- File   : create_store_database.sql
-- Purpose: Creates all tables and inserts the sample data
-- Engine : SQLite
-- ============================================================

PRAGMA foreign_keys = ON;

-- Drop tables if they already exist (so the script can be re-run safely).
-- Children are dropped first because they depend on the parent tables.
DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- ---------- TABLES ----------

CREATE TABLE Customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name TEXT,
    city          TEXT,
    signup_date   TEXT
);

CREATE TABLE Products (
    product_id   INTEGER PRIMARY KEY,
    product_name TEXT,
    category     TEXT,
    price        REAL
);

CREATE TABLE Orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date  TEXT,
    status      TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER,
    product_id    INTEGER,
    quantity      INTEGER,
    unit_price    REAL,
    FOREIGN KEY (order_id)   REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- ---------- DATA ----------

INSERT INTO Customers (customer_id, customer_name, city, signup_date) VALUES
(1,'Arun','Chennai','2026-01-01'),
(2,'Priya','Bangalore','2026-01-02'),
(3,'Rahul','Chennai','2026-01-03'),
(4,'Sneha','Mumbai','2026-01-04'),
(5,'Karthik','Coimbatore','2026-01-05'),
(6,'Divya','Chennai','2026-01-06'),
(7,'Vikram','Hyderabad','2026-01-07'),
(8,'Ananya','Bangalore','2026-01-08'),
(9,'Rohan','Mumbai','2026-01-09'),
(10,'Meena','Chennai','2026-01-10'),
(11,'Sanjay','Pune','2026-01-11'),
(12,'Kavya','Chennai','2026-01-12');

INSERT INTO Products (product_id, product_name, category, price) VALUES
(101,'Laptop','Electronics',50000),
(102,'Headphones','Electronics',2000),
(103,'Keyboard','Electronics',1500),
(104,'Office Chair','Furniture',8000),
(105,'Desk','Furniture',12000),
(106,'Notebook','Stationery',100),
(107,'Pen Pack','Stationery',200),
(108,'Water Bottle','Accessories',500);

INSERT INTO Orders (order_id, customer_id, order_date, status) VALUES
(1001,1,'2026-06-10','Delivered'),
(1002,2,'2026-06-15','Delivered'),
(1003,3,'2026-06-20','Delivered'),
(1004,4,'2026-07-05','Cancelled'),
(1005,5,'2026-07-10','Delivered'),
(1006,6,'2026-07-15','Delivered'),
(1007,7,'2026-07-20','Delivered'),
(1008,8,'2026-08-01','Delivered'),
(1009,9,'2026-08-10','Cancelled'),
(1010,10,'2026-08-15','Delivered'),
(1011,1,'2026-09-05','Delivered'),
(1012,2,'2026-09-12','Delivered'),
(1013,3,'2026-09-20','Delivered'),
(1014,5,'2026-10-01','Delivered'),
(1015,6,'2026-10-10','Pending'),
(1016,7,'2026-10-15','Delivered'),
(1017,8,'2026-10-25','Delivered'),
(1018,1,'2026-11-02','Delivered'),
(1019,2,'2026-11-10','Delivered'),
(1020,3,'2026-11-15','Delivered'),
(1021,10,'2026-11-20','Delivered'),
(1022,11,'2026-11-25','Delivered'),
(1023,12,'2026-11-28','Delivered'),
(1024,1,'2026-12-01','Delivered');

INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1,1001,101,1,50000),
(2,1001,102,2,2000),
(3,1002,104,1,8000),
(4,1002,106,5,100),
(5,1003,102,2,2000),
(6,1004,105,1,12000),
(7,1005,103,2,1500),
(8,1005,107,3,200),
(9,1006,101,1,50000),
(10,1007,105,1,12000),
(11,1008,108,3,500),
(12,1009,101,1,50000),
(13,1010,106,10,100),
(14,1011,102,3,2000),
(15,1011,103,1,1500),
(16,1012,101,1,50000),
(17,1013,104,2,8000),
(18,1014,105,1,12000),
(19,1015,102,1,2000),
(20,1016,101,1,50000),
(21,1017,107,5,200),
(22,1018,101,1,50000),
(23,1018,102,2,2000),
(24,1019,104,1,8000),
(25,1020,103,3,1500),
(26,1021,106,20,100),
(27,1022,105,1,12000),
(28,1023,108,4,500),
(29,1024,101,1,50000),
(30,1024,104,1,8000);
