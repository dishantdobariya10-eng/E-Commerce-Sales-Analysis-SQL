USE ecommerce_analysis;

-- Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Total unique customers who placed orders
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM orders;

-- List all product categories
SELECT DISTINCT category
FROM products;

-- Top 5 most expensive products
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 5;

-- Calculate total revenue
SELECT SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- Total quantity of products sold
SELECT SUM(quantity) AS total_units_sold
FROM order_items;

-- Revenue by product category
SELECT
    p.category,
    SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Revenue by individual product
SELECT
    p.product_name,
    SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- Average order value
SELECT
    SUM(p.price * oi.quantity) / COUNT(DISTINCT oi.order_id)
    AS average_order_value
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id;
    

-- Revenue by city
SELECT
    c.city,
    SUM(p.price * oi.quantity) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;



-- Monthly revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(p.price * oi.quantity) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;