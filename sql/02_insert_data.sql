USE ecommerce_analysis;

INSERT INTO customers (name, city, email) VALUES
('Aarav Patel', 'Surat', 'aarav@gmail.com'),
('Priya Shah', 'Ahmedabad', 'priya@gmail.com'),
('Rahul Mehta', 'Vadodara', 'rahul@gmail.com'),
('Neha Desai', 'Surat', 'neha@gmail.com'),
('Karan Joshi', 'Rajkot', 'karan@gmail.com'),
('Riya Patel', 'Ahmedabad', 'riya@gmail.com'),
('Dev Shah', 'Mumbai', 'dev@gmail.com'),
('Ananya Mehta', 'Surat', 'ananya@gmail.com'),
('Yash Desai', 'Pune', 'yash@gmail.com'),
('Mira Joshi', 'Vadodara', 'mira@gmail.com');

-- Insert products
INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 55000),
('Smartphone', 'Electronics', 25000),
('Headphones', 'Electronics', 2000),
('Office Chair', 'Furniture', 7500),
('Study Table', 'Furniture', 6000),
('T-Shirt', 'Clothing', 800),
('Jeans', 'Clothing', 1500),
('Running Shoes', 'Footwear', 3000),
('Backpack', 'Accessories', 1200),
('Smart Watch', 'Electronics', 4500);


-- Insert orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2026-01-05'),
(2, '2026-01-10'),
(3, '2026-01-15'),
(4, '2026-02-02'),
(5, '2026-02-08'),
(1, '2026-02-15'),
(6, '2026-03-01'),
(7, '2026-03-12'),
(8, '2026-03-20'),
(9, '2026-04-05'),
(10, '2026-04-15'),
(2, '2026-04-22'),
(3, '2026-05-03'),
(5, '2026-05-12'),
(7, '2026-05-25'),
(4, '2026-06-05'),
(6, '2026-06-18'),
(8, '2026-07-02'),
(9, '2026-07-15'),
(10, '2026-07-28');


-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(2, 9, 1),
(3, 4, 1),
(3, 6, 3),
(4, 5, 1),
(4, 8, 1),
(5, 7, 2),
(5, 10, 1),
(6, 2, 1),
(6, 3, 1),
(7, 1, 1),
(7, 9, 2),
(8, 8, 1),
(8, 6, 2),
(9, 4, 1),
(9, 10, 1),
(10, 2, 2),
(10, 5, 1),
(11, 3, 2),
(11, 7, 1),
(12, 1, 1),
(12, 8, 1),
(13, 6, 3),
(13, 9, 1),
(14, 5, 1),
(14, 10, 2),
(15, 2, 1),
(15, 4, 1),
(16, 7, 2),
(16, 3, 1),
(17, 1, 1),
(17, 6, 2),
(18, 8, 1),
(18, 9, 2),
(19, 4, 1),
(19, 10, 1),
(20, 2, 1),
(20, 5, 2);