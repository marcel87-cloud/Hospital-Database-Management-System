-- carelink hospital
CREATE DATABASE carelink_hospital_db;
USE carelink_hospital_db;

CREATE TABLE patients (
patient_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
date_of_birth DATE,
gender ENUM("Male", "Female"),
phone_number VARCHAR(15),
address VARCHAR(100),
registration_date DATE
);

CREATE TABLE admissions (
admission_id INT AUTO_INCREMENT PRIMARY KEY,
patient_id INT,
admission_type ENUM("Inpatient","Outpatient","Emergency"),
ward_number VARCHAR(20),
admission_date DATE,
discharge_status VARCHAR(20),
FOREIGN KEY (patient_id)
REFERENCES patients(patient_id)
);

CREATE TABLE doctors (
doctor_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL, 
last_name VARCHAR(50) NOT NULL, 
specialization VARCHAR(100), 
dept_name VARCHAR(100), 
hire_date DATE, 
salary DECIMAL(10,2) DEFAULT(0.00)
);

CREATE TABLE treatments (
treatment_id INT AUTO_INCREMENT PRIMARY KEY,
admission_id INT,
doctor_id INT,
admission_record VARCHAR(100), 
treatment_type VARCHAR(100), 
treatment_cost VARCHAR(100), 
treatment_date DATE,

FOREIGN KEY (admission_id)
REFERENCES admissions(admission_id),

FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id)
);

CREATE TABLE billing (
billing_id INT AUTO_INCREMENT PRIMARY KEY, 
patient_id INT, 
invoice_type ENUM("Insurance","Self Pay"), 
amount DECIMAL(10,2) DEFAULT(0.00), 
outstanding_balance DECIMAL(10,2) DEFAULT(0.00), 
issue_date DATE,  
payment_status ENUM("Paid", "Pending", "Overdue"), 

 FOREIGN KEY (patient_id)
 REFERENCES patients(patient_id)
);

-- Madeup Values
INSERT INTO patients
(first_name,last_name,date_of_birth,gender,phone_number,address,registration_date)
VALUES
('John','Smith','1990-05-10','Male','0701111111','Kampala','2025-01-10'),

('Mary','Nankya','1988-11-20','Female','0702222222','Mukono','2025-02-15'),

('Peter','Okello','1975-07-14','Male','0703333333','Jinja','2025-03-12'),

('Sarah','Achieng','1998-01-25','Female','0704444444','Entebbe','2025-04-18'),

('David','Mugisha','1995-08-19','Male','0705555555','Mbarara','2025-05-10');

INSERT INTO admissions
(patient_id,admission_type,ward_number,admission_date,discharge_status)
VALUES

(1,'Inpatient','Ward A1','2025-06-01','Discharged'),

(2,'Emergency','ER-2','2025-06-02','Under Treatment'),

(3,'Outpatient','OPD','2025-06-03','Completed'),

(1,'Emergency','ER-1','2025-06-15','Completed'),

(4,'Inpatient','Ward B2','2025-06-20','Under Treatment');

INSERT INTO doctors
(first_name,last_name,specialization,department_name,hire_date,monthly_salary)
VALUES

('James','Kato','Cardiology','Heart Department','2020-01-15',9000),

('Grace','Namusoke','Pediatrics','Children Department','2021-04-20',8500),

('Samuel','Okumu','General Medicine','Medical Department','2019-09-01',8000),

('Ruth','Nabwire','Surgery','Surgical Department','2018-05-10',12000),

('Daniel','Mwesigwa','Orthopedics','Bone Department','2022-02-11',9500);

INSERT INTO treatments
(admission_id,doctor_id,treatment_type,treatment_cost,treatment_date)
VALUES

(1,4,'Surgery',5000,'2025-06-02'),

(1,3,'Medication Delivery',350,'2025-06-03'),

(2,1,'Therapy',700,'2025-06-02'),

(3,2,'Medication Delivery',150,'2025-06-03'),

(5,5,'Surgery',4500,'2025-06-21');

INSERT INTO billing
(patient_id,invoice_type,total_amount,outstanding_balance,issue_date,payment_status)
VALUES

(1,'Insurance',6000,500,'2025-06-05','Pending'),

(2,'Self-Pay',900,900,'2025-06-04','Overdue'),

(3,'Insurance',300,0,'2025-06-05','Paid'),

(4,'Self-Pay',5000,1200,'2025-06-22','Pending');

-- 1. Displaying all registered patients.
SELECT * FROM patients;

-- 2. Listing hospital admissions and their assigned wards.
SELECT admission_id,
admission_type,
ward_number
FROM admissions;

-- 3. Retrieving admissions with treatment costs above a specified amount.
SELECT admission_id,
treatment_type,
treatment_cost
FROM treatments
WHERE treatment_cost > 1000;

-- 4. Showing all medical treatments performed on a particular admission record.
SELECT *
FROM treatments
WHERE admission_id = 1;

-- 5. Displaying patient names together with their admission types.
SELECT
patients.first_name,
patients.last_name,
admissions.admission_type

FROM patients

JOIN admissions
ON patients.patient_id = admissions.patient_id;

-- 6. Calculating the total billing amount issued to each patient.
SELECT
patient_id,
SUM(amount) AS Total_Bill

FROM billing

GROUP BY patient_id;

-- 7. Identifying patients who have been formally admitted to a ward.
SELECT
patients.first_name,
patients.last_name,
admissions.ward_number

FROM patients

JOIN admissions

ON patients.patient_id = admissions.patient_id

WHERE admissions.admission_type='Inpatient';

-- 8. Displaying treatment details alongside the names of the doctors who processed them.
SELECT
treatments.treatment_type,
treatments.treatment_cost,
doctors.first_name,
doctors.last_name

FROM treatments

JOIN doctors

ON treatments.doctor_id = doctors.doctor_id;

-- 9. Finding patients who have never been issued a billing invoice (e.g., charity or fully covered cases).
SELECT
patients.first_name,
patients.last_name

FROM patients

LEFT JOIN billing

ON patients.patient_id = billing.patient_id

WHERE billing.billing_id IS NULL;

-- 10. Determining the specific patient admission that incurred the highest individual treatment cost.
SELECT *

FROM treatments

WHERE treatment_cost =

(
SELECT MAX(treatment_cost)

FROM treatments
);

-- 11. Counting the total number of medical treatments performed per admission.
SELECT
admission_id,
COUNT(*) AS Number_of_Treatments

FROM treatments

GROUP BY admission_id;

-- 12. Calculating the total value of all outstanding billing balances owed to the hospital.
SELECT
SUM(outstanding_balance) AS Total_Outstanding_Balance

FROM billing;








