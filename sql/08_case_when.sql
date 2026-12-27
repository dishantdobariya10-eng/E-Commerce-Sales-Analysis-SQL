-- Categorize Products Based on Price

SELECT
    product_name,
    price,
    CASE
        WHEN price >= 20000 THEN 'Expensive'
        WHEN price >= 5000 THEN 'Medium'
        ELSE 'Affordable'
    END AS price_category
FROM products
ORDER BY price DESC;


-- Categorize Customers Based on Total Spending

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.name,
        SUM(p.price * oi.quantity) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY c.customer_id, c.name
)
SELECT
    name,
    total_spending,
    CASE
        WHEN total_spending >= 100000 THEN 'High Value'
        WHEN total_spending >= 50000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category
FROM customer_revenue
ORDER BY total_spending DESC;


-- Categorize Orders Based on Order Value

WITH order_revenue AS (
    SELECT
        o.order_id,
        SUM(p.price * oi.quantity) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY o.order_id
)
SELECT
    order_id,
    order_value,
    CASE
        WHEN order_value >= 50000 THEN 'Large Order'
        WHEN order_value >= 10000 THEN 'Medium Order'
        ELSE 'Small Order'
    END AS order_category
FROM order_revenue
ORDER BY order_value DESC;


-- Count Products in Each Price Category
WITH product_categories AS (
    SELECT
        product_name,
        CASE
            WHEN price >= 20000 THEN 'Expensive'
            WHEN price >= 5000 THEN 'Medium'
            ELSE 'Affordable'
        END AS price_category
    FROM products
)
SELECT
    price_category,
    COUNT(*) AS total_products
FROM product_categories
GROUP BY price_category;



-- Categorize Orders by Month

SELECT
    order_id,
    order_date,
    CASE
        WHEN MONTH(order_date) BETWEEN 1 AND 3 THEN 'Q1'
        WHEN MONTH(order_date) BETWEEN 4 AND 6 THEN 'Q2'
        WHEN MONTH(order_date) BETWEEN 7 AND 9 THEN 'Q3'
        ELSE 'Q4'
    END AS quarter
FROM orders
ORDER BY order_date;