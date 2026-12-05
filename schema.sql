
CREATE DATABASE IF NOT EXISTS ndagani_pos;

USE ndagani_pos;

-- Remove existing tables before recreating them
DROP TABLE IF EXISTS sale_items;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;


-- 1. USERS TABLE
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('CASHIER', 'SUPERVISOR', 'ADMIN') NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);


-- 2. PRODUCTS TABLE
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    description VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);


-- 3. SALES TABLE
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    sale_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method ENUM('CASH', 'MPESA') NOT NULL,
    mpesa_code VARCHAR(10),
    total DECIMAL(10,2) NOT NULL,
    status ENUM('COMPLETED', 'CANCELLED')
        NOT NULL DEFAULT 'COMPLETED',

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- 4. SALE ITEMS TABLE
CREATE TABLE sale_items (
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    line_total DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (sale_id, product_id),

    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 5. SAMPLE PRODUCTS (15 PRODUCTS)

INSERT INTO products
(name, category, unit_price, stock, reorder_level, description)
VALUES
('Dairy Meal 50kg', 'Animal Feeds', 3200.00, 30, 5, 'Dairy cattle feed'),
('Layers Mash 50kg', 'Animal Feeds', 3500.00, 25, 5, 'Poultry layers feed'),
('Chick Mash 50kg', 'Animal Feeds', 3800.00, 20, 5, 'Feed for young chicks'),
('Pig Finisher 50kg', 'Animal Feeds', 2900.00, 15, 5, 'Pig finishing feed'),

('Dudu Dust 100g', 'Pesticides', 250.00, 50, 10, 'Insect control powder'),
('Actellic 500ml', 'Pesticides', 650.00, 30, 5, 'Stored grain insecticide'),
('Lambda Cyhalothrin 1L', 'Pesticides', 1200.00, 20, 5, 'Crop pest control'),
('Imidacloprid 100ml', 'Pesticides', 450.00, 25, 5, 'Systemic insecticide'),

('DAP Fertilizer 50kg', 'Fertilizers', 6500.00, 20, 5, 'Planting fertilizer'),
('CAN Fertilizer 50kg', 'Fertilizers', 4200.00, 25, 5, 'Top dressing fertilizer'),
('NPK Fertilizer 50kg', 'Fertilizers', 5800.00, 15, 5, 'Compound fertilizer'),
('Urea Fertilizer 50kg', 'Fertilizers', 5000.00, 18, 5, 'Nitrogen fertilizer'),

('Albendazole 1L', 'Veterinary Medicines', 1800.00, 15, 5, 'Animal dewormer'),
('Multivitamin 500ml', 'Veterinary Medicines', 750.00, 25, 5, 'Animal vitamin supplement'),
('Oxytetracycline 100ml', 'Veterinary Medicines', 550.00, 20, 5, 'Veterinary antibiotic');


-- 6. SYSTEM USERS (3 ROLES)

INSERT INTO users
(username, full_name, password_hash, role)
VALUES
('cashier', 'monicah karega',
 '$2a$12$P5jbreXi/QUclKWIi.INoOFeuQvTWHV49MBFibh4/pl.eB1U/p1Ju',
 'CASHIER'),

('supervisor', 'denis kamanu',
 '$2a$12$I7bIQY4rkCTtLhljXeXcoOVFW3WPH10OA6YpzI/xPDgNI/oWUzpu6',
 'SUPERVISOR'),

('admin', 'System Administrator',
 '$2a$12$PMFI9qkF80GxwAYp/QS3m.Gd.BjYRWRL81Pk5P.mGueB.NF.yFhiu',
 'ADMIN');
