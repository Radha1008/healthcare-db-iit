# Healthcare Database Security System

**Course:** Database Security — Illinois Institute of Technology
**Type:** Group Academic Project
**Author:** Radha Prabhakaran (A20547613)

---

## Overview

A fully functional, security-hardened MySQL healthcare database built from scratch to demonstrate real-world database security principles. The project implements encryption at rest using Fernet symmetric encryption, encryption in transit via SSL/TLS, bcrypt password hashing for staff credentials, RBAC-based access control, and a POAM (Plan of Action & Milestones) tracking table for vulnerability remediation — all aligned with HIPAA security requirements.

---

## Project Structure

```
healthcare-db-iit/
├── Codes/                        # Python scripts
│   ├── Creating_DB.py            # Schema creation and initial DB setup
│   ├── Populating_DB.py          # Faker-based synthetic data generation (1000+ records)
│   ├── Save_key.py               # Fernet encryption key generation
│   ├── Encrypted_Data_Rest.py    # Encrypts sensitive columns at rest
│   ├── Decryption_at_Rest.py     # Decrypts and displays sensitive data
│   ├── Encryption_Transit.py     # SSL/TLS connection enforcement
│   ├── Insert_Users.py           # Bcrypt-hashed staff user insertion
│   └── Message_Login.py          # System use notification / login banner
├── SQL_Dump/                     # MySQL table dumps
│   ├── healthcare_db_patients.sql
│   ├── healthcare_db_doctors.sql
│   ├── healthcare_db_appointments.sql
│   ├── healthcare_db_prescriptions.sql
│   ├── healthcare_db_insurance.sql
│   ├── healthcare_db_medical_history.sql
│   ├── healthcare_db_staff.sql
│   ├── healthcare_db_poam.sql
│   ├── healthcare_db_security_training.sql
│   └── healthcare_db_routines.sql
└── Documents/
    ├── Final_Documentation.docx
    ├── Presentation_HealthcareDB_Ppt.pdf
    ├── PMP_HealthCare_System.docx
    ├── RMP_HealthCare_System.xls.xlsx
    └── EVMS_HealthCare_System.xlsx
```

---

## Database Schema

| Table | Description |
|-------|-------------|
| `patients` | Patient PII — SSN and medical history encrypted at rest |
| `doctors` | Physician directory with specialty and contact info |
| `appointments` | Patient-doctor scheduling — appointment type encrypted |
| `prescriptions` | Medication records — medication name encrypted |
| `insurance` | Patient insurance policies — provider name encrypted |
| `medical_history` | Diagnoses and treatment plans — fully encrypted |
| `staff` | System users with bcrypt-hashed passwords and RBAC roles |
| `poam` | Plan of Action & Milestones — vulnerability tracking and remediation |
| `security_training` | Staff security awareness training records |

---

## Security Features Implemented

### Encryption at Rest
Sensitive columns (SSN, medical history, diagnoses, prescriptions, insurance provider) are encrypted using **Fernet symmetric encryption** from Python's `cryptography` library. The encryption key is stored separately and excluded from version control.

### Encryption in Transit
All database connections enforce **SSL/TLS** via the `ssl_disabled=False` flag in `mysql.connector`, ensuring data is protected during transmission between the application and the database server.

### Password Security
Staff passwords are hashed with **bcrypt** (with salting) before storage — never stored in plaintext.

### RBAC Access Control
The `staff` table implements **Role-Based Access Control** with four roles: `Admin`, `Doctor`, `Nurse`, `Receptionist`, along with an `account_locked` flag for account suspension.

### POAM Tracking
A dedicated `poam` table tracks security vulnerabilities with fields for:
- Encrypted vulnerability description
- Mitigation action and responsible party
- Target milestone date and current status (NIST SP 800-53 aligned)

### System Use Notification
A login banner warns users that all actions are monitored, satisfying HIPAA and NIST access control requirements (AC-8).

---

## Setup & Usage

### Prerequisites
```bash
pip install mysql-connector-python cryptography bcrypt faker
```

### Configuration
Set your MySQL password as an environment variable:
```bash
export DB_PASSWORD=your_mysql_password
```

### Steps
```bash
# 1. Generate the encryption key
python Codes/Save_key.py

# 2. Create the database schema
python Codes/Creating_DB.py

# 3. Populate with synthetic data
python Codes/Populating_DB.py

# 4. Encrypt sensitive columns at rest
python Codes/Encrypted_Data_Rest.py

# 5. Verify decryption works
python Codes/Decryption_at_Rest.py
```

> **Note:** `key.key` is excluded from this repository. Generate your own key with `Save_key.py` before running encryption scripts.

---

## Skills & Concepts Demonstrated

- Relational database design and normalization (MySQL 8.0)
- Symmetric encryption at rest (Fernet / AES-128-CBC)
- Encryption in transit (TLS with `mysql-connector-python`)
- Password hashing (bcrypt with salting)
- Role-Based Access Control (RBAC)
- POAM vulnerability tracking (NIST SP 800-53 / FISMA)
- HIPAA-aligned security controls
- Synthetic PHI data generation (Faker library)
- Python database automation (`mysql-connector-python`)

---

*Completed as a group academic project as part of the M.A.S. Cyber Forensics & Security program at Illinois Institute of Technology.*
