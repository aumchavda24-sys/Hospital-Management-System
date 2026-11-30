-- CREATE DATABASE hospital_management;
-- USE hospital_management;

-- ==========
-- 1. DATABASE SCHEMA (TABLES & RELATIONSHIPS)
-- ==========

-- 1. Patients Table
-- CREATE TABLE Patients (
--     patient_id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     dob DATE NOT NULL,
--     gender ENUM('Male', 'Female', 'Other') NOT NULL,
--     phone_number VARCHAR(20),
--     email VARCHAR(100) UNIQUE,
--     address VARCHAR(255),
--     registration_date DATE NOT NULL
-- );

-- 2. Doctors Table
-- CREATE TABLE Doctors (
--     doctor_id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     specialization VARCHAR(100) NOT NULL,
--     phone_number VARCHAR(20),
--     email VARCHAR(100) UNIQUE,
--     available_days VARCHAR(100),
--     consultation_fee DECIMAL(10, 2) NOT NULL,
--     experience_years INT DEFAULT 0
-- );

-- 3. Departments Table
-- CREATE TABLE Departments (
--     department_id INT AUTO_INCREMENT PRIMARY KEY,
--     department_name VARCHAR(100) NOT NULL UNIQUE
-- );

-- 4. Doctor_Department (Mapping Table for Many-to-Many Relationship)
-- CREATE TABLE Doctor_Department (
--     doctor_id INT NOT NULL,
--     department_id INT NOT NULL,
--     PRIMARY KEY (doctor_id, department_id),
--     FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
--     FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE CASCADE
-- );

-- 5. Appointments Table
-- CREATE TABLE Appointments (
--     appointment_id INT AUTO_INCREMENT PRIMARY KEY,
--     patient_id INT NOT NULL,
--     doctor_id INT NOT NULL,
--     appointment_date DATETIME NOT NULL,
--     status ENUM('Scheduled', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Scheduled',
--     FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
--     FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE
-- );

-- 6. Medical_Records Table
-- Note: admission_date and discharge_date are included to support stay duration calculation in Task 9
-- CREATE TABLE Medical_Records (
--     record_id INT AUTO_INCREMENT PRIMARY KEY,
--     patient_id INT NOT NULL,
--     doctor_id INT NOT NULL,
--     diagnosis VARCHAR(255) NOT NULL,
--     prescription TEXT,
--     treatment_date DATE NOT NULL,
--     admission_date DATE NULL,
--     discharge_date DATE NULL,
--     FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
--     FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE
-- );

-- 7. Billing Table
-- CREATE TABLE Billing (
--     invoice_id INT AUTO_INCREMENT PRIMARY KEY,
--     patient_id INT NOT NULL,
--     appointment_id INT NOT NULL,
--     amount DECIMAL(10, 2) NOT NULL,
--     payment_status ENUM('Paid', 'Pending', 'Cancelled') NOT NULL DEFAULT 'Pending',
--     payment_date DATE NULL,
--     FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
--     FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE CASCADE
-- );

-- =====
-- SAMPLE SEED DATA (For Testing & Verification)
-- =====

-- INSERT INTO Departments (department_name) VALUES
-- ('Cardiology'), ('Neurology'), ('Dermatology'), ('Orthopedics'), ('General Medicine');

-- INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee, experience_years) VALUES
-- ('  Dr. Rajesh Sharma  ', 'Cardiology', '9876543210', 'rajesh.sharma@hospital.com', 'Mon, Wed, Fri', 1500.00, 18),
-- ('Dr. Priya Nair', 'Neurology', '9876543211', 'priya.nair@hospital.com', 'Tue, Thu, Sat', 1200.00, 10),
-- ('  Dr. Amit Patel', 'Dermatology', '9876543212', 'amit.patel@hospital.com', 'Mon-Fri', 800.00, 4),
-- ('Dr. Sneha Verma  ', 'Orthopedics', NULL, 'sneha.verma@hospital.com', 'Wed, Fri', 1100.00, 12),
-- ('Dr. Vikram Joshi', 'General Medicine', '9876543214', 'vikram.joshi@hospital.com', 'Mon-Sat', 600.00, 20);

