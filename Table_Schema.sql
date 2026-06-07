CREATE DATABASE hospital;
CREATE TABLE doctors (
    doctor_id           VARCHAR(10)     PRIMARY KEY,
    doctor_name         VARCHAR(100)    NOT NULL,
    gender              ENUM('Male','Female','Other') NOT NULL,
    department          VARCHAR(50)     NOT NULL,
    specialization      VARCHAR(100)    NOT NULL,
    experience_years    INT             NOT NULL,
    qualification       VARCHAR(20)     NOT NULL,
    consultation_fee    DECIMAL(10,2)   NOT NULL,
    availability        VARCHAR(20),
    rating              DECIMAL(3,1),
    hospital_join_date  DATE
);
CREATE TABLE patients (
    patient_id          VARCHAR(10)     PRIMARY KEY,
    patient_name        VARCHAR(100)    NOT NULL,
    age                 INT             NOT NULL,
    gender              ENUM('Male','Female','Other') NOT NULL,
    blood_group         VARCHAR(5),
    city                VARCHAR(50),
    state               VARCHAR(5),
    phone               VARCHAR(20),
    email               VARCHAR(100),
    emergency_contact   VARCHAR(20),
    insurance_provider  VARCHAR(50),
    registration_date   DATE
);
CREATE TABLE appointments (
    appointment_id      VARCHAR(10)     PRIMARY KEY,
    appointment_date    DATE            NOT NULL,
    appointment_time    TIME            NOT NULL,
    patient_id          VARCHAR(10)     NOT NULL,
    doctor_id           VARCHAR(10)     NOT NULL,
    department          VARCHAR(50),
    diagnosis           VARCHAR(100),
    appointment_status  ENUM('Scheduled','Completed','Cancelled','No Show') NOT NULL,
    wait_time_minutes   INT             DEFAULT 0,
    visit_duration_min  INT             DEFAULT 0,
    consultation_fee    DECIMAL(10,2),
    discount            DECIMAL(5,2)    DEFAULT 0,
    amount_paid         DECIMAL(10,2)   DEFAULT 0,
    payment_method      VARCHAR(30),
    follow_up_required  ENUM('Yes','No') DEFAULT 'No',
    notes               TEXT
);