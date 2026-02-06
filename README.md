# Task 13 – Transactions and ACID Properties

This repository contains the solution for **Task 13 of the SQL Developer Internship**, which focuses on implementing **database transactions** and understanding **ACID properties** to maintain data integrity and reliability.

The task was completed using MySQL and demonstrates how transactions help ensure safe and consistent database operations in real-world systems.

---

## Objective

The main objectives of this task are:

- Understand database transactions  
- Implement COMMIT and ROLLBACK operations  
- Use SAVEPOINT for partial rollbacks  
- Understand ACID properties  
- Demonstrate isolation levels and concurrent transactions  
- Simulate real-world transaction scenarios  

---

## Database Tables Used

The following tables were used for transaction demonstrations:

### 1. employees
| Column | Type |
|--------|------|
| emp_id | INT (PK) |
| name | VARCHAR(100) |
| email | VARCHAR(100) |
| department | VARCHAR(50) |
| salary | DECIMAL(10,2) |
| hire_date | DATE |
| created_at | TIMESTAMP |
| department_id | INT |

### 2. departments
| Column | Type |
|--------|------|
| department_id | INT (PK) |
| department_name | VARCHAR(50) |
| location | VARCHAR(50) |

### 3. students
| Column | Type |
|--------|------|
| id | INT (PK) |
| name | VARCHAR(100) |
| email | VARCHAR(100) |
| age | INT |
| created_at | TIMESTAMP |
| mobile_number | VARCHAR(15) |

### 4. bank_accounts (Created for Transaction Simulation)
| Column | Type |
|--------|------|
| account_id | INT (PK) |
| account_name | VARCHAR(100) |
| balance | DECIMAL(12,2) |

---

## Concepts Implemented

### 1. Basic Transactions
- Used `START TRANSACTION`
- Used `COMMIT` to save changes
- Used `ROLLBACK` to undo changes

### 2. Savepoints
- Created savepoints inside transactions
- Rolled back to specific savepoints instead of full rollback

### 3. Banking Transfer Simulation
- Simulated money transfer between accounts
- Ensured atomic transaction behavior

### 4. Isolation Levels
- Demonstrated how isolation prevents dirty reads
- Simulated concurrent transaction behavior

### 5. Row Locking
- Used `SELECT ... FOR UPDATE`
- Prevented lost updates during concurrent transactions

---

## ACID Properties Demonstrated

### Atomicity
Transactions either complete fully or fail completely.

### Consistency
Data remains valid before and after transactions.

### Isolation
Transactions do not interfere with each other.

### Durability
Committed data remains saved even after system failures.

---

## Files in This Repository

| File | Description |
|------|------------|
| task13.sql | Contains all transaction and ACID demonstration queries |
| screenshots/ | Transaction execution outputs |
| README.md | Documentation |

---

## Tools Used

- MySQL Workbench  
- MySQL 8.x  
- Git & GitHub  

---

## How to Run

1. Open MySQL Workbench  
2. Connect to your database  
3. Ensure base tables exist  
4. Run `task13.sql`  
5. Execute transaction blocks step by step  
6. Observe results after COMMIT and ROLLBACK  
7. Capture screenshots for submission  

---

## Learning Outcomes

After completing this task, I learned:

- How transactions maintain database reliability  
- How COMMIT and ROLLBACK control data changes  
- How SAVEPOINT enables partial rollbacks  
- How isolation levels affect concurrent transactions  
- How ACID properties ensure data integrity  

---

## Conclusion

This task provided hands-on experience with **database transaction management** and **ACID principles**. These concepts are critical in real-world applications such as banking systems, financial software, and enterprise data management systems where data consistency and reliability are essential.
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 47 59 PM" src="https://github.com/user-attachments/assets/ea9d9519-435d-4ea0-a8d4-7cb76fe45029" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 47 40 PM" src="https://github.com/user-attachments/assets/a2e6dac5-a487-42cb-b847-b28f3a299374" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 45 09 PM" src="https://github.com/user-attachments/assets/fb35a0e2-86fb-4adc-92d9-bbbb90932790" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 44 48 PM" src="https://github.com/user-attachments/assets/c9d6b86d-ebb4-450a-a180-246a70932673" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 44 35 PM" src="https://github.com/user-attachments/assets/4b929427-f2dc-4068-a08b-5451b99b68ef" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 44 06 PM" src="https://github.com/user-attachments/assets/caa62950-0b2c-4cbe-b873-cd684a312289" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 43 59 PM" src="https://github.com/user-attachments/assets/93d1efd2-525d-49ba-888f-bd7594e5e64b" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 43 46 PM" src="https://github.com/user-attachments/assets/9c057710-88be-4b3e-b4b0-c363635338f9" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 43 31 PM" src="https://github.com/user-attachments/assets/829a3314-9fa8-42b8-b4dd-752e8f0950c5" />
<img width="1440" height="898" alt="Screenshot 2026-02-06 at 9 43 07 PM" src="https://github.com/user-attachments/assets/fa6c1929-dbf1-44f8-aeec-7a2cca784494" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 42 41 PM" src="https://github.com/user-attachments/assets/bfef153d-976f-4a46-946d-fbf6bff27878" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 42 31 PM" src="https://github.com/user-attachments/assets/f48dc7bb-9181-4dcf-a6b2-51c6b2ff6a4f" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 42 15 PM" src="https://github.com/user-attachments/assets/c3a9a380-d275-4b19-9e76-0087f84e5e40" />
<img width="1440" height="900" alt="Screenshot 2026-02-06 at 9 42 08 PM" src="https://github.com/user-attachments/assets/83e5423a-99ea-41e5-9366-ebf06c21af08" />
