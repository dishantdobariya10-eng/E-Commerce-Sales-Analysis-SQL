USE ecommerce_analysis;

-- Products priced above average
SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- Customers who have placed orders
SELECT name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);



-- Customers who placed more than one order
SELECT c.name
FROM customers c
WHERE (
    SELECT COUNT(*)
    FROM orders o
    WHERE o.customer_id = c.customer_id
) > 1;



-- Products priced above their category average
SELECT p1.product_name, p1.category, p1.price
FROM products p1
WHERE p1.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p1.category
);