-----Database Creation------

CREATE DATABASE heart_attack_risk;


-----Schema Creation-------

CREATE SCHEMA IF NOT EXISTS heart_attack_risk_data;



-----Types Creation------

CREATE TYPE diet_level AS ENUM ('Healthy', 'Moderate', 'Poor');
CREATE TYPE stress_level AS ENUM ('High', 'Moderate', 'Low');
CREATE TYPE risk_level AS ENUM ('Low', 'High', 'Moderate');


-----Staging table creation------


CREATE TABLE IF NOT EXISTS heart_attack_risk_data.staging_patients (
    admission_id VARCHAR,
    patient_id VARCHAR,
    doctor_id VARCHAR,
    hospital_id VARCHAR,
    admission_date VARCHAR,
    discharge_date VARCHAR,
    room_number VARCHAR,
    billing_amount VARCHAR,
    admission_type VARCHAR,
    heart_rate VARCHAR,
    respiratory_rate VARCHAR,
    cholesterol_level VARCHAR,
    patient_name VARCHAR,
    age VARCHAR,
    gender VARCHAR,
    blood_type VARCHAR,
    provider_id VARCHAR,
    bmi VARCHAR,
    obesity VARCHAR,
    pressure_systolic VARCHAR,
    pressure_diastolic VARCHAR,
    risk_level VARCHAR,
    alcohol_consumption VARCHAR,
    medication_use VARCHAR,
    diabetes VARCHAR,
    smoking VARCHAR,
    diet_level VARCHAR,      
    stress_level VARCHAR,
    triglyceride VARCHAR,
    exercise_hours_per_week VARCHAR,
    sleep_hours_per_day VARCHAR,
    sedentary_hours_per_day VARCHAR,
    previous_heart_problems VARCHAR,
    doctor_name VARCHAR,
    hospital_name VARCHAR,
    hospital_address VARCHAR,
    phone_number VARCHAR,
    provider VARCHAR
);




----Initial DENORMALIZED Patients table creation----



CREATE TABLE IF NOT EXISTS heart_attack_risk_data.patients (
    patient_id INTEGER,
    patient_name TEXT,
    age SMALLINT,
    gender TEXT,
    cholesterol_level INTEGER,
    pressure_systolic INTEGER,
    pressure_diastolic INTEGER,
    blood_type VARCHAR(3),  -- Assuming blood type is a 3-character code like 'O+', 'A-', etc.
    heart_rate SMALLINT,
    smoking BOOLEAN,
    obesity BOOLEAN,
    alcohol_consumption BOOLEAN,
    exercise_hours_per_week SMALLINT,
    diet_level diet_level,  -- Assuming ENUM type for diet_level (defined elsewhere)
    stress_level stress_level,  -- Assuming ENUM type for stress_level (defined elsewhere)
    previous_heart_problems BOOLEAN,
    medication_use BOOLEAN,
    sedentary_hours_per_day SMALLINT,
    bmi NUMERIC,
    triglyceride SMALLINT,
    risk_level TEXT,
    provider TEXT,
    provider_id INTEGER,
    doctor_id INTEGER,
    doctor_name TEXT,
    hospital_id INTEGER,
    hospital_name VARCHAR(80),
    hospital_address VARCHAR(80),
    phone_number VARCHAR(12),
    diabetes BOOLEAN,
    sleep_hours_per_day FLOAT,
    admission_id INTEGER,
    admission_date DATE,
    discharge_date DATE,
    admission_type TEXT,
    respiratory_rate SMALLINT,
    room_number SMALLINT,
    billing_amount NUMERIC
);




----Patient Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.patient (
    patient_id INTEGER PRIMARY KEY,
    patient_name TEXT,
    gender TEXT,
    bmi NUMERIC,
    age SMALLINT,
    obesity BOOLEAN,
    alcohol_consumption BOOLEAN,
    medication_use BOOLEAN,
    smoking BOOLEAN,
    diabetes BOOLEAN
);


