USE olist_database;

-- create table for customers data
CREATE TABLE customers (
    customer_id VARCHAR(32) NOT NULL,
    customer_unique_id VARCHAR(32) NOT NULL,
    customer_zip_code_prefix INT NOT NULL,
    customer_city VARCHAR(100) NOT NULL,
    customer_state VARCHAR(32) NOT NULL,
    PRIMARY KEY(customer_id)
);

-- create table for item purchased
CREATE TABLE items (
    order_id VARCHAR(32) NOT NULL,
    order_item_id INT NOT NULL,
    product_id VARCHAR(32) NOT NULL,
    PRIMARY KEY(order_id, order_item_id)
);

-- create table for payments
CREATE TABLE payments (
    order_id VARCHAR(32) NOT NULL,
    payment_sequential INT NOT NULL,
    payment_type VARCHAR(32) NOT NULL,
    payment_installments INT NOT NULL,
    payment_value FLOAT NOT NULL,
    PRIMARY KEY(order_id, payment_sequential)
);

-- create table for geolocation
CREATE TABLE geolocations (
	geolocation_id INT NOT NULL AUTO_INCREMENT,
    geolocation_zip_code_prefix INT NOT NULL,
    geolocation_lat FLOAT NOT NULL,
    geolocation_lng FLOAT NOT NULL,
    geolocation_city VARCHAR(100) NOT NULL,
    geolocation_state VARCHAR(32) NOT NULL,
    PRIMARY KEY(geolocation_id),
    INDEX idx_geolocation_zip(geolocation_zip_code_prefix )
);

-- create table for orders
CREATE TABLE orders (
    order_id VARCHAR(32) NOT NULL,
    customer_id VARCHAR(32) NOT NULL,
    order_status VARCHAR(32) NOT NULL,
    order_purchase_timestamp DATETIME NOT NULL,
    order_approved_at DATETIME NULL,
    order_delivered_carried_date DATETIME NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME NOT NULL,
    PRIMARY KEY(order_id)
);

-- create table for product descriptions
CREATE TABLE products (
    product_id VARCHAR(32) NOT NULL,
    product_category_name VARCHAR(64) NULL,
    product_name_lenght INT NULL,
    product_description_lenght INT NULL,
    product_photos_qty INT NULL,
    product_weight_g INT NULL,
    product_length_cm INT NULL,
    product_height INT NULL,
    product_width_cm INT NULL,
    PRIMARY KEY(product_id)
);

-- create table for sellers
CREATE TABLE sellers (
    seller_id VARCHAR(32) NOT NULL,
    seller_zip_code_prefix INT NOT NULL,
    seller_city VARCHAR(100) NOT NULL,
    seller_state VARCHAR(32) NOT NULL,
    PRIMARY KEY(seller_id)
);