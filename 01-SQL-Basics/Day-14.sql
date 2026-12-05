CREATE DATABASE IF NOT EXISTS join_lab;
USE join_lab;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
city VARCHAR(40)
);
CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
amount DECIMAL(10,2),
status VARCHAR(20)
);
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT NULL,
manager_id INT NULL,
salary DECIMAL(10,2)
);
CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(60)
);
CREATE TABLE enrollments (
enrollment_id INT PRIMARY KEY,
student_id INT,
student_name VARCHAR(50),
course_id INT,
marks INT
);
CREATE TABLE payments (
payment_id INT PRIMARY KEY,
order_id INT,
paid_amount DECIMAL(10,2),
payment_date DATE
);
INSERT INTO customers VALUES
(1,'Asha','Chennai'),(2,'Bala','Puducherry'),
(3,'Charan','Chennai'),(4,'Divya','Bengaluru'),
(5,'Eshan','Hyderabad');
INSERT INTO orders VALUES
(101,1,'2026-01-05',1200,'Delivered'),
(102,1,'2026-01-10',800,'Pending'),
(103,2,'2026-02-02',1500,'Delivered'),
(104,4,'2026-02-12',2200,'Cancelled'),
(105,9,'2026-02-15',500,'Delivered'),
(106,3,'2026-03-01',900,'Delivered');
INSERT INTO departments VALUES
(10,'Analytics'),(20,'Engineering'),(30,'HR'),(40,'Sales');
INSERT INTO employees VALUES
(1,'Meera',10,NULL,60000),
(2,'Kiran',20,1,55000),
(3,'Nila',10,1,52000),
(4,'Arun',30,2,45000),
(5,'Ravi',NULL,2,40000),
(6,'Sara',40,2,48000);
INSERT INTO courses VALUES
(501,'SQL'),(502,'Python'),(503,'Statistics'),(504,'Machine Learning');
INSERT INTO enrollments VALUES
(1,1001,'Anu',501,88),(2,1001,'Anu',502,91),
(3,1002,'Binu',501,72),(4,1003,'Charu',503,95),
(5,1004,'Dev',502,67),(6,1005,'Esha',501,84);
INSERT INTO payments VALUES
(1,101,1200,'2026-01-06'),(2,102,300,'2026-01-11'),
(3,103,1500,'2026-02-03'),(4,106,900,'2026-03-02');


-- Q1. Show every order together with the name of the customer who placed it.
select c.customer_name,o.order_id,c.customer_id,o.order_id from orders as o
inner join customers as c
on o.customer_id=c.customer_id;
-- Q2. List customer names and their order IDs. Show only the matching pairs.
select c.customer_name,o.order_id from orders as o inner join customers as c on o.customer_id=c.customer_id;

-- Q3. Show order ID, customer name, order date, and amount.
select o.order_id,c.customer_name ,order_date,amount from orders o inner join customers c on o.customer_id =c.customer_id order by o.order_id;
-- Q4. Find all orders placed by customers from Chennai.
select c.customer_name,o.order_id,c.city from orders o inner join customers c on o.customer_id=c.customer_id where c.city='chennai';

-- Q5. Show delivered orders with customer names.
SELECT o.order_id, c.customer_name, o.amount
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.status = 'Delivered';

-- Q6. Display orders whose amount is greater than 1000, with the customer name.
SELECT o.order_id, c.customer_name, o.amount
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.amount > 1000;

-- Q7. Show each employee with the name of their department.
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- Q8. List course names and the students enrolled in each course.
select c.course_name,e.student_id,e.student_name
from course as c
inner join enrollments as e
on c.course_id=e.course_id; 
-- Q9. Show student name, course name, and marks.
select e.student_name ,c.course_name,e.marks 
from course c
inner join enrollments e
on c.course_id=e.course_id;
-- Q10. Find students who scored at least 85, showing their course.
select e.student_name,c.course_name
from course c
inner join enrollments e
on e.course_id=c.course_id;