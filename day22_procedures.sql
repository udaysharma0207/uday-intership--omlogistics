-- DAY 20: Stored Procedures

-- PROCEDURE 1: Add New Shipment

CREATE OR REPLACE PROCEDURE add_new_shipment(
    cust_id INT,
    orig VARCHAR,
    dest VARCHAR,
    wt DECIMAL
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO shipments (customer_id, origin, destination, weight_kg)
    VALUES (cust_id, orig, dest, wt);
    
    RAISE NOTICE 'New shipment added successfully for customer_id: %', cust_id;
END;
$$;

-- How to call:
CALL add_new_shipment(1, 'Delhi', 'Mumbai', 750.00);

-- Verify:
SELECT * FROM shipments ORDER BY shipment_id DESC LIMIT 1;

-- ============================================

-- PROCEDURE 2: Update Delivery Status

CREATE OR REPLACE PROCEDURE update_delivery_status(
    ship_id INT,
    new_status VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE shipments
    SET delivery_status = new_status
    WHERE shipment_id = ship_id;
    
    RAISE NOTICE 'Shipment % status updated to: %', ship_id, new_status;
END;
$$;

-- How to call:
CALL update_delivery_status(3, 'Delivered');

-- Verify:
SELECT shipment_id, delivery_status FROM shipments WHERE shipment_id = 3;

-- ============================================

-- PROCEDURE 3: Add New Payment

CREATE OR REPLACE PROCEDURE add_payment(
    ship_id INT,
    pay_amount DECIMAL,
    pay_status VARCHAR,
    pay_date DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO payments (shipment_id, amount, payment_status, payment_date)
    VALUES (ship_id, pay_amount, pay_status, pay_date);
    
    RAISE NOTICE 'Payment of % added for shipment_id: %', pay_amount, ship_id;
END;
$$;

-- How to call:
CALL add_payment(5, 15000.00, 'Paid', '2026-07-01');

-- Verify:
SELECT * FROM payments ORDER BY payment_id DESC LIMIT 1;

