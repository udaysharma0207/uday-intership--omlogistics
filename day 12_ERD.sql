- 1. Drivers Table 
CREATE TABLE public.drivers (
    driver_id SERIAL PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    license_number VARCHAR(50) UNIQUE NOT NULL,
    phone_number VARCHAR(15),
    hire_date DATE DEFAULT CURRENT_DATE
);

-- 2. Trucks Table 
CREATE TABLE trucks (
    truck_id SERIAL PRIMARY KEY,
    truck_number VARCHAR(20) UNIQUE NOT NULL,
    model VARCHAR(50),
    capacity_tons DECIMAL(5,2),
    status VARCHAR(20) DEFAULT 'Available'
    
    --customer table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    company_name VARCHAR(100),
    phone_no VARCHAR(15) NOT NULL
);

DROP TABLE IF EXISTS shipments CASCADE;

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    origin VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    shipment_date DATE DEFAULT CURRENT_DATE,
    delivery_status VARCHAR(20) DEFAULT 'In Transit',
    weight_kg DECIMAL(10,2), 
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

--payments table  
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    shipment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    CONSTRAINT fk_shipment_payment FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);


ALTER TABLE payments ADD COLUMN payment_date DATE;