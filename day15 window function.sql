

--Q1. Display all payments with a `ROW_NUMBER()` based on `amount` in descending order.

SELECT payment_id, amount,
ROW_NUMBER() OVER (ORDER BY amount DESC) AS row_num
FROM payments;


--Q2. Display all payments with a `RANK()` based on `amount` in descending order.

SELECT payment_id, amount,
RANK() OVER (ORDER BY amount DESC) AS rank_num
FROM payments;


--Q3. Display all payments with a `DENSE_RANK()` based on `amount` in descending order.

SELECT payment_id, amount,
DENSE_RANK() OVER (ORDER BY amount DESC) AS dense_rank_num
FROM payments;


--Q4. Display all shipments ranked by `weight_kg` (heaviest first), showing `shipment_id`, `weight_kg`, and the rank.

SELECT shipment_id, weight_kg,
RANK() OVER (ORDER BY weight_kg DESC) AS weight_rank
FROM shipments;


--Q5. Display all 3 ranking functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`) together for payments, ordered by `amount` ascending.

SELECT payment_id, amount,
ROW_NUMBER() OVER (ORDER BY amount ASC) AS row_num,
RANK() OVER (ORDER BY amount ASC) AS rank_num,
DENSE_RANK() OVER (ORDER BY amount ASC) AS dense_rank_num
FROM payments;


--Q6. Display each shipment along with its rank **within its own destination city** (use `PARTITION BY`), ranked by `weight_kg` descending.

SELECT shipment_id, destination, weight_kg,
RANK() OVER (PARTITION BY destination ORDER BY weight_kg DESC) AS rank_in_destination
FROM shipments;


--Q7. Display each payment along with its rank **within its own `payment_status`** group, ranked by `amount` descending.

SELECT payment_id, payment_status, amount,
RANK() OVER (PARTITION BY payment_status ORDER BY amount DESC) AS rank_in_status
FROM payments;


--Q8. Find only the **top 1** highest-amount payment per `payment_status` using a window function (hint: wrap it in a subquery and filter by rank = 1).

SELECT * FROM (
    SELECT payment_id, payment_status, amount,
    RANK() OVER (PARTITION BY payment_status ORDER BY amount DESC) AS rnk
    FROM payments
) sub
WHERE rnk = 1;


--Q9. Display each shipment along with its `ROW_NUMBER()` **within its own `customer_id`** group, ordered by `weight_kg` descending.

SELECT shipment_id, customer_id, weight_kg,
ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY weight_kg DESC) AS row_in_customer
FROM shipments;


--Q10. Find the **2nd highest** payment amount overall using `DENSE_RANK()`.

SELECT * FROM (
    SELECT payment_id, amount,
    DENSE_RANK() OVER (ORDER BY amount DESC) AS rnk
    FROM payments
) sub
WHERE rnk = 2;

--Q11. Display all trucks ranked by `capacity_tons` (highest first), showing `truck_number`, `capacity_tons`, and rank.

SELECT truck_number, capacity_tons,
RANK() OVER (ORDER BY capacity_tons DESC) AS capacity_rank
FROM trucks;


--Q12. Display each customer's shipments with a `ROW_NUMBER()` ordered by `shipment_date` (oldest first) — this numbers each customer's shipments in chronological order.

SELECT shipment_id, customer_id, shipment_date,
ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY shipment_date ASC) AS shipment_sequence
FROM shipments;


--Q13. Find the **lowest 3** amount payments using `ROW_NUMBER()` (ordered ascending, filter rank <= 3).

SELECT * FROM (
    SELECT payment_id, amount,
    ROW_NUMBER() OVER (ORDER BY amount ASC) AS rnk
    FROM payments
) sub
WHERE rnk <= 3;

--Q14. Display all shipments with a rank based on `weight_kg`, but only **within shipments going to 'Delhi'** (use `PARTITION BY destination`, then filter for Delhi in the outer query).

SELECT * FROM (
    SELECT shipment_id, destination, weight_kg,
    RANK() OVER (PARTITION BY destination ORDER BY weight_kg DESC) AS rnk
    FROM shipments
) sub
WHERE destination = 'Delhi';

--Q15. Compare `RANK()` vs `DENSE_RANK()` directly on `trucks.capacity_tons` — show both columns side by side to observe the gap-vs-no-gap difference when ties exist.

SELECT truck_number, capacity_tons,
RANK() OVER (ORDER BY capacity_tons DESC) AS rank_with_gaps,
DENSE_RANK() OVER (ORDER BY capacity_tons DESC) AS dense_rank_no_gaps
FROM trucks;
