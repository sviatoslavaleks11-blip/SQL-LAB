CREATE DATABASE IF NOT EXISTS company CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE company;

CREATE TABLE department (
  department_id INT AUTO_INCREMENT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL,
  city VARCHAR(80) NOT NULL,
  street VARCHAR(120) NOT NULL,
  building_no VARCHAR(20) NULL
);

CREATE TABLE employee (
  employee_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  position VARCHAR(80) NOT NULL,
  hire_date DATE NOT NULL,
  department_id INT NOT NULL,
  manager_id INT NULL,
  salary DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (salary >= 0),
  bonus DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (bonus >= 0),
  CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES department(department_id),
  CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES employee(employee_id)
);

CREATE TABLE customer (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  gender CHAR(1) NOT NULL CHECK (gender IN ('F','M')),
  birth_date DATE NOT NULL,
  phone_number VARCHAR(20) NOT NULL,
  email VARCHAR(254) NOT NULL UNIQUE,
  discount DECIMAL(5,2) NULL CHECK (discount IS NULL OR discount BETWEEN 0 AND 100)
);

CREATE TABLE product (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(150) NOT NULL,
  product_description TEXT,
  category VARCHAR(80) NOT NULL,
  manufacture VARCHAR(100) NOT NULL,
  product_type VARCHAR(80) NOT NULL,
  amount INT NOT NULL DEFAULT 0 CHECK (amount >= 0),
  price DECIMAL(10,2) NOT NULL CHECK (price > 0)
);

CREATE TABLE orders (
  orders_id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  product_id INT NOT NULL,
  customer_id INT NOT NULL,
  transaction_type VARCHAR(40) NOT NULL,
  transaction_moment DATETIME NOT NULL,
  amount INT NOT NULL CHECK (amount > 0),
  CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
  CONSTRAINT fk_orders_product FOREIGN KEY (product_id) REFERENCES product(product_id),
  CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);
