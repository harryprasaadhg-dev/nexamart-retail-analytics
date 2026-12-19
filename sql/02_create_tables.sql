
USE nexamart_analytics;

-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    customer_segment VARCHAR(30),
    registration_date DATE
);

-- 2. PRODUCTS TABLE
CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    category VARCHAR(50),
    subcategory VARCHAR(50),
    unit_price DECIMAL(10,2),
    unit_cost DECIMAL(10,2)
);

-- 3. STORES TABLE
CREATE TABLE stores (
    store_id VARCHAR(20) PRIMARY KEY,
    store_name VARCHAR(100),
    store_type VARCHAR(30),
    city VARCHAR(50),
    state VARCHAR(50),
    region VARCHAR(30)
);

-- 4. SUPPLIERS TABLE
CREATE TABLE suppliers (
    supplier_id VARCHAR(20) PRIMARY KEY,
    supplier_name VARCHAR(100),
    city VARCHAR(50),
    supplier_rating DECIMAL(3,2)
);

-- 5. Orders table
CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_date DATE,
    sales_channel VARCHAR(30),
    order_status VARCHAR(30),
    store_id VARCHAR(20),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (store_id)
        REFERENCES stores(store_id)
);

-- 6. Order Items table
CREATE TABLE order_items (
    order_item_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(12,2),
    unit_cost DECIMAL(12,2),
    discount_amount DECIMAL(12,2),
    net_amount DECIMAL(12,2),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

show tables

USE nexamart_analytics;

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_date DATE,
    sales_channel VARCHAR(30),
    order_status VARCHAR(30),
    store_id VARCHAR(20),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (store_id)
        REFERENCES stores(store_id)
);

SHOW TABLES;

CREATE TABLE order_items (
    order_item_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(12,2),
    unit_cost DECIMAL(12,2),
    discount_amount DECIMAL(12,2),
    net_amount DECIMAL(12,2),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
CREATE TABLE payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    amount DECIMAL(12,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

CREATE TABLE returns (
    return_id VARCHAR(20) PRIMARY KEY,
    order_item_id VARCHAR(20),
    return_date DATE,
    return_reason VARCHAR(100),
    refund_amount DECIMAL(12,2),

    FOREIGN KEY (order_item_id)
        REFERENCES order_items(order_item_id)
);

CREATE TABLE inventory_snapshots (
    snapshot_id VARCHAR(20) PRIMARY KEY,
    product_id VARCHAR(20),
    store_id VARCHAR(20),
    snapshot_date DATE,
    stock_qty INT,
    reorder_level INT,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    FOREIGN KEY (store_id)
        REFERENCES stores(store_id)
);

CREATE TABLE stock_movements (
    movement_id VARCHAR(20) PRIMARY KEY,
    product_id VARCHAR(20),
    store_id VARCHAR(20),
    movement_date DATE,
    movement_type VARCHAR(30),
    quantity INT,
    reference_id VARCHAR(30),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    FOREIGN KEY (store_id)
        REFERENCES stores(store_id)
);

CREATE TABLE purchase_orders (
    po_id VARCHAR(20) PRIMARY KEY,
    supplier_id VARCHAR(20),
    product_id VARCHAR(20),
    order_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    ordered_qty INT,
    received_qty INT,
    po_status VARCHAR(30),

    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
CREATE TABLE shipments (
    shipment_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    shipped_date DATE,
    delivered_date DATE,
    shipment_status VARCHAR(30),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

show tables;

CREATE TABLE date_dimension (
    date_key INT PRIMARY KEY,
    calendar_date DATE UNIQUE,
    day_number INT,
    day_name VARCHAR(15),
    month_number INT,
    month_name VARCHAR(15),
    quarter_number INT,
    year_number INT,
    week_number INT
);
show tables;

USE nexamart_analytics;

SELECT DATABASE();

SELECT COUNT(*) AS total_customers
FROM customers;

select * from customers
limit 10;

SELECT COUNT(*) AS tot_products
FROM products;

select * from purchase_orders;

SELECT COUNT(*) AS current_shipments
FROM shipments;

USE nexamart_analytics;

TRUNCATE TABLE shipments;

SELECT *
FROM shipments
WHERE shipment_id = 'SHP0000007';

SELECT shipment_id, COUNT(*) AS duplicate_count
FROM shipments
GROUP BY shipment_id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS total_shipments
FROM shipments;

USE nexamart_analytics;

ALTER TABLE shipments
MODIFY shipped_date VARCHAR(20) NULL,
MODIFY delivered_date VARCHAR(20) NULL;

