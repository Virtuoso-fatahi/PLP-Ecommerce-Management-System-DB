-- Ecommerce Store
-- Create the E-commerce database
CREATE DATABASE IF NOT EXISTS ecommerce_store;
USE ecommerce_store;

-- Useers Tables
CREATE TABLE Users(
user_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
password_hash VARCHAR(255) NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- CATEGORIES Table
CREATE TABLE Categories (
category_id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(100) NOT NULL UNIQUE
);

-- PRODUCTS Table
CREATE TABLE Products (
product_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
product_name VARCHAR(100) NOT NULL,
description TEXT,
price DECIMAL(10, 2) NOT NULL CHECK (price > 0),
stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
category_id INT,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- ORDERS Table
CREATE TABLE Orders (
order_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
user_id INT NOT NULL,
order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
status ENUM('pending', 'shipped', 'delivered', 'cancelled') NOT NULL,
FOREIGN KEY (user_id) REFERENCES Users(user_id)
); 

-- ORDER_ITEMS Table (Many-to-Many: Orders ↔ Products)
CREATE TABLE OrderItems (
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
price_at_purchase DECIMAL(10, 2) NOT NULL CHECK(price_at_purchase >= 0),
FOREIGN KEY (order_id) REFERENCES Orders(order_id),
FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- PAYMENTS Table 
CREATE TABLE Payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL UNIQUE,
amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
payment_method ENUM('credit_card', 'palpal', 'bank_transfer'),
payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
