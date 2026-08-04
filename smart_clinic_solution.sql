

-- Tak2: RENAD
-- Creates the database and the DEPARTMENT, STAFF, and PATIENT tables.

CREATE  DATABASE Smart_Clinic_DB;
use Smart_Clinic_DB;

CREATE TABLE DEPARTMENT (
    department_id   INT          NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    location        VARCHAR(100),
    PRIMARY KEY (department_id),
    UNIQUE (department_name)
);

CREATE TABLE STAFF (
    staff_id      INT          NOT NULL,
    staff_name    VARCHAR(100) NOT NULL,
    phone         VARCHAR(20)  NOT NULL,
    hire_date     DATE         NOT NULL,
    department_id INT          NOT NULL,
    PRIMARY KEY (staff_id),
    FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);

CREATE TABLE PATIENT (
    patient_id    INT          NOT NULL,
    patient_name  VARCHAR(100) NOT NULL,
    date_of_birth DATE         NOT NULL,
    gender        VARCHAR(10)  NOT NULL,
    phone         VARCHAR(20)  NOT NULL,
    PRIMARY KEY (patient_id)
);


-- Tak2:DANAH
-- Creates the DOCTOR and NURSE subclasses, ROOM, and APPOINTMENT tables.

CREATE TABLE DOCTOR (
    staff_id       INT          NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    license_number VARCHAR(50)  NOT NULL,
    PRIMARY KEY (staff_id),
    UNIQUE (license_number),
    FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
);

CREATE TABLE NURSE (
    staff_id  INT         NOT NULL,
    shift_time VARCHAR(30) NOT NULL,
    PRIMARY KEY (staff_id),
    FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
);

CREATE TABLE ROOM (
    room_id     INT         NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    room_type   VARCHAR(50) NOT NULL,
    PRIMARY KEY (room_id),
    UNIQUE (room_number)
);

