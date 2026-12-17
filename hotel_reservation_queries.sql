-- Hotel Reservation System for MariaDB / DBeaver
-- WARNING: Drops and recreates the five project tables, deleting their current data.

CREATE DATABASE IF NOT EXISTS hotel_reservation_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hotel_reservation_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS room_types;
DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE customers (
  customer_id INT NOT NULL AUTO_INCREMENT,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  email VARCHAR(150) NOT NULL,
  phone VARCHAR(30),
  PRIMARY KEY (customer_id),
  UNIQUE KEY uq_customers_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE room_types (
  room_type_id INT NOT NULL AUTO_INCREMENT,
  type_name VARCHAR(50) NOT NULL,
  max_guests INT NOT NULL,
  base_price DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (room_type_id),
  UNIQUE KEY uq_room_types_name (type_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE rooms (
  room_id INT NOT NULL AUTO_INCREMENT,
  room_number VARCHAR(10) NOT NULL,
  room_type_id INT NOT NULL,
  room_status VARCHAR(30) NOT NULL DEFAULT 'available',
  PRIMARY KEY (room_id),
  UNIQUE KEY uq_rooms_number (room_number),
  CONSTRAINT fk_rooms_type FOREIGN KEY (room_type_id)
    REFERENCES room_types (room_type_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE reservations (
  reservation_id INT NOT NULL AUTO_INCREMENT,
  customer_id INT NOT NULL,
  room_id INT NOT NULL,
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  booking_status VARCHAR(30) NOT NULL DEFAULT 'booked',
  PRIMARY KEY (reservation_id),
  CONSTRAINT fk_reservations_customer FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_reservations_room FOREIGN KEY (room_id)
    REFERENCES rooms (room_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE payments (
  payment_id INT NOT NULL AUTO_INCREMENT,
  reservation_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  payment_method VARCHAR(30),
  payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
  PRIMARY KEY (payment_id),
  CONSTRAINT fk_payments_reservation FOREIGN KEY (reservation_id)
    REFERENCES reservations (reservation_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Fictional sample records
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Emma', 'Wilson', 'emma.wilson@example.com', '+49-151-1111111'),
('Noah', 'Brown', 'noah.brown@example.com', '+49-151-2222222'),
('Olivia', 'Taylor', 'olivia.taylor@example.com', '+49-151-3333333'),
('Liam', 'Miller', 'liam.miller@example.com', '+49-151-4444444');

INSERT INTO room_types (type_name, max_guests, base_price) VALUES
('Single', 1, 75.00),
('Double', 2, 110.00),
('Deluxe', 2, 155.00),
('Family', 4, 190.00);

INSERT INTO rooms (room_number, room_type_id, room_status) VALUES
('101', 1, 'available'),
('102', 2, 'available'),
('201', 3, 'available'),
('202', 4, 'available');

INSERT INTO reservations
(customer_id, room_id, check_in, check_out, booking_status) VALUES
(1, 2, '2027-01-10', '2027-01-13', 'booked'),
(2, 3, '2027-01-12', '2027-01-15', 'booked'),
(3, 1, '2027-01-08', '2027-01-10', 'checked_out');

INSERT INTO payments (reservation_id, amount, payment_method, payment_status) VALUES
(1, 330.00, 'card', 'paid'),
(2, 465.00, 'online', 'paid'),
(3, 150.00, 'cash', 'paid');

-- Verify tables and example query results
SHOW TABLES;

SELECT r.room_number, rt.type_name, rt.base_price, r.room_status
FROM rooms r
JOIN room_types rt ON rt.room_type_id = r.room_type_id
ORDER BY r.room_number;

SELECT res.reservation_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       r.room_number, res.check_in, res.check_out, res.booking_status
FROM reservations res
JOIN customers c ON c.customer_id = res.customer_id
JOIN rooms r ON r.room_id = res.room_id
ORDER BY res.check_in;

SELECT payment_status, SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status;


USE hotel_reservation_db;

-- 1. Show all customers
SELECT * FROM customers;

-- 2. Show all rooms with prices
SELECT
    r.room_number,
    rt.type_name,
    rt.base_price,
    r.room_status
FROM rooms r
JOIN room_types rt
ON r.room_type_id = rt.room_type_id;

-- 3. Show all reservations
SELECT
    res.reservation_id,
    c.first_name,
    c.last_name,
    r.room_number,
    res.check_in,
    res.check_out,
    res.booking_status
FROM reservations res
JOIN customers c
ON res.customer_id = c.customer_id
JOIN rooms r
ON res.room_id = r.room_id;



USE hotel_reservation_db;

SELECT
    r.reservation_id,
    c.first_name,
    c.last_name,
    rm.room_number,
    r.check_in,
    r.check_out,
    r.booking_status
FROM reservations r
JOIN customers c
    ON r.customer_id = c.customer_id
JOIN rooms rm
    ON r.room_id = rm.room_id;



SELECT
    booking_status,
    COUNT(*) AS total_reservations
FROM reservations
GROUP BY booking_status;




SELECT
    rt.type_name,
    COUNT(r.reservation_id) AS total_reservations
FROM room_types rt
JOIN rooms rm
    ON rt.room_type_id = rm.room_type_id
LEFT JOIN reservations r
    ON rm.room_id = r.room_id
GROUP BY rt.type_name;


SELECT
    payment_method,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method;





SELECT
    type_name,
    base_price
FROM room_types
ORDER BY base_price DESC
LIMIT 1;



SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_paid
FROM customers c
JOIN reservations r
    ON c.customer_id = r.customer_id
JOIN payments p
    ON r.reservation_id = p.reservation_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_paid DESC;




SELECT
    r.reservation_id,
    c.first_name,
    c.last_name,
    r.booking_status
FROM reservations r
JOIN customers c
    ON r.customer_id = c.customer_id
LEFT JOIN payments p
    ON r.reservation_id = p.reservation_id
WHERE p.payment_id IS NULL;




SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_paid
FROM customers c
JOIN reservations r
    ON c.customer_id = r.customer_id
JOIN payments p
    ON r.reservation_id = p.reservation_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_paid DESC
LIMIT 1;