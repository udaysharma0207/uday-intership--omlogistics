
--Q1. Find pairs of shipments that have the same `weight_kg` — show both `shipment_id`s and the matching weight.

SELECT s1.shipment_id, s2.shipment_id, s1.weight_kg
FROM shipments s1
JOIN shipments s2 ON s1.weight_kg = s2.weight_kg AND s1.shipment_id < s2.shipment_id;


--Q2. Find pairs of payments with the same `payment_status` and same `payment_date` — show both `payment_id`s.

SELECT p1.payment_id, p2.payment_id, p1.payment_status, p1.payment_date
FROM payments p1
JOIN payments p2 ON p1.payment_status = p2.payment_status 
AND p1.payment_date = p2.payment_date 
AND p1.payment_id < p2.payment_id;

--Q3. Find pairs of trucks where one truck's `capacity_tons` is greater than another truck's capacity — show both `truck_number`s and capacities.

SELECT t1.truck_number, t1.capacity_tons, t2.truck_number, t2.capacity_tons
FROM trucks t1
JOIN trucks t2 ON t1.capacity_tons > t2.capacity_tons;


--Q4. Show every possible combination of `truck_number` and `driver_name`.

SELECT trucks.truck_number, drivers.driver_name
FROM trucks
CROSS JOIN drivers;


--Q5. Show every combination of `origin` (from shipments) and `customer_name`.

SELECT shipments.origin, customers.customer_name
FROM shipments
CROSS JOIN customers;

--Q6.** Find shipments where the `destination` matches another shipment's destination, and both belong to different customers — show both `shipment_id`s, `customer_id`s, and the common destination.

SELECT s1.shipment_id, s1.customer_id, s2.shipment_id, s2.customer_id, s1.destination
FROM shipments s1
JOIN shipments s2 ON s1.destination = s2.destination 
AND s1.customer_id != s2.customer_id 
AND s1.shipment_id < s2.shipment_id;

--Q7. Find pairs of customers whose `customer_name` starts with the same letter — show both names.

SELECT c1.customer_name, c2.customer_name
FROM customers c1
JOIN customers c2 ON LEFT(c1.customer_name, 1) = LEFT(c2.customer_name, 1) 
AND c1.customer_id < c2.customer_id;

--Q8. Show every possible combination of `payment_status` values and `truck_number` (just to see total combinations).
SELECT DISTINCT payments.payment_status, trucks.truck_number
FROM payments
CROSS JOIN trucks;

--Q9. Find pairs of shipments with the same `customer_id` (i.e., shipments made by the same customer) — show both `shipment_id`s and the common `customer_id`.

SELECT s1.shipment_id, s2.shipment_id, s1.customer_id
FROM shipments s1
JOIN shipments s2 ON s1.customer_id = s2.customer_id 
AND s1.shipment_id < s2.shipment_id;

--Q10. Show every combination of driver_name and payment_status.

SELECT DISTINCT drivers.driver_name, payments.payment_status
FROM drivers
CROSS JOIN payments;
