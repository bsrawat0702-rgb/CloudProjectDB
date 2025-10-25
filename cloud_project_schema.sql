-- Create Database
CREATE DATABASE cloud_project;
USE cloud_project;

-- =========================
-- 1️⃣ USERS TABLE
-- =========================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample users
INSERT INTO users (username, email) VALUES
('dev_rahul', 'rahul@clouddev.com'),
('dev_bhawani', 'bhawani@clouddev.com');

-- =========================
-- 2️⃣ CLIENTS TABLE
-- =========================
CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

-- Sample clients
INSERT INTO clients (name, email, phone, user_id) VALUES
('Alpha Corp', 'alpha@corp.com', '9876543210', 1),
('Beta Solutions', 'beta@solutions.com', '9123456780', 2);

-- =========================
-- 3️⃣ INVOICES TABLE
-- =========================
CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    user_id INT NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    status ENUM('Pending', 'Paid', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Sample invoices
INSERT INTO invoices (client_id, user_id, invoice_date, due_date, total_amount, status) VALUES
(1, 1, '2025-10-01', '2025-10-15', 1500.00, 'Pending'),
(2, 2, '2025-10-05', '2025-10-20', 2500.00, 'Paid');

-- =========================
-- 4️⃣ PAYMENTS TABLE
-- =========================
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_method ENUM('Cash', 'Card', 'UPI', 'Bank Transfer') NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL CHECK (amount_paid > 0),
    FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id) ON DELETE CASCADE
);

-- Sample payments
INSERT INTO payments (invoice_id, payment_date, payment_method, amount_paid) VALUES
(1, '2025-10-10', 'UPI', 1500.00),
(2, '2025-10-15', 'Card', 2500.00);
