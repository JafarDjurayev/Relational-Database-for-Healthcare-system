# import pandas as pd
# import random
# import numpy as np
# from faker import Faker

# fake = Faker()

# # Number of records to generate
# num_patients = 50000
# num_doctors = 5000
# num_hospitals = 100
# num_insurance_providers = 50
# num_admissions = 200000  # Target 1M rows

# # Generate Patients with extra health/lifestyle attributes
# def generate_patients(n):
#     bmi_list = [round(random.uniform(18.5, 40), 1) for _ in range(n)]
#     systolic_list = [random.randint(90, 180) for _ in range(n)]
#     diastolic_list = [random.randint(60, 120) for _ in range(n)]

#     return pd.DataFrame({
#         'PatientID': range(1, n + 1),
#         'Name': [fake.name() for _ in range(n)],
#         'Age': [random.randint(1, 100) for _ in range(n)],
#         'Gender': [random.choice(['Male', 'Female', 'Other']) for _ in range(n)],
#         'BloodType': [random.choice(['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-']) for _ in range(n)],
#         'InsuranceProviderID': [random.randint(1, num_insurance_providers) for _ in range(n)],
#         'BMI': bmi_list,
#         'Obesity': ['Yes' if bmi > 30 else 'No' for bmi in bmi_list],
#         'Pressure_Systolic': systolic_list,    # new systolic column
#         'Pressure_Diastolic': diastolic_list,  # new diastolic column
#         'HeartAttackRisk': [random.choice(['Low', 'Moderate', 'High']) for _ in range(n)],
#         'AlcoholConsumption': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'MedicationUse': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'Diabetes': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'Smoking': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'Diet': [random.choice(['Healthy', 'Moderate', 'Poor']) for _ in range(n)],
#         'Stress': [random.choice(['Low', 'Moderate', 'High']) for _ in range(n)],
#         'Triglycerid': [random.randint(50, 250) for _ in range(n)],
#         'ExerciseHoursPerWeek': [random.randint(0, 14) for _ in range(n)],
#         'SleepHoursPerDay': [round(random.uniform(4, 10), 1) for _ in range(n)],
#         'SedentaryHoursPerDay': [random.randint(1, 16) for _ in range(n)],
#         'PreviousHeartProblems': [random.choice(['Yes', 'No']) for _ in range(n)],
#     })

# # Generate Doctors
# def generate_doctors(n):
#     return pd.DataFrame({
#         'DoctorID': range(1, n + 1),
#         'DoctorName': [fake.name() for _ in range(n)]
#     })

# # Generate Hospitals
# def generate_hospitals(n):
#     return pd.DataFrame({
#         'HospitalID': range(1, n + 1),
#         'HospitalName': [fake.company() for _ in range(n)],
#         'HospitalAddress': [fake.address() for _ in range(n)],
#         'PhoneNumber': [fake.phone_number() for _ in range(n)]
#     })

# # Generate Insurance Providers
# def generate_insurance_providers(n):
#     return pd.DataFrame({
#         'InsuranceProviderID': range(1, n + 1),
#         'Provider': [fake.company() for _ in range(n)]
#     })

# # Generate Admissions without duplicate IDs
# def generate_admissions(n, num_patients, num_doctors, num_hospitals):
#     # Ensure no duplicate IDs, sample IDs for each category without replacement
#     patient_ids = random.sample(range(1, num_patients + 1), min(n, num_patients))
#     doctor_ids = random.sample(range(1, num_doctors + 1), min(n, num_doctors))
#     hospital_ids = random.sample(range(1, num_hospitals + 1), min(n, num_hospitals))
    
#     # If n is larger than the available unique IDs, loop to reuse IDs while still keeping them unique per row
#     while len(patient_ids) < n:
#         patient_ids.extend(random.sample(range(1, num_patients + 1), min(n - len(patient_ids), num_patients)))
#     while len(doctor_ids) < n:
#         doctor_ids.extend(random.sample(range(1, num_doctors + 1), min(n - len(doctor_ids), num_doctors)))
#     while len(hospital_ids) < n:
#         hospital_ids.extend(random.sample(range(1, num_hospitals + 1), min(n - len(hospital_ids), num_hospitals)))
    
#     # Now, shuffle to randomize the order of IDs and avoid a pattern
#     random.shuffle(patient_ids)
#     random.shuffle(doctor_ids)
#     random.shuffle(hospital_ids)

