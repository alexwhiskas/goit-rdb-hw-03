CREATE DATABASE goit_rdb_hw_03
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE goit_rdb_hw_03;

CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    description TEXT
);

CREATE TABLE suppliers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    contact VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50)
);

CREATE TABLE shippers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    phone VARCHAR(50)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    supplier_id INT,
    category_id INT,
    unit VARCHAR(255),
    price DECIMAL(10,2),

    FOREIGN KEY (supplier_id) REFERENCES suppliers(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    contact VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    last_name VARCHAR(100),
    first_name VARCHAR(100),
    birth_date DATE,
    photo VARCHAR(255),
    notes TEXT
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    date DATE,
    shipper_id INT,

    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (shipper_id) REFERENCES shippers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);