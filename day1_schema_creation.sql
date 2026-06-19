

-- 1. Drivers Table 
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
);

-- 3. Shipments Table
CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    origin VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    shipment_date DATE DEFAULT CURRENT_DATE,
    delivery_status VARCHAR(20) DEFAULT 'In Transit',
    weight_kg DECIMAL(10,2)
);