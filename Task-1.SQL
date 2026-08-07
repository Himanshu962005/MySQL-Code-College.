/* Create the Following Table in MySQL :
1. College (cname, city, caddress, cphone).
2. StaffJoins (sid, cname, dept, doj, post, salary).
3. Staffs (sid, sname, saddress, scontacts).
4. Teaching (sid, class, paperid, fsession, tsession).
5. Subject (paperid, subject, paper, papername).
*/
CREATE DATABASE College_DB;
USE College_DB;
CREATE TABLE College (
    cname     VARCHAR(50) PRIMARY KEY,
    city      VARCHAR(50),
    caddress  VARCHAR(100),
    cphone    VARCHAR(15)
);
INSERT INTO College (cname, city, caddress, cphone) VALUES
('C1', 'Raipur', 'MG Road, Raipur',      '0771-1234567'),
('C2', 'Bhilai', 'Civil Lines, Bhilai',  '0788-2345678'),
('C3', 'Durg',   'Station Road, Durg',   '0788-3456789');
CREATE TABLE Staffs (
    sid        VARCHAR(10) PRIMARY KEY,
    sname      VARCHAR(50),
    saddress   VARCHAR(100),
    scontacts  VARCHAR(15)
);
INSERT INTO Staffs (sid, sname, saddress, scontacts) VALUES
('S1', 'Manisha',    'Raipur', '9876543210'),
('S2', 'Rajesha',    'Bhilai', '9876543211'),
('S3', 'Amitabh',    'Durg',   '9876543212'),
('S4', 'Suresh Rao', 'Raipur', '9876543213'),
('N1', 'Deepak Nayak','Bhilai','9876543214');
CREATE TABLE StaffJoins (
    sid     VARCHAR(10),
    cname   VARCHAR(50),
    dept    VARCHAR(50),
    doj     DATE,
    post    VARCHAR(50),
    salary  DECIMAL(10,2),
    FOREIGN KEY (sid) REFERENCES Staffs(sid),
    FOREIGN KEY (cname) REFERENCES College(cname)
);
INSERT INTO StaffJoins (sid, cname, dept, doj, post, salary) VALUES
('S1', 'C1', 'Computer Science', '2005-06-15', 'Lecturer',             18000),
('S2', 'C1', 'Computer Science', '2010-07-01', 'Assistant Professor',  22000),
('S3', 'C2', 'Mathematics',      '2008-03-10', 'Lecturer',             16000),
('S4', 'C2', 'Physics',          '2012-01-20', 'Professor',            25000),
('N1', 'C1', 'Computer Science', '2015-08-05', 'Lecturer',             20000);
CREATE TABLE Subject (
    paperid    VARCHAR(10) PRIMARY KEY,
    subject    VARCHAR(50),
    paper      VARCHAR(50),
    papername  VARCHAR(50)0
);
INSERT INTO Subject (paperid, subject, paper, papername) VALUES
('P1', 'Computer',    'Data Structures', 'DS101'),
('P2', 'Computer',    'DBMS',            'DBMS101'),
('P3', 'Mathematics', 'Calculus',        'MATH101');
CREATE TABLE Teaching (
    sid       VARCHAR(10),
    class     VARCHAR(20),
    paperid   VARCHAR(10),
    fsession  VARCHAR(20),
    tsession  VARCHAR(20),
    FOREIGN KEY (sid) REFERENCES Staffs(sid),
    FOREIGN KEY (paperid) REFERENCES Subject(paperid)
);
INSERT INTO Teaching (sid, class, paperid, fsession, tsession) VALUES
('S1', 'BCA-I',  'P1', '2023', '2024'),
('S2', 'BCA-II', 'P2', '2023', '2024'),
('S3', 'BCA-I',  'P3', '2023', '2024');

-- Write the Queries to Perform the Following Operations ?
-- Q1. List the Name and Post of a Teacher Teaching a Computer Subject ?
SELECT s.sname, sj.post
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
JOIN Teaching t     ON s.sid = t.sid
JOIN Subject sub    ON t.paperid = sub.paperid
WHERE sub.subject = 'Computer';

-- Q2. List the Name and City of All Staff Working in your College ?
SELECT s.sname, c.city
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
JOIN College c      ON sj.cname = c.cname
WHERE c.cname = 'C1';   -- replace 'C1' with your college's cname

-- Q3. List the Name and City of All Staff Working in your College Who Earn More Than 15000 ?
SELECT s.sname, c.city
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
JOIN College c      ON sj.cname = c.cname
WHERE c.cname = 'C1' AND sj.salary > 15000;

-- Q4. Find the Staff Whose Date of Joining is 2005 ?
SELECT s.sname, sj.doj
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
WHERE YEAR(sj.doj) = 2005;

-- Q5. Find the Staff Whose Names Start with 'M' or 'R' and 'A' and/or 7 Characters Long ?
SELECT sname
FROM Staffs
WHERE LENGTH(sname) = 7
  AND (sname LIKE 'M%' OR sname LIKE 'R%' OR sname LIKE 'A%');

-- Q6. Modify the Database so that Staff N1 Now Works in C2 College ?
UPDATE StaffJoins
SET cname = 'C2'
WHERE sid = 'N1';

-- Q7. List Maximum, Average, Minimum Salary of Each College ?
SELECT cname,
       MAX(salary) AS max_salary,
       AVG(salary) AS avg_salary,
       MIN(salary) AS min_salary
FROM StaffJoins
GROUP BY cname;

-- Q8. Acquire Details of Staff by Name in a College or Each College ?
SELECT s.*, sj.*
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
WHERE s.sname = 'Manisha' AND sj.cname = 'C1';

-- Q9. List Names of Staff in Ascending Order According to Salary Who are Working in All Colleges ?
SELECT s.sname, sj.cname, sj.salary
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
ORDER BY sj.salary ASC;

-- Q10. Find the Staff that Earn a Higher Salary Who Earn Greater than the Average Salary of their College ?
SELECT s.sname, sj.cname, sj.salary
FROM Staffs s
JOIN StaffJoins sj ON s.sid = sj.sid
WHERE sj.salary > (
    SELECT AVG(sj2.salary)
    FROM StaffJoins sj2
    WHERE sj2.cname = sj.cname
);
