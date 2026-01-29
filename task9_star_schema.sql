CREATE DATABASE ecommerce;
USE ecommerce;
SELECT * FROM raw_orders LIMIT 10;

CREATE TABLE dim_customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100)
);

SHOW TABLES;

CREATE TABLE dim_product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    sub_category VARCHAR(100)
);

SHOW TABLES;

CREATE TABLE dim_region (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    country VARCHAR(100),
    region VARCHAR(100)
);
SHOW TABLES;

CREATE TABLE dim_date (
    date_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE
);
SHOW TABLES;

CREATE TABLE fact_orders (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    region_id INT,
    date_id INT,
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2),

    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (region_id) REFERENCES dim_region(region_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);
SHOW TABLES;

SHOW COLUMNS FROM raw_orders;

INSERT INTO dim_customer (customer_name)
SELECT DISTINCT CustomerName
FROM raw_orders;
SELECT COUNT(*) FROM dim_customer;
SELECT COUNT(*) FROM dim_customer;

SHOW COLUMNS FROM raw_orders;

CREATE TABLE dim_location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    state VARCHAR(100),
    city VARCHAR(100)
);
INSERT INTO dim_location (state, city)
SELECT DISTINCT State, City
FROM raw_orders;
SELECT COUNT(*) FROM dim_location;

DROP TABLE fact_orders;
DROP TABLE dim_date;
CREATE TABLE dim_date (
    date_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date VARCHAR(20)
);
INSERT INTO dim_date (order_date)
SELECT DISTINCT `Order Date`
FROM raw_orders;
SELECT COUNT(*) FROM dim_date;

CREATE TABLE fact_orders (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(50),
    customer_id INT,
    location_id INT,
    date_id INT,

    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (location_id) REFERENCES dim_location(location_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

INSERT INTO fact_orders (order_id, customer_id, location_id, date_id)
SELECT
r.`Order ID`,
c.customer_id,
l.location_id,
d.date_id
FROM raw_orders r
JOIN dim_customer c
  ON r.CustomerName = c.customer_name
JOIN dim_location l
  ON r.State = l.state
 AND r.City = l.city
JOIN dim_date d
  ON r.`Order Date` = d.order_date;

SELECT COUNT(*) FROM raw_orders;
SELECT COUNT(*) FROM fact_orders;
SELECT COUNT(*) FROM raw_orders;


SELECT l.state, COUNT(*) AS total_orders
FROM fact_orders f
JOIN dim_location l ON f.location_id = l.location_id
GROUP BY l.state;

SELECT c.customer_name, COUNT(*) AS orders_count
FROM fact_orders f
JOIN dim_customer c ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY orders_count DESC;

SELECT d.order_date, COUNT(*) AS total_orders
FROM fact_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.order_date;
