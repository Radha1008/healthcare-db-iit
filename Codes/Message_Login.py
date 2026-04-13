import mysql.connector

# Connecting to MySQL
db = mysql.connector.connect(
    host="localhost",
    user="root",  # Replace with your MySQL username
    password=os.getenv("DB_PASSWORD", "your_password_here"),  # Replace with your MySQL password
    database="healthcare_db"
)

# Displaying system use notification
system_use_notification = """
WARNING: Unauthorized access is prohibited. All actions on this system are logged and monitored. 
By proceeding, you acknowledge the system's terms of use and your responsibility for compliance with security policies.
"""
print(system_use_notification)

