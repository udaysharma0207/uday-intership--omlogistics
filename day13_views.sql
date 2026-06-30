CREATE VIEW customer_shipment_summary AS
SELECT c.customer_name, c.company_name, s.origin, s.destination, s.weight_kg, s.delivery_status
FROM customers c
JOIN shipments s ON c.customer_id = s.customer_id;

SELECT * FROM customer_shipment_summary;


CREATE VIEW payment_status_report AS
SELECT s.shipment_id, s.origin, s.destination, p.amount, p.payment_status, p.payment_date
FROM shipments s
JOIN payments p ON s.shipment_id = p.shipment_id;

SELECT * FROM payment_status_report;



CREATE VIEW revenue_summary AS
SELECT payment_status, COUNT(*) AS total_payments, SUM(amount) AS total_revenue, AVG(amount) AS avg_amount
FROM payments
GROUP BY payment_status;


SELECT * FROM revenue_summary;



create view test_driver as 
SELECT customers.customer_name, COUNT(shipments.shipment_id)
FROM customers  
left  JOIN shipments ON customers.customer_id = shipments.customer_id
GROUP BY customers.customer_name;


select* from test_driver ;

drop view test_driver;