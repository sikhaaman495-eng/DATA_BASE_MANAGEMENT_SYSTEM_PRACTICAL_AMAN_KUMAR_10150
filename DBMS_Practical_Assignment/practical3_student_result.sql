-- Practical 3: Student Result Management System
CREATE DATABASE IF NOT EXISTS student_result_db;
USE student_result_db;

CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Semester INT NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE SUBJECT (
    Subject_ID INT PRIMARY KEY,
    Subject_Name VARCHAR(50) NOT NULL UNIQUE,
    Credits INT NOT NULL CHECK (Credits > 0)
);

CREATE TABLE RESULT (
    Result_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Subject_ID INT NOT NULL,
    Marks INT CHECK (Marks BETWEEN 0 AND 100),
    Grade CHAR(2),
    FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
    FOREIGN KEY (Subject_ID) REFERENCES SUBJECT(Subject_ID),
    UNIQUE (Student_ID, Subject_ID)
);

INSERT INTO STUDENT VALUES
(1,'Ani','CSE',3,'ani@college.edu'),(2,'Rahul','CSE',3,'rahul@college.edu'),
(3,'Priya','ECE',3,'priya@college.edu'),(4,'Sneha','CSE',3,'sneha@college.edu'),
(5,'Aman','ME',3,'aman@college.edu'),(6,'Kiran','CSE',3,'kiran@college.edu'),
(7,'Rohan','ECE',3,'rohan@college.edu'),(8,'Neha','CSE',3,'neha@college.edu'),
(9,'Vikas','CE',3,'vikas@college.edu'),(10,'Anjali','CSE',3,'anjali@college.edu');

INSERT INTO SUBJECT VALUES
(101,'DBMS',4),(102,'Data Structures',4),(103,'Python',3);

INSERT INTO RESULT VALUES
(1,1,101,85,'A'),(2,1,102,78,'B'),(3,1,103,90,'A'),
(4,2,101,70,'B'),(5,3,101,88,'A'),(6,4,101,92,'A'),
(7,5,101,65,'C'),(8,6,101,74,'B'),(9,7,101,81,'A'),
(10,8,101,95,'A'),(11,9,101,60,'C'),(12,10,101,89,'A');

SELECT * FROM STUDENT;
SELECT * FROM RESULT WHERE Marks >= 80;

UPDATE RESULT SET Marks = 87, Grade = 'A' WHERE Result_ID = 1;
DELETE FROM RESULT WHERE Result_ID = 12;

SELECT SUM(Marks) AS Total, AVG(Marks) AS Average,
       MAX(Marks) AS Highest, MIN(Marks) AS Lowest,
       COUNT(*) AS Total_Results
FROM RESULT;

SELECT Subject_ID, AVG(Marks) AS Avg_Marks
FROM RESULT
GROUP BY Subject_ID
HAVING AVG(Marks) > 70
ORDER BY Avg_Marks DESC;

CREATE VIEW Student_Result_View AS
SELECT s.Student_ID, s.Student_Name, sub.Subject_Name, r.Marks, r.Grade
FROM STUDENT s
JOIN RESULT r ON s.Student_ID = r.Student_ID
JOIN SUBJECT sub ON r.Subject_ID = sub.Subject_ID;

SELECT * FROM Student_Result_View ORDER BY Marks DESC;

CREATE INDEX idx_result_student ON RESULT(Student_ID);

-- JOIN query
SELECT s.Student_Name, sub.Subject_Name, r.Marks
FROM STUDENT s
JOIN RESULT r ON s.Student_ID = r.Student_ID
JOIN SUBJECT sub ON r.Subject_ID = sub.Subject_ID;

-- Nested query: students scoring above average
SELECT Student_Name FROM STUDENT
WHERE Student_ID IN (
    SELECT Student_ID FROM RESULT
    WHERE Marks > (SELECT AVG(Marks) FROM RESULT)
);

-- TCL demonstration
START TRANSACTION;
UPDATE RESULT SET Marks = Marks + 2 WHERE Student_ID = 2;
SAVEPOINT after_update;
UPDATE RESULT SET Marks = 0 WHERE Student_ID = 3;
ROLLBACK TO after_update;
COMMIT;

-- DCL demonstration (run as admin if required)
-- CREATE USER 'result_user'@'localhost' IDENTIFIED BY 'password123';
-- GRANT SELECT, INSERT ON student_result_db.* TO 'result_user'@'localhost';
-- REVOKE INSERT ON student_result_db.* FROM 'result_user'@'localhost';
