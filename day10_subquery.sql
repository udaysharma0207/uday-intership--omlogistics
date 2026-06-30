--Q1. Display the customer names of customers who have made at least one shipment
select customer_name from  customers 
WHERE customer_id in (select distinct customer_id from  shipments );

--Q2. Display the shipment details where the amount is greater than the average amount of all payments.
select shipment_id,s.origin,s.weight_kg from shipments s
where shipment_id in (SELECT shipment_id 
    FROM payments 
    WHERE amount > (SELECT AVG(amount) FROM payments)
);

--Q3. Display all customers who have never made a shipment.
select customer_name from customers
WHERE customer_id NOT IN (
    SELECT customer_id 
    FROM shipments 
    WHERE customer_id IS NOT NULL
);

--Q4. Display shipment details where the weight_kg is equal to the maximum weight_kg in the entire shipments table.
SELECT * FROM shipments 
WHERE weight_kg = (SELECT MAX(weight_kg) FROM shipments);

--Q5. Display payment details where the amount is the minimum amount for that particular payment_status.
SELECT * FROM payments p1
WHERE amount = (
    SELECT MIN(amount) 
    FROM payments p2 
    WHERE p2.payment_status = p1.payment_status
);

--Q6. Display customer names who have made shipments with a total weight_kg greater than 1500.
SELECT customer_name 
FROM customers 
WHERE customer_id IN (
    SELECT customer_id 
    FROM shipments 
    GROUP BY customer_id 
    HAVING SUM(weight_kg) > 1500
);

--Q7. Display all shipments where the destination city also appears as an origin city somewhere else in the table

SELECT * FROM shipments s1
WHERE EXISTS (
    SELECT 1 
    FROM shipments  s2 
    WHERE s2.origin = s1.destination
);


--Q8. Display truck details where the capacity_tons is above the average capacity of all trucks.
SELECT * FROM trucks 
WHERE capacity_tons > (SELECT AVG(capacity_tons) FROM trucks);

--Q9. Display shipments where the weight_kg is greater than the average weight_kg of shipments going to the same destination.
SELECT * FROM shipments s1
WHERE weight_kg > (
    SELECT AVG(weight_kg) 
    FROM shipments s2 
    WHERE s2.destination = s1.destination
);

--Q10 Display drivers whose driver_id does not appear in the shipments table
SELECT * FROM drivers d
WHERE NOT EXISTS (
    SELECT 1 
    FROM shipments s 
    WHERE driver_id = d.driver_id
);

