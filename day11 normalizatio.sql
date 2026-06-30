CREATE TABLE flat_logistics_orders (
    order_id INT,
    customer_name VARCHAR(100),
    customer_phone VARCHAR(15),
    customer_city VARCHAR(50),
    customer_pincode VARCHAR(10),
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    product_price DECIMAL(10,2),
    quantity INT,
    driver_name VARCHAR(100),
    driver_phone VARCHAR(15),
    truck_number VARCHAR(20),
    order_date DATE
);

INSERT INTO flat_logistics_orders VALUES
(1, 'Amit Sharma', '9812345670', 'Delhi', '110001', 'Laptop', 'Electronics', 50000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-01'),
(2, 'Amit Sharma', '9812345670', 'Delhi', '110001', 'Mouse', 'Electronics', 500.00, 2, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-01'),
(3, 'Priya Verma', '9823456781', 'Mumbai', '400001', 'Laptop', 'Electronics', 50000.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-02'),
(4, 'Priya Verma', '9823456781', 'Mumbai', '400001', 'Keyboard', 'Electronics', 1200.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-02'),
(5, 'Rahul Gupta', '9834567892', 'Delhi', '110001', 'Mouse', 'Electronics', 500.00, 3, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-03'),
(6, 'Sanjay Dutt', '9878901236', 'Bangalore', '560001', 'Office Chair', 'Furniture', 4500.00, 2, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-04'),
(7, 'Sanjay Dutt', '9878901236', 'Bangalore', '560001', 'Office Table', 'Furniture', 8000.00, 1, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-04'),
(8, 'Ritu Kapoor', '9889012347', 'Chennai', '600001', 'Laptop', 'Electronics', 50000.00, 1, 'Vijay Mhatre', '9444444444', 'HR-55-AA-7788', '2026-06-05'),
(9, 'Nitin Gadkari', '9890123458', 'Pune', '411001', 'Mobile Phone', 'Electronics', 25000.00, 2, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-06'),
(10, 'Nitin Gadkari', '9890123458', 'Pune', '411001', 'Mouse', 'Electronics', 500.00, 1, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-06'),
(11, 'Alok Nath', '9901234569', 'Delhi', '110001', 'Office Chair', 'Furniture', 4500.00, 4, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-07'),
(12, 'Salman Khan', '9911223344', 'Mumbai', '400001', 'Laptop', 'Electronics', 50000.00, 2, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-08'),
(13, 'Salman Khan', '9911223344', 'Mumbai', '400001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-08'),
(14, 'Shah Rukh Khan', '9922334455', 'Bangalore', '560001', 'Office Table', 'Furniture', 8000.00, 2, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-09'),
(15, 'Aamir Khan', '9933445566', 'Chennai', '600001', 'Keyboard', 'Electronics', 1200.00, 3, 'Vijay Mhatre', '9444444444', 'HR-55-AA-7788', '2026-06-10'),
(16, 'Aamir Khan', '9933445566', 'Chennai', '600001', 'Mouse', 'Electronics', 500.00, 2, 'Vijay Mhatre', '9444444444', 'HR-55-AA-7788', '2026-06-10'),
(17, 'Akshay Kumar', '9944556677', 'Pune', '411001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-11'),
(18, 'Deepika Padukone', '9955667788', 'Delhi', '110001', 'Office Chair', 'Furniture', 4500.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-12'),
(19, 'Deepika Padukone', '9955667788', 'Delhi', '110001', 'Laptop', 'Electronics', 50000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-12'),
(20, 'Vikas Gupta', '9834567892', 'Mumbai', '400001', 'Office Table', 'Furniture', 8000.00, 3, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-13'),
(21, 'Karan Johar', '9856789014', 'Delhi', '110001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-14'),
(22, 'Karan Johar', '9856789014', 'Delhi', '110001', 'Keyboard', 'Electronics', 1200.00, 2, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-14'),
(23, 'Megha Anand', '9867890125', 'Mumbai', '400001', 'Office Chair', 'Furniture', 4500.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-15'),
(24, 'Megha Anand', '9867890125', 'Mumbai', '400001', 'Laptop', 'Electronics', 50000.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-15'),
(25, 'Anjali Desai', '9845678903', 'Bangalore', '560001', 'Mobile Phone', 'Electronics', 25000.00, 2, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-16'),
(26, 'Anjali Desai', '9845678903', 'Bangalore', '560001', 'Mouse', 'Electronics', 500.00, 3, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-16'),
(27, 'Vikas Gupta', '9834567892', 'Mumbai', '400001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-17'),
(28, 'Rajesh Mehta', '9812345670', 'Delhi', '110001', 'Office Table', 'Furniture', 8000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-17'),
(29, 'Rajesh Mehta', '9812345670', 'Delhi', '110001', 'Mouse', 'Electronics', 500.00, 5, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-17'),
(30, 'Sunita Rao', '9823456781', 'Mumbai', '400001', 'Laptop', 'Electronics', 50000.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-18'),
(31, 'Sunita Rao', '9823456781', 'Mumbai', '400001', 'Keyboard', 'Electronics', 1200.00, 2, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-18'),
(32, 'Sanjay Dutt', '9878901236', 'Bangalore', '560001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-19'),
(33, 'Ritu Kapoor', '9889012347', 'Chennai', '600001', 'Office Chair', 'Furniture', 4500.00, 2, 'Vijay Mhatre', '9444444444', 'HR-55-AA-7788', '2026-06-19'),
(34, 'Ritu Kapoor', '9889012347', 'Chennai', '600001', 'Mouse', 'Electronics', 500.00, 1, 'Vijay Mhatre', '9444444444', 'HR-55-AA-7788', '2026-06-19'),
(35, 'Nitin Gadkari', '9890123458', 'Pune', '411001', 'Office Table', 'Furniture', 8000.00, 1, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-20'),
(36, 'Alok Nath', '9901234569', 'Delhi', '110001', 'Laptop', 'Electronics', 50000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-20'),
(37, 'Salman Khan', '9911223344', 'Mumbai', '400001', 'Office Chair', 'Furniture', 4500.00, 3, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-21'),
(38, 'Shah Rukh Khan', '9922334455', 'Bangalore', '560001', 'Mobile Phone', 'Electronics', 25000.00, 2, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-21'),
(39, 'Shah Rukh Khan', '9922334455', 'Bangalore', '560001', 'Keyboard', 'Electronics', 1200.00, 1, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-21'),
(40, 'Aamir Khan', '9933445566', 'Chennai', '600001', 'Office Table', 'Furniture', 8000.00, 1, 'Vijay Mhatre', '9444444444', 'HR-55-AA-7788', '2026-06-22'),
(41, 'Akshay Kumar', '9944556677', 'Pune', '411001', 'Office Chair', 'Furniture', 4500.00, 2, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-22'),
(42, 'Akshay Kumar', '9944556677', 'Pune', '411001', 'Laptop', 'Electronics', 50000.00, 1, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-22'),
(43, 'Deepika Padukone', '9955667788', 'Delhi', '110001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-23'),
(44, 'Vikas Gupta', '9834567892', 'Mumbai', '400001', 'Keyboard', 'Electronics', 1200.00, 2, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-23'),
(45, 'Karan Johar', '9856789014', 'Delhi', '110001', 'Office Table', 'Furniture', 8000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-24'),
(46, 'Megha Anand', '9867890125', 'Mumbai', '400001', 'Mobile Phone', 'Electronics', 25000.00, 1, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-24'),
(47, 'Anjali Desai', '9845678903', 'Bangalore', '560001', 'Office Table', 'Furniture', 8000.00, 1, 'Abdul Khan', '9333333333', 'GJ-01-XX-5566', '2026-06-25'),
(48, 'Rajesh Mehta', '9812345670', 'Delhi', '110001', 'Laptop', 'Electronics', 50000.00, 1, 'Gurpreet Singh', '9111111111', 'UP-16-AT-1122', '2026-06-25'),
(49, 'Sunita Rao', '9823456781', 'Mumbai', '400001', 'Office Chair', 'Furniture', 4500.00, 2, 'Manish Yadav', '9222222222', 'MH-43-QE-3344', '2026-06-26'),
(50, 'Nitin Gadkari', '9890123458', 'Pune', '411001', 'Keyboard', 'Electronics', 1200.00, 3, 'Satnam Singh', '9555555555', 'DL-1M-BB-9900', '2026-06-26');



SELECT COUNT(*) FROM flat_logistics_orders;
SELECT * FROM flat_logistics_orders LIMIT 10; -- for check repetiton
select*from flat_logistics_orders;


SELECT customer_name, COUNT(*) AS order_count
FROM flat_logistics_orders
GROUP BY customer_name
ORDER BY order_count DESC;


CREATE TABLE customers_norm (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    customer_phone VARCHAR(15),
    customer_city VARCHAR(50),
    customer_pincode VARCHAR(10)
);

INSERT INTO customers_norm (customer_name, customer_phone, customer_city, customer_pincode)
SELECT DISTINCT customer_name, customer_phone, customer_city, customer_pincode
FROM flat_logistics_orders;

SELECT * FROM customers_norm;

CREATE TABLE products_norm (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    product_price DECIMAL(10,2)
);

INSERT INTO products_norm (product_name, product_category, product_price)
SELECT DISTINCT product_name, product_category, product_price
FROM flat_logistics_orders;

select*from products_norm; 

CREATE TABLE drivers_norm (
    driver_id SERIAL PRIMARY KEY,
    driver_name VARCHAR(100), 
    driver_phone VARCHAR(15),
    truck_number VARCHAR(20)
);

INSERT INTO drivers_norm (driver_name, driver_phone, truck_number)
SELECT distinct driver_name, driver_phone, truck_number
FROM flat_logistics_orders;

select * from drivers_norm


CREATE TABLE orders_norm (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers_norm(customer_id),
    product_id INT REFERENCES products_norm(product_id),
    driver_id INT REFERENCES drivers_norm(driver_id),
    quantity INT,
    order_date DATE
);


INSERT INTO orders_norm (order_id, customer_id, product_id, driver_id, quantity, order_date)
SELECT 
    f.order_id,
    c.customer_id,
    p.product_id,
    d.driver_id,
    f.quantity,
    f.order_date
FROM flat_logistics_orders f
JOIN customers_norm c ON f.customer_name = c.customer_name AND f.customer_phone = c.customer_phone
JOIN products_norm p ON f.product_name = p.product_name AND f.product_price = p.product_price
JOIN drivers_norm d ON f.driver_name = d.driver_name AND f.driver_phone = d.driver_phone;

SELECT * FROM orders_norm;

CREATE TABLE pincode_city_norm (
    pincode VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50)
);

INSERT INTO pincode_city_norm (pincode, city)
SELECT DISTINCT customer_pincode, customer_city
FROM flat_logistics_orders;

ALTER TABLE customers_norm DROP COLUMN customer_city;

SELECT c.customer_name, c.customer_phone, pc.city
FROM customers_norm c
JOIN pincode_city_norm pc ON c.customer_pincode = pc.pincode;