create database hotel_management_system;
use hotel_management_system;
#USERS TABLE
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100), 
    billing_address TEXT
);

#BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY(user_id) REFERENCES users(user_id)
);

#BOOKING_COMMERCIALS TABLE
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50),
    item_quality DECIMAL(10, 2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);
#ITEMS TABLE
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(50), 
    item_rate DECIMAL (10, 2)
);

#INSERTING DATA
INSERT INTO users VALUES
('u1', 'John Doe', '9999999999', 'john@example.com', 'City A'),
('u2', 'Jane Smith', '8888888888', 'jane@example.com', 'City B');

INSERT INTO bookings VALUES
('b1', '2021-11-10 10:00:00', '101', 'u1'),
('b2', '2021-11-15 12:00:00', '102', 'u1'),
('b3', '2021-10-05 10:00:00', '103', 'u2');

INSERT INTO booking_commercials VALUES 
('c1', 'b1', 'bill1', '2021-11-10', 'i1', 2),
('c2', 'b1', 'bill2', '2021-11-10', 'i2', 1),
('c3', 'b2', 'bill3', '2021-11-15', 'i2', 5),
('c4', 'b3', 'bill3', '2021-10-05', 'i1', 50);

INSERT INTO items VALUES 
('i1', 'Tawa Parath', 18),
('i2', 'Mix Veg', 89);

SELECT * FROM bookings;
SELECT * FROM items;
SELECT * FROM booking_commercials;
SELECT * FROM users;
