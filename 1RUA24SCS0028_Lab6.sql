
DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    visit_date DATE,
    doctor_id INT,
    diagnosis VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);


INSERT INTO Patients (patient_name, age, gender) VALUES
('Ravi Kumar', 45, 'Male'),
('Priya Sharma', 30, 'Female'),
('Amit Verma', 55, 'Male'),
('Neha Gupta', 28, 'Female'),
('Suresh Reddy', 60, 'Male');

INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES
(1, '2025-01-10', 101, 'Flu', 150.00),
(1, '2025-02-15', 102, 'Diabetes', 400.00),
(2, '2025-03-05', 103, 'Allergy', 180.00),
(3, '2025-03-12', 104, 'Flu', 200.00),
(4, '2025-04-18', 105, 'Fracture', 800.00),
(5, '2025-05-10', 106, 'Flu', 250.00),
(3, '2025-06-01', 104, 'Heart Disease', 1000.00);


SELECT diagnosis,AVG(treatment_cost) AS avg_treatment_cost FROM Visits GROUP BY diagnosis;



SELECT diagnosis,AVG(treatment_cost) AS avg_treatment_cost FROM Visits GROUP BY diagnosis HAVING AVG(treatment_cost) > 200;



SELECT diagnosis,AVG(treatment_cost) AS avg_treatment_cost FROM Visits GROUP BY diagnosis ORDER BY avg_treatment_cost DESC;



CREATE INDEX idx_patient_id ON Visits(patient_id);

SELECT 
    v.visit_id,
    p.patient_name,
    v.visit_date,
    v.diagnosis,
    v.treatment_cost
FROM Visits v
JOIN Patients p ON v.patient_id = p.patient_id
WHERE v.patient_id = 1;