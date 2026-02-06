/* ============================================================
   TASK 13: Transactions & ACID Properties (MySQL)
   Deliverable: SQL script demonstrating transactions
   ============================================================ */
use intern_training_db;
-- ------------------------------------------------------------
-- 0) Ensure we are using transactional engine (InnoDB)
-- ------------------------------------------------------------
-- (Optional check; should show Engine = InnoDB for your tables)
SHOW TABLE STATUS LIKE 'employees';
SHOW TABLE STATUS LIKE 'departments';
SHOW TABLE STATUS LIKE 'students';

-- ============================================================
-- PART A: Basic Transaction with COMMIT
-- ============================================================

-- Before
SELECT emp_id, name, salary FROM employees ORDER BY emp_id LIMIT 5;

START TRANSACTION;

-- Example: give a fixed bonus to an employee (change emp_id as per your data)
UPDATE employees
SET salary = salary + 1000
WHERE emp_id = 1;

-- Check inside transaction (you will see updated salary in this session)
SELECT emp_id, name, salary FROM employees WHERE emp_id = 1;

COMMIT;

-- After commit (change persists)
SELECT emp_id, name, salary FROM employees WHERE emp_id = 1;


-- ============================================================
-- PART B: Transaction with ROLLBACK (simulate failure)
-- ============================================================

-- Before
SELECT emp_id, name, salary FROM employees WHERE emp_id IN (1,2);

START TRANSACTION;

UPDATE employees
SET salary = salary + 500
WHERE emp_id = 2;

-- Simulate a failure by raising an error (division by zero)
-- This will error out; after that, run ROLLBACK manually (next line)
SELECT 1 / 0;

-- If the above errors, run this:
ROLLBACK;

-- Confirm rollback happened (salary should be unchanged for emp_id=2)
SELECT emp_id, name, salary FROM employees WHERE emp_id = 2;


-- ============================================================
-- PART C: SAVEPOINT (partial rollback)
-- ============================================================

SELECT emp_id, name, salary FROM employees WHERE emp_id IN (1,2,3);

START TRANSACTION;

UPDATE employees SET salary = salary + 200 WHERE emp_id = 1;
SAVEPOINT sp_after_emp1;

UPDATE employees SET salary = salary + 200 WHERE emp_id = 2;
SAVEPOINT sp_after_emp2;

UPDATE employees SET salary = salary + 200 WHERE emp_id = 3;

-- Roll back only the last update (emp_id=3), keep others
ROLLBACK TO sp_after_emp2;

-- Verify within transaction
SELECT emp_id, name, salary FROM employees WHERE emp_id IN (1,2,3);

COMMIT;

-- After commit, emp1 & emp2 persisted, emp3 change not applied
SELECT emp_id, name, salary FROM employees WHERE emp_id IN (1,2,3);


-- ============================================================
-- PART D: Banking System Mapping (Atomic transfer)
-- Create a small accounts table for demo (safe, separate)
-- ============================================================

CREATE TABLE IF NOT EXISTS bank_accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100),
    balance DECIMAL(12,2) NOT NULL
) ENGINE=InnoDB;

INSERT INTO bank_accounts (account_id, account_name, balance)
VALUES
(101, 'Alice', 5000.00),
(102, 'Bob',   3000.00)
ON DUPLICATE KEY UPDATE account_name = VALUES(account_name);

SELECT * FROM bank_accounts;

-- Transfer money atomically: debit one, credit other
-- Change amount as needed
SET @from_acc = 101;
SET @to_acc   = 102;
SET @amount   = 1000.00;

START TRANSACTION;

-- Prevent negative balance with a check
SELECT balance INTO @from_balance
FROM bank_accounts
WHERE account_id = @from_acc
FOR UPDATE;

-- If insufficient funds, rollback
-- (MySQL doesn't have IF in plain SQL, so we simulate by checking manually)
-- If @from_balance < @amount, run ROLLBACK instead of COMMIT.

-- If insufficient funds, rollback manually (we simulate with a conditional update)
UPDATE bank_accounts
SET balance = balance - @amount
WHERE account_id = @from_acc
  AND balance >= @amount;

-- If the above UPDATE did not affect a row, it means insufficient funds
SET @rows_affected = ROW_COUNT();

-- Credit receiver only if debit succeeded
UPDATE bank_accounts
SET balance = balance + @amount
WHERE account_id = @to_acc
  AND @rows_affected = 1;

-- Verify current balances inside transaction
SELECT * FROM bank_accounts WHERE account_id IN (@from_acc, @to_acc);

-- Commit only if debit succeeded, otherwise rollback
-- (No IF in plain SQL, so do this manually based on the value you see below)
SELECT @rows_affected AS debit_success_rows;

-- If debit_success_rows = 1 => run COMMIT
-- If debit_success_rows = 0 => run ROLLBACK


-- ============================================================
-- PART E: Isolation Levels + Dirty Read Prevention (2 sessions)
-- IMPORTANT: Run in TWO MySQL Workbench tabs (Session A & Session B)
-- ============================================================

/* ---------------- SESSION A ----------------
-- Check current isolation level
SELECT @@transaction_isolation;

-- Set isolation level to READ COMMITTED (prevents dirty reads)
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

-- Update but do not commit
UPDATE employees SET salary = salary + 999 WHERE emp_id = 1;

-- Keep transaction open (do not commit yet)
SELECT emp_id, salary FROM employees WHERE emp_id = 1;
--------------------------------------------- */

/* ---------------- SESSION B ----------------
-- Try to read updated value while Session A not committed
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT emp_id, salary FROM employees WHERE emp_id = 1;

-- You should see the OLD committed value (no dirty read).
--------------------------------------------- */

/* ---------------- BACK TO SESSION A ----------------
ROLLBACK;  -- or COMMIT to finalize
SELECT emp_id, salary FROM employees WHERE emp_id = 1;
--------------------------------------------- */


-- ============================================================
-- PART F: Prevent lost updates with row locks (FOR UPDATE)
-- Run in 2 sessions again
-- ============================================================

/* ---------------- SESSION A ----------------
START TRANSACTION;

SELECT emp_id, salary
FROM employees
WHERE emp_id = 2
FOR UPDATE;

-- Keep Session A open, then in Session B try to update same row.
--------------------------------------------- */

/* ---------------- SESSION B ----------------
UPDATE employees SET salary = salary + 50 WHERE emp_id = 2;
-- This should wait/block until Session A COMMIT/ROLLBACK.
--------------------------------------------- */

/* ---------------- SESSION A ----------------
COMMIT;
--------------------------------------------- */
