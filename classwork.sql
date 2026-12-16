SHOW DATABASES;

USE foodorder_db;

 SHOW TABLES;
 
DROP DATABASE dkte_db;

CREATE DATABASE dkte_db;

USE dkte_db;

CREATE TABLE students(
    rollno INT,
    name VARCHAR(20),
    email VARCHAR(50),
    city VARCHAR(15)
);

SELECT * FROM students;

INSERT INTO students(rollno, name,email, city) VALUES(1,"Anil","anil@gmail.com","mumbai");
INSERT INTO students(rollno, name,email, city) VALUES(2,"Mukesh","mukesh@gmail.com","pune");

UPDATE students SET city="mumbai" WHERE rollno = 2; 
UPDATE students SET city="pune" WHERE rollno = 1; 

DELETE FROM students WHERE rollno=1;

CREATE TABLE products(
    pid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20),
    price DECIMAL(7,2)
);

INSERT INTO products(name,price) VALUES("Pen",20);
INSERT INTO products(name,price) VALUES("Pencil",5);
INSERT INTO products(name,price) VALUES("Book",50);

CREATE DATABASE dkte_classwork_db;
USE dkte_classwork_db;
SOURCE E:\Sunbeam\Day1\iit-10-mern\Day02\Help.sql ;

SELECT * FROM emp;

SELECT empno,ename,sal FROM emp;

SELECT empno,ename,sal,sal*0.1 FROM emp;
SELECT empno,ename,sal,sal*0.1 AS tax FROM emp;

SELECT empno,ename,sal FROM emp;
SELECT empno,ename,sal FROM emp ORDER BY ename;

SELECT empno,ename,sal FROM emp ORDER BY sal;
SELECT empno,ename,sal FROM emp ORDER BY sal DESC;

SELECT * FROM emp LIMIT 5;

SELECT * FROM emp LIMIT 3,5;

SELECT * FROM emp ORDER BY sal DESC;
SELECT * FROM emp ORDER BY sal DESC LIMIT 1;

SELECT * FROM emp ORDER BY sal DESC LIMIT 1,1;

SELECT * FROM emp WHERE job = "MANAGER";

SELECT * FROM emp WHERE job="CLERK" AND deptno=20;

SELECT empno,ename,sal,job FROM emp;
SELECT dname,loc FROM dept;

SELECT empno,ename,sal,job, dname,loc FROM emp
INNER JOIN dept ON emp.deptno = dept.deptno;

SELECT empno,ename,sal,job,dept.deptno,dname,loc FROM emp
INNER JOIN dept ON emp.deptno = dept.deptno;

SELECT e.empno,e.ename,e.sal,e.job,d.deptno,d.dname,d.loc FROM emp e
INNER JOIN dept d ON e.deptno = d.deptno;

SELECT e.ename,e.sal,e.job,d.deptno,d.dname FROM emp e 
INNER JOIN dept d ON e.deptno = d.deptno WHERE e.job = "CLERK"

SELECT e.ename,e.sal,e.job,d.deptno,d.dname FROM emp e 
INNER JOIN dept d ON e.deptno = d.deptno ORDER BY e.deptno;