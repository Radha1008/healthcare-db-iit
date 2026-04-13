from cryptography.fernet import Fernet
import mysql.connector

# Loading the encryption key
with open("key.key", "rb") as key_file:
    encryption_key = key_file.read()

cipher = Fernet(encryption_key)

def create_connection():
    return mysql.connector.connect(
        host='localhost',
        user='root',
        password=os.getenv("DB_PASSWORD", "your_password_here"),
        database='healthcare_db'
    )

def encrypt_column_data(table, id_column, sensitive_columns):
    conn = create_connection()
    cursor = conn.cursor()

    # Selecting all the rows
    cursor.execute(f"SELECT {id_column}, {', '.join(sensitive_columns)} FROM {table}")
    rows = cursor.fetchall()

    for row in rows:
        row_id = row[0]
        encrypted_data = []

        for value in row[1:]:
            if value is not None:
                encrypted = cipher.encrypt(str(value).encode()).decode()
            else:
                encrypted = None
            encrypted_data.append(encrypted)

        # Building an update query
        set_clause = ", ".join([f"{col} = %s" for col in sensitive_columns])
        update_query = f"UPDATE {table} SET {set_clause} WHERE {id_column} = %s"

        # Executing the update
        cursor.execute(update_query, (*encrypted_data, row_id))

    conn.commit()
    cursor.close()
    conn.close()
    print(f"Encrypted data in table `{table}`.")

# Encrypting certain sensitive information
if __name__ == "__main__":
    encrypt_column_data("appointments", "appointment_id", ["appointment_type"])
    encrypt_column_data("insurance", "insurance_id", ["insurance_provider"])
    encrypt_column_data("medical_history", "history_id", ["medical_condition", "treatment_plan"])
    encrypt_column_data("patients", "patient_id", ["ssn", "medical_history"])
    encrypt_column_data("poam", "poam_id", ["vulnerability_description"])  
    encrypt_column_data("prescriptions", "prescription_id", ["medication"])

