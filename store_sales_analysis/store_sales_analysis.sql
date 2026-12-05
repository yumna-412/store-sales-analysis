-- ============================================================
-- Quest 3: Store Sales & Customer Analysis Using SQL
-- File   : store_sales_analysis.sql
-- Engine : SQLite
-- Notes  : "Revenue" = quantity * unit_price, counting only
--          orders whose status is 'Delivered' (unless stated).
-- ============================================================


-- ------------------------------------------------------------
-- Q1. Business question: What is the total revenue from delivered orders?
-- ------------------------------------------------------------
SELECT SUM(oi.quantity * oi.unit_price) AS total_delivered_revenue
FROM Orders o
JOIN Order_Items oi ON oi.order_id = o.order_id
WHERE o.status = 'Delivered';
-- Explanation: Joins each order to its line items, multiplies quantity by
-- unit price for every line, and adds everything up for Delivered orders only.


-- ------------------------------------------------------------
-- Q2. Business question: How much delivered revenue do we earn each month?
-- ------------------------------------------------------------
SELECT strftime('%Y-%m', o.order_date)      AS month,
       SUM(oi.quantity * oi.unit_price)     AS monthly_revenue
FROM Orders o
JOIN Order_Items oi ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY month;
-- Explanation: strftime turns a date like 2026-06-10 into '2026-06', so
-- GROUP BY adds up the revenue for each calendar month.


-- ------------------------------------------------------------
-- Q3. Business question: Which 5 products bring in the most revenue?
-- ------------------------------------------------------------
SELECT p.product_name,
       SUM(oi.quantity)                 AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM Order_Items oi
JOIN Orders   o ON o.order_id   = oi.order_id
JOIN Products p ON p.product_id = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 5;
-- Explanation: Groups delivered line items by product, sorts from highest
-- to lowest revenue, and keeps only the first 5 rows.


-- ------------------------------------------------------------
-- Q4. Business question: Which product categories generate the most revenue?
-- ------------------------------------------------------------
SELECT p.category,
       SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM Order_Items oi
JOIN Orders   o ON o.order_id   = oi.order_id
JOIN Products p ON p.product_id = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;
-- Explanation: Same idea as Q3 but grouped by category (Electronics,
-- Furniture, etc.) instead of by individual product.


-- ------------------------------------------------------------
-- Q5. Business question: Who are our top 5 customers by spending?
-- ------------------------------------------------------------
SELECT c.customer_name,
       c.city,
       SUM(oi.quantity * oi.unit_price) AS total_spent
FROM Customers c
JOIN Orders      o  ON o.customer_id = c.customer_id
JOIN Order_Items oi ON oi.order_id   = o.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC
LIMIT 5;
-- Explanation: Links customers -> orders -> items, totals what each customer
-- spent on delivered orders, and shows the 5 biggest spenders.


-- ------------------------------------------------------------
-- Q6. Business question: How many orders are placed each month?
-- ------------------------------------------------------------
SELECT strftime('%Y-%m', order_date) AS month,
       COUNT(*)                      AS total_orders
FROM Orders
GROUP BY strftime('%Y-%m', order_date)
ORDER BY month;
-- Explanation: Counts ALL orders (Delivered, Cancelled and Pending) per month
-- to show order volume/demand, regardless of final status.


-- ------------------------------------------------------------
-- Q7. Business question: What is the average value of a delivered order?
-- ------------------------------------------------------------
SELECT ROUND(SUM(oi.quantity * oi.unit_price) * 1.0 / COUNT(DISTINCT o.order_id), 2)
       AS average_order_value
FROM Orders o
JOIN Order_Items oi ON oi.order_id = o.order_id
WHERE o.status = 'Delivered';
-- Explanation: Total delivered revenue divided by the number of distinct
-- delivered orders. (Averaging line items instead would give a wrong answer
-- because one order can have several items.)


-- ------------------------------------------------------------
-- Q8. Business question: What percentage of orders are cancelled?
-- ------------------------------------------------------------
SELECT COUNT(*)                                                        AS total_orders,
       SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END)           AS cancelled_orders,
       ROUND(100.0 * SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2)
                                                                       AS cancellation_rate_pct
FROM Orders;
-- Explanation: CASE gives 1 to every cancelled order and 0 to the rest;
-- adding those up and dividing by all orders gives the cancellation rate.


-- ------------------------------------------------------------
-- Q9. Business question: Which customers are at risk of churn?
--     (Cutoff: 90 days before 2026-12-01, i.e. 2026-09-02. A customer is at
--      risk if their latest delivered order is before the cutoff or if they
--      have no delivered order at all.)
-- ------------------------------------------------------------
SELECT c.customer_id,
       c.customer_name,
       c.city,
       MAX(o.order_date) AS last_delivered_order
FROM Customers c
LEFT JOIN Orders o
       ON o.customer_id = c.customer_id
      AND o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
HAVING MAX(o.order_date) IS NULL
    OR MAX(o.order_date) < date('2026-12-01', '-90 days')
ORDER BY last_delivered_order;
-- Explanation: date('2026-12-01','-90 days') = 2026-09-02. We find each
-- customer's most recent delivered order and keep those older than that date,
-- plus customers who never had a delivered order (NULL).


-- ------------------------------------------------------------
-- Q10. Business question: Which customers are repeat customers
--      (at least 2 delivered orders)?
-- ------------------------------------------------------------
SELECT c.customer_name,
       c.city,
       COUNT(*) AS delivered_orders
FROM Customers c
JOIN Orders o ON o.customer_id = c.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
HAVING COUNT(*) >= 2
ORDER BY delivered_orders DESC, c.customer_name;
-- Explanation: Counts delivered orders per customer and HAVING keeps only
-- those with 2 or more.
