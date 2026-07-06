--CTE

--Q1. Display the names of customers who have made at least one shipment.

WITH shipment_customers AS (
    SELECT DISTINCT customer_id FROM shipments
)
SELECT customer_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM shipment_customers);


--Q2 Display shipment details where the payment amount is greater than the average payment amount of all payments.

WITH avg_amount AS (
    SELECT AVG(amount) AS avg_val FROM payments
),
high_value_payments AS (
    SELECT shipment_id FROM payments, avg_amount
    WHERE amount > avg_amount.avg_val
)
SELECT shipment_id, origin, weight_kg FROM shipments
WHERE shipment_id IN (SELECT shipment_id FROM high_value_payments);


--Q3. Display all customers who have never made a shipment.

WITH customers_with_shipments AS (
    SELECT customer_id FROM shipments WHERE customer_id IS NOT NULL
)
SELECT customer_name FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM customers_with_shipments);


--Q4. Display shipment details where the `weight_kg` is equal to the maximum weight in the entire shipments table.

WITH max_weight AS (
    SELECT MAX(weight_kg) AS max_val FROM shipments
)
SELECT s.* FROM shi
pments s, max_weight
WHERE s.weight_kg = max_weight.max_val;


--Q5. Display payment details where the amount is the minimum amount for that particular `payment_status`.

WITH min_per_status AS (
    SELECT payment_status, MIN(amount) AS min_amount
    FROM payments
    GROUP BY payment_status
)
SELECT p.* FROM payments p
JOIN min_per_status m ON p.payment_status = m.payment_status
WHERE p.amount = m.min_amount;

--Q6. Display customer names who have made shipments with a total `weight_kg` greater than 1500.

WITH heavy_customers AS (
    SELECT customer_id FROM shipments
    GROUP BY customer_id
    HAVING SUM(weight_kg) > 1500
)
SELECT customer_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM heavy_customers);


--Q7. Display all shipments where the destination city also appears as an origin city somewhere in the table.

WITH origin_cities AS (
    SELECT DISTINCT origin FROM shipments
)
SELECT * FROM shipments
WHERE destination IN (SELECT origin FROM origin_cities);


--Q8. Display truck details where `capacity_tons` is above the average capacity of all trucks.

WITH avg_capacity AS (
    SELECT AVG(capacity_tons) AS avg_val FROM trucks
)
SELECT t.* FROM trucks t, avg_capacity
WHERE t.capacity_tons > avg_capacity.avg_val;


--Q9. Display shipments where `weight_kg` is greater than the average `weight_kg` of shipments going to the same destination.

WITH destination_avg AS (
    SELECT destination, AVG(weight_kg) AS avg_weight
    FROM shipments
    GROUP BY destination
)
SELECT s.* FROM shipments s
JOIN destination_avg d ON s.destination = d.destination
WHERE s.weight_kg > d.avg_weight;


--Q10. Display customer names whose shipment count is above the average shipment count per customer.

WITH shipment_counts AS (
    SELECT customer_id, COUNT(*) AS shipment_count
    FROM shipments GROUP BY customer_id
),
avg_count AS (
    SELECT AVG(shipment_count) AS avg_val FROM shipment_counts
)
SELECT customer_name FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM shipment_counts, avg_count
    WHERE shipment_count > avg_count.avg_val
);


--Q11. Display payment details where the amount is greater than the average amount, but only for payments with `payment_status = 'Paid'`.

WITH avg_paid AS (
    SELECT AVG(amount) AS avg_val FROM payments
    WHERE payment_status = 'Paid'
)
SELECT p.* FROM payments p, avg_paid
WHERE p.payment_status = 'Paid'
AND p.amount > avg_paid.avg_val;

--Q12. Display origin cities that have a total shipped `weight_kg` greater than the overall average total weight per city.

WITH city_totals AS (
    SELECT origin, SUM(weight_kg) AS total_weight
    FROM shipments GROUP BY origin
),
avg_city_weight AS (
    SELECT AVG(total_weight) AS avg_val FROM city_totals
)
SELECT origin FROM city_totals, avg_city_weight
WHERE total_weight > avg_city_weight.avg_val;


--Q13. Display shipment details for the customer who has the highest total shipped weight.

WITH customer_weights AS (
    SELECT customer_id, SUM(weight_kg) AS total_weight
    FROM shipments GROUP BY customer_id
),
top_customer AS (
    SELECT customer_id FROM customer_weights
    ORDER BY total_weight DESC LIMIT 1
)
SELECT * FROM shipments
WHERE customer_id = (SELECT customer_id FROM top_customer);


--Q14. Display customer names who have made shipments to more than 2 different destinations.

WITH multi_destination_customers AS (
    SELECT customer_id FROM shipments
    GROUP BY customer_id
    HAVING COUNT(DISTINCT destination) > 2
)
SELECT customer_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM multi_destination_customers);


--Q15. Display shipments where the payment amount is greater than the average amount of payments made on the same `payment_date`.

WITH date_averages AS (
    SELECT payment_date, AVG(amount) AS avg_amount
    FROM payments GROUP BY payment_date
)
SELECT s.* FROM shipments s
JOIN payments p ON s.shipment_id = p.shipment_id
JOIN date_averages d ON p.payment_date = d.payment_date
WHERE p.amount > d.avg_amount;


--Q16. Display truck details where `capacity_tons` is within 5 units of the overall maximum capacity.

WITH max_capacity AS (
    SELECT MAX(capacity_tons) AS max_val FROM trucks
)
SELECT t.* FROM trucks t, max_capacity
WHERE t.capacity_tons >= max_capacity.max_val - 5;

--Q17. Display customers whose total payment amount is greater than the average total payment amount per customer.

WITH customer_payments AS (
    SELECT s.customer_id, SUM(p.amount) AS total_payment
    FROM shipments s
    JOIN payments p ON s.shipment_id = p.shipment_id
    GROUP BY s.customer_id
),
avg_payment AS (
    SELECT AVG(total_payment) AS avg_val FROM customer_payments
)
SELECT customer_name FROM customers c
JOIN customer_payments cp ON c.customer_id = cp.customer_id,
avg_payment
WHERE cp.total_payment > avg_payment.avg_val;


--Q18. Display all shipments along with the running total of `weight_kg` ordered by `shipment_id` (CTE + Window Function combo).

WITH running_weight AS (
    SELECT shipment_id, origin, destination, weight_kg,
    SUM(weight_kg) OVER (ORDER BY shipment_id) AS running_total
    FROM shipments
)
SELECT * FROM running_weight;
