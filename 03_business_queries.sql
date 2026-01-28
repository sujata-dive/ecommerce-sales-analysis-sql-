-- Checking how many active customers we have
SELECT COUNT(DISTINCT cust_id) AS total_customers
FROM sales_orders;

-- Customer level spending (useful for loyalty analysis)
SELECT 
    c.full_name,
    SUM(o.order_value) AS total_spent
FROM customer_master c
JOIN sales_orders o
    ON c.cust_id = o.cust_id
GROUP BY c.full_name
ORDER BY total_spent DESC;

-- Month wise revenue trend
SELECT 
    EXTRACT(MONTH FROM order_dt) AS order_month,
    SUM(order_value) AS revenue
FROM sales_orders
GROUP BY order_month
ORDER BY order_month;
