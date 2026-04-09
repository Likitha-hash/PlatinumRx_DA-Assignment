create database clinic_management_system;

use clinic_management_system;

#CLINICS TABLE
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50), 
    country VARCHAR(50)
);

#CUSTOMER TABLE
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

#CLINIC SALES TABLE
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime TIMESTAMP,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

#EXPENSES TABLE
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    datetime TIMESTAMP,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

#INSERTING DATA
INSERT INTO clinics VALUES
('c1', 'Clinic A', 'Hyderabad', 'Telangana', 'India'),
('c2', 'Clinic B', 'Hyderabad', 'Telangana', 'India'),
('c3', 'Clinic C', 'Hyderabad', 'Telangana', 'India');

INSERT INTO customer VALUES
('u1', 'Jon Doe', '9999999999'),
('u2', 'Jane', '8888888888');

INSERT INTO clinic_sales VALUES
('o1', 'b2', 'c1', 5000, '2021-01-10', 'online'),
('o2', 'u1', 'c1', 7000, '2021-01-15', 'offline'),
('o3', 'b2', 'c2', 3000, '2021-02-10', 'online');

INSERT INTO expenses VALUES
('e1', 'c1', 'Supplies', 2000, '2021-01-12'),
('e2', 'c2', 'Maintenance', 1000, '2021-02-15'),
('e3', 'c3', 'Supplies', 500, '2021-01-21');

SELECT * FROM clinics;
SELECT * FROM customer;
SELECT * FROM clinic_sales;
SELECT * FROM expenses;

SELECT DATABASE();