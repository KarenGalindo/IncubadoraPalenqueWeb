DROP DATABASE IF EXISTS incubadora_palenque;
CREATE DATABASE incubadora_palenque;
USE incubadora_palenque;


CREATE TABLE Rol (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(50) NOT NULL
);

CREATE TABLE Usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_rol INT NOT NULL,
    nombre_usuario VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_rol) REFERENCES Rol(id_rol)
);

CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(100),
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE Proveedor (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE,
    telefono VARCHAR(20)
);

CREATE TABLE Producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_prod VARCHAR(100) NOT NULL,
    descripcion VARCHAR(250),
    precio_venta DECIMAL(10,2) NOT NULL
);

CREATE TABLE ProductoProveedor (
    id_producto INT,
    id_proveedor INT,
    precio_compra DECIMAL(10,2) NOT NULL,
    tiempo_entrega INT,
    PRIMARY KEY (id_producto, id_proveedor),
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
    FOREIGN KEY (id_proveedor) REFERENCES Proveedor(id_proveedor)
);

CREATE TABLE Inventario (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    cantidad_disponible INT NOT NULL,
    fecha_actualizacion DATETIME NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Venta (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_venta DATETIME NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    estado_pago ENUM('pendiente','pagado','cancelado'),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE DetalleVenta (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    total_pago DECIMAL(10,2) GENERATED ALWAYS AS (cantidad * precio_unitario) STORED,
    FOREIGN KEY (id_venta) REFERENCES Venta(id_venta),
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Factura (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    fecha_emision DATETIME NOT NULL,
    tipo_factura VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_venta) REFERENCES Venta(id_venta)
);

CREATE TABLE MovimientoInventario (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT,
    id_usuario INT,
    tipo ENUM('entrada','salida'),
    cantidad INT NOT NULL,
    fecha DATETIME NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

SHOW TABLES;

-- ======================
-- INSERT DE PRUEBA
-- ======================

INSERT INTO Rol (nombre_rol) VALUES
('Administrador'),
('Empleado'),
('Cliente');

INSERT INTO Usuario (id_rol, nombre_usuario, correo, password_hash) VALUES
(1, 'admin_palenque', 'admin@palenque.com', 'hash_admin'),
(2, 'empleado_ventas', 'ventas@palenque.com', 'hash_emp'),
(3, 'cliente_juan', 'juan@gmail.com', 'hash_cliente'),
(3, 'cliente_maria', 'maria@gmail.com', 'hash_cliente');

INSERT INTO Cliente (id_usuario, nombre, telefono, direccion) VALUES
(3, 'Juan Pérez', '3001234567', 'Bogotá'),
(4, 'María Gómez', '3117654321', 'Medellín');

INSERT INTO Proveedor (nombre, correo, telefono) VALUES
('contegral', 'contacto@contegral.com', '3100001111'),
('agrocosur', 'ventas@agrocosur.com', '3100002222'),
('avinter', 'info@avinter.com', '3100003333');

INSERT INTO Producto (nombre_prod, descripcion, precio_venta) VALUES
('huevos Orgánicos', 'huevos criollos bandeja*30 unids', 30000.00),
('huevos de codorniz', 'huevos de codornoiz bandeja*24 unids', 5500.00),
('pollitas 1 dia', 'pollitas 1 dia caja*100', 650000.00);

INSERT INTO ProductoProveedor (id_producto, id_proveedor, precio_compra, tiempo_entrega) VALUES
(1, 1, 85000.00, 2),
(2, 2, 150000.00, 1),
(3, 3, 4900.00, 3);

INSERT INTO Inventario (id_producto, cantidad_disponible, fecha_actualizacion) VALUES
(1, 100, NOW()),
(2, 200, NOW()),
(3, 80, NOW());

INSERT INTO Venta (id_cliente, fecha_venta, total, estado_pago) VALUES
(1, NOW(), 13500.00, 'pagado'),
(2, NOW(), 11500.00, 'pendiente');

INSERT INTO DetalleVenta (id_venta, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 8500.00),
(1, 2, 2, 2500.00),
(2, 3, 1, 9000.00),
(2, 2, 1, 2500.00);

INSERT INTO Factura (id_venta, fecha_emision, tipo_factura) VALUES
(1, NOW(), 'electrónica'),
(2, NOW(), 'electrónica');

INSERT INTO MovimientoInventario (id_producto, id_usuario, tipo, cantidad, fecha) VALUES
(1, 1, 'entrada', 100, NOW()),
(2, 1, 'entrada', 200, NOW()),
(3, 1, 'entrada', 80, NOW()),
(1, 2, 'salida', 1, NOW()),
(2, 2, 'salida', 2, NOW());


SELECT * FROM Rol;
SELECT * FROM Usuario;
SELECT * FROM Cliente;
SELECT * FROM Proveedor;
SELECT * FROM Producto;
SELECT * FROM ProductoProveedor;
SELECT * FROM Inventario;
SELECT * FROM Venta;
SELECT * FROM DetalleVenta;
SELECT * FROM Factura;
SELECT * FROM MovimientoInventario;