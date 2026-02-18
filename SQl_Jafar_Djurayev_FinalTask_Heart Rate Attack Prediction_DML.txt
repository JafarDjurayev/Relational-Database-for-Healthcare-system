
-----DATA insertion to databse from dataset-------


COPY heart_attack_risk_data.staging_patients (
    admission_id,
    patient_id,
    doctor_id,
    hospital_id,
    admission_date,
    discharge_date,
    room_number,
    billing_amount,
    admission_type,
    heart_rate,
    respiratory_rate,
    cholesterol_level,
    patient_name,
    age,
    gender,
    blood_type,
    provider_id,
    bmi,
    obesity,
    pressure_systolic,
    pressure_diastolic,
    risk_level,
    alcohol_consumption,
    medication_use,
    diabetes,
    smoking,
    diet_level,      
    stress_level,
    triglyceride,
    exercise_hours_per_week,
    sleep_hours_per_day,
    sedentary_hours_per_day,
    previous_heart_problems,
    doctor_name,
    hospital_name,
    hospital_address,
    phone_number,
    provider
)
FROM 'D:\DATASET\healthcare_dataset_final2.csv'
DELIMITER ','
CSV HEADER;



----- Insert data from staging to patients table with type casting-----


INSERT INTO heart_attack_risk_data.patients (
    admission_id,
    patient_id,
    doctor_id,
    hospital_id,
    admission_date,
    discharge_date,
    room_number,
    billing_amount,
    admission_type,
    heart_rate,
    respiratory_rate,
    cholesterol_level,
    patient_name,
    age,
    gender,
    blood_type,
    provider_id,
    bmi,
    obesity,
    pressure_systolic,
    pressure_diastolic,
    risk_level,
    alcohol_consumption,
    medication_use,
    diabetes,
    smoking,
    diet_level,
    stress_level,
    triglyceride,
    exercise_hours_per_week,
    sleep_hours_per_day,
    sedentary_hours_per_day,
    previous_heart_problems,
    doctor_name,
    hospital_name,
    hospital_address,
    phone_number,
    provider
)
SELECT
    CAST(admission_id AS INTEGER),                 -- Cast admission_id to INTEGER
    CAST(patient_id AS INTEGER),                    -- Cast patient_id to INTEGER
    CAST(doctor_id AS INTEGER),                     -- Cast doctor_id to INTEGER
    CAST(hospital_id AS INTEGER),                   -- Cast hospital_id to INTEGER
    CAST(admission_date AS DATE),                   -- Cast admission_date to DATE
    CAST(discharge_date AS DATE),                   -- Cast discharge_date to DATE
    CAST(room_number AS SMALLINT),                  -- Cast room_number to SMALLINT
    CAST(billing_amount AS NUMERIC),                -- Cast billing_amount to NUMERIC
    admission_type,                                 -- admission_type is already TEXT
    CAST(heart_rate AS SMALLINT),                   -- Cast heart_rate to SMALLINT
    CAST(respiratory_rate AS SMALLINT),             -- Cast respiratory_rate to SMALLINT
    CAST(cholesterol_level AS INTEGER),             -- Cast cholesterol_level to INTEGER
    patient_name,                                   -- patient_name is already TEXT
    CAST(age AS SMALLINT),                          -- Cast age to SMALLINT
    gender,                                         -- gender is already TEXT
    CAST(blood_type AS VARCHAR(3)),                 -- Cast blood_type to VARCHAR(3)
    CAST(provider_id AS INTEGER),                   -- Cast provider_id to INTEGER
    CAST(bmi AS NUMERIC),                           -- Cast bmi to NUMERIC
    CAST(obesity AS BOOLEAN),                       -- Cast obesity to BOOLEAN
    CAST(pressure_systolic AS INTEGER),             -- Cast pressure_systolic to INTEGER
    CAST(pressure_diastolic AS INTEGER),            -- Cast pressure_diastolic to INTEGER
    risk_level,                                     -- risk_level is already TEXT
    CAST(alcohol_consumption AS BOOLEAN),           -- Cast alcohol_consumption to BOOLEAN
    CAST(medication_use AS BOOLEAN),                -- Cast medication_use to BOOLEAN
    CAST(diabetes AS BOOLEAN),                      -- Cast diabetes to BOOLEAN
    CAST(smoking AS BOOLEAN),                       -- Cast smoking to BOOLEAN
    CAST(diet_level AS diet_level),                 -- Cast diet_level to ENUM diet_level
    CAST(stress_level AS stress_level),             -- Cast stress_level to ENUM stress_level
    CAST(triglyceride AS SMALLINT),                 -- Cast triglyceride to SMALLINT
    CAST(exercise_hours_per_week AS SMALLINT),      -- Cast exercise_hours_per_week to SMALLINT
    CAST(sleep_hours_per_day AS FLOAT),             -- Cast sleep_hours_per_day to FLOAT
    CAST(sedentary_hours_per_day AS SMALLINT),         -- Cast sedentary_hours_per_day to FLOAT
    CAST(previous_heart_problems AS BOOLEAN),       -- Cast previous_heart_problems to BOOLEAN
    doctor_name,                                    -- doctor_name is already TEXT
    CAST(hospital_name AS VARCHAR(80)),             -- Cast hospital_name to VARCHAR(80)
    CAST(hospital_address AS VARCHAR(80)),          -- Cast hospital_address to VARCHAR(80)
    CAST(phone_number AS VARCHAR(12)),              -- Cast phone_number to VARCHAR(12)
    provider                                        -- provider is already TEXT