#     # Create the admissions dataframe
#     return pd.DataFrame({
#         'AdmissionID': range(1, n + 1),
#         'PatientID': patient_ids,
#         'DoctorID': doctor_ids,
#         'HospitalID': hospital_ids,
#         'AdmissionDate': [fake.date_between(start_date='-5y', end_date='today') for _ in range(n)],
#         'DischargeDate': [fake.date_between(start_date='today', end_date='+30d') for _ in range(n)],
#         'RoomNumber': [random.randint(100, 999) for _ in range(n)],
#         'BillingAmount': [round(random.uniform(500, 20000), 2) for _ in range(n)],
#         'AdmissionType': [random.choice(['Emergency', 'Routine', 'Urgent']) for _ in range(n)],
#         'HeartRate': [random.randint(60, 100) for _ in range(n)],
#         'RespiratoryRate': [random.randint(12, 20) for _ in range(n)],
#         'CholesterolLevel': [random.randint(150, 300) for _ in range(n)]
#     })

# # Generate DataFrames
# patients_df = generate_patients(num_patients)
# doctors_df = generate_doctors(num_doctors)
# hospitals_df = generate_hospitals(num_hospitals)
# insurance_df = generate_insurance_providers(num_insurance_providers)
# admissions_df = generate_admissions(num_admissions, num_patients, num_doctors, num_hospitals)

# # Merge all data into one final dataset (keep only relevant columns for each table)
# merged_df = admissions_df.merge(patients_df, on='PatientID', how='left')
# merged_df = merged_df.merge(doctors_df, on='DoctorID', how='left')
# merged_df = merged_df.merge(hospitals_df, on='HospitalID', how='left')
# merged_df = merged_df.merge(insurance_df, on='InsuranceProviderID', how='left')

# # Save the final merged DataFrame to one CSV file
# merged_df.to_csv("D:/DATASET/healthcare_dataset.csv", index=False)

# print("Synthetic data generation complete! All data saved in healthcare_dataset.csv.")





# import pandas as pd
# import random
# import numpy as np
# from faker import Faker

# fake = Faker()

# # Adjusted for ~100MB output size
# num_patients = 70000
# num_doctors = 5000
# num_hospitals = 100
# num_insurance_providers = 50
# num_admissions = 300000

# def generate_patients(n):
#     bmi_list = [round(random.uniform(18.5, 40), 1) for _ in range(n)]
#     systolic_list = [random.randint(90, 180) for _ in range(n)]
#     diastolic_list = [random.randint(60, 120) for _ in range(n)]

#     return pd.DataFrame({
#         'PatientID': range(1, n + 1),
#         'Name': [fake.name() for _ in range(n)],
#         'Age': [random.randint(1, 100) for _ in range(n)],
#         'Gender': [random.choice(['Male', 'Female', 'Other']) for _ in range(n)],
#         'BloodType': [random.choice(['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-']) for _ in range(n)],
#         'InsuranceProviderID': [random.randint(1, num_insurance_providers) for _ in range(n)],
#         'BMI': bmi_list,
#         'Obesity': ['Yes' if bmi > 30 else 'No' for bmi in bmi_list],
#         'Pressure_Systolic': systolic_list,
#         'Pressure_Diastolic': diastolic_list,
#         'HeartAttackRisk': [random.choice(['Low', 'Moderate', 'High']) for _ in range(n)],
#         'AlcoholConsumption': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'MedicationUse': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'Diabetes': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'Smoking': [random.choice(['Yes', 'No']) for _ in range(n)],
#         'Diet': [random.choice(['Healthy', 'Moderate', 'Poor']) for _ in range(n)],
#         'Stress': [random.choice(['Low', 'Moderate', 'High']) for _ in range(n)],
#         'Triglycerid': [random.randint(50, 250) for _ in range(n)],
#         'ExerciseHoursPerWeek': [random.randint(0, 14) for _ in range(n)],
#         'SleepHoursPerDay': [round(random.uniform(4, 10), 1) for _ in range(n)],
#         'SedentaryHoursPerDay': [random.randint(1, 16) for _ in range(n)],
#         'PreviousHeartProblems': [random.choice(['Yes', 'No']) for _ in range(n)],
#     })

# def generate_doctors(n):
#     return pd.DataFrame({
#         'DoctorID': range(1, n + 1),
#         'DoctorName': [fake.name() for _ in range(n)]
#     })

# def generate_hospitals(n):
#     return pd.DataFrame({
#         'HospitalID': range(1, n + 1),
#         'HospitalName': [fake.company() for _ in range(n)],
#         'HospitalAddress': [fake.address().replace('\n', ', ')[:50] for _ in range(n)],  # trimmed to 50 chars
#         'PhoneNumber': [fake.phone_number() for _ in range(n)]
#     })

