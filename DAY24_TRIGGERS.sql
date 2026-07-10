-- ============================================
-- DAY 24: Triggers & Audit Logging
-- ============================================

-- WHAT IS A TRIGGER?
-- A trigger is an automatic action that fires when a
-- specific event (INSERT, UPDATE, DELETE) occurs on a table.
-- It runs automatically — no manual call needed.

-- WHAT IS AUDIT LOGGING?
-- Audit logging tracks what changed, when it changed,
-- and what the old and new values were.
-- Like a CCTV camera for your database.

-- ============================================
-- STEP 1: Create Audit Log Table
-- Yeh table sab changes record karegi
-- ============================================

CREATE TABLE shipment_audit_log (
    log_id SERIAL PRIMARY KEY,
    shipment_id INT,
    action VARCHAR(10),        -- INSERT, UPDATE, DELETE
    old_status VARCHAR(20),    -- purana delivery_status
    new_status VARCHAR(20),    -- naya delivery_status
    old_weight DECIMAL(10,2),  -- purana weight
    new_weight DECIMAL(10,2),  -- naya weight
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- TRIGGER 1: Shipment Audit Log Trigger
-- Jab bhi shipments table mein INSERT/UPDATE/DELETE ho,
-- automatically audit log mein record karo
-- ============================================

-- Step 1: Trigger Function banao
CREATE OR REPLACE FUNCTION log_shipment_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    -- INSERT case
    IF TG_OP = 'INSERT' THEN
        INSERT INTO shipment_audit_log 
        (shipment_id, action, new_status, new_weight)
        VALUES (NEW.shipment_id, 'INSERT', NEW.delivery_status, NEW.weight_kg);
        RETURN NEW;

    -- UPDATE case
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO shipment_audit_log
        (shipment_id, action, old_status, new_status, old_weight, new_weight)
        VALUES (NEW.shipment_id, 'UPDATE', 
                OLD.delivery_status, NEW.delivery_status,
                OLD.weight_kg, NEW.weight_kg);
        RETURN NEW;

    -- DELETE case
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO shipment_audit_log
        (shipment_id, action, old_status, old_weight)
        VALUES (OLD.shipment_id, 'DELETE', OLD.delivery_status, OLD.weight_kg);
        RETURN OLD;
    END IF;
END;
$$;

-- Step 2: Trigger banao
CREATE TRIGGER shipment_audit_trigger
AFTER INSERT OR UPDATE OR DELETE
ON shipments
FOR EACH ROW
EXECUTE FUNCTION log_shipment_changes();

-- ============================================
-- TEST TRIGGER 1
-- ============================================

-- Test 1: INSERT — trigger should log it
INSERT INTO shipments (customer_id, origin, destination, weight_kg)
VALUES (1, 'Delhi', 'Pune', 500.00);

-- Test 2: UPDATE — trigger should log old and new values
UPDATE shipments
SET delivery_status = 'Delivered', weight_kg = 600.00
WHERE shipment_id = 1;

-- Test 3: DELETE — trigger should log deleted row
DELETE FROM shipments WHERE shipment_id = 16;

-- Check audit log — should show all 3 actions
SELECT * FROM shipment_audit_log ORDER BY log_id;

-- ============================================
-- TRIGGER 2: Payment Audit Log Trigger
-- Jab bhi payments table mein koi change ho,
-- automatically log karo
-- ============================================

-- Step 1: Payment Audit Table banao
CREATE TABLE payment_audit_log (
    log_id SERIAL PRIMARY KEY,
    payment_id INT,
    shipment_id INT,
    action VARCHAR(10),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    old_amount DECIMAL(10,2),
    new_amount DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 2: Trigger Function banao
CREATE OR REPLACE FUNCTION log_payment_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO payment_audit_log
        (payment_id, shipment_id, action, new_status, new_amount)
        VALUES (NEW.payment_id, NEW.shipment_id, 'INSERT',
                NEW.payment_status, NEW.amount);
        RETURN NEW;

    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO payment_audit_log
        (payment_id, shipment_id, action, 
         old_status, new_status, old_amount, new_amount)
        VALUES (NEW.payment_id, NEW.shipment_id, 'UPDATE',
                OLD.payment_status, NEW.payment_status,
                OLD.amount, NEW.amount);
        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO payment_audit_log
        (payment_id, shipment_id, action, old_status, old_amount)
        VALUES (OLD.payment_id, OLD.shipment_id, 'DELETE',
                OLD.payment_status, OLD.amount);
        RETURN OLD;
    END IF;
END;
$$;

-- Step 3: Trigger banao
CREATE TRIGGER payment_audit_trigger
AFTER INSERT OR UPDATE OR DELETE
ON payments
FOR EACH ROW
EXECUTE FUNCTION log_payment_changes();

-- ============================================
-- TEST TRIGGER 2
-- ============================================

-- Test 1: INSERT payment
INSERT INTO payments (shipment_id, amount, payment_status, payment_date)
VALUES (5, 20000.00, 'Pending', NULL);

-- Test 2: UPDATE payment status
UPDATE payments
SET payment_status = 'Paid', payment_date = '2026-07-05'
WHERE payment_id = 3;

-- Check payment audit log
SELECT * FROM payment_audit_log ORDER BY log_id;

-- ============================================
-- TRIGGER 3: BEFORE Trigger — Validation
-- Weight negative ho toh insert/update block karo
-- ============================================

CREATE OR REPLACE FUNCTION validate_shipment_weight()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    -- Agar weight negative ya zero hai toh block karo
    IF NEW.weight_kg <= 0 THEN
        RAISE EXCEPTION 'Weight must be greater than 0. Got: %', NEW.weight_kg;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER validate_weight_trigger
BEFORE INSERT OR UPDATE
ON shipments
FOR EACH ROW
EXECUTE FUNCTION validate_shipment_weight();

-- ============================================
-- TEST TRIGGER 3
-- ============================================

-- Test 1: Valid weight — should succeed
INSERT INTO shipments (customer_id, origin, destination, weight_kg)
VALUES (2, 'Mumbai', 'Delhi', 750.00);

-- Test 2: Invalid weight — should be blocked with error
INSERT INTO shipments (customer_id, origin, destination, weight_kg)
VALUES (3, 'Pune', 'Chennai', -100.00);

-- ============================================
-- HOW TO VIEW EXISTING TRIGGERS
-- ============================================

SELECT trigger_name, event_manipulation, event_object_table, action_timing
FROM information_schema.triggers
WHERE trigger_schema = 'public'
ORDER BY event_object_table;

-- ============================================
-- HOW TO DROP A TRIGGER
-- ============================================

-- Drop trigger (table name bhi dena padta hai)
DROP TRIGGER IF EXISTS shipment_audit_trigger ON shipments;
DROP TRIGGER IF EXISTS payment_audit_trigger ON payments;
DROP TRIGGER IF EXISTS validate_weight_trigger ON shipments;

-- Drop trigger functions
DROP FUNCTION IF EXISTS log_shipment_changes();
DROP FUNCTION IF EXISTS log_payment_changes();
DROP FUNCTION IF EXISTS validate_shipment_weight();

-- ============================================
-- TRIGGER REFERENCE
-- ============================================

-- TG_OP   → Konsa operation hua (INSERT/UPDATE/DELETE)
-- NEW     → Naya row data (INSERT/UPDATE mein available)
-- OLD     → Purana row data (UPDATE/DELETE mein available)
-- RETURN NEW  → Row ko allow karo (BEFORE trigger mein)
-- RETURN NULL → Row ko block karo (BEFORE trigger mein)
-- RAISE EXCEPTION → Error throw karo, transaction rollback ho

-- +------------------+-------+-------+
-- | Operation        | NEW   | OLD   |
-- +------------------+-------+-------+
-- | INSERT           | Yes   | NULL  |
-- | UPDATE           | Yes   | Yes   |
-- | DELETE           | NULL  | Yes   |
-- +------------------+-------+-------+