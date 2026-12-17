CREATE DATABASE  mern_web_db;

USE mern_web_db;

CREATE TABLE departments(
dept_id INT PRIMARY KEY AUTO_INCREMENT,
dept_name VARCHAR(50) UNIQUE  NOT NULL,
loc VARCHAR(50) NOT NULL
);

CREATE TABLE users(
id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
phone VARCHAR(15) UNIQUE,
city VARCHAR(50) NOT NULL,
role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
is_active BOOLEAN DEFAULT TRUE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
dept_id INT,

FOREIGN KEY(dept_id) REFERENCES departments(dept_id));

INSERT INTO departments(dept_id, dept_name, loc) VALUES(1, 'IT', 'Pune');
INSERT INTO departments(dept_id, dept_name, loc) VALUES(2, 'HR', 'Mumbai');
INSERT INTO departments(dept_id, dept_name, loc) VALUES(3, 'Finance', 'Nashik');
INSERT INTO departments(dept_id, dept_name, loc) VALUES(4, 'Marketing', 'Nagpur');
INSERT INTO departments(dept_id, dept_name, loc) VALUES(5, 'Sales', 'Kolhapur');

SELECT * FROM departments;

INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Rahul', 'Patil', 'rahul@gmail.com', '9000000001', 'Pune', 'ADMIN' , 1 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Priya', 'Sharma', 'priya@gmail.com', '9000000002', 'Mumbai', 'STAFF' , 2 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Amit', 'Deshmukh', 'amit@gmail.com', '9000000003', 'Pune', 'STAFF' , 1 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Sneha', 'Joshi', 'sneha@gmail.com', '9000000004', 'Nashik', 'STAFF' , 3 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Rohan', 'Shinde', 'rohan@gmail.com', '9000000005', 'Mumbai', 'ADMIN' , 2 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Neha', 'Pawar', 'neha@gmail.com', '9000000006', 'Pune', 'STAFF' , 1 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Akash', 'Kadam', 'akash@gmail.com', '9000000007', 'Nagpur', 'STAFF' , 4 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('pooja', 'jadhav', 'pooja@gmail.com', '9000000008', 'Kolhapur', 'STAFF' , 5 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Aditya', 'More', 'aditya@gmail.com', '9000000009', 'Pune', 'STAFF' , 1 );
INSERT INTO users(first_name, last_name, email, phone, city, role , dept_id) VALUES('Sakshi', 'Kulkarni', 'sakshi@gmail.com', '9000000010', 'Mumbai', 'ADMIN' , 2 );

SELECT * FROM departments;

SELECT * FROM users;

SELECT first_name, last_name, email, phone FROM users;

SELECT * FROM users WHERE city = 'Pune'; 

SELECT * FROM users WHERE role ='staff' and city = 'Pune';

SELECT * FROM users WHERE city = 'Mumbai' or city = 'Nashik';

SELECT * FROM users ORDER BY first_name ASC;

SELECT * FROM users ORDER BY id DESC LIMIT 5;

SELECT u.first_name, u.last_name , d.dept_name FROM users u INNER JOIN departments d ON
u.dept_id = d.dept_id;

SELECT u.first_name , u.last_name , u.email FROM users u INNER JOIN departments d ON
u.dept_id = d.dept_id WHERE d.dept_name = 'IT';

SELECT u.first_name, u.last_name , d.loc FROM users u INNER JOIN departments d ON u.dept_id = d.dept_id WHERE d.loc = 'Mumbai';

SELECT u.first_name , u.last_name  , d.dept_name FROM users u INNER JOIN departments d ON u.dept_id = d.dept_id WHERE role = 'ADMIN';

SELECT u.first_name, u.last_name , d.loc , d.dept_name FROM users u INNER JOIN departments d ON u.dept_id = d.dept_id WHERE d.loc = 'Pune';

SELECT u.id, u.first_name, u.last_name, u.email, u.phone, u.is_active, u.created_at, d.dept_name FROM users u INNER JOIN departments d ON u.dept_id = d.dept_id ORDER BY d.dept_name ASC ; 
