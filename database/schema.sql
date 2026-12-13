-- Drop tables if they already exist (in reverse order of creation to avoid foreign key errors)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS users;

-- Create Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL,
    zip VARCHAR(10) NOT NULL,
    state VARCHAR(50) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    ssn VARCHAR(11) NOT NULL,
    security_question VARCHAR(255) NOT NULL,
    security_answer VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'CUSTOMER',
    employee_code VARCHAR(50) DEFAULT NULL
);

-- Create Flights Table 
CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(20) NOT NULL UNIQUE,
    from_city VARCHAR(50) NOT NULL,
    to_city VARCHAR(50) NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    total_seats INT NOT NULL,
    booked_seats INT DEFAULT 0,
    price DECIMAL(10,2) NOT NULL
);

-- Create Bookings Table
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    flight_id INT NOT NULL,
    booked_at DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id) ON DELETE CASCADE
);

-- Clear existing data from flights table
DELETE FROM flights;

-- Insert sample flight data 
INSERT INTO flights (flight_number, from_city, to_city, departure_time, arrival_time, total_seats, booked_seats, price) VALUES
('NY-101', 'New York', 'London', '2026-12-10 08:00:00', '2026-12-10 20:00:00', 150, 150, 450.00),
('NY-102', 'New York', 'London', '2026-12-10 14:00:00', '2026-12-11 02:00:00', 150, 80, 450.00),
('NY-201', 'New York', 'Paris', '2026-12-11 10:00:00', '2026-12-11 22:30:00', 200, 45, 550.00),
('NY-301', 'New York', 'Los Angeles', '2026-12-12 07:00:00', '2026-12-12 10:30:00', 180, 170, 299.99),
('NY-302', 'New York', 'Los Angeles', '2026-12-12 15:00:00', '2026-12-12 18:30:00', 180, 10, 299.99),
('NY-401', 'New York', 'Chicago', '2026-12-13 09:00:00', '2026-12-13 11:00:00', 100, 100, 150.00),
('NY-501', 'New York', 'Miami', '2026-12-14 12:00:00', '2026-12-14 15:00:00', 120, 60, 200.00),
('LN-101', 'London', 'New York', '2026-12-10 10:00:00', '2026-12-10 13:00:00', 150, 20, 450.00),
('LN-201', 'London', 'Paris', '2026-12-11 08:30:00', '2026-12-11 10:30:00', 100, 95, 120.00),
('LN-301', 'London', 'Dubai', '2026-12-12 18:00:00', '2026-12-13 04:00:00', 250, 110, 600.00),
('LN-401', 'London', 'Tokyo', '2026-12-13 11:00:00', '2026-12-14 07:00:00', 300, 250, 850.00),
('PR-101', 'Paris', 'New York', '2026-12-11 14:00:00', '2026-12-11 16:30:00', 200, 50, 550.00),
('PR-201', 'Paris', 'London', '2026-12-12 09:00:00', '2026-12-12 10:00:00', 100, 30, 120.00),
('PR-301', 'Paris', 'Rome', '2026-12-13 13:00:00', '2026-12-13 15:00:00', 80, 80, 180.00),
('LA-101', 'Los Angeles', 'New York', '2026-12-12 11:00:00', '2026-12-12 19:00:00', 180, 40, 299.99),
('LA-201', 'Los Angeles', 'Tokyo', '2026-12-13 12:00:00', '2026-12-14 16:00:00', 350, 300, 1100.00),
('LA-301', 'Los Angeles', 'Chicago', '2026-12-14 08:00:00', '2026-12-14 14:00:00', 150, 90, 250.00),
('CH-101', 'Chicago', 'New York', '2026-12-13 12:00:00', '2026-12-13 15:00:00', 100, 20, 150.00),
('CH-201', 'Chicago', 'Los Angeles', '2026-12-15 09:00:00', '2026-12-15 11:30:00', 150, 60, 250.00),
('MI-101', 'Miami', 'New York', '2026-12-14 16:00:00', '2026-12-14 19:00:00', 120, 30, 200.00),
('MI-201', 'Miami', 'Cancun', '2026-12-15 10:00:00', '2026-12-15 11:30:00', 100, 80, 180.00),
('NY-601', 'New York', 'London', '2026-12-20 08:00:00', '2026-12-20 20:00:00', 150, 50, 450.00),
('NY-602', 'New York', 'Paris', '2026-12-20 12:00:00', '2026-12-21 00:30:00', 200, 190, 550.00),
('NY-603', 'New York', 'Tokyo', '2026-12-21 01:00:00', '2026-12-22 04:00:00', 300, 300, 1200.00),
('LN-102', 'London', 'Dubai', '2026-12-20 22:00:00', '2026-12-21 08:00:00', 250, 240, 600.00),
('PR-102', 'Paris', 'New York', '2026-12-21 10:00:00', '2026-12-21 12:30:00', 200, 10, 550.00),
('LA-102', 'Los Angeles', 'New York', '2026-12-22 14:00:00', '2026-12-22 22:00:00', 180, 100, 299.99),
('CH-102', 'Chicago', 'Miami', '2026-12-22 08:00:00', '2026-12-22 12:00:00', 120, 0, 180.00),
('MI-102', 'Miami', 'Los Angeles', '2026-12-23 09:00:00', '2026-12-23 11:00:00', 150, 50, 250.00),
('NY-701', 'New York', 'San Francisco', '2026-12-15 07:00:00', '2026-12-15 10:00:00', 180, 150, 350.00),
('NY-702', 'New York', 'Seattle', '2026-12-16 09:00:00', '2026-12-16 12:00:00', 160, 160, 320.00),
('LA-401', 'Los Angeles', 'Seattle', '2026-12-17 08:00:00', '2026-12-17 10:30:00', 140, 20, 150.00),
('LA-402', 'Los Angeles', 'Miami', '2026-12-18 14:00:00', '2026-12-18 22:00:00', 180, 90, 280.00),
('LN-501', 'London', 'Rome', '2026-12-19 10:00:00', '2026-12-19 13:00:00', 120, 115, 150.00),
('PR-401', 'Paris', 'Berlin', '2026-12-20 08:00:00', '2026-12-20 09:30:00', 100, 80, 100.00),
('DU-101', 'Dubai', 'London', '2026-12-21 14:00:00', '2026-12-21 18:00:00', 250, 100, 600.00),
('TO-101', 'Tokyo', 'Los Angeles', '2026-12-22 17:00:00', '2026-12-23 10:00:00', 350, 200, 1100.00),
('NY-801', 'New York', 'London', '2026-12-25 08:00:00', '2026-12-25 20:00:00', 150, 0, 450.00),
('NY-802', 'New York', 'London', '2026-12-26 08:00:00', '2026-12-26 20:00:00', 150, 140, 450.00),
('NY-803', 'New York', 'Paris', '2026-12-27 10:00:00', '2026-12-27 22:30:00', 200, 150, 550.00),
('NY-804', 'New York', 'Los Angeles', '2026-12-28 07:00:00', '2026-12-28 10:30:00', 180, 180, 299.99),
('LN-202', 'London', 'New York', '2026-12-25 10:00:00', '2026-12-25 13:00:00', 150, 100, 450.00),
('LN-203', 'London', 'Paris', '2026-12-26 08:30:00', '2026-12-26 10:30:00', 100, 50, 120.00),
('PR-501', 'Paris', 'New York', '2026-12-27 14:00:00', '2026-12-27 16:30:00', 200, 100, 550.00),
('PR-502', 'Paris', 'London', '2026-12-28 09:00:00', '2026-12-28 10:00:00', 100, 90, 120.00),
('LA-501', 'Los Angeles', 'New York', '2026-12-25 11:00:00', '2026-12-25 19:00:00', 180, 80, 299.99),
('LA-502', 'Los Angeles', 'Tokyo', '2026-12-26 12:00:00', '2026-12-27 16:00:00', 350, 350, 1100.00),
('CH-301', 'Chicago', 'New York', '2026-12-27 12:00:00', '2026-12-27 15:00:00', 100, 60, 150.00),
('CH-302', 'Chicago', 'Los Angeles', '2026-12-28 09:00:00', '2026-12-28 11:30:00', 150, 120, 250.00),
('MI-301', 'Miami', 'New York', '2026-12-25 16:00:00', '2026-12-25 19:00:00', 120, 60, 200.00),
('MI-302', 'Miami', 'Cancun', '2026-12-26 10:00:00', '2026-12-26 11:30:00', 100, 20, 180.00),
('SF-101', 'San Francisco', 'New York', '2026-12-29 07:00:00', '2026-12-29 15:00:00', 180, 180, 350.00),
('SF-102', 'San Francisco', 'Seattle', '2026-12-30 09:00:00', '2026-12-30 11:00:00', 120, 80, 150.00),
('SE-101', 'Seattle', 'Los Angeles', '2026-12-29 08:00:00', '2026-12-29 10:30:00', 140, 100, 150.00),
('SE-102', 'Seattle', 'New York', '2026-12-30 10:00:00', '2026-12-30 18:00:00', 160, 160, 320.00),
('BE-101', 'Berlin', 'Paris', '2026-12-29 08:00:00', '2026-12-29 09:30:00', 100, 90, 100.00),
('RO-101', 'Rome', 'London', '2026-12-30 10:00:00', '2026-12-30 13:00:00', 120, 100, 150.00),
('DU-201', 'Dubai', 'London', '2026-12-29 14:00:00', '2026-12-29 18:00:00', 250, 250, 600.00),
('TO-201', 'Tokyo', 'Los Angeles', '2026-12-30 17:00:00', '2026-12-31 10:00:00', 350, 300, 1100.00),
('CA-101', 'Cancun', 'Miami', '2026-12-29 12:00:00', '2026-12-29 13:30:00', 100, 100, 180.00),
('CA-102', 'Cancun', 'Miami', '2026-12-30 14:00:00', '2026-12-30 15:30:00', 100, 80, 180.00),
('NY-911', 'New York', 'London', '2026-12-30 08:00:00', '2026-12-30 20:00:00', 150, 75, 450.00),
('NY-902', 'New York', 'Paris', '2026-12-30 12:00:00', '2026-12-31 00:30:00', 200, 100, 550.00),
('LN-302', 'London', 'Dubai', '2026-12-30 18:00:00', '2026-12-31 04:00:00', 250, 150, 600.00),
('PR-601', 'Paris', 'New York', '2026-12-30 14:00:00', '2026-12-30 16:30:00', 200, 200, 550.00);