----Patient Medical Profile Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.patient_medical_profile (
    patient_medical_profile_id SERIAL PRIMARY KEY,
    patient_id INTEGER,
    stress_level stress_level,
    diet_level diet_level,
    previous_heart_problems BOOLEAN,
    heart_rate SMALLINT,
    risk_level risk_level
);


----Admission Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.admission (
    admission_id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    doctor_hospital_id SERIAL,
    admission_date DATE,
    discharge_date DATE,
    admission_type TEXT,
    respiratory_rate SMALLINT,
    room_number SMALLINT,
    billing_amount FLOAT
);

----Blood Measurements Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.blood_measurements (
    blood_id SERIAL PRIMARY KEY,
    patient_id INTEGER,
    pressure_systolic INTEGER,
    pressure_diastolic INTEGER,
    cholesterol_level INTEGER,
    blood_type VARCHAR,
    triglyceride SMALLINT
);

----Activity Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.activity (
    activity_id SERIAL PRIMARY KEY,
    patient_id INTEGER,
    sedentary_hours_per_day SMALLINT,
    exercise_hours_per_week SMALLINT
);


----Hospital Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.hospital (
    hospital_id INTEGER PRIMARY KEY,
    hospital_name TEXT,
    hospital_address VARCHAR,
    phone_number VARCHAR
);


----Doctor Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.doctor (
    doctor_id INTEGER PRIMARY KEY,
    doctor_name TEXT
);

----Insurance Provider Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.insurance_provider (
    provider_id INTEGER PRIMARY KEY,
    provider_name TEXT,
    patient_id INTEGER 
);



----Doctor Hospital Table-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_data.doctor_hospital (
    doctor_hospital_id SERIAL PRIMARY KEY,
    doctor_id INTEGER ,
    hospital_id INTEGER,
  FOREIGN KEY (doctor_id) REFERENCES heart_attack_risk_data.doctor(doctor_id),
 FOREIGN KEY (hospital_id) REFERENCES heart_attack_risk_data.hospital(hospital_id)
);





---Adding RELATIIONSHIPS between tables----

ALTER TABLE heart_attack_risk_data.patient_medical_profile
ADD CONSTRAINT fk_patient_id FOREIGN KEY (patient_id)
REFERENCES heart_attack_risk_data.patient(patient_id)
ON DELETE CASCADE;


ALTER TABLE heart_attack_risk_data.insurance_provider
ADD CONSTRAINT fk_patient_id FOREIGN KEY (patient_id)
REFERENCES heart_attack_risk_data.patient(patient_id)
ON DELETE CASCADE;


ALTER TABLE heart_attack_risk_data.activity
ADD CONSTRAINT fk_patient_id FOREIGN KEY (patient_id)
REFERENCES heart_attack_risk_data.patient(patient_id)
ON DELETE CASCADE;

ALTER TABLE heart_attack_risk_data.blood_measurements
ADD CONSTRAINT fk_patient_id FOREIGN KEY (patient_id)
REFERENCES heart_attack_risk_data.patient(patient_id)
ON DELETE CASCADE;

ALTER TABLE heart_attack_risk_data.admission
ADD CONSTRAINT fk_patient_id FOREIGN KEY (patient_id)
REFERENCES heart_attack_risk_data.patient(patient_id)
ON DELETE CASCADE;


ALTER TABLE heart_attack_risk_data.doctor_hospital
ADD CONSTRAINT fk_doctor_hospital_id FOREIGN KEY (doctor_hospital_id)
REFERENCES heart_attack_risk_data.admission(doctor_hospital_id)
ON DELETE CASCADE;




---Adding CONSTRAINTS for necessary columns, tables---


ALTER TABLE heart_attack_risk_data.patient
ALTER COLUMN patient_name SET NOT NULL;


ALTER TABLE heart_attack_risk_data.patient
ALTER COLUMN gender SET NOT NULL;


ALTER TABLE heart_attack_risk_data.patient
ALTER COLUMN age SET NOT NULL;


ALTER TABLE heart_attack_risk_data.patient
ADD CONSTRAINT patient_age_check CHECK (age >= 1 AND age <= 100);


