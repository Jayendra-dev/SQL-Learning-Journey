--  A Complete Example Using All Ten Types

create database customer;
use customer;
CREATE TABLE orders (
 order_id BIGINT,
 customer_id INT,
 country_code CHAR(2),
 customer_name VARCHAR(80),
 order_note TEXT,
 total_amount DECIMAL(10,2),
 discount_rate FLOAT,
 order_date DATE,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 is_paid BOOLEAN DEFAULT FALSE
);
INSERT INTO orders (order_id, customer_id, country_code, customer_name,
 order_note, total_amount, discount_rate, order_date, is_paid)
VALUES (5000000001, 101, 'IN', 'Jayendra',
 'Please deliver after 6 PM', 2499.50, 0.15, '2026-11-23', TRUE);
 select*from orders;