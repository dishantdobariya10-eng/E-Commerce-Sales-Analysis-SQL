-- Customer revenue using CTE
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
SELECT *
FROM customer_revenue
WHERE total_spending > 50000;



-- Find the Top 3 Customers by Revenue
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.name,
        SUM(p.price * oi.quantity) AS total_revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY c.customer_id, c.name
)
SELECT *
FROM customer_revenue
ORDER BY total_revenue DESC
LIMIT 3;



-- Multiple CTEs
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
),
average_revenue AS (
    SELECT AVG(total_spending) AS avg_spending
    FROM customer_revenue
)
SELECT *
FROM customer_revenue
WHERE total_spending > (
    SELECT avg_spending FROM average_revenue
);