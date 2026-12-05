# 🛒 Store Sales & Customer Analysis Using SQL

**Quest 3 – SQL project** | SQLite · SQL · VS Code

A small, beginner-friendly SQL project that analyses a store's sales, products and customers. It builds a four-table SQLite database and answers **10 real business questions** with SQL queries.

---

## 📌 Project Overview

A fictional store sells electronics, furniture, stationery and accessories to customers across several Indian cities. Using only SQL, this project turns raw order data (June–December 2026) into useful business insights such as revenue trends, best-selling products, top customers, cancellation rate and customers at risk of leaving.

## 🎯 Objectives

- Design a relational database with primary and foreign keys
- Load sample data using SQL `INSERT` statements
- Practise `JOIN`, `GROUP BY`, `HAVING`, `CASE`, aggregate functions and date functions
- Answer business questions with clear, commented queries
- Validate results and document findings

## 🗄️ Database Schema

```
Customers (1) ──< Orders (1) ──< Order_Items >── (1) Products
```

| Table | Columns |
|-------|---------|
| **Customers** | `customer_id` (PK), `customer_name`, `city`, `signup_date` |
| **Products** | `product_id` (PK), `product_name`, `category`, `price` |
| **Orders** | `order_id` (PK), `customer_id` (FK → Customers), `order_date`, `status` |
| **Order_Items** | `order_item_id` (PK), `order_id` (FK → Orders), `product_id` (FK → Products), `quantity`, `unit_price` |

**Data size:** 12 customers · 8 products · 24 orders · 30 order items

> **Revenue** = `quantity × unit_price`, counting only orders with status **Delivered** (except where a question says otherwise).

## 🛠️ Tools Used

- **SQLite** – lightweight database engine
- **SQL** – queries and table creation
- **VS Code** – code editor (with a SQLite extension)

## ❓ The 10 Business Questions

1. What is the total revenue from delivered orders?
2. How much delivered revenue do we earn each month?
3. Which 5 products bring in the most revenue?
4. Which product categories generate the most revenue?
5. Who are our top 5 customers by spending?
6. How many orders are placed each month?
7. What is the average value of a delivered order?
8. What percentage of orders are cancelled?
9. Which customers are at risk of churn? (no delivered order in the 90 days before 2026-12-01, i.e. before 2026-09-02)
10. Which customers are repeat customers (at least 2 delivered orders)?

## 📊 Key Findings

| # | Result |
|---|--------|
| 1 | Total delivered revenue is **₹4,11,600** (₹411,600) |
| 2 | **November 2026** was the best month (₹82,500); **August** was the weakest (₹2,500). December contains only 1 day of data |
| 3 | **Laptop** is the top product with ₹3,00,000 revenue (about 73% of the total), followed by Office Chair (₹40,000) and Desk (₹36,000) |
| 4 | **Electronics** earns ₹3,27,000 (about 79% of revenue), then Furniture (₹76,000), Stationery (₹5,100) and Accessories (₹3,500) |
| 5 | **Arun** (Chennai) is the top customer at ₹1,73,500, about 42% of all revenue; Priya (₹66,500) and Vikram (₹62,000) follow |
| 6 | Order volume peaks in **November** with 6 orders |
| 7 | Average delivered order value is **₹19,600** (21 delivered orders) |
| 8 | Cancellation rate is **8.33%** (2 of 24 orders) |
| 9 | **3 customers are at risk**: Sneha and Rohan (only cancelled orders, never a delivered one) and Divya (last delivered order on 2026-07-15) |
| 10 | **7 of 12 customers** are repeat customers; Arun leads with 4 delivered orders |

**Takeaway:** Revenue depends heavily on a few high-value items (laptops) and one big customer, so the store should protect those relationships and re-engage the at-risk customers.

## ▶️ How to Run the Project

### Option A – Use the ready-made database
1. Install **VS Code** and the **SQLite Viewer** extension (and optionally **SQLite** by alexcvzz).
2. Open the `store_sales_analysis` folder in VS Code.
3. Click `store_sales_database.db` to browse the tables.
4. Open `store_sales_analysis.sql`, select a query, and run it using the SQLite extension (`Ctrl+Shift+P` → **SQLite: Run Query**).

### Option B – Rebuild the database from scratch
If you have the `sqlite3` command-line tool installed:

```bash
sqlite3 store_sales_database.db < create_store_database.sql
sqlite3 store_sales_database.db < store_sales_analysis.sql
```

## 📁 Project Folder Structure

```
store_sales_analysis/
├── store_sales_database.db      # Ready-to-use SQLite database
├── create_store_database.sql    # Creates tables + inserts sample data
├── store_sales_analysis.sql     # 10 business queries with explanations
└── README.md                    # Project documentation
```

## 👩‍💻 Author

Yumna Yameen – B.Tech (Artificial Intelligence & Data Science)