# def generate_insurance_providers(n):
#     return pd.DataFrame({
#         'InsuranceProviderID': range(1, n + 1),
#         'Provider': [fake.company() for _ in range(n)]
#     })

# def generate_admissions(n, num_patients, num_doctors, num_hospitals):
#     return pd.DataFrame({
#         'AdmissionID': range(1, n + 1),
#         'PatientID': [random.randint(1, num_patients) for _ in range(n)],
#         'DoctorID': [random.randint(1, num_doctors) for _ in range(n)],
#         'HospitalID': [random.randint(1, num_hospitals) for _ in range(n)],
#         'AdmissionDate': [fake.date_between(start_date='-5y', end_date='-30d') for _ in range(n)],
#         'DischargeDate': [fake.date_between(start_date='-29d', end_date='today') for _ in range(n)],
#         'RoomNumber': [random.randint(100, 999) for _ in range(n)],
#         'BillingAmount': [round(random.uniform(500, 20000), 2) for _ in range(n)],
#         'AdmissionType': [random.choice(['Emergency', 'Routine', 'Urgent']) for _ in range(n)],
#         'HeartRate': [random.randint(60, 100) for _ in range(n)],
#         'RespiratoryRate': [random.randint(12, 20) for _ in range(n)],
#         'CholesterolLevel': [random.randint(150, 300) for _ in range(n)]
#     })

# # Generate DataFrames
# patients_df = generate_patients(num_patients)
# doctors_df = generate_doctors(num_doctors)
# hospitals_df = generate_hospitals(num_hospitals)
# insurance_df = generate_insurance_providers(num_insurance_providers)
# admissions_df = generate_admissions(num_admissions, num_patients, num_doctors, num_hospitals)

# # Merge all data
# merged_df = admissions_df.merge(patients_df, on='PatientID', how='left')
# merged_df = merged_df.merge(doctors_df, on='DoctorID', how='left')
# merged_df = merged_df.merge(hospitals_df, on='HospitalID', how='left')
# merged_df = merged_df.merge(insurance_df, on='InsuranceProviderID', how='left')

# # Save to CSV
# merged_df.to_csv("D:/DATASET/healthcare_dataset_100mb.csv", index=False)

# print("✅ Data generated successfully. Check 'healthcare_dataset_100mb.csv'.")




import pandas as pd
import random
import numpy as np
from faker import Faker

fake = Faker()

# Number of records to generate
num_patients = 50000
num_doctors = 5000
num_hospitals = 100
num_insurance_providers = 50
num_admissions = 200000  # Target 1M rows

# Generate Patients with extra health/lifestyle attributes
def generate_patients(n):
    bmi_list = [round(random.uniform(18.5, 40), 1) for _ in range(n)]
    systolic_list = [random.randint(90, 180) for _ in range(n)]
    diastolic_list = [random.randint(60, 120) for _ in range(n)]
    return pd.DataFrame({
        'PatientID': range(1, n + 1),
        'Name': [fake.name() for _ in range(n)],
        'Age': [random.randint(1, 100) for _ in range(n)],
        'Gender': [random.choice(['Male', 'Female', 'Other']) for _ in range(n)],
        'BloodType': [random.choice(['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-']) for _ in range(n)],
        'InsuranceProviderID': [random.randint(1, num_insurance_providers) for _ in range(n)],
        'BMI': bmi_list,
        'Obesity': ['Yes' if bmi > 30 else 'No' for bmi in bmi_list],
        'Pressure_Systolic': systolic_list,  # new systolic column
        'Pressure_Diastolic': diastolic_list,  # new diastolic column
        'HeartAttackRisk': [random.choice(['Low', 'Moderate', 'High']) for _ in range(n)],
        'AlcoholConsumption': [random.choice(['Yes', 'No']) for _ in range(n)],
        'MedicationUse': [random.choice(['Yes', 'No']) for _ in range(n)],
        'Diabetes': [random.choice(['Yes', 'No']) for _ in range(n)],
        'Smoking': [random.choice(['Yes', 'No']) for _ in range(n)],
        'Diet': [random.choice(['Healthy', 'Moderate', 'Poor']) for _ in range(n)],
        'Stress': [random.choice(['Low', 'Moderate', 'High']) for _ in range(n)],
        'Triglycerid': [random.randint(50, 250) for _ in range(n)],
        'ExerciseHoursPerWeek': [random.randint(0, 14) for _ in range(n)],
        'SleepHoursPerDay': [round(random.uniform(4, 10), 1) for _ in range(n)],
        'SedentaryHoursPerDay': [random.randint(1, 16) for _ in range(n)],
        'PreviousHeartProblems': [random.choice(['Yes', 'No']) for _ in range(n)],
    })

