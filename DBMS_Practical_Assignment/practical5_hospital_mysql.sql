-- Practical 5 Part A: Hospital Management System (MySQL)
CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE PATIENT (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 0),
    Gender VARCHAR(10)
);

CREATE TABLE DOCTOR (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(50) NOT NULL,
    Specialization VARCHAR(50)
);

CREATE TABLE APPOINTMENT (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Appointment_Date DATE NOT NULL,
    FOREIGN KEY (Patient_ID) REFERENCES PATIENT(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES DOCTOR(Doctor_ID)
);

CREATE TABLE APPOINTMENT_AUDIT_LOG (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Appointment_ID INT,
    Action_Performed VARCHAR(50),
    Action_Time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO DOCTOR VALUES
(1,'Dr. Mehta','Cardiology'),
(2,'Dr. Singh','Neurology'),
(3,'Dr. Khan','Orthopedics');

DELIMITER //
CREATE PROCEDURE InsertPatient(
    IN p_id INT, IN p_name VARCHAR(50), IN p_age INT, IN p_gender VARCHAR(10)
)
BEGIN
    INSERT INTO PATIENT VALUES (p_id, p_name, p_age, p_gender);
END //

CREATE PROCEDURE DisplayAppointments()
BEGIN
    SELECT a.Appointment_ID, p.Patient_Name, d.Doctor_Name,
           d.Specialization, a.Appointment_Date
    FROM APPOINTMENT a
    JOIN PATIENT p ON a.Patient_ID = p.Patient_ID
    JOIN DOCTOR d ON a.Doctor_ID = d.Doctor_ID;
END //

CREATE TRIGGER trg_appointment_audit
AFTER INSERT ON APPOINTMENT
FOR EACH ROW
BEGIN
    INSERT INTO APPOINTMENT_AUDIT_LOG (Appointment_ID, Action_Performed)
    VALUES (NEW.Appointment_ID, 'New appointment inserted');
END //
DELIMITER ;

CALL InsertPatient(1, 'Ani', 20, 'Male');
CALL InsertPatient(2, 'Priya', 22, 'Female');
CALL InsertPatient(3, 'Rahul', 25, 'Male');

INSERT INTO APPOINTMENT VALUES
(101, 1, 1, '2026-12-22'),
(102, 2, 2, '2026-12-23'),
(103, 3, 3, '2026-12-24');

CALL DisplayAppointments();
SELECT * FROM APPOINTMENT_AUDIT_LOG;

-- Security: run as admin if required
-- CREATE USER 'hospital_user'@'localhost' IDENTIFIED BY 'password123';
-- GRANT SELECT, INSERT ON hospital_db.* TO 'hospital_user'@'localhost';
-- REVOKE INSERT ON hospital_db.* FROM 'hospital_user'@'localhost';

-- Backup (run in terminal, not inside MySQL):
-- mysqldump -u root -p hospital_db > hospital_backup.sql
-- Recovery:
-- mysql -u root -p hospital_db < hospital_backup.sql