-- INSERT INTO Doctor_Department (doctor_id, department_id) VALUES
-- (1, 1), (2, 2), (3, 3), (4, 4), (5, 5);

-- INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date) VALUES
-- ('Aarav Mehta', '1990-05-14', 'Male', '9123456780', 'aarav@example.com', '12 MG Road, Ahmedabad', DATE_SUB(CURDATE(), INTERVAL 2 MONTH)),
-- ('Diya Kapoor', '1985-11-22', 'Female', NULL, 'diya@example.com', '45 Park Street, Mumbai', DATE_SUB(CURDATE(), INTERVAL 6 MONTH)),
-- ('Rohan Desai', '1978-03-09', 'Male', '9123456782', 'rohan@example.com', '78 Ring Road, Surat', DATE_SUB(CURDATE(), INTERVAL 14 MONTH)),
-- ('Ananya Singh', '1995-07-30', 'Female', '9123456783', 'ananya@example.com', '90 Civil Lines, Delhi', DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
-- ('Kabir Rao', '2000-01-19', 'Male', NULL, 'kabir@example.com', '33 Station Road, Pune', DATE_SUB(CURDATE(), INTERVAL 8 MONTH)),
-- ('Meera Iyer', '1992-09-10', 'Female', '9123456785', 'meera@example.com', '18 Lake View, Bengaluru', DATE_SUB(CURDATE(), INTERVAL 3 MONTH));

-- INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
-- (1, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), 'Completed'),
-- (2, 2, DATE_SUB(NOW(), INTERVAL 15 DAY), 'Completed'),
-- (3, 3, DATE_ADD(NOW(), INTERVAL 5 DAY), 'Scheduled'),
-- (4, 3, DATE_ADD(NOW(), INTERVAL 7 DAY), 'Scheduled'),
-- (5, 1, DATE_SUB(NOW(), INTERVAL 8 MONTH), 'Cancelled'),
-- (1, 3, DATE_SUB(NOW(), INTERVAL 5 DAY), 'Completed');

-- INSERT INTO Medical_Records (patient_id, doctor_id, diagnosis, prescription, treatment_date, admission_date, discharge_date) VALUES
-- (1, 1, 'Hypertension', 'Amlodipine 5mg', DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL 22 DAY), DATE_SUB(CURDATE(), INTERVAL 20 DAY)),
-- (2, 2, 'Migraine', 'Sumatriptan 50mg', DATE_SUB(CURDATE(), INTERVAL 15 DAY), NULL, NULL),
-- (1, 3, 'Contact Dermatitis', 'Hydrocortisone Cream', DATE_SUB(CURDATE(), INTERVAL 5 DAY), NULL, NULL),
-- (1, 1, 'Routine Cardiac Check', 'Aspirin 75mg', DATE_SUB(CURDATE(), INTERVAL 2 DAY), NULL, NULL);

-- INSERT INTO Billing (patient_id, appointment_id, amount, payment_status, payment_date) VALUES
-- (1, 1, 2500.00, 'Paid', DATE_SUB(CURDATE(), INTERVAL 20 DAY)),
-- (2, 2, 1800.00, 'Paid', DATE_SUB(CURDATE(), INTERVAL 15 DAY)),
-- (3, 3, 800.00, 'Pending', NULL),
-- (1, 6, 1200.00, 'Paid', DATE_SUB(CURDATE(), INTERVAL 5 DAY));

-- =====
-- TASKS & FUNCTIONALITIES
-- =====

-- =====
-- 1. Implement CRUD Operations
-- =====
-- INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date)
-- VALUES ('Neha Gupta', '1993-04-12', 'Female', '9988776655', 'neha.gupta@example.com', '22 SG Highway, Ahmedabad', CURDATE());

-- INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee, experience_years)
-- VALUES ('Dr. Karan Malhotra', 'Cardiology', '9988776644', 'karan.m@hospital.com', 'Mon, Thu', 1400.00, 9);

-- INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
-- VALUES (1, 2, DATE_ADD(NOW(), INTERVAL 10 DAY), 'Scheduled');

-- Update patient details when they change addresses
-- UPDATE Patients
-- SET address = '101 Satellite Road, Ahmedabad'
-- WHERE patient_id = 1;

-- SET SQL_SAFE_UPDATES = 0;
-- Delete cancelled appointments older than 6 months
-- DELETE FROM Appointments
-- WHERE status = 'Cancelled'
--   AND appointment_date < DATE_SUB(NOW(), INTERVAL 6 MONTH);

-- =====
-- 2. Use SQL Clauses (WHERE, HAVING, LIMIT)
-- =====
-- Find all patients registered in the last year
-- SELECT *
-- FROM Patients
-- WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Get the top 5 highest-paying patients
-- SELECT p.patient_id, p.name, SUM(b.amount) AS total_paid
-- FROM Patients p
-- JOIN Billing b ON p.patient_id = b.patient_id
-- WHERE b.payment_status = 'Paid'
-- GROUP BY p.patient_id, p.name
-- HAVING total_paid > 0
-- ORDER BY total_paid DESC
-- LIMIT 5;

-- Retrieve doctors who charge more than ₹1,000
-- SELECT doctor_id, name, specialization, consultation_fee
-- FROM Doctors
-- WHERE consultation_fee > 1000;

-- =====
-- 3. Apply SQL Operators (AND, OR, NOT)
-- =====
-- Find appointments where status = 'Scheduled' AND doctor_id = 3
-- SELECT *
-- FROM Appointments
-- WHERE status = 'Scheduled'
--   AND doctor_id = 3;

-- Retrieve doctors who specialize in Cardiology OR Neurology
-- SELECT *
-- FROM Doctors
-- WHERE specialization = 'Cardiology'
--    OR specialization = 'Neurology';

-- Get patients who have NOT visited in the past year
-- SELECT *
-- FROM Patients
-- WHERE patient_id NOT IN (
--     SELECT DISTINCT patient_id
--     FROM Appointments
--     WHERE appointment_date >= DATE_SUB(NOW(), INTERVAL 1 YEAR)
--       AND status = 'Completed'
-- );

-- =====
-- 4. Sorting & Grouping Data (ORDER BY, GROUP BY)
-- =====

-- List all doctors sorted by specialization
-- SELECT doctor_id, name, specialization, consultation_fee
-- FROM Doctors
-- ORDER BY specialization ASC, name ASC;

-- Display the number of patients assigned to each doctor
-- SELECT d.doctor_id, d.name, COUNT(DISTINCT a.patient_id) AS assigned_patients
-- FROM Doctors d
-- LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
-- GROUP BY d.doctor_id, d.name;

-- Show total revenue generated per department
-- SELECT dept.department_name, COALESCE(SUM(b.amount), 0) AS total_revenue
-- FROM Departments dept
-- LEFT JOIN Doctor_Department dd ON dept.department_id = dd.department_id
-- LEFT JOIN Appointments a ON dd.doctor_id = a.doctor_id
-- LEFT JOIN Billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'Paid'
-- GROUP BY dept.department_id, dept.department_name
-- ORDER BY total_revenue DESC;

-- ----------------------------------------------------------------------------
-- 5. Use Aggregate Functions (SUM, AVG, MAX, MIN, COUNT)
-- ----------------------------------------------------------------------------
-- Find the total revenue collected
-- SELECT COALESCE(SUM(amount), 0) AS total_revenue_collected
-- FROM Billing
-- WHERE payment_status = 'Paid';

-- Identify the most visited doctor
-- SELECT d.doctor_id, d.name, COUNT(a.appointment_id) AS visit_count
-- FROM Doctors d
-- JOIN Appointments a ON d.doctor_id = a.doctor_id
-- GROUP BY d.doctor_id, d.name
-- ORDER BY visit_count DESC
-- LIMIT 1;

