
DELETE FROM customers 
WHERE customer_id NOT IN (
    SELECT MIN(customer_id) 
    FROM customers 
    GROUP BY phone_no
);


-- 1. Make customer phone number unique (no two customers can share the same phone number)
ALTER TABLE customers
ADD CONSTRAINT unique_customer_phone UNIQUE (phone_no);

-- 2. Ensure shipment weight is always positive (no negative or zero weight allowed)
ALTER TABLE shipments
ADD CONSTRAINT check_weight_positive CHECK (weight_kg > 0);

-- 3. Ensure payment amount is always positive (no negative or zero amount allowed)
ALTER TABLE payments
ADD CONSTRAINT check_amount_positive CHECK (amount > 0);

-- 4. Restrict payment_status to only 'Paid' or 'Pending' (no other values allowed)
ALTER TABLE payments
ADD CONSTRAINT check_payment_status CHECK (payment_status IN ('Paid', 'Pending'));

-- 5. Ensure truck capacity is always positive (no negative or zero capacity allowed)
ALTER TABLE trucks
ADD CONSTRAINT check_capacity_positive CHECK (capacity_tons > 0);


SELECT conname, pg_get_constraintdef(oid) 
FROM pg_constraint 
WHERE conrelid = 'trucks'::regclass;
