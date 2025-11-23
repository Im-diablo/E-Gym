-- E-Gym Database Schema
-- MySQL Database Setup Script

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS egym;
USE egym;

-- Drop existing tables if they exist (for clean setup)
DROP TABLE IF EXISTS members;

-- Create members table
CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    dob DATE,
    gender VARCHAR(10),
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'member',
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample data for testing
INSERT INTO members (name, email, phone, dob, gender, password, role) VALUES
('John Doe', 'john@example.com', '1234567890', '1990-01-15', 'male', 'password123', 'member'),
('Jane Smith', 'jane@example.com', '0987654321', '1992-05-20', 'female', 'password123', 'member'),
('Mike Johnson', 'mike@example.com', '5551234567', '1985-08-10', 'male', 'trainer123', 'trainer');

-- Display created tables
SHOW TABLES;

-- Display members table structure
DESCRIBE members;

-- Display sample data
SELECT * FROM members;