-- Calculate the average consultation fee (along with MIN and MAX for reference)
-- SELECT 
--     ROUND(AVG(consultation_fee), 2) AS avg_consultation_fee,
--     MIN(consultation_fee) AS min_consultation_fee,
--     MAX(consultation_fee) AS max_consultation_fee
-- FROM Doctors;

-- ----------------------------------------------------------------------------
-- 6. Establish Primary & Foreign Key Relationships
-- ----------------------------------------------------------------------------
-- Verify medical records linked to valid patients and doctors
-- SELECT mr.record_id, p.name AS patient_name, d.name AS doctor_name, mr.diagnosis, mr.treatment_date
-- FROM Medical_Records mr
-- INNER JOIN Patients p ON mr.patient_id = p.patient_id
-- INNER JOIN Doctors d ON mr.doctor_id = d.doctor_id;

-- Verify relationships between invoices and appointments
-- SELECT b.invoice_id, a.appointment_id, a.appointment_date, b.amount, b.payment_status
-- FROM Billing b
-- INNER JOIN Appointments a ON b.appointment_id = a.appointment_id;

-- =====
-- 7. Implement Joins
-- =====

-- Retrieve a list of doctors along with their department names using INNER JOIN
-- SELECT d.doctor_id, d.name AS doctor_name, d.specialization, dept.department_name
-- FROM Doctors d
-- INNER JOIN Doctor_Department dd ON d.doctor_id = dd.doctor_id
-- INNER JOIN Departments dept ON dd.department_id = dept.department_id;

-- Get all patients who have completed appointments using LEFT JOIN
-- SELECT DISTINCT p.patient_id, p.name, a.appointment_id, a.appointment_date, a.status
-- FROM Patients p
-- LEFT JOIN Appointments a ON p.patient_id = a.patient_id
-- WHERE a.status = 'Completed';

-- Find appointments that have no payments using RIGHT JOIN
-- SELECT a.appointment_id, a.patient_id, a.doctor_id, a.appointment_date, a.status
-- FROM Billing b
-- RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id
-- WHERE b.invoice_id IS NULL OR b.payment_status <> 'Paid';

-- Show patients who have never booked an appointment using FULL OUTER JOIN
-- Note: MySQL emulates FULL OUTER JOIN via LEFT JOIN UNION RIGHT JOIN
-- SELECT p.patient_id, p.name, a.appointment_id
-- FROM Patients p
-- LEFT JOIN Appointments a ON p.patient_id = a.patient_id
-- WHERE a.appointment_id IS NULL
-- UNION
-- SELECT p.patient_id, p.name, a.appointment_id
-- FROM Patients p
-- RIGHT JOIN Appointments a ON p.patient_id = a.patient_id
-- WHERE p.patient_id IS NULL;

-- =====
-- 8. Use Subqueries
-- =====

-- Find doctors who have handled more than 50 patients
-- SELECT doctor_id, name, specialization
-- FROM Doctors
-- WHERE doctor_id IN (
--     SELECT doctor_id
--     FROM Appointments
--     GROUP BY doctor_id
--     HAVING COUNT(DISTINCT patient_id) > 50
-- );

-- Identify the patient who has spent the most on treatments
-- SELECT patient_id, name
-- FROM Patients
-- WHERE patient_id = (
--     SELECT patient_id
--     FROM Billing
--     WHERE payment_status = 'Paid'
--     GROUP BY patient_id
--     ORDER BY SUM(amount) DESC
--     LIMIT 1
-- );

-- Get appointments where the doctor specializes in Dermatology
-- SELECT *
-- FROM Appointments
-- WHERE doctor_id IN (
--     SELECT doctor_id
--     FROM Doctors
--     WHERE specialization = 'Dermatology'
-- );

-- =====
-- 9. Implement Date & Time Functions
-- =====

