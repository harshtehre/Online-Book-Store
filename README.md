# Online Book Store Database Analysis using PostgreSQL

## 📌 Overview

This repository contains my practical SQL learning work based on an Online Book Store database using **PostgreSQL**.

The objective was to practise SQL queries, understand relationships between database tables, and extract meaningful insights from bookstore data.

## 🗄️ Database Structure

The database consists of three interconnected tables:

| Table | Description |
|---|---|
| Books | Book titles, authors, genres, publication years, prices and stock |
| Customer | Customer names, email addresses, phone numbers, cities and countries |
| Orders | Order dates, book references, quantities and total amounts |

## 🛠️ Tools & Technologies

- PostgreSQL
- pgAdmin
- SQL
- CSV datasets

## 📚 SQL Concepts Practised

I worked through **20 SQL queries**, divided into Basic and Advanced levels.

### Basic Queries

- Filtering records using `WHERE`
- Applying date ranges using `BETWEEN`
- Sorting results using `ORDER BY`
- Retrieving unique values using `DISTINCT`
- Limiting results using `LIMIT`
- Performing calculations using `SUM()`

### Advanced Queries

- Combining tables using `INNER JOIN` and `LEFT JOIN`
- Grouping records using `GROUP BY`
- Filtering grouped results using `HAVING`
- Calculating totals using `SUM()`
- Finding averages using `AVG()`
- Counting records using `COUNT()`
- Handling NULL values using `COALESCE()`

## 📊 Key Analysis Areas

The SQL queries explored:

1. Books based on genre and publication year.
2. Customers based on their locations.
3. Orders within a specific date range.
4. Total books sold across different genres.
5. Average price of Fantasy books.
6. Customers with multiple orders.
7. Most frequently ordered books.
8. Top 3 most expensive Fantasy books.
9. Author-wise book sales quantities.
10. Customer spending patterns.
11. Total revenue and remaining book stock.

## 📈 Sample Insights

Based on the query outputs:

- Mystery recorded 504 books sold.
- Science Fiction recorded 447 books sold.
- Fantasy recorded 446 books sold.
- The highest customer spending identified was $1,398.90.

These findings demonstrate how SQL queries can help explore sales patterns and customer purchasing behaviour.

## 📁 Repository Contents

- `Online Book Store.sql` – SQL table creation and analysis queries.
- CSV dataset files – Data used for the database, if included.
- `screenshots/` – Selected SQL query outputs and database structure.

## 🎯 Learning Outcomes

Through this work, I practised:

- Writing SQL queries in PostgreSQL.
- Understanding relational database structures.
- Working with multiple tables and joins.
- Performing data aggregation and filtering.
- Extracting useful information from structured data.

This experience strengthened my understanding of SQL and its application in **Database Management and Data Analytics**.

---

**Technologies:** PostgreSQL | SQL | pgAdmin | Data Analytics