ALTER TABLE heart_attack_risk_data.patient
ADD CONSTRAINT patient_bmi_check CHECK (bmi >= 0);


ALTER TABLE heart_attack_risk_data.admission
ADD CONSTRAINT unique_doctor_hospital_id UNIQUE (doctor_hospital_id);


ALTER TABLE heart_attack_risk_data.admission
ALTER COLUMN billing_amount SET NOT NULL;


ALTER TABLE heart_attack_risk_data.patient_medical_profile
ADD CONSTRAINT heart_rate_check CHECK (heart_rate >= 0 AND heart_rate <= 100);


ALTER TABLE  heart_attack_risk_data.blood_measurements
ADD CONSTRAINT pressure_systolic_check CHECK (pressure_systolic >= 0);


ALTER TABLE  heart_attack_risk_data.blood_measurements
ADD CONSTRAINT pressure_diastolic_check CHECK (pressure_diastolic >= 0);


ALTER TABLE heart_attack_risk_data.blood_measurements
ADD CONSTRAINT triglyceride_check CHECK (triglyceride >= 0 AND triglyceride <= 250);


ALTER TABLE heart_attack_risk_data.blood_measurements
ADD CONSTRAINT cholesterol_level_check CHECK (cholesterol_level >= 0 AND cholesterol_level <= 300);


ALTER TABLE  heart_attack_risk_data.activity
ADD CONSTRAINT exercise_hours_per_week_check CHECK (exercise_hours_per_week >= 0);


ALTER TABLE  heart_attack_risk_data.activity
ADD CONSTRAINT sedentary_hours_per_day_check CHECK (sedentary_hours_per_day >= 0);

ALTER TABLE heart_attack_risk_data.patient
ADD CONSTRAINT gender_check
CHECK (gender IN ('Male', 'Female', 'Other'));

ALTER TABLE heart_attack_risk_data.hospital
ALTER COLUMN hospital_name SET NOT NULL;


ALTER TABLE heart_attack_risk_data.hospital
ADD CONSTRAINT phone_number_format_check
CHECK (phone_number ~ '^\+[0-9]{10}$');


ALTER TABLE heart_attack_risk_data.hospital
ALTER COLUMN hospital_address SET NOT NULL;


ALTER TABLE heart_attack_risk_data.hospital
ADD CONSTRAINT hospital_address_format_check
CHECK (hospital_address ~ '^\d{4} [A-Za-z\s]+ \d{1}$');


ALTER TABLE heart_attack_risk_data.hospital
ALTER COLUMN phone_number SET NOT NULL;


ALTER TABLE heart_attack_risk_data.doctor
ALTER COLUMN doctor_name SET NOT NULL;


----Adding INDEXES for analytical performance----

-- Index on patient_id for faster JOIN performance
CREATE INDEX idx_patient_id ON heart_attack_risk_data.patient (patient_id);

-- Index on risk_level for faster filtering
CREATE INDEX idx_risk_level ON heart_attack_risk_data.patient_medical_profile (risk_level);

-- Index on doctor_hospital_id for faster JOIN performance
CREATE INDEX idx_doctor_hospital_id ON heart_attack_risk_data.admission (doctor_hospital_id);

-- Index on hospital_id for faster JOIN performance and GROUP BY
CREATE INDEX idx_hospital_id ON heart_attack_risk_data.hospital (hospital_id);

-- Index on billing_amount for faster AVG() calculations
CREATE INDEX idx_billing_amount ON heart_attack_risk_data.admission (billing_amount);

-- Index on patient_id for faster JOIN performance
CREATE INDEX idx_blood_measurements_patient_id ON heart_attack_risk_data.blood_measurements (patient_id);

-- Index on pressure_systolic for faster filtering
CREATE INDEX idx_pressure_systolic ON heart_attack_risk_data.blood_measurements (pressure_systolic);

-- Index on pressure_diastolic for faster filtering
CREATE INDEX idx_pressure_diastolic ON heart_attack_risk_data.blood_measurements (pressure_diastolic);



