def create_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password=os.getenv("DB_PASSWORD", "your_password_here"),
        database="healthcare_db",
        ssl_disabled=False,         # Require SSL/TLS
        ssl_verify_cert=False       # Don't verify server cert (fine for localhost/testing)
    )
