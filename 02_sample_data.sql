-- Fictional sample records

INSERT INTO customers (customer_id, full_name, email, city, signup_date) VALUES
(1, 'Aarav Sharma', 'aarav@example.com', 'Bengaluru', '2024-01-10'),
(2, 'Diya Nair', 'diya@example.com', 'Chennai', '2024-02-14'),
(3, 'Rohan Mehta', 'rohan@example.com', 'Mumbai', '2024-03-02'),
(4, 'Ananya Rao', 'ananya@example.com', 'Bengaluru', '2024-03-19'),
(5, 'Kabir Das', 'kabir@example.com', 'Hyderabad', '2024-04-05'),
(6, 'Meera Iyer', 'meera@example.com', 'Chennai', '2024-04-22'),
(7, 'Ishaan Gupta', 'ishaan@example.com', 'Delhi', '2024-05-11'),
(8, 'Sara Khan', 'sara@example.com', 'Mumbai', '2024-06-01');

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'), (2, 'Home & Kitchen'), (3, 'Books'), (4, 'Accessories');

INSERT INTO products (product_id, product_name, category_id, unit_price, stock_quantity) VALUES
(1, 'Wireless Mouse', 1, 799.00, 45),
(2, 'Bluetooth Speaker', 1, 2499.00, 12),
(3, 'Desk Lamp', 2, 1199.00, 8),
(4, 'Coffee Maker', 2, 3499.00, 5),
(5, 'SQL Fundamentals', 3, 599.00, 30),
(6, 'Python for Beginners', 3, 699.00, 22),
(7, 'Laptop Sleeve', 4, 899.00, 7),
(8, 'USB-C Hub', 1, 1899.00, 3),
(9, 'Water Bottle', 4, 399.00, 60);

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(1, 1, '2024-07-01', 'Delivered'),
(2, 2, '2024-07-03', 'Delivered'),
(3, 3, '2024-07-05', 'Shipped'),
(4, 1, '2024-07-12', 'Delivered'),
(5, 4, '2024-07-15', 'Delivered'),
(6, 5, '2024-08-02', 'Cancelled'),
(7, 6, '2024-08-04', 'Delivered'),
(8, 2, '2024-08-11', 'Delivered'),
(9, 7, '2024-08-18', 'Placed'),
(10, 8, '2024-09-01', 'Delivered'),
(11, 3, '2024-09-09', 'Delivered'),
(12, 4, '2024-09-16', 'Shipped'),
(13, 1, '2024-09-20', 'Delivered'),
(14, 6, '2024-09-25', 'Delivered');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 2, 799.00), (2, 1, 5, 1, 599.00),
(3, 2, 2, 1, 2499.00), (4, 2, 9, 2, 399.00),
(5, 3, 8, 1, 1899.00), (6, 3, 6, 1, 699.00),
(7, 4, 4, 1, 3499.00), (8, 4, 3, 1, 1199.00),
(9, 5, 7, 2, 899.00), (10, 5, 5, 1, 599.00),
(11, 6, 2, 1, 2499.00),
(12, 7, 6, 2, 699.00), (13, 7, 9, 1, 399.00),
(14, 8, 1, 1, 799.00), (15, 8, 3, 1, 1199.00),
(16, 9, 8, 1, 1899.00),
(17, 10, 4, 1, 3499.00), (18, 10, 7, 1, 899.00),
(19, 11, 2, 2, 2499.00), (20, 11, 5, 1, 599.00),
(21, 12, 3, 2, 1199.00),
(22, 13, 1, 1, 799.00), (23, 13, 6, 1, 699.00),
(24, 14, 9, 3, 399.00), (25, 14, 5, 1, 599.00);

-- Keep identity sequences in sync after explicit IDs.
SELECT setval(pg_get_serial_sequence('customers', 'customer_id'), (SELECT MAX(customer_id) FROM customers));
SELECT setval(pg_get_serial_sequence('categories', 'category_id'), (SELECT MAX(category_id) FROM categories));
SELECT setval(pg_get_serial_sequence('products', 'product_id'), (SELECT MAX(product_id) FROM products));
SELECT setval(pg_get_serial_sequence('orders', 'order_id'), (SELECT MAX(order_id) FROM orders));
SELECT setval(pg_get_serial_sequence('order_items', 'order_item_id'), (SELECT MAX(order_item_id) FROM order_items));
