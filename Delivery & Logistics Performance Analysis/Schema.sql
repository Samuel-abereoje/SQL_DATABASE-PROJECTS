-- Create Customers Table

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT
);

-- Create Riders Table
CREATE TABLE riders (
    rider_id INTEGER PRIMARY KEY,
    rider_name TEXT,
    city TEXT,
    hire_date DATE
);

-- Create Orders Table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    delivery_date DATE,
    status TEXT,
    delivery_fee REAL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Create Deliveries Table
CREATE TABLE deliveries (
    delivery_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    rider_id INTEGER,
    pickup_time DATETIME,
    dropoff_time DATETIME,
    delivery_status TEXT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (rider_id) REFERENCES riders(rider_id)
);