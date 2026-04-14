-- START: E-commerce Supply Chain Schema Setup (PostgreSQL)

-- 1. Create Tables

-- Categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description TEXT
);

-- Suppliers table
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

-- Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    supplier_id INT REFERENCES suppliers(supplier_id),
    unit_price DECIMAL(10, 2),
    reorder_level INT
);

-- Warehouses table
CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    capacity INT
);

-- Inventory table
CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    product_id INT REFERENCES products(product_id),
    quantity_on_hand INT,
    last_updated DATE
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    order_date DATE,
    quantity INT,
    order_status VARCHAR(20)
);

-- Shipments table
CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    shipment_date DATE,
    delivery_date DATE,
    shipping_carrier VARCHAR(50),
    shipping_status VARCHAR(20)
);

-- 2. Import Data Instructions
-- Use the following commands in psql or pgAdmin (adjust file paths to your local directory)

/*
COPY categories FROM '/path/to/dataset/categories.csv' WITH (FORMAT csv, HEADER true);
COPY suppliers FROM '/path/to/dataset/suppliers.csv' WITH (FORMAT csv, HEADER true);
COPY products FROM '/path/to/dataset/products.csv' WITH (FORMAT csv, HEADER true);
COPY warehouses FROM '/path/to/dataset/warehouses.csv' WITH (FORMAT csv, HEADER true);
COPY inventory FROM '/path/to/dataset/inventory.csv' WITH (FORMAT csv, HEADER true);
COPY orders FROM '/path/to/dataset/orders.csv' WITH (FORMAT csv, HEADER true);
COPY shipments FROM '/path/to/dataset/shipments.csv' WITH (FORMAT csv, HEADER true);
*/