FROM heart_attack_risk_data.staging_patients;





---Inserting data into  Tables---


BEGIN;

-- Inserting into Patient table
INSERT INTO heart_attack_risk_data.patient (
    patient_id, patient_name, gender, bmi, age,
    obesity, alcohol_consumption, medication_use, smoking, diabetes
)
SELECT DISTINCT
    s.patient_id, s.patient_name, s.gender, s.bmi, s.age,
    s.obesity, s.alcohol_consumption, s.medication_use, s.smoking, s.diabetes
FROM heart_attack_risk_data.patients s
WHERE s.patient_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.patient t
      WHERE t.patient_id = s.patient_id
  );

-- Inserting into Patient Medical Profile
INSERT INTO heart_attack_risk_data.patient_medical_profile (
    patient_id, stress_level, diet_level, previous_heart_problems, heart_rate, risk_level
)
SELECT DISTINCT
    s.patient_id, s.stress_level, s.diet_level, s.previous_heart_problems, s.heart_rate, s.risk_level::risk_level
FROM heart_attack_risk_data.patients s
WHERE s.patient_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.patient_medical_profile t
      WHERE t.patient_id = s.patient_id
  );

-- Inserting into Admission table
INSERT INTO heart_attack_risk_data.admission (
    admission_id, patient_id, admission_date, discharge_date,
    admission_type, respiratory_rate, room_number, billing_amount
)
SELECT DISTINCT
    s.admission_id, s.patient_id, s.admission_date, s.discharge_date,
    s.admission_type, s.respiratory_rate, s.room_number, s.billing_amount
FROM heart_attack_risk_data.patients s
WHERE s.admission_id IS NOT NULL AND s.patient_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.admission t
      WHERE t.admission_id = s.admission_id
  );

-- Inserting into Blood Measurements
INSERT INTO heart_attack_risk_data.blood_measurements (
    patient_id, pressure_systolic, pressure_diastolic,
    cholesterol_level, blood_type, triglyceride
)
SELECT DISTINCT
    s.patient_id, s.pressure_systolic, s.pressure_diastolic,
    s.cholesterol_level, s.blood_type, s.triglyceride
FROM heart_attack_risk_data.patients s
WHERE s.patient_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.blood_measurements t
      WHERE t.patient_id = s.patient_id
  );

-- Inserting into Activity
INSERT INTO heart_attack_risk_data.activity (
    patient_id, sedentary_hours_per_day, exercise_hours_per_week
)
SELECT DISTINCT
    s.patient_id, s.sedentary_hours_per_day, s.exercise_hours_per_week
FROM heart_attack_risk_data.patients s
WHERE s.patient_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.activity t
      WHERE t.patient_id = s.patient_id
  );

