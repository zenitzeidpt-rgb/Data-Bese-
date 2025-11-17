
-- Base de datos de Ventas
CREATE DATABASE IF NOT EXISTS ventas_db;
USE ventas_db;

-- Tabla de Clientes
CREATE TABLE customers (
    id_customer INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    contact_name VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(100),
    postal_code VARCHAR(10)
);

-- Tabla de Categorías
CREATE TABLE categories (
    id_category INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100),
    description TEXT
);

-- Tabla de Empleados
CREATE TABLE employees (
    id_employee INT AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(100),
    first_name VARCHAR(100),
    birth_date DATE,
    photo VARCHAR(255),
    notes TEXT
);

-- Tabla de Transportistas
CREATE TABLE shippers (
    id_shipper INT AUTO_INCREMENT PRIMARY KEY,
    shipper_name VARCHAR(100),
    phone VARCHAR(20)
);

-- Tabla de Proveedores
CREATE TABLE suppliers (
    id_supplier INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100),
    contact_name VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(100),
    postal_code VARCHAR(10)
);

-- Tabla de Productos
CREATE TABLE products (
    id_product INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    id_supplier INT,
    id_category INT,
    unit VARCHAR(50),
    price DECIMAL(10,2),
    FOREIGN KEY (id_supplier) REFERENCES suppliers(id_supplier),
    FOREIGN KEY (id_category) REFERENCES categories(id_category)
);

-- Tabla de Pedidos
CREATE TABLE orders (
    id_order INT AUTO_INCREMENT PRIMARY KEY,
    id_customer INT,
    id_employee INT,
    order_date DATE,
    id_shipper INT,
    FOREIGN KEY (id_customer) REFERENCES customers(id_customer),
    FOREIGN KEY (id_employee) REFERENCES employees(id_employee),
    FOREIGN KEY (id_shipper) REFERENCES shippers(id_shipper)
);

-- Tabla Detalle de Pedidos
CREATE TABLE orderdetails (
    id_orderdetail INT AUTO_INCREMENT PRIMARY KEY,
    id_order INT,
    id_product INT,
    quantity INT,
    FOREIGN KEY (id_order) REFERENCES orders(id_order),
    FOREIGN KEY (id_product) REFERENCES products(id_product)
);

-- Insertar registros
INSERT INTO categories (category_name, description) VALUES
('Bebidas', 'Refrescos, jugos y bebidas energéticas'),
('Lácteos', 'Productos derivados de la leche'),
('Snacks', 'Comidas rápidas y golosinas'),
('Aseo', 'Productos de limpieza'),
('Panadería', 'Pan, galletas y pasteles');

-- (El resto de los INSERTS serán generados masivamente)
