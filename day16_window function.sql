--Q1. Display all payments with their amount and the previous payment's amount ordered by payment_id

SELECT payment_id, amount,
LAG(amount) OVER (ORDER BY payment_id) AS previous_amount
FROM payments;

--Q2. Display all payments with their amount and the next payment's amount ordered by payment_id.

SELECT payment_id, amount,
LEAD(amount) OVER (ORDER BY payment_id) AS next_amount
FROM payments;


--Q3. Display each shipment's weight_kg and the previous shipment's weight ordered by shipment_id
select weight_kg,shipment_id,
lag(weight_kg) over(order by shipment_id) as previous_weight
from  shipments s 

--Q4. Display each shipment's `weight_kg` and the next shipment's weight ordered by `shipment_id`.

SELECT shipment_id, weight_kg,
LEAD(weight_kg) OVER (ORDER BY shipment_id) AS next_weight
FROM shipments;


--Q5. Display all payments with `LAG` and `LEAD` both together.

SELECT payment_id, amount,
LAG(amount) OVER (ORDER BY payment_id) AS previous_amount,
LEAD(amount) OVER (ORDER BY payment_id) AS next_amount
FROM payments;


--Q6. Divide all payments into 4 equal groups using `NTILE(4)`, ordered by `amount` descending.

SELECT payment_id, amount,
NTILE(4) OVER (ORDER BY amount DESC) AS quartile
FROM payments;


--Q7. Divide all shipments into 3 equal groups using `NTILE(3)`, ordered by `weight_kg` descending.

SELECT shipment_id, weight_kg,
NTILE(3) OVER (ORDER BY weight_kg DESC) AS group_num
FROM shipments;


--Q8. Display each payment's amount, the previous amount within the same `payment_status` group.

SELECT payment_id, payment_status, amount,
sum(amount) over(order by payment_id ) as sum,
LAG(amount) OVER (PARTITION BY payment_status ORDER BY payment_id) AS prev_in_status
FROM payments;


--Q9. Display each shipment's weight, the next shipment's weight within the same `customer_id` group.

SELECT shipment_id, customer_id, weight_kg,
LEAD(weight_kg) OVER (PARTITION BY customer_id ORDER BY shipment_id) AS next_weight_in_customer
FROM shipments;


--Q10. Find the difference between current payment amount and previous payment amount.

SELECT payment_id, amount,
LAG(amount) OVER (ORDER BY payment_id) AS previous_amount,
amount - LAG(amount) OVER (ORDER BY payment_id) AS difference
FROM payments;


--Q11. Find the difference between current shipment weight and next shipment weight.

SELECT shipment_id, weight_kg,
LEAD(weight_kg) OVER (ORDER BY shipment_id) AS next_weight,
weight_kg - LEAD(weight_kg) OVER (ORDER BY shipment_id) AS difference
FROM shipments;


--Q12. Divide payments into 2 groups using `NTILE(2)` within each `payment_status` group.

SELECT payment_id, payment_status, amount,
NTILE(2) OVER (PARTITION BY payment_status ORDER BY amount DESC) AS group_in_status
FROM payments;


--13.Display each payment with `LAG` of 2 rows back.

SELECT payment_id, amount,
LAG(amount, 2) OVER (ORDER BY payment_id) AS two_rows_back
FROM payments;


--Q14. Display each payment with `LEAD` of 2 rows ahead.


SELECT payment_id, amount,
LEAD(amount, 2) OVER (ORDER BY payment_id) AS two_rows_ahead
FROM payments;


--Q15. Display all shipments with `NTILE(5)` and `RANK()` side by side.

SELECT shipment_id, weight_kg,
NTILE(5) OVER (ORDER BY weight_kg ASC) AS ntile_group,
RANK() OVER (ORDER BY weight_kg ASC) AS rank_num
FROM shipments;
