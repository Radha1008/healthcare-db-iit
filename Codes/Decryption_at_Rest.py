from cryptography.fernet import Fernet
import mysql.connector

# Load the encryption key
with open("key.key", "rb") as key_file:
    encryption_key = key_file.read()

cipher = Fernet(encryption_key)

def create_connection():
    return mysql.connector.connect(
        host='localhost',
        user='root',
        password=os.getenv("DB_PASSWORD", "your_password_here"),  # Replace with your actual MySQL root password
        database='healthcare_db'
    )

def decrypt_column_data(table, id_column, sensitive_columns):
    conn = create_connection()
    cursor = conn.cursor()

    # Select all rows with the specified columns
    cursor.execute(f"SELECT {id_column}, {', '.join(sensitive_columns)} FROM {table}")
    rows = cursor.fetchall()

    for row in rows:
        row_id = row[0]
        decrypted_data = []

        for value in row[1:]:
            if value is not None:
                try:
                    decrypted = cipher.decrypt(value.encode()).decode()
                except Exception as e:
                    decrypted = f"[Decryption Error: {e}]"
            else:
                decrypted = None
            decrypted_data.append(decrypted)

        # Display the decrypted data
        print(f"\nDecrypted data for {table} ID {row_id}:")
        for col, decrypted_value in zip(sensitive_columns, decrypted_data):
            print(f"  {col}: {decrypted_value}")

    cursor.close()
    conn.close()
    print(f"\nDecryption completed for table `{table}`.")

# Example usage for the specified tables and columns
if __name__ == "__main__":
    decrypt_column_data("appointments", "appointment_id", ["appointment_type"])
    decrypt_column_data("insurance", "insurance_id", ["insurance_provider"])
    decrypt_column_data("medical_history", "history_id", ["medical_condition", "treatment_plan"])
    decrypt_column_data("patients", "patient_id", ["ssn", "medical_history"])
    decrypt_column_data("poam", "poam_id", ["vulnerability_description"])
    decrypt_column_data("prescriptions", "prescription_id", ["medication"])
