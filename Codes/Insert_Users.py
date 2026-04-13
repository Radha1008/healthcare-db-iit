import bcrypt

# Function to hash passwords
def hash_password(password):
    salt = bcrypt.gensalt()
    hashed = bcrypt.hashpw(password.encode('utf-8'), salt)
    return hashed.decode('utf-8')

# Passwords to be hashed
passwords = ['password1', 'password2', 'password3', 'password4', 'password5']

# Hash the passwords and create the SQL insert statement
hashed_passwords = [hash_password(password) for password in passwords]

# Generate SQL insert statements
sql_insert = f"""
INSERT INTO staff (username, password, role, account_locked) VALUES
('admin_user1', '{hashed_passwords[0]}', 'Admin', FALSE),
('doctor_user1', '{hashed_passwords[1]}', 'Doctor', FALSE),
('nurse_user1', '{hashed_passwords[2]}', 'Nurse', FALSE),
('receptionist_user1', '{hashed_passwords[3]}', 'Receptionist', FALSE),
('doctor_user2', '{hashed_passwords[4]}', 'Doctor', FALSE);
"""

print(sql_insert)