----Creating VIEWS, FUNCTIONS to analyze necessary data----

1. Patient Risk Overview
Shows each patient with their risk level, age, BMI, and any heart-related issues.


CREATE VIEW heart_attack_risk_data.patient_risk_overview AS
SELECT
    p.patient_id,
    p.patient_name,
    p.age,
    p.bmi,
    p.smoking,
    p.diabetes,
    p.obesity,
    pm.stress_level,
    pm.diet_level,
    pm.heart_rate,
    pm.risk_level
FROM heart_attack_risk_data.patient p
JOIN heart_attack_risk_data.patient_medical_profile pm ON p.patient_id = pm.patient_id;

Usage example:

Selecting all calculated data:   SELECT * FROM heart_attack_risk_data.patient_risk_overview;
Selecting data by specific column name:  SELECT * FROM heart_attack_risk_data.patient_risk_overview WHERE risk_level = 'Moderate';




2. Hospital Admissions Summary
Shows number of admissions per hospital, possibly filtered by month or type.


CREATE VIEW heart_attack_risk_data.hospital_admission_stats AS
SELECT
    h.hospital_name,
    COUNT(a.admission_id) AS total_admissions,
    AVG(a.billing_amount) AS avg_billing
FROM heart_attack_risk_data.admission a
JOIN heart_attack_risk_data.doctor_hospital dh ON a.doctor_hospital_id = dh.doctor_hospital_id
JOIN heart_attack_risk_data.hospital h ON dh.hospital_id = h.hospital_id
GROUP BY h.hospital_name;


Usage example:

Selecting all calculated data: SELECT * FROM heart_attack_risk_data.hospital_admission_stats;  
Selecting data by specific column name: SELECT * FROM heart_attack_risk_data.hospital_admission_stats WHERE hospital_name = 'Adams and Sons'; 




3. Blood Pressure Analysis
Highlight patients with high blood pressure or triglyceride issues.


 CREATE VIEW heart_attack_risk_data.high_blood_pressure_cases AS
SELECT
    bm.patient_id,
    p.patient_name,
    bm.pressure_systolic,
    bm.pressure_diastolic,
    bm.triglyceride
FROM heart_attack_risk_data.blood_measurements bm
JOIN heart_attack_risk_data.patient p ON bm.patient_id = p.patient_id
WHERE bm.pressure_systolic > 130 OR bm.pressure_diastolic > 80;


Usage example:

Selecting all calculated data: SELECT * FROM heart_attack_risk_data.high_blood_pressure_cases;
Selecting data by specific column name: SELECT * FROM heart_attack_risk_data.high_blood_pressure_cases WHERE pressure_diastolic = 82;
 



---FUNCTIONS---
The function heart_attack_risk_data.update_or_insert_patient_medical_profile is a stored procedure written in PL/pgSQL that updates an existing patient's medical profile in the patient_medical_profile table. It accepts 6 input arguments: patient id, stress level, diet level, heart rate, risk level, previous heart problems.

CREATE OR REPLACE FUNCTION heart_attack_risk_data.update_or_insert_patient_medical_profile(
    p_patient_id INTEGER,
    p_stress_level stress_level,  -- Not schema-qualified
    p_diet_level diet_level,
    p_heart_rate SMALLINT,
    p_risk_level risk_level,
    p_previous_heart_problems BOOLEAN
)
RETURNS VOID AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM heart_attack_risk_data.patient_medical_profile
        WHERE patient_id = p_patient_id
    ) THEN
        UPDATE heart_attack_risk_data.patient_medical_profile
        SET stress_level = p_stress_level,
            diet_level = p_diet_level,
            heart_rate = p_heart_rate,
            risk_level = p_risk_level,
            previous_heart_problems = p_previous_heart_problems
        WHERE patient_id = p_patient_id;
    ELSE
        RAISE EXCEPTION 'Patient ID % not found', p_patient_id;
    END IF;
END;
$$ LANGUAGE plpgsql;


---Example how to use---

