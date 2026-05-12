CREATE DATABASE HospitalDB2;
USE HospitalDB2;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2)
);
INSERT INTO Departments VALUES 
(1, 'Nội'),
(2, 'Ngoại'),
(3, 'Nhi');

INSERT INTO Patients VALUES
(1, 'Minh Thu'),
(2, 'Hồng Vân'),
(3, 'Cao Cường'),
(4, 'Thanh Tâm');

INSERT INTO Invoices VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00),
(104, 1, 2, 200.00),
(105, 4, 3, 150.00),
(106, 4, 3, 250.00);
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;
