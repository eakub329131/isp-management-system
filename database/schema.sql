-- ISP Management System Database Schema

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS isp_management;
USE isp_management;

-- Users table (for admin, staff, and customers)
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(100) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  full_name VARCHAR(150),
  phone VARCHAR(20),
  role ENUM('admin', 'staff', 'customer') DEFAULT 'customer',
  status ENUM('active', 'inactive', 'suspended') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_email (email),
  INDEX idx_role (role),
  INDEX idx_status (status)
);

-- Customers table
CREATE TABLE customers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL UNIQUE,
  customer_id VARCHAR(50) UNIQUE NOT NULL,
  company_name VARCHAR(150),
  address VARCHAR(255),
  city VARCHAR(100),
  state VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  billing_address VARCHAR(255),
  service_start_date DATE,
  service_end_date DATE,
  service_status ENUM('active', 'inactive', 'suspended', 'terminated') DEFAULT 'active',
  plan_id INT,
  monthly_fee DECIMAL(10, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (plan_id) REFERENCES plans(id),
  INDEX idx_customer_id (customer_id),
  INDEX idx_status (service_status)
);

-- Service Plans table
CREATE TABLE plans (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  speed_mbps INT,
  data_limit_gb INT,
  monthly_price DECIMAL(10, 2) NOT NULL,
  setup_fee DECIMAL(10, 2) DEFAULT 0,
  features JSON,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_active (is_active)
);

-- Billing table
CREATE TABLE billing (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  invoice_number VARCHAR(50) UNIQUE NOT NULL,
  billing_period_start DATE NOT NULL,
  billing_period_end DATE NOT NULL,
  amount DECIMAL(10, 2) NOT NULL,
  tax DECIMAL(10, 2) DEFAULT 0,
  total_amount DECIMAL(10, 2) NOT NULL,
  status ENUM('pending', 'paid', 'overdue', 'cancelled') DEFAULT 'pending',
  due_date DATE NOT NULL,
  paid_date DATE,
  payment_method VARCHAR(50),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
  INDEX idx_customer_id (customer_id),
  INDEX idx_status (status),
  INDEX idx_invoice_number (invoice_number)
);

-- Payments table
CREATE TABLE payments (
  id INT PRIMARY KEY AUTO_INCREMENT,
  billing_id INT NOT NULL,
  customer_id INT NOT NULL,
  amount DECIMAL(10, 2) NOT NULL,
  payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  payment_method ENUM('credit_card', 'debit_card', 'bank_transfer', 'cash', 'check') NOT NULL,
  transaction_id VARCHAR(100),
  status ENUM('successful', 'failed', 'pending') DEFAULT 'successful',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (billing_id) REFERENCES billing(id),
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  INDEX idx_customer_id (customer_id),
  INDEX idx_billing_id (billing_id),
  INDEX idx_status (status)
);

-- Staff table
CREATE TABLE staff (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL UNIQUE,
  employee_id VARCHAR(50) UNIQUE NOT NULL,
  department VARCHAR(100),
  position VARCHAR(100),
  salary DECIMAL(12, 2),
  hire_date DATE,
  manager_id INT,
  permissions JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (manager_id) REFERENCES staff(id),
  INDEX idx_employee_id (employee_id),
  INDEX idx_department (department)
);

-- Service Usage table
CREATE TABLE service_usage (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  usage_date DATE NOT NULL,
  data_used_gb DECIMAL(10, 2),
  upload_mbps DECIMAL(10, 2),
  download_mbps DECIMAL(10, 2),
  uptime_percentage DECIMAL(5, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
  INDEX idx_customer_id (customer_id),
  INDEX idx_usage_date (usage_date),
  UNIQUE KEY unique_customer_date (customer_id, usage_date)
);

-- Notifications table
CREATE TABLE notifications (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  customer_id INT,
  type ENUM('email', 'sms', 'in_app') NOT NULL,
  subject VARCHAR(255),
  message TEXT NOT NULL,
  recipient VARCHAR(100),
  status ENUM('pending', 'sent', 'failed') DEFAULT 'pending',
  sent_at TIMESTAMP NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL,
  INDEX idx_status (status),
  INDEX idx_type (type),
  INDEX idx_created_at (created_at)
);

-- Tickets/Support table
CREATE TABLE support_tickets (
  id INT PRIMARY KEY AUTO_INCREMENT,
  ticket_number VARCHAR(50) UNIQUE NOT NULL,
  customer_id INT NOT NULL,
  assigned_to INT,
  subject VARCHAR(255) NOT NULL,
  description TEXT,
  priority ENUM('low', 'medium', 'high', 'urgent') DEFAULT 'medium',
  status ENUM('open', 'in_progress', 'resolved', 'closed') DEFAULT 'open',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  resolved_at TIMESTAMP NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
  FOREIGN KEY (assigned_to) REFERENCES staff(id),
  INDEX idx_customer_id (customer_id),
  INDEX idx_status (status),
  INDEX idx_priority (priority)
);

-- Activity Log table
CREATE TABLE activity_logs (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  action VARCHAR(255) NOT NULL,
  details TEXT,
  ip_address VARCHAR(45),
  user_agent VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_user_id (user_id),
  INDEX idx_created_at (created_at)
);

-- Create default admin user
INSERT INTO users (username, email, password, full_name, role, status)
VALUES ('admin', 'admin@isp.com', '$2a$10$lXF/9ZE5mlpLZfqS7HLO9e1ZXqJKrKJdJ6JYnKZxJHVRbJjqf7PG2', 'System Administrator', 'admin', 'active');

-- Create sample service plans
INSERT INTO plans (name, description, speed_mbps, data_limit_gb, monthly_price, setup_fee, features) VALUES
('Basic Plan', 'Entry level internet service', 10, 50, 500, 1000, '["24/7 Support", "Unlimited Downloads"]'),
('Standard Plan', 'Standard internet service', 25, 100, 800, 1500, '["24/7 Support", "Unlimited Downloads", "Email Support"]'),
('Premium Plan', 'Premium internet service', 50, 200, 1200, 2000, '["24/7 Support", "Unlimited Downloads", "Priority Support", "Free Installation"]'),
('Enterprise Plan', 'Enterprise level service', 100, 500, 2500, 3000, '["24/7 Support", "Unlimited Downloads", "Dedicated Support", "SLA Guarantee"]');

-- Create indexes for better performance
CREATE INDEX idx_customer_created ON customers(created_at);
CREATE INDEX idx_billing_created ON billing(created_at);
CREATE INDEX idx_payment_created ON payments(created_at);
CREATE INDEX idx_usage_created ON service_usage(created_at);