SELECT heart_attack_risk_data.update_or_insert_patient_medical_profile(
    1,
    'High'::stress_level,
    'Poor'::diet_level,
    80::smallint,
    'Moderate'::risk_level,
    false
);


---Checking----

SELECT * FROM heart_attack_risk_data.patient_medical_profile WHERE patient_id = 1;




----------DENORMALIZED Data Warehouse begins here---------------

-----Denormalized schema creation

CREATE SCHEMA IF NOT EXISTS heart_attack_risk_denormalized;

------Patient_Health fact table creation------

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.patient_health (
        patient_id INTEGER,
	patient_medical_profile_id INTEGER,
	admission_id INTEGER,
	doctor_id INTEGER,
	hospital_id INTEGER,
	blood_id INTEGER,
	insurance_provider_id INTEGER,
	date_id INTEGER,
	heart_rate SMALLINT,
	sedentary_hours_per_day SMALLINT,
	exercise_hours_per_week SMALLINT,
	pressure_systolic INTEGER,
	pressure_diastolic INTEGER,
	cholesterol_level INTEGER,
	triglyceride SMALLINT,
	bmi NUMERIC,
	respiratory_rate SMALLINT,
	billing_amount NUMERIC
);

----Date table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.date (
        date_id SERIAL PRIMARY KEY,
	full_date DATE,
	day INTEGER,
	month INTEGER,
	quarter INTEGER,
	year INTEGER,
	weekday TEXT
);

-----Patient Medical Profile table creation-----

CREATE TABLE heart_attack_risk_denormalized.patient_medical_profile (
    patient_medical_profile_id SERIAL,
    previous_heart_problems BOOLEAN,
    stress_level stress_level,
    diet_level diet_level,
    risk_level risk_level,
    PRIMARY KEY (patient_medical_profile_id, risk_level)
)
PARTITION BY LIST (risk_level);


-- Partition for 'Low'
CREATE TABLE heart_attack_risk_denormalized.patient_medical_profile_low
    PARTITION OF heart_attack_risk_denormalized.patient_medical_profile
    FOR VALUES IN ('Low');

-- Partition for 'Moderate'
CREATE TABLE heart_attack_risk_denormalized.patient_medical_profile_moderate
    PARTITION OF heart_attack_risk_denormalized.patient_medical_profile
    FOR VALUES IN ('Moderate');

-- Partition for 'High'
CREATE TABLE heart_attack_risk_denormalized.patient_medical_profile_high
    PARTITION OF heart_attack_risk_denormalized.patient_medical_profile
    FOR VALUES IN ('High');

-----Patient table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.patient (
    patient_id INTEGER PRIMARY KEY,
	patient_name TEXT,
	gender TEXT,
	age SMALLINT,
	obesity BOOLEAN,
	alcohol_consumption BOOLEAN,
	medication_use BOOLEAN,
	smoking BOOLEAN,
	diabetes BOOLEAN
);

-----Hospital table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.hospital (
    hospital_id INTEGER PRIMARY KEY,
	hospital_name TEXT,
	hospital_address VARCHAR,
	phone_number VARCHAR
);

-----Admission table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.admission (
    admission_id INTEGER PRIMARY KEY,
	admission_type TEXT,
	room_number SMALLINT
);

-----Doctor table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.doctor (
    doctor_id INTEGER PRIMARY KEY,
	doctor_name TEXT
);

-----Insurance Provider table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.insurance_provider (
    provider_id INTEGER PRIMARY KEY,
	provider_name TEXT
);

-----Blood Measurements table creation-----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.blood_measurements (
    blood_id SERIAL PRIMARY KEY,
	blood_type VARCHAR
);


----Logs table for error handling----

CREATE TABLE IF NOT EXISTS heart_attack_risk_denormalized.etl_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMPTZ DEFAULT NOW(),
    table_name TEXT,
    operation TEXT,
    status TEXT,
    message TEXT
);

---Creating Constrains for DENORMALIZED schema---

