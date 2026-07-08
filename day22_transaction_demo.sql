-- DAY 22: Transactions & ACID Properties


BEGIN;

-- Step 1: Add new shipment
INSERT INTO shipments (customer_id, origin, destination, weight_kg)
VALUES (1, 'Delhi', 'Chennai', 850.00);

-- Step 2: Add payment for that shipment
INSERT INTO payments (shipment_id, amount, payment_status, payment_date)
VALUES (
    (SELECT MAX(shipment_id) FROM shipments),
    35000.00,
    'Paid',
    '2026-07-01'
);

COMMIT;

-- Verify 
SELECT * FROM shipments ORDER BY shipment_id DESC LIMIT 1;
SELECT * FROM payments ORDER BY payment_id DESC LIMIT 1;

-- SCENARIO 2: Failed Transaction (ROLLBACK)
BEGIN;

INSERT INTO shipments (customer_id, origin, destination, weight_kg)
VALUES (2, 'Mumbai', 'Kolkata', 1200.00);

ROLLBACK;

SELECT * FROM shipments ORDER BY shipment_id DESC LIMIT 1;

-- SCENARIO 3: SAVEPOINT — Partial Rollback


BEGIN;

UPDATE shipments
SET delivery_status = 'Delivered'
WHERE shipment_id = 1;

-- Create a savepoint
SAVEPOINT before_payment_update;

UPDATE payments
SET payment_status = 'Paid'
WHERE payment_id = 999;  

ROLLBACK TO SAVEPOINT before_payment_update;


UPDATE payments
SET payment_status = 'Paid'
WHERE payment_id = 3;

COMMIT;

-- Verify
SELECT shipment_id, delivery_status FROM shipments WHERE shipment_id = 1;
SELECT payment_id, payment_status FROM payments WHERE payment_id = 3;

-- WHAT IS A TRANSACTION?
-- A transaction is a group of SQL statements that execute
-- together as a single unit — either ALL succeed or NONE execute.
-- This ensures data consistency and integrity.

-- ACID PROPERTIES
-- A — ATOMICITY
-- All operations in a transaction complete or none do.
-- Example: Bank transfer — both debit and credit must happen together.

-- C — CONSISTENCY
-- Database always moves from one valid state to another.
-- Example: Account balance can never go negative after a transaction.

-- I — ISOLATION
-- Concurrent transactions do not interfere with each other.
-- Example: Two users booking same seat — only one will succeed.

-- D — DURABILITY
-- Once committed, data is permanently saved even if system crashes.
-- Example: After COMMIT, data survives even if power goes off.

-- ============================================
-- QUICK REFERENCE — TRANSACTION COMMANDS
-- ============================================

-- BEGIN;                          → Start transaction
-- COMMIT;                         → Save all changes permanently
-- ROLLBACK;                       → Undo all changes since BEGIN
-- SAVEPOINT name;                 → Create partial checkpoint
-- ROLLBACK TO SAVEPOINT name;     → Undo to checkpoint only
-- RELEASE SAVEPOINT name;         → Remove checkpoint

-- 