-- Extract the month from appointment_date to count visits per month
-- SELECT 
--     YEAR(appointment_date) AS visit_year,
--     MONTH(appointment_date) AS visit_month,
--     MONTHNAME(appointment_date) AS month_name,
--     COUNT(*) AS total_visits
-- FROM Appointments
-- GROUP BY YEAR(appointment_date), MONTH(appointment_date), MONTHNAME(appointment_date)
-- ORDER BY visit_year, visit_month;

-- Calculate the total hospital stay duration by subtracting admission_date from discharge_date
-- SELECT 
--     record_id,
--     patient_id,
--     admission_date,
--     discharge_date,
--     DATEDIFF(discharge_date, admission_date) AS stay_duration_days
-- FROM Medical_Records
-- WHERE admission_date IS NOT NULL
--   AND discharge_date IS NOT NULL;

-- Format treatment_date as DD-MM-YYYY
-- SELECT 
--     record_id,
--     patient_id,
--     diagnosis,
--     DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_treatment_date
-- FROM Medical_Records;


-- =====
-- 10. Use String Manipulation Functions
-- =====
-- Convert all patient names to uppercase
-- SELECT patient_id, UPPER(name) AS uppercase_name
-- FROM Patients;

-- Trim whitespace from doctor names
-- SELECT doctor_id, TRIM(name) AS cleaned_doctor_name
-- FROM Doctors;

-- Replace missing phone numbers with "Not Available"
-- SELECT 
--     patient_id,
--     name,
--     COALESCE(NULLIF(TRIM(phone_number), ''), 'Not Available') AS contact_number
-- FROM Patients;

-- =====
-- 11. Implement Window Functions
-- =====
-- Rank doctors based on the number of patients they have treated
-- SELECT 
--     d.doctor_id,
--     TRIM(d.name) AS doctor_name,
--     COUNT(DISTINCT a.patient_id) AS patients_treated,
--     DENSE_RANK() OVER (ORDER BY COUNT(DISTINCT a.patient_id) DESC) AS doctor_rank
-- FROM Doctors d
-- LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id AND a.status = 'Completed'
-- GROUP BY d.doctor_id, d.name;

-- Show the cumulative revenue per month
-- SELECT 
--     revenue_month,
--     monthly_revenue,
--     SUM(monthly_revenue) OVER (ORDER BY revenue_month) AS cumulative_revenue
-- FROM (
--     SELECT 
--         DATE_FORMAT(payment_date, '%Y-%m') AS revenue_month,
--         SUM(amount) AS monthly_revenue
--     FROM Billing
--     WHERE payment_status = 'Paid' AND payment_date IS NOT NULL
--     GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
-- ) AS monthly_summary;

-- Display the running total of appointments made
-- SELECT 
--     appointment_id,
--     appointment_date,
--     patient_id,
--     doctor_id,
--     COUNT(appointment_id) OVER (ORDER BY appointment_date, appointment_id) AS running_total_appointments
-- FROM Appointments;

-- =====
-- 12. Apply SQL CASE Expressions
-- Assign a Patient_Risk_Level based on medical record count
-- SELECT 
--     p.patient_id,
--     p.name,
--     COUNT(mr.record_id) AS total_records,
--     CASE
--         WHEN COUNT(mr.record_id) > 5 THEN 'High'
--         WHEN COUNT(mr.record_id) BETWEEN 3 AND 5 THEN 'Medium'
--         ELSE 'Low'
--     END AS Patient_Risk_Level
-- FROM Patients p
-- LEFT JOIN Medical_Records mr ON p.patient_id = mr.patient_id
-- GROUP BY p.patient_id, p.name;

-- Categorize doctors based on years of experience
SELECT 
    doctor_id,
    TRIM(name) AS doctor_name,
    specialization,
    experience_years,
    CASE
        WHEN experience_years > 15 THEN 'Senior'
        WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
        ELSE 'Junior'
    END AS Doctor_Category
FROM Doctors;