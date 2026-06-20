-- DAY 3

select * from customers 







-- 1. Inserting 10 Customers
INSERT INTO customers (customer_name, company_name, phone_no) VALUES
('Rajesh Mehta', 'Mehta Textiles', '9812345670'),
('Sunita Rao', 'Rao Diagnostics', '9823456781'),
('Vikas Gupta', 'Gupta Iron & Steel', '9834567892'),
('Anjali Desai', 'Desai Food Products', '9845678903'),
('Karan Johar', 'Dharma Logistics Partner', '9856789014'),
('Megha Anand', 'Anand Paper Mills', '9867890125'),
('Sanjay Dutt', 'Sanju Automobiles', '9878901236'),
('Ritu Kapoor', 'Kapoor Fashion House', '9889012347'),
('Nitin Gadkari', 'National Infra Corp', '9890123458'),
('Alok Nath', 'Sanskari Tech Solutions', '9901234569'),
('Salman Khan', 'Being Human Logistics', '9911223344'),
('Shah Rukh Khan', 'Red Chillies Freight', '9922334455'),
('Aamir Khan', 'Perfectionist Traders', '9933445566'),
('Akshay Kumar', 'Khiladi Courier Service', '9944556677'),
('Deepika Padukone', '82E Global Shipping', '9955667788');

-- 2. Inserting 10 Drivers
INSERT INTO public.drivers (driver_name, license_number, phone_number) VALUES
('Gurpreet Singh', 'PB-012025001122', '9111111111'),
('Manish Yadav', 'HR-262024003344', '9222222222'),
('Abdul Khan', 'MH-012023005566', '9333333333'),
('Vijay Mhatre', 'MH-432025007788', '9444444444'),
('Satnam Singh', 'PB-082022009900', '9555555555'),
('Ramesh Kumar', 'DL-042024001234', '9666666666'),
('Suresh Raina', 'UP-162023005678', '9777777777'),
('Hardik Pandya', 'GJ-012025009012', '9888888888'),
('Jasprit Bumrah', 'GJ-032024003456', '9999999999'),
('Rohit Sharma', 'MH-022022007890', '9000000000');

-- 3. Inserting 10 Trucks
INSERT INTO public.trucks (truck_number, model, capacity_tons) VALUES
('UP-16-AT-1122', 'Tata LPT 1613', 16.00),
('MH-43-QE-3344', 'BharatBenz 2823R', 28.00),
('GJ-01-XX-5566', 'Eicher Pro 6028', 25.00),
('HR-55-AA-7788', 'Ashok Leyland 3520', 35.00),
('DL-1M-BB-9900', 'Mahindra Furio 14', 14.00),
('KA-03-MM-1234', 'Volvo FM 420', 45.00),
('WB-02-ZZ-5678', 'Tata Ultra 1918', 19.00),
('BR-01-GG-9012', 'Ashok Leyland Partner', 4.00),
('HR-38-CC-3456', 'BharatBenz 1914R', 19.00),
('DL-1L-DD-7890', 'Tata Ace Gold', 1.50);

-- 4. Inserting 15 Shipments
INSERT INTO shipments (customer_id, origin, destination, weight_kg) VALUES
(1, 'Delhi', 'Mumbai', 1200.50),
(2, 'Mumbai', 'Bangalore', 850.00),
(3, 'Kolkata', 'Delhi', 2300.75),
(4, 'Chennai', 'Hyderabad', 450.00),
(5, 'Ahmedabad', 'Pune', 1500.20),
(6, 'Delhi', 'Jaipur', 300.00),
(6, 'Bangalore', 'Chennai', 980.40),
(8, 'Surat', 'Mumbai', 3500.00),
(9, 'Nagpur', 'Delhi', 4100.50),
(10, 'Lucknow', 'Patna', 600.00),
(1, 'Mumbai', 'Delhi', 1100.00),
(2, 'Bangalore', 'Kolkata', 750.25),
(3, 'Delhi', 'Chandigarh', 250.00),
(4, 'Hyderabad', 'Bangalore', 1800.00),
(5, 'Pune', 'Indore', 1350.60);

-- 5. Inserting 15 Payments
INSERT INTO payments (shipment_id, amount, payment_status, payment_date) VALUES
(1, 25000.00, 'Paid', '2026-06-10'),
(2, 18500.00, 'Paid', '2026-06-11'),
(3, 45000.00, 'Pending', NULL),
(4, 12000.00, 'Paid', '2026-06-12'),
(5, 31000.00, 'Paid', '2026-06-13'),
(6, 7500.00, 'Pending', NULL),
(7, 21000.00, 'Paid', '2026-06-14'),
(8, 65000.00, 'Paid', '2026-06-15'),
(9, 72000.00, 'Pending', NULL),
(10, 14000.00, 'Paid', '2026-06-16'),
(11, 23000.00, 'Paid', '2026-06-16'),
(12, 19000.00, 'Pending', NULL),
(13, 6000.00, 'Paid', '2026-06-17'),
(14, 38000.00, 'Paid', '2026-06-18'),
(15, 27500.00, 'Pending', NULL);




 --UPDATE (Modifying Data)
UPDATE shipments 
SET delivery_status = 'Delivered' 
WHERE shipment_id = 5;





SELECT customer_id, customer_name FROM customers;
 
select *from shipments;