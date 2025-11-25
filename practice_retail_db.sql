CREATE DATABASE IF NOT EXISTS RETAIL_DB;
USE RETAIL_DB;

CREATE TABLE customer(
	
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    gender ENUM("Male", "Female", "Other"),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE brands(
	brand_id INT PRIMARY KEY AUTO_INCREMENT,
    brand_name VARCHAR(50) NOT NULL
);

CREATE TABLE products(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    brand_id INT,
	price DECIMAL(10, 2),
    stock_qty INT DEFAULT 0,
    size ENUM("S", "M", "L", "XL"),
    color VARCHAR(20) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign keys must be declared below
    CONSTRAINT fk_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id)
        ON UPDATE CASCADE ON DELETE SET NULL,

    CONSTRAINT fk_brand
        FOREIGN KEY (brand_id) REFERENCES brands(brand_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_ammount DECIMAL(10, 2),
    order_status ENUM("Pending", "Delivered", "Cancelled"),
    
    CONSTRAINT fk_customer
		FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE Order_Items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2),

    CONSTRAINT fk_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT UNIQUE,
    payment_method VARCHAR(20),
    amount DECIMAL(10,2),
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Inventory_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    change_type VARCHAR(20),
    qty_changed INT,
    date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_inventory_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Insert all tables data here
-- Customers Table Data Start Here

INSERT INTO customer (first_name, last_name, email, phone, gender)
VALUES
("Rahim", "Uddin", "rahimuddin@example.com", "01711111111", "Male"),
("Karim", "Hasan", "karimhasan@example.com", "01722222222", "Male"),
("Ayesha", "Akter", "ayeshaakter@example.com", "01733333333", "Female"),
("Sumaiya", "Islam", "sumaiyaislam@example.com", "01744444444", "Female"),
("Tuhin", "Ahmed", "tuhinahmed@example.com", "01755555555", "Male"),
("Jannat", "Ferdous", "jannatferdous@example.com", "01766666666", "Female"),
("Nayeem", "Khan", "nayeemkhan@example.com", "01777777777", "Male"),
("Sadia", "Haque", "sadiahaque@example.com", "01788888888", "Female"),
("Fahim", "Rahman", "fahimrahman@example.com", "01799999999", "Male"),
("Mim", "Sultana", "mimsultana@example.com", "01800000000", "Female");

-- Categories Table Data Start Here

INSERT INTO categories (category_name)
VALUES 
("Men Clothing"),
("Women Clothing"),
("Kids Wear"),
("Accessories"),
("Footwear");

-- Brands Table Data Start Here

INSERT INTO brands (brand_name)
VALUES
("Zara"),
("Levis"),
("Gucci"),
("Nike"),
("H&M");

-- Products Table Data Start Here

INSERT INTO products (product_name, category_id, brand_id, price, stock_qty, size, color)
VALUES
("Men T-Shirt", 1, 2, 1200.00, 50, "M", "Black"),
("Women Jacket", 2, 1, 3500.00, 20, "L", "Red"),
("Kids Hoodie", 3, 5, 1800.00, 30, "S", "Blue"),
("Leather Wallet", 4, 3, 2500.00, 100, "M", "Brown"),
("Running Shoes", 5, 4, 5500.00, 40, "XL", "White");

-- Orders Table Data Start Here

INSERT INTO orders (customer_id, total_ammount, order_status)
VALUES
(1, 3700.00, "Delivered"),
(2, 1200.00, "Pending"),
(3, 5500.00, "Delivered"),
(4, 2500.00, "Cancelled"),
(5, 1800.00, "Pending");

-- Orders_Items Table Data Start Here

INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 1200.00),
(1, 2, 1, 2500.00),
(2, 1, 1, 1200.00),
(3, 5, 1, 5500.00),
(5, 3, 1, 1800.00);

-- Payments Table Data Start Here

INSERT INTO payments (order_id, payment_method, amount)
VALUES
(1, "Card", 3700.00),
(3, "Bkash", 5500.00);

-- Inventory Table Data Start Here

INSERT INTO inventory_log (product_id, change_type, qty_changed)
VALUES
(1, "Added", 50),
(2, "Added", 20),
(3, "Added", 30),
(4, "Added", 100),
(5, "Added", 40),
(1, "Sold", 2),
(3, "Sold", 1),
(5, "Sold", 1);

-- Database has been created successfully!