ALTER TABLE  heart_attack_risk_denormalized.patient
    ALTER COLUMN patient_name SET NOT NULL,
    ALTER COLUMN gender SET NOT NULL,
    ALTER COLUMN age SET NOT NULL,
    ADD CONSTRAINT patient_age_check CHECK (age >= 1 AND age <= 100),
    ADD CONSTRAINT gender_check CHECK (gender IN ('Male', 'Female', 'Other'));


ALTER TABLE heart_attack_risk_denormalized.patient_health
    ALTER COLUMN billing_amount SET NOT NULL;


ALTER TABLE heart_attack_risk_denormalized.patient_health
    ADD CONSTRAINT heart_rate_check CHECK (heart_rate >= 0 AND heart_rate <= 100);


ALTER TABLE heart_attack_risk_denormalized.patient_health
    ADD CONSTRAINT pressure_systolic_check CHECK (pressure_systolic >= 0),
    ADD CONSTRAINT pressure_diastolic_check CHECK (pressure_diastolic >= 0),
    ADD CONSTRAINT triglyceride_check CHECK (triglyceride >= 0 AND triglyceride <= 250),
    ADD CONSTRAINT cholesterol_level_check CHECK (cholesterol_level >= 0 AND cholesterol_level <= 300);


ALTER TABLE heart_attack_risk_denormalized.patient_health
    ADD CONSTRAINT exercise_hours_per_week_check CHECK (exercise_hours_per_week >= 0),
    ADD CONSTRAINT sedentary_hours_per_day_check CHECK (sedentary_hours_per_day >= 0);


ALTER TABLE heart_attack_risk_denormalized.hospital
    ALTER COLUMN hospital_name SET NOT NULL,
    ALTER COLUMN hospital_address SET NOT NULL,
    ALTER COLUMN phone_number SET NOT NULL,
    ADD CONSTRAINT phone_number_format_check CHECK (phone_number ~ '^\+[0-9]{10}$'),
    ADD CONSTRAINT hospital_address_format_check CHECK (hospital_address ~ '^\d{4} [A-Za-z\s]+ \d{1}$');


ALTER TABLE heart_attack_risk_denormalized.doctor
    ALTER COLUMN doctor_name SET NOT NULL;


---FUNCTIONS for analysis---

1.Function for calculation number of admissions by month

CREATE OR REPLACE FUNCTION heart_attack_risk_denormalized.admissions_per_month()
RETURNS TABLE(year INT, month INT, admission_count INT) AS $$
BEGIN
    RETURN QUERY
    SELECT
        d.year,
        d.month,
         COUNT(*)::INT AS admission_count
    FROM heart_attack_risk_denormalized.patient_health ph
    JOIN heart_attack_risk_denormalized.date d ON ph.date_id = d.date_id
    GROUP BY d.year, d.month
    ORDER BY d.year, d.month;
END;
$$ LANGUAGE plpgsql;

usage: SELECT * FROM heart_attack_risk_denormalized.admissions_per_month();


2.Function for calculation number of admissions by year


CREATE OR REPLACE FUNCTION heart_attack_risk_denormalized.admissions_per_year()
RETURNS TABLE(year INT, admission_count INT) AS $$
BEGIN
    RETURN QUERY
    SELECT
        d.year,
        COUNT(*)::INT AS admission_count
    FROM heart_attack_risk_denormalized.patient_health ph
    JOIN heart_attack_risk_denormalized.date d ON ph.date_id = d.date_id
    GROUP BY d.year
    ORDER BY d.year;
END;
$$ LANGUAGE plpgsql;


usage: SELECT * FROM heart_attack_risk_denormalized.admissions_per_year();

3.Function for calculation number of admissions by quarter

CREATE OR REPLACE FUNCTION heart_attack_risk_denormalized.admissions_per_quarter()
RETURNS TABLE(year INT, quarter INT, admission_count INT) AS $$
BEGIN
    RETURN QUERY
    SELECT
        d.year,
        d.quarter,
        COUNT(*)::INT AS admission_count
    FROM heart_attack_risk_denormalized.patient_health ph
    JOIN heart_attack_risk_denormalized.date d ON ph.date_id = d.date_id
    GROUP BY d.year, d.quarter
    ORDER BY d.year, d.quarter;
