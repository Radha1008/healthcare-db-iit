import mysql.connector
from faker import Faker
import bcrypt

# Initialize Faker instance
fake = Faker()

# Connect to MySQL database
db = mysql.connector.connect(
    host="localhost",
    user="root",  # Replace with your MySQL username
    password=os.getenv("DB_PASSWORD", "your_password_here"),  # Replace with your MySQL password
    database="healthcare_db"
)

cursor = db.cursor()

# Function to hash passwords before inserting
def hash_password(password):
    salt = bcrypt.gensalt()
    hashed = bcrypt.hashpw(password.encode('utf-8'), salt)
    return hashed.decode('utf-8')

# Function to generate and insert sample data into patients table
def insert_patients():
    for _ in range(1000):
        first_name = fake.first_name()
        last_name = fake.last_name()
        ssn = fake.ssn()
        date_of_birth = fake.date_of_birth(minimum_age=18, maximum_age=80)
        medical_history = fake.text(max_nb_chars=200)
        cursor.execute("INSERT INTO patients (first_name, last_name, ssn, date_of_birth, medical_history) VALUES (%s, %s, %s, %s, %s)",
                       (first_name, last_name, ssn, date_of_birth, medical_history))

# Function to generate and insert sample data into doctors table
def insert_doctors():
    for _ in range(50):  # You can insert more or fewer entries based on your needs
        first_name = fake.first_name()
        last_name = fake.last_name()
        specialty = fake.job()  # Using job as a substitute for specialty
        contact_info = fake.phone_number()
        cursor.execute("INSERT INTO doctors (first_name, last_name, specialty, contact_info) VALUES (%s, %s, %s, %s)",
                       (first_name, last_name, specialty, contact_info))

# Function to generate and insert sample data into appointments table
def insert_appointments():
    for _ in range(1000):
        patient_id = fake.random_int(min=1, max=1000)
        doctor_id = fake.random_int(min=1, max=50)
        appointment_date = fake.date_this_year()
        appointment_type = fake.random_element(elements=("Routine", "Emergency", "Consultation"))
        cursor.execute("INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_type) VALUES (%s, %s, %s, %s)",
                       (patient_id, doctor_id, appointment_date, appointment_type))

# Function to generate and insert sample data into prescriptions table
def insert_prescriptions():
    for _ in range(1000):
        patient_id = fake.random_int(min=1, max=1000)
        doctor_id = fake.random_int(min=1, max=50)
        medication = fake.word()
        dosage = fake.word()
        date_issued = fake.date_this_year()
        cursor.execute("INSERT INTO prescriptions (patient_id, doctor_id, medication, dosage, date_issued) VALUES (%s, %s, %s, %s, %s)",
                       (patient_id, doctor_id, medication, dosage, date_issued))

# Function to generate and insert sample data into insurance table
def insert_insurance():
    for _ in range(1000):
        patient_id = fake.random_int(min=1, max=1000)
        insurance_provider = fake.company()
        policy_number = fake.uuid4()
        coverage_start = fake.date_this_decade()
        coverage_end = fake.date_this_decade()
        cursor.execute("INSERT INTO insurance (patient_id, insurance_provider, policy_number, coverage_start, coverage_end) VALUES (%s, %s, %s, %s, %s)",
                       (patient_id, insurance_provider, policy_number, coverage_start, coverage_end))

# Function to generate and insert sample data into staff table (with password hashing)
def insert_staff():
    for _ in range(50):
        username = fake.user_name()
        password = fake.password()  # Use Faker's random password
        hashed_password = hash_password(password)
        role = fake.random_element(elements=("Doctor", "Nurse", "Admin", "Receptionist"))
        account_locked = fake.boolean()
        cursor.execute("INSERT INTO staff (username, password, role, account_locked) VALUES (%s, %s, %s, %s)",
                       (username, hashed_password, role, account_locked))

# Function to generate and insert sample data into medical_history table
def insert_medical_history():
    for _ in range(1000):
        patient_id = fake.random_int(min=1, max=1000)
        medical_condition = fake.word()
        diagnosis_date = fake.date_this_decade()
        treatment_plan = fake.text(max_nb_chars=200)
        cursor.execute("INSERT INTO medical_history (patient_id, medical_condition, diagnosis_date, treatment_plan) VALUES (%s, %s, %s, %s)",
                       (patient_id, medical_condition, diagnosis_date, treatment_plan))

# Run all the insert functions
try:
    insert_patients()
    insert_doctors()
    insert_appointments()
    insert_prescriptions()
    insert_insurance()
    insert_staff()
    insert_medical_history()

    # Commit the transactions
    db.commit()

except mysql.connector.Error as err:
    print(f"Error: {err}")
    db.rollback()

finally:
    # Close the connection
    cursor.close()
    db.close()

print("Database populated with sample data.")