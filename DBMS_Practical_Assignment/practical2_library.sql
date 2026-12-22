-- Practical 2: Library Management System
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Department VARCHAR(50) NOT NULL
);

CREATE TABLE BOOK (
    Book_ID INT PRIMARY KEY,
    Book_Name VARCHAR(100) NOT NULL,
    Author VARCHAR(50),
    Price DECIMAL(8,2) CHECK (Price >= 0)
);

CREATE TABLE ISSUE (
    Issue_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Book_ID INT NOT NULL,
    Issue_Date DATE NOT NULL,
    FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
    FOREIGN KEY (Book_ID) REFERENCES BOOK(Book_ID)
);

INSERT INTO STUDENT VALUES
(1, 'Ani', 'CSE'),
(2, 'Rahul', 'CSE'),
(3, 'Priya', 'ECE');

INSERT INTO BOOK VALUES
(101, 'Database System Concepts', 'Silberschatz', 750.00),
(102, 'Clean Code', 'Robert Martin', 450.00),
(103, 'Introduction to Algorithms', 'CLRS', 900.00);

INSERT INTO ISSUE VALUES
(1, 1, 101, '2026-12-10'),
(2, 2, 103, '2026-12-11'),
(3, 1, 102, '2026-12-12');

-- Display all students
SELECT * FROM STUDENT;

-- Students who have issued books
SELECT DISTINCT s.Student_ID, s.Student_Name
FROM STUDENT s JOIN ISSUE i ON s.Student_ID = i.Student_ID;

-- Books costing more than 500
SELECT * FROM BOOK WHERE Price > 500;

-- Students who issued a particular book (Book_ID = 101)
SELECT s.Student_ID, s.Student_Name
FROM STUDENT s JOIN ISSUE i ON s.Student_ID = i.Student_ID
WHERE i.Book_ID = 101;
