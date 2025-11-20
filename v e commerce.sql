CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);
 CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(150),
    address TEXT
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT NOW(),
    total_amount DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(150),
    role VARCHAR(100) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP DEFAULT NOW()
);
CREATE TABLE deliveries (
    delivery_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    delivery_method VARCHAR(50) NOT NULL,
    delivery_status VARCHAR(50) DEFAULT 'pending',
    delivery_date TIMESTAMP
);
CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    change_type VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    change_date TIMESTAMP DEFAULT NOW(),
    notes TEXT
);
INSERT INTO categories (category_name) VALUES
('Feminine Hygiene'),
('Body Care'),
('Waxing & Hair Removal'),
('Wellness'),
('Fragrances');
INSERT INTO products (product_name, category_id, description, price, stock_quantity) VALUES
('Boric Acid Suppositories', 1, 'Feminine hygiene product for balancing pH', 900, 50),
('Vulva Wash 250ml', 1, 'Gentle feminine wash for daily care', 650, 40),
('Body Scrub 500g', 2, 'Exfoliating body scrub for smooth skin', 1200, 30),
('Body Lotion 400ml', 2, 'Moisturizing lotion for all skin types', 850, 45),
('Sugar Wax 500g', 3, 'Organic sugar wax for hair removal', 700, 60),
('Waxing Strips Pack', 3, 'Non-woven waxing strips 100pcs', 300, 100),
('Waxing Spatulas 50pcs', 3, 'Wooden spatulas for waxing', 250, 80),
('Detox Herbal Tea', 4, 'Herbal detox tea blend', 550, 25),
('Multivitamin Supplement', 4, 'Daily immune support supplement', 1100, 20),
('Body Mist – Vanilla', 5, 'Long-lasting body fragrance mist', 900, 35);
INSERT INTO customers (full_name, phone_number, email, address) VALUES
('Mary Wanjiku', '0712345678', 'mary@example.com', 'Nairobi, CBD'),
('Cynthia Achieng', '0798765432', 'cynthia@example.com', 'Kisumu City'),
('Linda Mwangi', '0745123456', NULL, 'Thika Road'),
('Julie Atieno', '0700112233', 'julie@example.com', 'Mombasa'),
('Faith Njeri', '0788991122', '', 'Ruiru, Kiambu');
INSERT INTO orders (customer_id, total_amount, status)
VALUES (1, 0, 'pending')
RETURNING order_id;
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 900),
(1, 2, 1, 650);
UPDATE orders
SET total_amount = 1550
WHERE order_id = 1;
INSERT INTO payments (order_id, amount, payment_method)
VALUES (1, 1550, 'M-PESA');
INSERT INTO deliveries (order_id, delivery_method, delivery_status, delivery_date)
VALUES (1, 'Pickup', 'delivered', NOW());
INSERT INTO inventory_logs (product_id, change_type, quantity, notes)
VALUES
(1, 'sale', -1, 'Sold to customer in order 1'),
(2, 'sale', -1, 'Sold to customer in order 1');
UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id IN (1, 2);
SELECT * FROM products;
SELECT * FROM payments WHERE order_id = 1;
SELECT * FROM inventory_logs;
SELECT * FROM customers;
SELECT * FROM order_items WHERE order_id = 1;