END;
$$ LANGUAGE plpgsql;

usage: SELECT * FROM heart_attack_risk_denormalized.admissions_per_quarter();




---Adding FOREIGN keys between tables---

ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_patient_id
FOREIGN KEY (patient_id)
REFERENCES heart_attack_risk_denormalized.patient(patient_id);


ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_patient_medical_profile_id
FOREIGN KEY (patient_medical_profile_id)
REFERENCES heart_attack_risk_denormalized.patient_medical_profile(patient_medical_profile_id);


ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_admission_id
FOREIGN KEY (admission_id)
REFERENCES heart_attack_risk_denormalized.admission(admission_id);


ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_doctor_id
FOREIGN KEY (doctor_id)
REFERENCES heart_attack_risk_denormalized.doctor(doctor_id);



ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_hospital_id
FOREIGN KEY (hospital_id)
REFERENCES heart_attack_risk_denormalized.hospital(hospital_id);


ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_blood_id
FOREIGN KEY (blood_id)
REFERENCES heart_attack_risk_denormalized.blood_measurements(blood_id);


ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_provider_id
FOREIGN KEY (provider_id)
REFERENCES heart_attack_risk_denormalized.insurance_provider(provider_id);


ALTER TABLE heart_attack_risk_denormalized.patient_health
ADD CONSTRAINT fk_date_id
FOREIGN KEY (date_id)
REFERENCES heart_attack_risk_denormalized.date(date_id);





----Creating ROLE for DB----

-- Step 1: Reviewer_role with login privileges
CREATE ROLE reviewer_role LOGIN PASSWORD 'review123';

-- Step 2: Reviewer_role with schema access
GRANT USAGE ON SCHEMA heart_attack_risk_data TO reviewer_role;
GRANT USAGE ON SCHEMA heart_attack_risk_denormalized TO reviewer_role;

-- Step 3: Grant ALL privileges on all existing tables in the schema
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA heart_attack_risk_data TO reviewer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA heart_attack_risk_denormalized TO reviewer_role;

-- Step 4: Grant privileges on sequences (needed for SERIAL columns, etc.)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA heart_attack_risk_data TO reviewer_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA heart_attack_risk_denormalized TO reviewer_role;

-- Step 5: Grant SELECT privileges on all views in the schema
GRANT SELECT ON heart_attack_risk_data.patient_risk_overview TO reviewer_role;
GRANT SELECT ON heart_attack_risk_data.hospital_admission_stats TO reviewer_role;
GRANT SELECT ON heart_attack_risk_data.high_blood_pressure_cases TO reviewer_role;

-- Step 6: Grant login privileges
ALTER ROLE reviewer_role LOGIN;

-- Step 7: Give access to future tables/sequences/views/functions automatically
ALTER DEFAULT PRIVILEGES IN SCHEMA heart_attack_risk_data
GRANT ALL PRIVILEGES ON TABLES TO reviewer_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA heart_attack_risk_data
GRANT ALL PRIVILEGES ON SEQUENCES TO reviewer_role;


ALTER DEFAULT PRIVILEGES IN SCHEMA heart_attack_risk_data
GRANT EXECUTE ON FUNCTIONS TO reviewer_role;



ALTER DEFAULT PRIVILEGES IN SCHEMA heart_attack_risk_denormalized
GRANT ALL PRIVILEGES ON TABLES TO reviewer_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA heart_attack_risk_denormalized
GRANT ALL PRIVILEGES ON SEQUENCES TO reviewer_role;


ALTER DEFAULT PRIVILEGES IN SCHEMA heart_attack_risk_denormalized
GRANT EXECUTE ON FUNCTIONS TO reviewer_role;


---Login Info---
To connect:
psql -d your_database_name -U reviewer_role -W

Password:
review123

----Example to select data: SELECT * FROM heart_attack_risk_data.patient; 

----Quit: \q

