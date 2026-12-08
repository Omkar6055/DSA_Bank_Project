-- DSA Loan Portal: schema + sample data
-- Import:  mysql -u root -p < dsa_loan_db.sql
-- (Optional: the app also creates the tables and loads this data by itself on first run.)
CREATE DATABASE IF NOT EXISTS dsa_loan_db;
USE dsa_loan_db;

CREATE TABLE IF NOT EXISTS agent (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255), email VARCHAR(255), phone VARCHAR(255),
  username VARCHAR(255) UNIQUE, password VARCHAR(255), role VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS loan_product (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255), interest_rate DOUBLE NOT NULL, max_amount DOUBLE NOT NULL,
  commission_percent DOUBLE NOT NULL, description VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS loan_application (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  agent_id INT NOT NULL, applicant_name VARCHAR(255), applicant_phone VARCHAR(255),
  applicant_email VARCHAR(255), monthly_income DOUBLE NOT NULL,
  loan_product_id INT NOT NULL, loan_product_name VARCHAR(255),
  amount DOUBLE NOT NULL, tenure_months INT NOT NULL, emi DOUBLE NOT NULL,
  status VARCHAR(255), commission DOUBLE NOT NULL, apply_date DATE
);

INSERT IGNORE INTO agent (id, name, email, phone, username, password, role) VALUES
(1, 'Admin', 'admin@dsaloan.com', '9999999999', 'admin', 'admin123', 'ADMIN'),
(2, 'Rahul Sharma', 'rahul@dsaloan.com', '9876543210', 'agent1', 'agent123', 'AGENT');

INSERT IGNORE INTO loan_product (id, name, interest_rate, max_amount, commission_percent, description) VALUES
(1, 'Home Loan', 8.50, 10000000, 0.50, 'Buy or construct a house. Tenure up to 30 years.'),
(2, 'Personal Loan', 11.50, 2500000, 1.50, 'Quick unsecured loan for any personal need.'),
(3, 'Car Loan', 9.25, 3000000, 1.00, 'New and used car financing.'),
(4, 'Business Loan', 13.00, 5000000, 2.00, 'Working capital and expansion loans for small business.'),
(5, 'Education Loan', 9.50, 2000000, 1.00, 'Tuition and living expenses for higher studies.');

INSERT IGNORE INTO loan_application (id, agent_id, applicant_name, applicant_phone, applicant_email, monthly_income, loan_product_id, loan_product_name, amount, tenure_months, emi, status, commission, apply_date) VALUES
(1, 2, 'Amit Patil', '9822011111', 'amit@example.com', 85000, 1, 'Home Loan', 2000000, 240, 17356.00, 'APPROVED', 10000, '2026-11-02'),
(2, 2, 'Sneha Joshi', '9822022222', 'sneha@example.com', 45000, 2, 'Personal Loan', 300000, 36, 9890.00, 'PENDING', 0, '2026-11-20'),
(3, 2, 'Vikas More', '9822033333', 'vikas@example.com', 60000, 3, 'Car Loan', 800000, 60, 16706.00, 'APPROVED', 8000, '2026-11-25');
