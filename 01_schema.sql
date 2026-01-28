-- Customer master table
CREATE TABLE customer_master (
    cust_id INT PRIMARY KEY,
    full_name VARCHAR(120),
    city VARCHAR(50),
    joined_on DATE
);

-- Product catalog
CREATE TABLE product_catalog (
    prod_id INT PRIMARY KEY,
    prod_name VARCHAR(120),
    category VARCHAR(40),
    unit_price DECIMAL(9,2)
);

-- Order header table
CREATE TABLE sales_orders (
    order_no INT PRIMARY KEY,
    cust_id INT,
    order_dt DATE,
    order_value DECIMAL(10,2),
    FOREIGN KEY (cust_id) REFERENCES customer_master(cust_id)
);
