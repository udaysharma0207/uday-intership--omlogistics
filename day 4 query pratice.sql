 --Q1. Display the customer name and company name for all customers.

select customer_name , company_name from customers ;

-- Q2. Display all shipments where the destination is 'Mumbai'.
select *from shipments 
where destination ='Mumbai';

--Q3. Display all payments sorted by amount in ascending order.
select * from payments p 
order by amount asc;

--Q4 Display the driver name and phone number for all drivers, sorted alphabetically (A-Z) by name
select driver_name,phone_number from drivers 
order by driver_name asc;

--Q5 Display the top 5 highest-amount payments where payment_status is 'Paid'.
select *  from payments p
where p.payment_status ='Paid'
order by amount desc
Limit 5;

--Q6. Display all customers whose phone_no starts with '98'.
select * from customers c 
where c.phone_no like '98%';

--Q7 Display all payments where the payment_date is after '2026-06-15'
select * from payments p 
where p.payment_date > '2026-06-15';

--Q8. Display the 3 lightest shipments (lowest weight_kg)
select*from shipments s 
order by s.weight_kg 
limit 3;

--Q9. Display all shipments sorted by customer_id in ascending order, then by weight_kg in descending order
select * from shipments s 
order by customer_id asc , weight_kg desc;

--Q10. Display all shipments where the origin is 'Delhi' AND the weight_kg is greater than 1000
select * from shipments s 
where s.origin ='Delhi'
and s.weight_kg >'1000';

--Q11: Display all payments where (payment_status is 'Paid' AND amount > 30000) OR (payment_status is 'Pending' AND amount > 20000)

SELECT *FROM payments
WHERE (payment_status = 'Paid'AND amount > 30000)
or (payment_status = 'Pending'AND amount >20000);


-- Q12  Display all shipments where the `origin` is `'Delhi'` OR `'Mumbai'`, AND the `weight_kg` is less than 2000.

SELECT * FROM shipments
where (origin = 'Delhi' OR origin = 'Mumbai')
and weight_kg < 2000;


--Q13 Display all customers whose `customer_name` starts with `'S'` OR `'A'`, sorted alphabetically.
SELECT * FROM customers
Where customer_name LIKE 'S%' OR customer_name LIKE 'A%'
order by customer_name ASC;

--Q14 Display all payments where `amount` is between 10000 and 40000 AND `payment_status` is NOT `'Pending'
SELECT * FROM payments
Where amount BETWEEN 10000 AND 40000
and payment_status != 'Pending';

--Q15 Display all shipments where `customer_id` is either 1, 2, or 3, AND `weight_kg` is greater than 500, sorted by `weight_kg` descending.

SELECT * FROM shipments
Where customer_id IN (1, 2, 3)
and weight_kg > 500
order by weight_kg DESC;


--Q16 Display all trucks where `capacity_tons` is greater than 15 AND the `model` does NOT contain `'Tata'
SELECT * FROM trucks
where  capacity_tons > 15
and model not like  '%Tata%';
