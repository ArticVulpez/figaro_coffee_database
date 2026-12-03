-- Figaro Coffee Company - Quezon City Branch Database
-- CS105 Information Management Final Project
-- MySQL / MariaDB compatible

CREATE DATABASE IF NOT EXISTS figaro_coffee_db;
USE figaro_coffee_db;

CREATE TABLE IF NOT EXISTS branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL DEFAULT 'Quezon City',
    contact_number VARCHAR(30),
    opening_date DATE,
    status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    contact_number VARCHAR(30),
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL,
    status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_employees_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    contact_number VARCHAR(30),
    email VARCHAR(100) UNIQUE,
    date_registered DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    unit_price DECIMAL(10,2) NOT NULL,
    stock_unit VARCHAR(30) NOT NULL DEFAULT 'piece',
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_products_price CHECK (unit_price >= 0)
);

CREATE TABLE IF NOT EXISTS suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    contact_number VARCHAR(30),
    email VARCHAR(100),
    address VARCHAR(255),
    status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_on_hand DECIMAL(10,2) NOT NULL DEFAULT 0,
    reorder_level DECIMAL(10,2) NOT NULL DEFAULT 0,
    last_restocked DATE,
    CONSTRAINT uq_inventory_branch_product UNIQUE (branch_id, product_id),
    CONSTRAINT chk_inventory_quantity CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_inventory_reorder CHECK (reorder_level >= 0),
    CONSTRAINT fk_inventory_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_inventory_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_id INT NOT NULL,
    customer_id INT NULL,
    employee_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_type ENUM('Dine-in', 'Takeout', 'Delivery') NOT NULL DEFAULT 'Dine-in',
    payment_method ENUM('Cash', 'Card', 'E-wallet') NOT NULL,
    order_status ENUM('Pending', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Completed',
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_orders_total CHECK (total_amount >= 0),
    CONSTRAINT fk_orders_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT fk_orders_employee
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS order_details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_order_details_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_details_price CHECK (unit_price >= 0),
    CONSTRAINT chk_order_details_subtotal CHECK (subtotal >= 0),
    CONSTRAINT fk_order_details_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_order_details_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Sample branches based on Figaro Coffee locations listed in Quezon City.
INSERT INTO branches (branch_name, location, contact_number, opening_date) VALUES
('Figaro Coffee - TriNoma', 'Level 2, TriNoma Mall, North Avenue', '02-8123-1001', '2020-01-15'),
('Figaro Coffee - WalterMart North EDSA', '2/F WalterMart North EDSA, Veterans Village', '02-8123-1002', '2020-03-10'),
('Figaro Coffee - Sun Residence', '2/F Sun Residence Mall, Mayon Street', '02-8123-1003', '2021-06-20'),
('Figaro Coffee - Scout Magbanua', 'Scout Magbanua, Quezon City', '02-8123-1004', '2022-02-05'),
('Figaro Coffee - Philippine Heart Center', 'Medical Arts Building, East Avenue', '02-8123-1005', '2022-09-12');

INSERT INTO employees (branch_id, first_name, last_name, position, contact_number, email, hire_date) VALUES
(1, 'Mia', 'Santos', 'Branch Manager', '09171234501', 'mia.santos@figaro.example', '2022-01-10'),
(1, 'Juan', 'Dela Cruz', 'Cashier', '09171234502', 'juan.delacruz@figaro.example', '2023-05-15'),
(2, 'Angela', 'Reyes', 'Branch Manager', '09171234503', 'angela.reyes@figaro.example', '2021-08-01'),
(3, 'Carlo', 'Garcia', 'Barista', '09171234504', 'carlo.garcia@figaro.example', '2024-02-12'),
(4, 'Leah', 'Mendoza', 'Cashier', '09171234505', 'leah.mendoza@figaro.example', '2023-11-06');

INSERT INTO customers (first_name, last_name, contact_number, email) VALUES
('Josh', 'Tayo', '09170000001', 'josh.tayo@example.com'),
('Andrea', 'Cruz', '09170000002', 'andrea.cruz@example.com'),
('Mark', 'Lim', '09170000003', 'mark.lim@example.com');

INSERT INTO products (product_name, category, description, unit_price, stock_unit) VALUES
('House Brewed Coffee', 'Coffee', 'Figaro signature brewed coffee', 145.00, 'cup'),
('Caffe Latte', 'Coffee', 'Espresso with steamed milk', 175.00, 'cup'),
('Iced Caramel Macchiato', 'Coffee', 'Iced espresso beverage with caramel', 195.00, 'cup'),
('Barako Coffee', 'Coffee', 'Philippine Barako coffee', 160.00, 'cup'),
('Chocolate Cake Slice', 'Pastry', 'Single slice of chocolate cake', 185.00, 'slice'),
('Blueberry Cheesecake Slice', 'Pastry', 'Single slice of blueberry cheesecake', 205.00, 'slice'),
('Chicken Sandwich', 'Food', 'Prepared chicken sandwich', 220.00, 'piece');

INSERT INTO suppliers (supplier_name, contact_person, contact_number, email, address) VALUES
('Philippine Coffee Beans Supply', 'Ramon Bautista', '09180000001', 'sales@coffee-supply.example', 'Batangas, Philippines'),
('Metro Food Ingredients', 'Elaine Flores', '09180000002', 'orders@metro-food.example', 'Quezon City, Philippines'),
('Fresh Pastry Distributors', 'Nina Tan', '09180000003', 'sales@fresh-pastry.example', 'Pasig City, Philippines');

INSERT INTO inventory (branch_id, product_id, quantity_on_hand, reorder_level, last_restocked) VALUES
(1, 1, 80, 20, '2026-11-28'),
(1, 2, 65, 15, '2026-11-28'),
(1, 5, 18, 5, '2026-11-29'),
(2, 1, 70, 20, '2026-11-28'),
(2, 4, 45, 15, '2026-11-28'),
(3, 2, 55, 15, '2026-11-27'),
(3, 6, 12, 5, '2026-11-29'),
(4, 3, 50, 15, '2026-11-27'),
(5, 7, 25, 8, '2026-11-26');

INSERT INTO orders (branch_id, customer_id, employee_id, order_date, order_type, payment_method, total_amount) VALUES
(1, 1, 2, '2026-12-01 09:15:00', 'Takeout', 'E-wallet', 320.00),
(2, 2, 3, '2026-12-01 10:30:00', 'Dine-in', 'Cash', 330.00),
(3, NULL, 4, '2026-12-01 14:20:00', 'Takeout', 'Card', 195.00);

INSERT INTO order_details (order_id, product_id, quantity, unit_price, subtotal) VALUES
(1, 1, 1, 145.00, 145.00),
(1, 5, 1, 185.00, 185.00),
(2, 2, 1, 175.00, 175.00),
(2, 6, 1, 205.00, 205.00),
(3, 3, 1, 195.00, 195.00);

-- CRUD demonstration queries
-- CREATE
-- INSERT INTO products (product_name, category, unit_price, stock_unit)
-- VALUES ('Iced Matcha Latte', 'Non-Coffee', 190.00, 'cup');

-- READ
SELECT p.product_id, p.product_name, p.category, p.unit_price
FROM products AS p
WHERE p.is_available = TRUE
ORDER BY p.category, p.product_name;

-- UPDATE
-- UPDATE products SET unit_price = 200.00 WHERE product_id = 3;

-- DELETE (use only for a test record)
-- DELETE FROM products WHERE product_id = 8;

-- Useful report: inventory items at or below reorder level
SELECT b.branch_name, p.product_name, i.quantity_on_hand, i.reorder_level
FROM inventory AS i
JOIN branches AS b ON i.branch_id = b.branch_id
JOIN products AS p ON i.product_id = p.product_id
WHERE i.quantity_on_hand <= i.reorder_level
ORDER BY b.branch_name, p.product_name;

-- Useful report: sales total by branch
SELECT b.branch_name, COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_sales
FROM branches AS b
LEFT JOIN orders AS o ON b.branch_id = o.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_sales DESC;
