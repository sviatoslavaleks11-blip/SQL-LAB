CREATE DATABASE IF NOT EXISTS company CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE company;
CREATE TABLE department (
 department_id INT AUTO_INCREMENT PRIMARY KEY,
 department_name VARCHAR(30) NOT NULL,
 city VARCHAR(30) NOT NULL DEFAULT 'Lviv',
 street VARCHAR(40) NOT NULL,
 building_no INT NULL
) ENGINE=InnoDB;
CREATE TABLE employee (
 employee_id INT AUTO_INCREMENT PRIMARY KEY,
 user_name VARCHAR(30) NOT NULL UNIQUE,
 first_name VARCHAR(30) NOT NULL,
 last_name VARCHAR(30) NOT NULL,
 position VARCHAR(15) NOT NULL,
 employment_date DATE NOT NULL,
 department_id INT NULL,
 manager_id INT NULL,
 rate DECIMAL(10,2) NOT NULL,
 bonus DECIMAL(10,2) NULL,
 FOREIGN KEY (department_id) REFERENCES department(department_id) ON UPDATE CASCADE ON DELETE SET NULL,
 FOREIGN KEY (manager_id) REFERENCES employee(employee_id) ON UPDATE CASCADE ON DELETE SET NULL,
 CHECK (rate >= 0), CHECK (bonus IS NULL OR bonus >= 0)
) ENGINE=InnoDB;
CREATE TABLE customer (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(30) NOT NULL,
 last_name VARCHAR(30) NOT NULL,
 gender CHAR(1) NOT NULL,
 birth_date DATE NOT NULL,
 phone_number VARCHAR(20) NOT NULL,
 email VARCHAR(50) NOT NULL UNIQUE,
 discount DECIMAL(5,2) NULL,
 CHECK (gender IN ('F','M')),
 CHECK (discount IS NULL OR discount BETWEEN 0 AND 100)
) ENGINE=InnoDB;
CREATE TABLE product (
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 product_name VARCHAR(40) NOT NULL,
 product_description VARCHAR(150) NULL,
 category VARCHAR(15) NOT NULL,
 manufacture VARCHAR(30) NOT NULL,
 product_type VARCHAR(15) NOT NULL,
 amount INT NOT NULL DEFAULT 0,
 price DECIMAL(10,2) NOT NULL,
 CHECK (amount >= 0), CHECK (price > 0)
) ENGINE=InnoDB;
CREATE TABLE orders (
 orders_id INT AUTO_INCREMENT PRIMARY KEY,
 employee_id INT NOT NULL,
 product_id INT NOT NULL,
 customer_id INT NOT NULL,
 transaction_type VARCHAR(30) NOT NULL,
 transaction_moment DATETIME NOT NULL,
 amount INT NOT NULL,
 FOREIGN KEY (employee_id) REFERENCES employee(employee_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 FOREIGN KEY (product_id) REFERENCES product(product_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CHECK (amount > 0)
) ENGINE=InnoDB;
