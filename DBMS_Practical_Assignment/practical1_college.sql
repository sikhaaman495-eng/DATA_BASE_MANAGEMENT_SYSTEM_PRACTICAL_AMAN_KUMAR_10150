-- Practical 1: College Database
CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

CREATE TABLE DEPARTMENT (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL UNIQUE,
    Location VARCHAR(50)
);

CREATE TABLE FACULTY (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

CREATE TABLE COURSE (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50) NOT NULL,
    Credits INT CHECK (Credits > 0),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

CREATE TABLE ENROLLMENT (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Enroll_Date DATE,
    FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID),
    UNIQUE (Student_ID, Course_ID)
);

INSERT INTO DEPARTMENT VALUES
(1, 'Computer Science', 'Block A'),
(2, 'Electronics', 'Block B');

INSERT INTO FACULTY VALUES
(101, 'Dr. Sharma', 'sharma@college.edu', 1),
(102, 'Dr. Verma', 'verma@college.edu', 2);

INSERT INTO STUDENT VALUES
(1, 'Ani', 'ani@college.edu', 1),
(2, 'Rahul', 'rahul@college.edu', 1),
(3, 'Priya', 'priya@college.edu', 2);

INSERT INTO COURSE VALUES
(501, 'DBMS', 4, 1),
(502, 'Data Structures', 4, 1),
(503, 'Digital Electronics', 3, 2);

INSERT INTO ENROLLMENT VALUES
(1, 1, 501, '2026-12-01'),
(2, 1, 502, '2026-12-01'),
(3, 3, 503, '2026-12-02');

SELECT * FROM DEPARTMENT;
SELECT * FROM STUDENT;
SELECT s.Student_Name, c.Course_Name
FROM STUDENT s
JOIN ENROLLMENT e ON s.Student_ID = e.Student_ID
JOIN COURSE c ON e.Course_ID = c.Course_ID;
