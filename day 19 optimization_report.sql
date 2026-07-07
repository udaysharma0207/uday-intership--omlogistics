 

-- DAY 19: EXPLAIN / Execution Plan Analysis

--What is EXPLAIN ANALYZE?**
--EXPLAIN shows how PostgreSQL plans to execute a query. EXPLAIN ANALYZE actually runs the query and shows real timing. Use this to find slow queries and optimize them.



--3 Slow Queries — Identified and Optimized:**

--Slow Query 1 — JOIN without index:
-- Before optimization

EXPLAIN ANALYZE
SELECT c.customer_name, s.origin, s.destination, s.weight_kg
FROM customers c
JOIN shipments s ON c.customer_id = s.customer_id
WHERE s.weight_kg > 1000;

-- Fix by using indexing
CREATE INDEX idx_shipment_weight ON shipments(weight_kg);

-- After optimization
EXPLAIN ANALYZE
SELECT c.customer_name, s.origin, s.destination, s.weight_kg
FROM customers c
JOIN shipments s ON c.customer_id = s.customer_id
WHERE s.weight_kg > 1000;


--Slow Query 2 — Subquery without index:
-- Before optimization

EXPLAIN ANALYZE
SELECT * FROM payments
WHERE shipment_id IN (
    SELECT shipment_id FROM shipments
    WHERE origin = 'Delhi'
);

-- Fix
CREATE INDEX idx_shipment_origin ON shipments(origin);

-- After optimization
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE shipment_id IN (
    SELECT shipment_id FROM shipments
    WHERE origin = 'Delhi'
);

--Slow Query 3 — ORDER BY without index
-- Before optimization

EXPLAIN ANALYZE
SELECT * FROM payments
ORDER BY amount DESC
LIMIT 5;

-- Fix
CREATE INDEX idx_payment_amount ON payments(amount); --already exit 

-- After optimization
EXPLAIN ANALYZE
SELECT * FROM payments
ORDER BY amount DESC
LIMIT 5;


--  Key Learnings:
--1. Always check EXPLAIN ANALYZE before optimizing
--2. High "Rows Removed by Filter" = index needed
--3. Index columns used in WHERE, JOIN, ORDER BY
--4. Seq Scan is not always bad — small tables prefer it
--5. Index speeds up SELECT but slows INSERT/UPDATE/DELETE slightly



