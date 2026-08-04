# MySQL-Code-College.
MySQL is a popular, open-source Relational Database Management System (RDBMS) used to store, manage, and retrieve structured data. It uses SQL (Structured Query Language) to perform operations on data and is widely known for its speed, reliability, and ease of use in web applications.

## ✨ Features.
* Data stored in structured tables (rows and columns).
* Supports relationships using Primary Keys and Foreign Keys.
* Ensures data integrity through ACID properties (with InnoDB engine).
* Open-source, fast, and lightweight compared to other RDBMS.

## ⚙️ Uses.
* Store and manage data for web applications.
* Build backend databases for CMS platforms (WordPress, Joomla).
* Perform complex queries, joins, and reporting.
* Power full-stack applications (MERN/LAMP stack).

## 🧠 Example.
```
MySQL
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(50)
);
INSERT INTO Students (id, name, course) VALUES (1, 'Himanshu', 'Computer Science');
SELECT * FROM Students WHERE name = 'Himanshu';
```
Stored Procedure Example
```
MySQL
DELIMITER //
CREATE PROCEDURE GreetStudent()
BEGIN
    SELECT CONCAT('Hello ', name) AS Greeting FROM Students WHERE id = 1;
END //
DELIMITER ;
CALL GreetStudent();
```

## 🛠️ Technologies.
* Database: MySQL (MySQL 8.0+).
* Language: SQL.
* Tools: MySQL Workbench, phpMyAdmin, MySQL Shell.

## 🎯 Conclusion.
MySQL is one of the most widely used open-source RDBMS technologies, essential for building fast, reliable, and scalable database-driven web applications.
