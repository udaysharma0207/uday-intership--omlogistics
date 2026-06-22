--Q1. Find the total number of customers (count).
select count(*)from customers c 

--Q2. Find the total amount (sum) of all payments.
select SUM(amount)from payments p 

--Q3. Find the highest (MAX) and lowest (MIN) amount in the payments table.
select MAX(amount),MIN(p.amount )from payments p 

--Q4. Find the number of rows for each payment_status in the payments table.
SELECT payment_status, COUNT(*)
FROM payments
GROUP BY payment_status ;

--Q5. Find the total amount for each payment_status, but only show statuses where the total is greater than 50000.
select payment_status, SUM(amount) from payments p 
group by p.payment_status 
having SUM(amount)>5000;

--Q6. Find the number of shipments for each origin city, sorted from highest count to lowest.
SELECT origin, COUNT(*)
FROM shipments
GROUP BY origin 
ORDER BY COUNT(*)desc ;

--Q7. Find each payment_status group that has more than 5 payments in it.
SELECT payment_status, COUNT(*)
FROM payments
GROUP BY payment_status 
HAVING COUNT(*) > 5;

--Q8. Find the total weight_kg shipped from each origin city, but only show cities where total weight exceeds 1000.
select origin ,sum(s.weight_kg )from shipments s 
group by s.origin 
having sum(s.weight_kg )<1000

--Q9. Find the minimum and maximum `weight_kg` for shipments grouped by `customer_id`

select  customer_id, MIN(weight_kg), MAX(weight_kg)
FROM shipments
GROUP BY customer_id;

--Q10 Find how many distinct (`DISTINCT`) destination cities exist in the shipments table.

SELECT COUNT(DISTINCT destination)
FROM shipments;


--Q11 Find the average `amount` for each `payment_status`, sorted from highest average to lowest
SELECT payment_status, AVG(amount)
FROM payments
GROUP BY payment_status
ORDER BY AVG(amount) DESC;
