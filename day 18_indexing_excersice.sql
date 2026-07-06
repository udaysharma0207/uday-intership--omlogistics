-- dummy data for indexing 
INSERT INTO payments (shipment_id, amount, payment_status, payment_date)
SELECT 
    (random() * 14 + 1)::int,  -- shipment_id 1-15 ke beech randomly
    (random() * 100000)::decimal(10,2),  -- random amount
    CASE WHEN random() > 0.5 THEN 'Paid' ELSE 'Pending' END,  -- random status
    CURRENT_DATE - (random() * 365)::int  -- random date last 1 year mein
FROM generate_series(1, 1000);


SELECT * FROM payments;

SET enable_seqscan = ON;
SHOW enable_seqscan;


-- Query 1: Specific amount 
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE amount = 25000.00;

-- Query 2: Specific date ka payment
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE payment_date = '2026-06-10';

-- Query 3: Narrow amount range
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE amount BETWEEN 72000 AND 75000;

-- using indexing 
CREATE INDEX idx_payment_amount ON payments(amount);
CREATE INDEX idx_payment_date ON payments(payment_date);


--checking 
SELECT indexname, tablename, indexdef
FROM pg_indexes
WHERE tablename = 'payments';


SET enable_seqscan = OFF;


-- Query 1
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE amount = 25000.00;

-- Query 2
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE payment_date = '2026-06-10';

-- Query 3
EXPLAIN ANALYZE
SELECT * FROM payments
WHERE amount BETWEEN 72000 AND 75000;


-- +---------------------------+----------------------+------------------------------+---------------------------+
-- | Detail                    | Query 1              | Query 2                      | Query 3                   |
-- +---------------------------+----------------------+------------------------------+---------------------------+
-- | Filter                    | amount = 25000       | payment_date = '2026-06-10'  | amount BETWEEN 72000-75000|
-- | Scan Type (Before)        | Seq Scan             | Seq Scan                     | Seq Scan                  |
-- | Scan Type (After)         | Index Scan           | Bitmap Index Scan            | Bitmap Index Scan         |
-- | Rows Scanned (Before)     | 1015 rows            | 1015 rows                    | 1015 rows                 |
-- | Rows Scanned (After)      | 1 row only           | 3 rows only                  | 33 rows only              |
-- | Execution Time (Before)   | 0.102 ms             | 0.075 ms                     | 0.117 ms                  |
-- | Execution Time (After)    | 0.058 ms             | 0.093 ms                     | 0.109 ms                  |
-- | Faster by                 | 43% faster           | 19% faster                   | 7% faster                 |
-- +---------------------------+----------------------+------------------------------+---------------------------+




-- DAY 18: Indexes — Types, Usage & Tradeoffs

-- WHAT IS AN INDEX?
-- An index is a data structure that stores specific column
-- values in sorted order, allowing PostgreSQL to find rows
-- quickly without scanning the entire table.
-- Think of it like a book index — instead of reading every
-- page, you jump directly to the relevant page number.

-- TYPES OF INDEXES

-- 1. SIMPLE INDEX (Single Column)
-- Created on one column — most commonly used type
-- Best for columns frequently used in WHERE clause
CREATE INDEX idx_payment_status ON payments(payment_status);

-- 2. COMPOSITE INDEX (Multiple Columns)
-- Created on two or more columns together
-- Best when queries frequently filter on both columns together
CREATE INDEX idx_payment_status_date ON payments(payment_status, payment_date);

-- 3. UNIQUE INDEX
-- Does not allow duplicate values in the column
-- Works as both a constraint and an index simultaneously
CREATE UNIQUE INDEX idx_unique_phone ON customers(phone_no);

-- 4. PARTIAL INDEX
-- Index created only on rows that match a specific condition
-- More efficient than full index — uses less disk space
CREATE INDEX idx_paid_only ON payments(payment_status)
WHERE payment_status = 'Paid';

-- WHEN TO USE AN INDEX

-- Use index on columns that are frequently used in:
-- 1. WHERE clause filters
-- 2. JOIN conditions (especially Foreign Key columns)
-- 3. ORDER BY sorting
-- 4. Large tables with 1 lakh+ rows


-- TRADEOFFS — ADVANTAGES vs DISADVANTAGES

-- ADVANTAGES:
-- 1. SELECT queries become much faster
-- 2. JOIN operations are faster on indexed FK columns
-- 3. ORDER BY is faster on indexed columns
-- 4. Reduces rows scanned — less wasted work

-- DISADVANTAGES:
-- 1. INSERT, UPDATE, DELETE become slightly slower
--    because the index also needs to be updated
-- 2. Extra disk space is consumed by the index
-- 3. No benefit on small tables (PostgreSQL prefers Seq Scan)
-- 4. Higher planning time — optimizer has more choices to evaluate


-- HOW TO VIEW EXISTING INDEXES


SELECT indexname, tablename, indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename;

-- HOW TO DROP AN INDEX

-- Drop specific index
DROP INDEX idx_payment_status;

-- Drop index safely (no error if it does not exist)
DROP INDEX IF EXISTS idx_payment_status;


