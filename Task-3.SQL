/* Create the Following Table MySQL :
Subject (paperid, subject, paper, papername).
Test (paperid, tdate, max, min).
Score (rollno, paperid, marks, attendance).
Students (admno, rollno, class, yearsem).
*/
CREATE DATABASE College_DB;
USE College_DB;
CREATE TABLE Subject (
    paperid     VARCHAR(10) PRIMARY KEY,
    subject     VARCHAR(50),
    paper       VARCHAR(50),
    papername   VARCHAR(50)
);
INSERT INTO Subject VALUES
('P01', 'DBMS',   'Paper1', 'Database Management'),
('P02', 'Maths',  'Paper1', 'Mathematics-II'),
('P03', 'DBMS',   'Paper2', 'Advanced DBMS');
CREATE TABLE Test (
    paperid     VARCHAR(10),
    tdate       DATE,
    max         INT,
    min         INT,
    FOREIGN KEY (paperid) REFERENCES subject(paperid)
);
INSERT INTO Test VALUES
('P01', '2026-03-10', 100, 40),
('P02', '2026-03-12', 100, 40),
('P03', '2026-03-14', 100, 40);
CREATE TABLE Students (
    admno       VARCHAR(10) PRIMARY KEY,
    rollno      VARCHAR(10) UNIQUE,
    class       VARCHAR(20),
    yearsem     VARCHAR(10)
);
INSERT INTO Students VALUES
('A001', 'R101', 'BCA-II', '2025-Sem4'),
('A002', 'R102', 'BCA-II', '2025-Sem4'),
('A003', 'R103', 'BCA-II', '2025-Sem4'),
('A004', 'R104', 'BCA-I',  '2025-Sem2'),
('A005', 'R105', 'BCA-II', '2025-Sem4');
CREATE TABLE Score (
    rollno      VARCHAR(10),
    paperid     VARCHAR(10),
    marks       INT,
    attendance  VARCHAR(10),   -- 'Present' / 'Absent'
    FOREIGN KEY (rollno) REFERENCES students(rollno),
    FOREIGN KEY (paperid) REFERENCES subject(paperid)
);
INSERT INTO Score VALUES
('R101', 'P01', 85, 'Present'),
('R102', 'P01', 55, 'Present'),
('R103', 'P01', 30, 'Absent'),
('R104', 'P02', 70, 'Present'),
('R105', 'P01', 65, 'Present'),
('R101', 'P03', 90, 'Present'),
('R102', 'P03', 45, 'Present');

-- Write the Queries to Perform the Following Operations ?
-- Q1. List Roll No of Students Who were Present in a Paper of a Subject ?
SELECT sc.rollno
FROM score sc
JOIN subject su ON sc.paperid = su.paperid
WHERE su.subject = 'DBMS'
  AND sc.attendance = 'Present';

-- Q2. List All Roll Numbers Who have Passed in First Division ?
SELECT sc.rollno, sc.paperid, sc.marks
FROM score sc
JOIN test t ON sc.paperid = t.paperid
WHERE sc.marks >= 0.60 * t.max;

-- Q3. List All Students in BCA-II Who have Scored Higher than Average in Your College ?
SELECT s.rollno, s.class, sc.paperid, sc.marks
FROM students s
JOIN score sc ON s.rollno = sc.rollno
WHERE s.class = 'BCA-II'
  AND sc.marks > (SELECT AVG(marks) FROM score);