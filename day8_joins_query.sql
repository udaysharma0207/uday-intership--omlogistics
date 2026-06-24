--Q1. Display the customer_name along with the origin and destination of their shipments, using INNER JOIN.

select customers.customer_name, shipments.origin, shipments.destination
from customers 
inner join shipments ON customers.customer_id = shipments.customer_id;

--Q2. Display all customers with their shipment origin and destination — even customers who have no shipments should appear, using LEFT JOIN.

select customers.customer_name, shipments.origin, shipments.destination
from customers  
left join shipments on customers.customer_id = shipment_id ;

--Q3. Display the shipment_id, origin, destination, and the related payment_status and amount from the payments table, using INNER JOIN between shipments and payments.

select shipments.shipment_id,shipments.origin,shipments.destination , payments.payment_status
from shipments 
inner join payments on shipments.shipment_id = payments.shipment_id;

--Q4. Display all shipments, along with their payment details if available — shipments that have no payment yet should still appear (with NULL payment info), using LEFT JOIN.
select shipments.shipment_id,shipments.origin, shipments.destination, payments.amount,payments.payment_status
from shipments 
left join payments on shipments.shipment_id = payments.shipment_id;

--Q5. Display customer_name, origin, destination, and payment_status — joining all 3 tables together: customers, shipments, and payments.

SELECT customers.customer_name, shipments.origin, shipments.destination, payments.payment_status
FROM customers
JOIN shipments ON customers.customer_id = shipments.customer_id
JOIN payments ON shipments.shipment_id = payments.shipment_id;

--Q6. Show every customer's name along with the total number of shipments they made — including customers with zero shipments.
SELECT customers.customer_name, COUNT(shipments.shipment_id)
FROM customers 
left  JOIN shipments ON customers.customer_id = shipments.customer_id
GROUP BY customers.customer_name;

--Q7. Show every customer's name along with the total number of shipments they made — including customers with zero shipments.
SELECT customers.customer_name, COUNT(shipments.shipment_id)
FROM customers
LEFT JOIN shipments ON customers.customer_id = shipments.customer_id
GROUP BY customers.customer_name;


--Q8. Show shipment details (`origin`, `destination`) only for shipments that actually have a payment recorded.
SELECT shipments.origin, shipments.destination
FROM shipments
INNER JOIN payments ON shipments.shipment_id = payments.shipment_id;


--Q9. Show every payment's `amount` and `payment_status` along with the shipment's `origin` and `destination` — including payments that somehow don't match any shipment.

SELECT payments.amount, payments.payment_status, shipments.origin, shipments.destination
FROM payments
LEFT JOIN shipments ON payments.shipment_id = shipments.shipment_id;


--Q10. Show all customers and their company names, along with any shipments they've made — customers without shipments should still be visible.

SELECT customers.customer_name, customers.company_name, shipments.origin, shipments.destination
FROM customers
LEFT JOIN shipments ON customers.customer_id = shipments.customer_id;


--Q11. Show shipment `origin`, `destination`, and `customer_name` — only for shipments where a matching customer record actually exists.

SELECT shipments.origin, shipments.destination, customers.customer_name
FROM shipments
INNER JOIN customers ON shipments.customer_id = customers.customer_id;


--Q12. Show all shipments along with their `payment_status`, sorted by `amount` descending — exclude shipments where no payment exists.

SELECT shipments.origin, shipments.destination, payments.payment_status, payments.amount
FROM shipments
INNER JOIN payments ON shipments.shipment_id = payments.shipment_id
ORDER BY payments.amount DESC;


--Q13. Show every shipment's `weight_kg` and the related customer's `phone_no` — include shipments even if the customer somehow doesn't exist.

SELECT shipments.weight_kg, customers.phone_no
FROM shipments
LEFT JOIN customers ON shipments.customer_id = customers.customer_id;


--Q14. Show customer name, shipment origin, and payment amount — only for fully complete records (customer exists, shipment exists, payment exists).

SELECT customers.customer_name, shipments.origin, payments.amount
FROM customers
INNER JOIN shipments ON customers.customer_id = shipments.customer_id
INNER JOIN payments ON shipments.shipment_id = payments.shipment_id;


--Q15. Show all payments with `payment_status = 'Paid'`, along with the shipment's `destination` city.

SELECT payments.amount, payments.payment_status, shipments.destination
FROM payments
INNER JOIN shipments ON payments.shipment_id = shipments.shipment_id
WHERE payments.payment_status = 'Paid';


--Q16. Show every customer along with the `origin` of their shipments, sorted by `shipment_date` descending.

SELECT customers.customer_name, shipments.origin, shipments.shipment_date
FROM customers
LEFT JOIN shipments ON customers.customer_id = shipments.customer_id
ORDER BY shipments.shipment_date DESC;


--Q17. Show shipment details and payment details together, but only include rows where `payment_status` is `'Pending'`.

SELECT shipments.origin, shipments.destination, payments.payment_status, payments.amount
FROM shipments
INNER JOIN payments ON shipments.shipment_id = payments.shipment_id
WHERE payments.payment_status = 'Pending';

