# figaro_coffee_database
Figaro Coffee is a Filipino coffee shop company with several branches in Quezon City. This project models the daily operations of selected Figaro Coffee branches, including employee assignments, customer orders, product management, supplier records, and inventory monitoring.

The database is designed for the CS105 Information Management final project and demonstrates relational database design, primary and foreign keys, normalization, role-based access, and basic CRUD operations.
Created by
- [Tayo, Josh Christian]
- [Cornel, Kyle Louis]
- [Floralde, Joaquin Jacobo]

# Business scope

This database focuses on selected Figaro Coffee locations in Quezon City, including:
- TriNoma
- WalterMart North EDSA
- Sun Residence
- Scout Magbanua
- Philippine Heart Center

The database is a proposed academic model and is not an official internal database of Figaro Coffee Company.

# Setup process

1. Open XAMPP. Download and install it first if it is not already installed.
2. Start Apache and MySQL in the XAMPP Control Panel.
3. Open http://localhost/phpmyadmin in a browser.
4. Select the Import tab.
5. Choose the figaro_coffee_database.sql file.
6. Click Go to import the file.
7. The script will automatically create and select the database named figaro_coffee_db.
8. Open figaro_coffee_db in the left sidebar to view the tables and sample records.

If you prefer to create the database manually, create a database named figaro_coffee_db first, open it, and then import the SQL file.

# Database contents

The SQL file includes:

- Eight relational tables
- Primary and foreign key constraints
- Sample Quezon City branch records
- Sample employees, customers, products, suppliers, inventory, and orders
- Inventory reorder-level report
- Sales summary by branch
- Basic Create, Read, Update, and Delete examples

# Tables

- Branches (branch_id INT PK; branch_name VARCHAR(100); location VARCHAR(255); city VARCHAR(100); contact_number VARCHAR(30); opening_date DATE; status ENUM)
- Employees (employee_id INT PK; branch_id INT FK → Branches.branch_id; first_name VARCHAR(50); last_name VARCHAR(50); position VARCHAR(50); contact_number VARCHAR(30); email VARCHAR(100); hire_date DATE; status ENUM)
- Customers (customer_id INT PK; first_name VARCHAR(50); last_name VARCHAR(50); contact_number VARCHAR(30); email VARCHAR(100); date_registered DATETIME)
- Products (product_id INT PK; product_name VARCHAR(100); category VARCHAR(50); description VARCHAR(255); unit_price DECIMAL(10,2); stock_unit VARCHAR(30); is_available BOOLEAN)
- Suppliers (supplier_id INT PK; supplier_name VARCHAR(150); contact_person VARCHAR(100); contact_number VARCHAR(30); email VARCHAR(100); address VARCHAR(255); status ENUM)
- Inventory (inventory_id INT PK; branch_id INT FK → Branches.branch_id; product_id INT FK → Products.product_id; quantity_on_hand DECIMAL(10,2); reorder_level DECIMAL(10,2); last_restocked DATE)
- Orders (order_id INT PK; branch_id INT FK → Branches.branch_id; customer_id INT FK → Customers.customer_id optional; employee_id INT FK → Employees.employee_id; order_date DATETIME; order_type ENUM; payment_method ENUM; order_status ENUM; total_amount DECIMAL(10,2))
- OrderDetails (order_detail_id INT PK; order_id INT FK → Orders.order_id; product_id INT FK → Products.product_id; quantity INT; unit_price DECIMAL(10,2); subtotal DECIMAL(10,2))
