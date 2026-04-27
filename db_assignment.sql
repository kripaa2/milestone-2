CREATE DATABASE db_assignment;
USE db_assignment;

--------------------------------------------------
-- SCENARIO 1: SMART CAMPUS HOSTEL MANAGEMENT
--------------------------------------------------

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    department VARCHAR(30)
);

CREATE TABLE Hostels (
    hostel_id INT PRIMARY KEY,
    hostel_name VARCHAR(50),
    gender VARCHAR(10)
);

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    hostel_id INT,
    room_number VARCHAR(10),
    capacity INT,
    FOREIGN KEY (hostel_id) REFERENCES Hostels(hostel_id)
);

CREATE TABLE Allocations (
    allocation_id INT PRIMARY KEY,
    student_id INT,
    room_id INT,
    allocation_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- Sample Data

INSERT INTO Students VALUES
(1,'Asha','9876500001','CSE'),
(2,'Rahul','9876500002','ISE'),
(3,'Megha','9876500003','ECE'),
(4,'Kiran','9876500004','CSE'),
(5,'Pooja','9876500005','ME'),
(6,'Ravi','9876500006','CE'),
(7,'Neha','9876500007','EEE'),
(8,'Ajay','9876500008','CSE'),
(9,'Sneha','9876500009','ISE'),
(10,'Vijay','9876500010','ECE');

INSERT INTO Hostels VALUES
(1,'Block A','Female'),
(2,'Block B','Male');

INSERT INTO Rooms VALUES
(101,1,'A101',2),
(102,1,'A102',2),
(201,2,'B201',3),
(202,2,'B202',3);

INSERT INTO Allocations VALUES
(1,1,101,'2026-01-10'),
(2,2,201,'2026-01-10'),
(3,3,102,'2026-01-11'),
(4,4,201,'2026-01-12'),
(5,5,202,'2026-01-12');

INSERT INTO Payments VALUES
(1,1,15000,'2026-01-15'),
(2,2,15000,'2026-01-15'),
(3,3,15000,'2026-01-16'),
(4,4,15000,'2026-01-17'),
(5,5,15000,'2026-01-17');

-- Queries

SELECT * FROM Students;

SELECT s.name, r.room_number
FROM Students s
JOIN Allocations a ON s.student_id=a.student_id
JOIN Rooms r ON a.room_id=r.room_id;

SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department;

SELECT SUM(amount) AS total_fee FROM Payments;

SELECT name FROM Students
WHERE department='CSE';

--------------------------------------------------
-- SCENARIO 2: MINI E-COMMERCE PLATFORM
--------------------------------------------------

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50) UNIQUE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments_Ecom (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Sample Data

INSERT INTO Customers VALUES
(1,'Anu','anu@gmail.com'),
(2,'Rohit','rohit@gmail.com'),
(3,'Divya','divya@gmail.com'),
(4,'Manoj','manoj@gmail.com'),
(5,'Nisha','nisha@gmail.com');

INSERT INTO Products VALUES
(1,'Laptop',55000,10),
(2,'Mouse',500,30),
(3,'Keyboard',1200,20),
(4,'Phone',25000,15),
(5,'Headset',1800,12);

INSERT INTO Orders VALUES
(1,1,'2026-02-01'),
(2,2,'2026-02-02'),
(3,3,'2026-02-03');

INSERT INTO Order_Items VALUES
(1,1,1,1),
(2,1,2,1),
(3,2,4,1),
(4,3,3,2);

INSERT INTO Payments_Ecom VALUES
(1,1,55500),
(2,2,25000),
(3,3,2400);

-- Queries

SELECT * FROM Products;

SELECT c.name, o.order_id
FROM Customers c
JOIN Orders o ON c.customer_id=o.customer_id;

SELECT product_name, price
FROM Products
WHERE price > 1000;

SELECT SUM(amount) AS revenue
FROM Payments_Ecom;

SELECT p.product_name, oi.quantity
FROM Products p
JOIN Order_Items oi ON p.product_id=oi.product_id;
