Library Management System | SQL Project


Project Overview

This project focuses on designing and analysing a relational database for a library. It manages information about branches, employees, books, members, book issues, and returns.

The main goal was to use SQL to organise library data and answer practical business questions related to book availability, member activity, rental income, overdue books, and branch operations.

Business Questions Answered

Which books are currently issued and not yet returned?

Which members have borrowed more than one book?

Which book categories generate the most rental income?

Which books have a rental price above a selected threshold?

Which employees work in each branch and who manages the branch?

Which members have overdue books?

Database Tables

The project uses six connected tables:

Branch — Stores branch details and manager information

Employees — Stores employee details, salary, and branch assignment

Books — Stores book title, category, author, price, and availability

Members — Stores registered member details

Issued Status — Stores book issue records

Return Status — Stores return details and book condition

SQL Concepts Used

CREATE TABLE

INSERT, UPDATE, and DELETE

Primary Keys and Foreign Keys

JOIN statements

GROUP BY and HAVING

Common Table Expressions (CTEs)

CREATE TABLE AS SELECT

Aggregate functions such as COUNT() and SUM()

Date functions and overdue-book calculations


Analysis Performed

Added a new book record to the database

Updated member address information

Deleted issue records where required

Retrieved books issued by a specific employee

Identified members with multiple book issues

Calculated rental income by book category

Created a table for books with rental prices above $7

Identified books that were issued but not returned

Found employees, branch details, and branch managers

Identified members with overdue books based on a 30-day return period


Tools Used

SQL

MySQL

Relational Database Design

Database Queries

Data Analysis


Project File
https://github.com/sneena-sri/sql_data-analysis/blob/main/Library_Management_System.sql


How to Use

Create a database named library_ms.

Run the table-creation queries from the SQL file.

Insert the required sample data.

Run the analysis queries one by one.

Review the results for library operations and reporting insights.


What I Learned

Designing relational database tables

Creating relationships using primary and foreign keys

Writing SQL queries for real-world business questions

Using joins and aggregate functions

Analyzing overdue books, member activity, and rental income


Final Note

This project helped me understand how SQL is used to manage real-world business data. It demonstrates how a structured database can support daily operations while also providing useful insights for decision-making.


Author

NEENASRI S

Aspiring Data Analyst | SQL | Excel | Power BI | Python/Pandas/Numpy

LinkedIn: https://www.linkedin.com/in/neena-sri-shankar-04938b38a/

GitHub: https://github.com/sneena-sri

