/* Create the Following Table MySQL :
Enrollment (enrollno, name, gender, DOB, address, phone).
Admission (admno, enrollno, course, yearsem, date, cname).
Feestructure (course_yearsem, fee).
Payment (billno, admno, amount, pdate, purpose).
*/
CREATE DATABASE College_DB;
USE College_DB;
CREATE TABLE Enrollment (
    enrollno   INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    gender     CHAR(1),
    DOB        DATE,
    address    VARCHAR(100),
    phone      VARCHAR(15)
);
INSERT INTO Enrollment (enrollno, name, gender, DOB, address, phone) VALUES
(1, 'Aarav Sharma',   'M', '2006-04-12', 'Durg, Chhattisgarh',       '9876543210'),
(2, 'Priya Verma',    'F', '2006-07-25', 'Bhilai, Chhattisgarh',     '9876543211'),
(3, 'Rohan Gupta',    'M', '2005-11-02', 'Durg, Chhattisgarh',       '9876543212'),
(4, 'Sneha Patel',    'F', '2006-01-19', 'Raipur, Chhattisgarh',     '9876543213'),
(5, 'Karan Singh',    'M', '2005-09-30', 'Durg, Chhattisgarh',       '9876543214'),
(6, 'Isha Nair',      'F', '2006-03-08', 'Bhilai, Chhattisgarh',     '9876543215');
CREATE TABLE Admission (
    adno       INT PRIMARY KEY,
    enrollno   INT,
    course     VARCHAR(30),
    yearsem    VARCHAR(10),   -- e.g. '2025-I'
    date       DATE,
    cname      VARCHAR(50),   -- college name
    FOREIGN KEY (enrollno) REFERENCES Enrollment(enrollno)
);
INSERT INTO Admission (adno, enrollno, course, yearsem, date, cname) VALUES
(101, 1, 'BCA', '2025-I', '2025-07-10', 'Sai College of Engineering'),
(102, 2, 'BCA', '2025-I', '2025-07-11', 'Durg Science College'),
(103, 3, 'BSc', '2025-I', '2025-07-12', 'Sai Institute of Technology'),
(104, 4, 'BCom','2024-I', '2024-07-15', 'Raipur Commerce College'),
(105, 5, 'BCA', '2025-I', '2025-07-14', 'Durg Science College'),
(106, 6, 'BSc', '2025-I', '2025-07-16', 'Bhilai Institute of Science');
CREATE TABLE Feestucture (
    course_yearsem VARCHAR(40) PRIMARY KEY,  -- e.g. 'BCA-2025-I'
    fee            DECIMAL(10,2)
);
INSERT INTO Feestucture (course_yearsem, fee) VALUES
('BCA-2025-I',  50000.00),
('BSc-2025-I',  40000.00),
('BCom-2024-I', 35000.00);
CREATE TABLE Payment (
    billno     INT PRIMARY KEY,
    admno      INT,
    amount     DECIMAL(10,2),
    pdate      DATE,
    purpose    VARCHAR(50),
    FOREIGN KEY (admno) REFERENCES Admission(adno)
);
INSERT INTO Payment (billno, admno, amount, pdate, purpose) VALUES
(1, 101, 50000.00, '2025-07-10', 'Full Fee'),
(2, 102, 25000.00, '2025-07-11', 'First Installment'),
(3, 103, 40000.00, '2025-07-12', 'Full Fee'),
(4, 104, 35000.00, '2024-07-15', 'Full Fee'),
(5, 105, 20000.00, '2025-07-14', 'First Installment'),
(6, 106, 40000.00, '2025-07-16', 'Full Fee');

-- Write the Queries to Perform the Following Operations.
-- Q1. Get Full Detail of All Students Who Took Admission this Year Class Wise ?
SELECT e.enrollno, e.name, e.gender, e.DOB, e.address, e.phone,
       a.course, a.yearsem, a.date, a.cname
FROM Enrollment e
JOIN Admission a ON e.enrollno = a.enrollno
WHERE YEAR(a.date) = YEAR(CURDATE())
ORDER BY a.course;

-- Q2. Get Details of Students Who Took Admission in Sai Colleges ?
SELECT e.enrollno, e.name, e.gender, e.address, a.course, a.cname
FROM Enrollment e
JOIN Admission a ON e.enrollno = a.enrollno
WHERE a.cname LIKE '%Sai%';

-- Q3. Calculate the Total Amount of Fees Collected in this Session ?
SELECT SUM(p.amount) AS total_fees_collected
FROM Payment p
JOIN Admission a ON p.admno = a.adno
WHERE YEAR(a.date) = YEAR(CURDATE());

-- Q4. List the Students Who have not Paid Full Fees in your College ?
SELECT e.name, a.course, a.yearsem, f.fee AS total_fee,
       COALESCE(SUM(p.amount), 0) AS paid_so_far,
       f.fee - COALESCE(SUM(p.amount), 0) AS balance_due
FROM Enrollment e
JOIN Admission a  ON e.enrollno = a.enrollno
JOIN Feestucture f ON f.course_yearsem = CONCAT(a.course, '-', a.yearsem)
LEFT JOIN Payment p ON p.admno = a.adno
WHERE a.cname = 'Durg Science College'
GROUP BY e.name, a.course, a.yearsem, f.fee
HAVING paid_so_far < f.fee;

-- Q5. List the Number of Admissions in your College Every Year ?
SELECT YEAR(a.date) AS admission_year, COUNT(*) AS total_admissions
FROM Admission a
WHERE a.cname = 'Durg Science College'
GROUP BY YEAR(a.date)
ORDER BY admission_year;

-- Q6. List the Students in Colleges in your City Who Also Live in your City ?
SELECT e.name, e.address, a.cname
FROM Enrollment e
JOIN Admission a ON e.enrollno = a.enrollno
WHERE a.cname LIKE '%Durg%'
  AND e.address LIKE '%Durg%';