-- Inserting into Hospital
INSERT INTO heart_attack_risk_data.hospital (
    hospital_id, hospital_name, hospital_address, phone_number
)
SELECT DISTINCT
    s.hospital_id, s.hospital_name, s.hospital_address, s.phone_number
FROM heart_attack_risk_data.patients s
WHERE s.hospital_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.hospital t
      WHERE t.hospital_id = s.hospital_id
  );

-- Inserting into Doctor
INSERT INTO heart_attack_risk_data.doctor (
    doctor_id, doctor_name
)
SELECT DISTINCT
    s.doctor_id, s.doctor_name
FROM heart_attack_risk_data.patients s
WHERE s.doctor_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.doctor t
      WHERE t.doctor_id = s.doctor_id
  );

-- Inserting into Doctor-Hospital Relationship
INSERT INTO heart_attack_risk_data.doctor_hospital (
    doctor_id, hospital_id
)
SELECT DISTINCT
    s.doctor_id, s.hospital_id
FROM heart_attack_risk_data.patients s
WHERE s.doctor_id IS NOT NULL AND s.hospital_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM heart_attack_risk_data.doctor_hospital t
      WHERE t.doctor_id = s.doctor_id AND t.hospital_id = s.hospital_id
  );

-- Inserting into Insurance Provider
INSERT INTO heart_attack_risk_data.insurance_provider (
    provider_id, provider_name, patient_id
)
SELECT DISTINCT
    s.provider_id, s.provider, s.patient_id
FROM heart_attack_risk_data.patients s
WHERE s.provider_id IS NOT NULL AND s.patient_id IS NOT NULL
ON CONFLICT (provider_id) DO NOTHING;

COMMIT;




----Denormalized part begins here------

----Insert into Patient table-----


INSERT INTO heart_attack_risk_denormalized.patient (patient_id, patient_name, gender, age, obesity, alcohol_consumption,medication_use,smoking,diabetes)
SELECT DISTINCT
 patient_id,
 patient_name, 
 gender, 
 age,
 obesity, 
 alcohol_consumption,
 medication_use,
 smoking,
 diabetes
FROM heart_attack_risk_data.patient
WHERE patient_id NOT IN (SELECT patient_id FROM heart_attack_risk_denormalized.patient);


---Doctor table---

INSERT INTO heart_attack_risk_denormalized.doctor (doctor_id,doctor_name)
SELECT DISTINCT
 doctor_id,
 doctor_name
FROM heart_attack_risk_data.doctor
WHERE doctor_id NOT IN (SELECT doctor_id FROM heart_attack_risk_denormalized.doctor);



---Hospital table-----

INSERT INTO heart_attack_risk_denormalized.hospital ( hospital_id, hospital_name,  hospital_address,phone_number)
SELECT DISTINCT
 hospital_id,
 hospital_name, 
 hospital_address,
 phone_number
FROM heart_attack_risk_data.hospital
WHERE hospital_id NOT IN (SELECT hospital_id FROM heart_attack_risk_denormalized.hospital);


---Admission table----

INSERT INTO heart_attack_risk_denormalized.admission ( admission_id,admission_type,room_number)
SELECT DISTINCT
 admission_id,
 admission_type, 
 room_number
FROM heart_attack_risk_data.admission
WHERE admission_id NOT IN (SELECT admission_id FROM heart_attack_risk_denormalized.admission);


---Patient Medical Profile table---
INSERT INTO heart_attack_risk_denormalized.patient_medical_profile (
    patient_medical_profile_id,
    previous_heart_problems,
    stress_level,
    diet_level,
    risk_level
)
SELECT
    ROW_NUMBER() OVER (PARTITION BY risk_level ORDER BY patient_medical_profile_id) AS patient_medical_profile_id,
    previous_heart_problems,
    stress_level,
    diet_level,
    risk_level
FROM (
    SELECT DISTINCT
        patient_medical_profile_id,
        previous_heart_problems,
        stress_level,
        diet_level,
        risk_level
    FROM heart_attack_risk_data.patient_medical_profile
) AS sub;

---Insurance provider table---