# Generate Doctors
def generate_doctors(n):
    return pd.DataFrame({
        'DoctorID': range(1, n + 1),
        'DoctorName': [fake.name() for _ in range(n)]
    })

# Generate Hospitals
def generate_hospitals(n):
    def generate_address():
        # Address starts with a 4-digit number, then some text, and ends with a digit.
        return f"{random.randint(1000, 9999)} {fake.street_name()} {random.randint(0, 9)}"

    def generate_phone_number():
        # Phone number starts with '+', followed by 10 digits
        return f"+{random.randint(1000000000, 9999999999)}"

    return pd.DataFrame({
        'HospitalID': range(1, n + 1),
        'HospitalName': [fake.company() for _ in range(n)],
        'HospitalAddress': [generate_address() for _ in range(n)],
        'PhoneNumber': [generate_phone_number() for _ in range(n)]
    })

# Generate Insurance Providers
def generate_insurance_providers(n):
    return pd.DataFrame({
        'InsuranceProviderID': range(1, n + 1),
        'Provider': [fake.company() for _ in range(n)]
    })

# Generate Admissions without duplicate IDs
def generate_admissions(n, num_patients, num_doctors, num_hospitals):
    # Ensure no duplicate IDs, sample IDs for each category without replacement
    patient_ids = random.sample(range(1, num_patients + 1), min(n, num_patients))
    doctor_ids = random.sample(range(1, num_doctors + 1), min(n, num_doctors))
    hospital_ids = random.sample(range(1, num_hospitals + 1), min(n, num_hospitals))

    # If n is larger than the available unique IDs, loop to reuse IDs while still keeping them unique per row
    while len(patient_ids) < n:
        patient_ids.extend(random.sample(range(1, num_patients + 1), min(n - len(patient_ids), num_patients)))
    while len(doctor_ids) < n:
        doctor_ids.extend(random.sample(range(1, num_doctors + 1), min(n - len(doctor_ids), num_doctors)))
    while len(hospital_ids) < n:
        hospital_ids.extend(random.sample(range(1, num_hospitals + 1), min(n - len(hospital_ids), num_hospitals)))

    # Now, shuffle to randomize the order of IDs and avoid a pattern
    random.shuffle(patient_ids)
    random.shuffle(doctor_ids)
    random.shuffle(hospital_ids)

    # Create the admissions dataframe
    return pd.DataFrame({
        'AdmissionID': range(1, n + 1),
        'PatientID': patient_ids,
        'DoctorID': doctor_ids,
        'HospitalID': hospital_ids,
        'AdmissionDate': [fake.date_between(start_date='-5y', end_date='today') for _ in range(n)],
        'DischargeDate': [fake.date_between(start_date='today', end_date='+30d') for _ in range(n)],
        'RoomNumber': [random.randint(100, 999) for _ in range(n)],
        'BillingAmount': [round(random.uniform(500, 20000), 2) for _ in range(n)],
        'AdmissionType': [random.choice(['Emergency', 'Routine', 'Urgent']) for _ in range(n)],
        'HeartRate': [random.randint(60, 100) for _ in range(n)],
        'RespiratoryRate': [random.randint(12, 20) for _ in range(n)],
        'CholesterolLevel': [random.randint(150, 300) for _ in range(n)]
    })

# Generate DataFrames
patients_df = generate_patients(num_patients)
doctors_df = generate_doctors(num_doctors)
hospitals_df = generate_hospitals(num_hospitals)
insurance_df = generate_insurance_providers(num_insurance_providers)
admissions_df = generate_admissions(num_admissions, num_patients, num_doctors, num_hospitals)

# Merge all data into one final dataset (keep only relevant columns for each table)
merged_df = admissions_df.merge(patients_df, on='PatientID', how='left')
merged_df = merged_df.merge(doctors_df, on='DoctorID', how='left')
merged_df = merged_df.merge(hospitals_df, on='HospitalID', how='left')
merged_df = merged_df.merge(insurance_df, on='InsuranceProviderID', how='left')

# Save the final merged DataFrame to one CSV file
merged_df.to_csv("D:/DATASET/healthcare_dataset.csv", index=False)

print("Synthetic data generation complete! All data saved in healthcare_dataset.csv.")
