-- Window Function 1: Rank Customers by Total Revenue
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
SELECT
    name,
    total_revenue,
    DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
FROM customer_revenue;


-- Window Function 2: Assign Unique Row Numbers to Customers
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
SELECT
    name,
    total_revenue,
    ROW_NUMBER() OVER (ORDER BY total_revenue DESC) AS row_num
FROM customer_revenue;


-- Window Function 3: Rank Customers Within Each City
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.name,
        c.city,
        SUM(p.price * oi.quantity) AS total_revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY c.customer_id, c.name, c.city
)
SELECT
    name,
    city,
    total_revenue,
    DENSE_RANK() OVER (
        PARTITION BY city
        ORDER BY total_revenue DESC
    ) AS city_rank
FROM customer_revenue;


-- Window Function 4: Compare Monthly Revenue With Previous Month

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(p.price * oi.quantity) AS total_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY month) AS previous_month_revenue
FROM monthly_revenue;


-- Window Function 5: Compare Monthly Revenue With Next Month
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(p.price * oi.quantity) AS total_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    total_revenue,
    LEAD(total_revenue) OVER (ORDER BY month) AS next_month_revenue
FROM monthly_revenue;