INSERT INTO heart_attack_risk_denormalized.insurance_provider (provider_id,provider_name)
SELECT DISTINCT
 provider_id,
 provider_name
FROM heart_attack_risk_data.insurance_provider
WHERE provider_id NOT IN (SELECT provider_id FROM heart_attack_risk_denormalized.insurance_provider);



---Blood Measurements table---

INSERT INTO heart_attack_risk_denormalized.blood_measurements (blood_id, blood_type)
SELECT
  ROW_NUMBER() OVER (ORDER BY blood_id) AS blood_id,
  blood_type
FROM (
  SELECT DISTINCT blood_id, blood_type
  FROM heart_attack_risk_data.blood_measurements
  WHERE blood_id NOT IN (
    SELECT blood_id FROM heart_attack_risk_denormalized.blood_measurements
  )
) AS sub;




---Date table----


WITH inserted_dates AS (
    INSERT INTO heart_attack_risk_denormalized.date (full_date, day, month, quarter, year, weekday)
    SELECT
        d::DATE AS full_date,
        EXTRACT(DAY FROM d)::INT,
        EXTRACT(MONTH FROM d)::INT,
        EXTRACT(QUARTER FROM d)::INT,
        EXTRACT(YEAR FROM d)::INT,
        TO_CHAR(d, 'Day') AS weekday
    FROM (
        SELECT DISTINCT admission_date AS d FROM heart_attack_risk_data.admission
        UNION
        SELECT DISTINCT discharge_date AS d FROM heart_attack_risk_data.admission
    ) AS all_dates
    WHERE d IS NOT NULL
    AND d NOT IN (
        SELECT full_date FROM heart_attack_risk_denormalized.date
    )
    RETURNING *
)

INSERT INTO heart_attack_risk_denormalized.etl_logs (
    table_name,
    operation,
    log_timestamp,
    status,
    message
)
SELECT
    'heart_attack_risk_denormalized.date',
    'INSERT',
    CURRENT_TIMESTAMP,
    'SUCCESS',
    'Inserted new unique dates from normalized schema'
FROM inserted_dates;



----Patient Health fact table----


WITH joined_data AS (
    SELECT DISTINCT ON (p.patient_id)
        p.patient_id,
        pmp.patient_medical_profile_id,
        a.admission_id,
        dh.doctor_id,
        dh.hospital_id,
        bm.blood_id,
        ip.provider_id,
        pmp.heart_rate,
        act.sedentary_hours_per_day,
        act.exercise_hours_per_week,
        bm.pressure_systolic,
        bm.pressure_diastolic,
        bm.cholesterol_level,
        bm.triglyceride,
        p.bmi,
        a.respiratory_rate,
        a.billing_amount,
        d.date_id
    FROM heart_attack_risk_data.patient p
    JOIN heart_attack_risk_data.patient_medical_profile pmp ON p.patient_id = pmp.patient_id
    LEFT JOIN heart_attack_risk_data.admission a ON p.patient_id = a.patient_id
    LEFT JOIN heart_attack_risk_data.doctor_hospital dh ON dh.doctor_hospital_id = a.doctor_hospital_id
    LEFT JOIN heart_attack_risk_data.blood_measurements bm ON p.patient_id = bm.patient_id
    LEFT JOIN heart_attack_risk_data.activity act ON p.patient_id = act.patient_id
    LEFT JOIN heart_attack_risk_data.insurance_provider ip ON p.patient_id = ip.patient_id
    LEFT JOIN heart_attack_risk_denormalized.date d ON d.full_date = a.admission_date
    WHERE p.patient_id NOT IN (
        SELECT patient_id FROM heart_attack_risk_denormalized.patient_health
    )
)
INSERT INTO heart_attack_risk_denormalized.patient_health (
    patient_id,
    patient_medical_profile_id,
    admission_id,
    doctor_id,
    hospital_id,
    blood_id,
    provider_id,
    heart_rate,
    sedentary_hours_per_day,
    exercise_hours_per_week,
    pressure_systolic,
    pressure_diastolic,
    cholesterol_level,
    triglyceride,
    bmi,
    respiratory_rate,
    billing_amount,
    date_id
)
SELECT * FROM joined_data;