CREATE TABLE APPOINTMENT (
    appointment_id   INT         NOT NULL,
    appointment_date DATE        NOT NULL,
    appointment_time TIME        NOT NULL,
    status            VARCHAR(20) NOT NULL,
    payment_status    VARCHAR(20) NOT NULL,
    patient_id        INT         NOT NULL,
    doctor_id         INT         NOT NULL,
    room_id           INT         NOT NULL,
    PRIMARY KEY (appointment_id),
    FOREIGN KEY (patient_id) REFERENCES PATIENT(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES DOCTOR(staff_id),
    FOREIGN KEY (room_id) REFERENCES ROOM(room_id),
    UNIQUE (doctor_id, appointment_date, appointment_time),
    UNIQUE (room_id, appointment_date, appointment_time)
);


-- Tak2:DANA
--  Creates TREATMENT, APPOINTMENT_TREATMENT, and MEDICINE.
   

CREATE TABLE TREATMENT (
    treatment_id   INT          NOT NULL,
    treatment_name VARCHAR(100) NOT NULL,
    treatment_cost DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (treatment_id),
    UNIQUE (treatment_name),
    CHECK (treatment_cost >= 0)
);

CREATE TABLE APPOINTMENT_TREATMENT (
    appointment_id INT NOT NULL,
    treatment_id   INT NOT NULL,
    notes           VARCHAR(255),
    PRIMARY KEY (appointment_id, treatment_id),
    FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT(appointment_id),
    FOREIGN KEY (treatment_id) REFERENCES TREATMENT(treatment_id)
);

CREATE TABLE MEDICINE (
    medicine_id   INT           NOT NULL,
    medicine_name VARCHAR(100)  NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (medicine_id),
    UNIQUE (medicine_name),
    CHECK (unit_price >= 0)
);


-- Tak2: LAYLA
-- Creates PRESCRIPTION, PRESCRIPTION_MEDICINE, and PAYMENT.
  

CREATE TABLE PRESCRIPTION (
    prescription_id   INT  NOT NULL,
    appointment_id    INT  NOT NULL,
    prescription_date DATE NOT NULL,
    PRIMARY KEY (prescription_id),
    FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT(appointment_id)
);

CREATE TABLE PRESCRIPTION_MEDICINE (
    prescription_id INT         NOT NULL,
    medicine_id     INT         NOT NULL,
    dosage           VARCHAR(50) NOT NULL,
    frequency        VARCHAR(50) NOT NULL,
    duration         VARCHAR(50) NOT NULL,
    PRIMARY KEY (prescription_id, medicine_id),
    FOREIGN KEY (prescription_id) REFERENCES PRESCRIPTION(prescription_id),
    FOREIGN KEY (medicine_id) REFERENCES MEDICINE(medicine_id)
);

CREATE TABLE PAYMENT (
    payment_id     INT           NOT NULL,
    appointment_id INT           NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    payment_date    DATE          NOT NULL,
    payment_method  VARCHAR(30)   NOT NULL,
    PRIMARY KEY (payment_id),
    UNIQUE (appointment_id),
    FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT(appointment_id),
    CHECK (amount >= 0)
);

-- ------------------------------------------
-- insert sample of data for each table
-- ------------------------------------------
-- RENAD
INSERT INTO DEPARTMENT
VALUES (1, 'General Medicine', 'First Floor'),
       (2, 'Pediatrics', 'Second Floor'),
       (3, 'Nursing', 'Ground Floor');

INSERT INTO STAFF
VALUES (101, 'Ahmed Ali', '0501111111', '2022-01-15', 1),
       (102, 'Mona Hassan', '0502222222', '2021-09-10', 2),
       (103, 'Sara Omar', '0503333333', '2023-03-20', 3),
       (104, 'Khalid Salem', '0504444444', '2024-02-01', 3);

INSERT INTO PATIENT
VALUES (201, 'Laila Mohammed', '1998-05-12', 'Female', '0551111111'),
       (202, 'Yousef Ahmed', '2015-11-03', 'Male', '0552222222'),
       (203, 'Nora Saeed', '1987-08-25', 'Female', '0553333333');
-- DANAH
INSERT INTO DOCTOR
VALUES (101, 'General Medicine', 'LIC-1001'),
       (102, 'Pediatrics', 'LIC-1002');

INSERT INTO NURSE
VALUES (103, 'Morning'),
       (104, 'Evening');

INSERT INTO ROOM
VALUES (301, 'R101', 'Consultation'),
       (302, 'R201', 'Pediatrics'),
       (303, 'R102', 'Treatment');
-- DANA
INSERT INTO APPOINTMENT
VALUES (401, '2026-07-10', '09:00:00', 'Completed', 'Unpaid', 201, 101, 301),
       (402, '2026-07-11', '10:30:00', 'Scheduled', 'Unpaid', 202, 102, 302),
       (403, '2026-07-12', '11:00:00', 'Completed', 'Unpaid', 201, 101, 301),
       (404, '2026-07-13', '12:00:00', 'Cancelled', 'Unpaid', 203, 102, 302);

INSERT INTO TREATMENT
VALUES (501, 'Consultation', 150.00),
       (502, 'Blood Test', 80.00),
       (503, 'Vaccination', 120.00);

INSERT INTO APPOINTMENT_TREATMENT
VALUES (401, 501, 'General consultation'),
       (401, 502, 'Routine blood test'),
       (402, 501, 'Pediatric consultation'),
       (403, 501, 'Follow-up consultation'),
       (403, 503, 'Seasonal vaccination');
-- LAYLA
INSERT INTO MEDICINE
VALUES (601, 'Paracetamol', 15.00),
       (602, 'Amoxicillin', 30.00),
       (603, 'Vitamin D', 20.00);

INSERT INTO PRESCRIPTION
VALUES (701, 401, '2026-07-10'),
       (702, 403, '2026-07-12');

INSERT INTO PRESCRIPTION_MEDICINE
VALUES (701, 601, '500 mg', 'Twice daily', '5 days'),
       (701, 602, '250 mg', 'Three times daily', '7 days'),
       (702, 603, '1000 IU', 'Once daily', '30 days');

-- TASK 3
-- RENAD
SELECT patient_id, patient_name, phone
FROM PATIENT
WHERE gender = 'Female';

-- RENAD: JOIN QUERY
SELECT A.appointment_id, P.patient_name,
       S.staff_name AS doctor_name, A.appointment_date
FROM APPOINTMENT A, PATIENT P, DOCTOR D, STAFF S
WHERE A.patient_id = P.patient_id
  AND A.doctor_id = D.staff_id
  AND D.staff_id = S.staff_id;

-- DANAH Query 1: 
SELECT patient_id, patient_name
FROM PATIENT
WHERE patient_id IN
      (SELECT patient_id
       FROM APPOINTMENT
       WHERE status = 'Completed');
-- DANAH Query 2       
SELECT patient_id, COUNT(*) AS number_of_appointments
FROM APPOINTMENT
GROUP BY patient_id;
-- DANA
-- Query 1: Display the treatment after the update
SELECT treatment_id, treatment_name, treatment_cost
FROM TREATMENT
WHERE treatment_id = 502;

UPDATE TREATMENT
SET treatment_cost = 85.00
WHERE treatment_id = 502;

SELECT treatment_id, treatment_name, treatment_cost
FROM TREATMENT
WHERE treatment_id = 502;
-- DANA
-- Query 2: Display the cancelled appointment before deleting it
SELECT appointment_id, appointment_date, status
FROM APPOINTMENT
WHERE appointment_id = 404;
-- DELETE statement
DELETE FROM APPOINTMENT
WHERE appointment_id = 404;

SELECT appointment_id, appointment_date, status
FROM APPOINTMENT;
-- LAYLA
-- Query 1: Create a view containing useful appointment details
CREATE VIEW APPOINTMENT_DETAILS AS
SELECT A.appointment_id, A.appointment_date, A.appointment_time,
       P.patient_name, S.staff_name AS doctor_name,
       R.room_number, A.status
FROM APPOINTMENT A, PATIENT P, DOCTOR D, STAFF S, ROOM R
WHERE A.patient_id = P.patient_id
  AND A.doctor_id = D.staff_id
  AND D.staff_id = S.staff_id
  AND A.room_id = R.room_id;
-- Display the view:
SELECT *
FROM APPOINTMENT_DETAILS;
-- LAYLA
-- Query 2: Create a trigger that changes the payment status 
CREATE TRIGGER UPDATE_PAYMENT_STATUS
AFTER INSERT ON PAYMENT
FOR EACH ROW
UPDATE APPOINTMENT
SET payment_status = 'Paid'
WHERE appointment_id = NEW.appointment_id;
-- LAYLA
-- Query 2: Display the status before inserting the payment 
SELECT appointment_id, payment_status
FROM APPOINTMENT
WHERE appointment_id = 401;

-- Inserting a payment activates the trigger 
INSERT INTO PAYMENT
VALUES (801, 401, 230.00, '2026-07-10', 'Card');

-- Query 2: Display the status after the trigger is activated 
SELECT appointment_id, payment_status
FROM APPOINTMENT
WHERE appointment_id = 401;
