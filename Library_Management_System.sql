-- Project - 2 : Library Management System

use library_ms;
/*-- Create branch table

DROP TABLE IF EXISTS branch;

CREATE TABLE branch (
    branch_id VARCHAR(10) PRIMARY KEY,
    manager_id VARCHAR(10),
    branch_address VARCHAR(55),
    contact_no VARCHAR(10)
);

-- Create employees table

DROP TABLE IF EXISTS employees;

CREATE TABLE employees
(
    emp_id VARCHAR(10) PRIMARY KEY,
    emp_name VARCHAR(25),
    position VARCHAR(15),
    salary INT,
    branch_id VARCHAR(25) 
);

-- Create books table

DROP TABLE IF EXISTS books;

CREATE TABLE books
(
    isbn VARCHAR(20) PRIMARY KEY,
    book_title VARCHAR(75),
    category VARCHAR(10),
    rental_price FLOAT,
    status VARCHAR(15),
    author VARCHAR(35),
    publisher VARCHAR(55)

);

-- Create members table

DROP TABLE IF EXISTS members;

CREATE TABLE members
(
    member_id VARCHAR(10) PRIMARY KEY,
    member_name VARCHAR(25),
    member_address VARCHAR(75),
    reg_date DATE
);

-- Create issued_status table

DROP TABLE IF EXISTS issued_status;

CREATE TABLE issued_status
(
    issued_id VARCHAR(10) PRIMARY KEY,
    issued_member_id VARCHAR(10),   
    issued_book_name VARCHAR(75),
    issued_date DATE,
    issued_book_isbn VARCHAR(25),  
    issued_emp_id VARCHAR(10)  

);

-- Create return_status table

DROP TABLE IF EXISTS return_status;

CREATE TABLE return_status
(
    return_id VARCHAR(10) PRIMARY KEY,
    issued_id VARCHAR(10),
    return_book_name VARCHAR(75),
    return_date DATE,
    return_book_isbn VARCHAR(20)
);

-- FOREIGN KEY
ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_books
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_employees
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);

ALTER TABLE employees
ADD CONSTRAINT fk_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_issued_status
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);

select * from books;*/

-- Project Task

-- Task 1. Create a New Book Record -- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"
/*INSERT INTO books(isbn, book_title, category, rental_price, status, author, publisher)
VALUES
('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');*/
SELECT * FROM books;

-- Task 2: Update an Existing Member's Address

SET SQL_SAFE_UPDATES = 0;

UPDATE members
SET member_address = '125 Main St'
WHERE member_id = 'C101';
SELECT * FROM members;

SET SQL_SAFE_UPDATES = 0;

-- Task 3: Delete a Record from the Issued Status Table 
-- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.
delete from issued_status
where issued_id='IS121';
select * from issued_status;

-- Task 4: Retrieve All Books Issued by a Specific Employee 
-- Objective: Select all books issued by the employee with emp_id = 'E101'.
select * from issued_status
where issued_emp_id='E101';

-- Task 5: List Members Who Have Issued More Than One Book 
-- Objective: Use GROUP BY to find members who have issued more than one book.
select i.issued_emp_id,e.emp_name, count(distinct i.issued_id) as book_count
from issued_status i join employees e on i.issued_emp_id = e.emp_id
group by i.issued_emp_id, e.emp_name
having count(distinct i.issued_id)>1
order by book_count desc;

select * from issued_status;

-- CTAS
-- Task 6: Create Summary Tables: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**
with total_count as (select b.isbn, b.book_title, count(i.issued_id) as book_count
from books b join issued_status i on b.isbn = i.issued_book_isbn
group by b.isbn, b.book_title
order by book_count desc)

select * from total_count;

-- Task 7. Retrieve All Books in a Specific Category:
select * from books
where category='Classic';

-- Task 8: Find Total Rental Income by Category:
select b.category, sum(b.rental_price) as total_rental, count(*) as count
from books b join issued_status i on b.isbn=i.issued_book_isbn
group by b.category
order by total_rental desc;

-- Task 9: List Members Who Registered in the Last 180 Days:
select * from members
where reg_date >= (select date_sub(max(reg_date),interval 180 day) from members);

-- task 10 List Employees with Their Branch Manager's Name and their branch details:
SELECT
    e1.*,
    b.branch_id,
    e2.emp_name AS manager_name
FROM employees AS e1
JOIN branch AS b
    ON e1.branch_id = b.branch_id
JOIN employees AS e2
    ON b.manager_id = e2.emp_id;

-- Task 11. Create a Table of Books with Rental Price Above a Certain Threshold 7USD:
CREATE TABLE books_price_greater_than_seven
AS    
SELECT * FROM Books
WHERE rental_price > 7;

SELECT * FROM 
books_price_greater_than_seven;

-- Task 12: Retrieve the List of Books Not Yet Returned
select distinct i.issued_book_name
from issued_status i left join return_status r on i.issued_id = r.issued_id
where r.return_id is null;

select * from return_status;

INSERT INTO issued_status(issued_id, issued_member_id, issued_book_name, issued_date, issued_book_isbn, issued_emp_id)
VALUES
('IS151', 'C118', 'The Catcher in the Rye', CURRENT_DATE - INTERVAL 24 day,  '978-0-553-29698-2', 'E108'),
('IS152', 'C119', 'The Catcher in the Rye', CURRENT_DATE - INTERVAL 13 day,  '978-0-553-29698-2', 'E109'),
('IS153', 'C106', 'Pride and Prejudice', CURRENT_DATE - INTERVAL 7 day,  '978-0-14-143951-8', 'E107'),
('IS154', 'C105', 'The Road', CURRENT_DATE - INTERVAL 32 day,  '978-0-375-50167-0', 'E101');

-- Adding new column in return_status

ALTER TABLE return_status
ADD Column book_quality VARCHAR(15) DEFAULT('Good');

SET SQL_SAFE_UPDATES = 0;

UPDATE return_status
SET book_quality = 'Damaged'
WHERE issued_id 
    IN ('IS112', 'IS117', 'IS118');
SELECT * FROM return_status;

/* Task 13: 
Identify Members with Overdue Books
Write a query to identify members who have overdue books (assume a 30-day return period). 
Display the member's_id, member's name, book title, issue date, and days overdue.
*/

-- issued_status == members == books == return_status
-- filter books which is not return
-- overdue > 30 
select i.issued_member_id, m.member_name, b.book_title, i.issued_date, DATEDIFF(CURRENT_DATE, i.issued_date) as overdue from issued_status i join members m on i.issued_member_id = m.member_id
join books b on i.issued_book_isbn = b.isbn
left join return_status rs on i.issued_id = rs.issued_id
where rs.return_date is null and DATEDIFF(CURRENT_DATE, i.issued_date) > 30
order by i.issued_member_id;

