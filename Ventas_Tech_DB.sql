CREATE DATABASE Ventas_Tech_DB
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;
CREATE TABLE Categorias (
id_categoria INT PRIMARY KEY,
nombre_categoria VARCHAR (50) NOT NULL,
descripcion VARCHAR (200) 
);
CREATE TABLE Clientes (
id_cliente INT PRIMARY KEY,
nombre VARCHAR (100) NOT NULL,
email VARCHAR (100) UNIQUE,
ciudad VARCHAR (50),
fecha_registro DATE NOT NULL
);
CREATE TABLE Productos (
id_producto INT PRIMARY KEY,
nombre_producto VARCHAR (100) NOT NULL,
id_categoria INT,
precio DECIMAL (10,2) NOT NULL,
stock INT DEFAULT 0,
activo TINYINT DEFAULT 1
FOREIGN KEY (id_categoria) REFERENCES Categorias (id_categoria)
);
CREATE TABLE Ventas (
id_venta INT PRIMARY KEY,
id_cliente INT,
id_producto INT,
cantidad INT NOT NULL,
precio_unitario DECIMAL (10,2) NOT NULL,
fecha_venta DATE NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES Clientes (id_cliente),
FOREIGN KEY (id_producto) REFERENCES Productos (id_producto)
);
INSERT INTO Categorias (id_categoria, nombre_categoria, descripcion) VALUES (1, 'Computacio', 'Laptops,PCs y monitores');
INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES (2,'Accesorios', 'Perifericos y complementos');
INSERT INTO Categorias (id_categoria, nombre_categoria, descripcion) VALUES (3, 'Audio', 'Auriculares y parlantes');
INSERT INTO Categorias (id_categoria, nombre_categoria, descripcion) VALUES (4, 'Almacenamiento', 'Discos y memorias');
INSERT INTO Clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES (1, 'Maria Lopez', 'maria@mail.com', 'Buenos Aires', '2024-01-05');
INSERT INTO Clientes (id_cliente,nombre, email, ciudad, fecha_registro) VALUES (2, 'Carlos Ruiz', 'carlos@mail.com', 'Cordoba', '2024-01-10');
INSERT INTO CLientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES (3, 'Ana Gomez', 'ana@mail.com', 'Rosario', '2024-02-01');
INSERT INTO CLientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES (4, 'Laura Torres', 'pedro@mail.com', 'Mendoza', '2024-03-01');
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES (1, 'Laptop Pro 15', 1, 1200.00, 15, 1);
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES (2, 'Mouse Inalambrico', 2, 28.00, 80, 1);
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES (3, 'Monitor 4K 27"', 1, 450.00, 12, 1);
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES (4, 'Auriculares BT Pro', 3, 120.00, 35, 1);
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES (5, 'SSD Externo 1TB', 4, 130.00, 18, 1);
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES (6, 'Teclado Mecanico', 2, 95.00, 40, 1);
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (1, 1, 1, 2, 1200.00, '2024-03-05');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (2, 2, 2, 5, 28.00, '2024-03-06');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (3, 3, 3, 1, 450.00, '2024-03-07');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (4, 1, 4, 2, 120.00, '2024-03-08');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (5, 4, 5, 3, 130.00, '2024-03-10');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (6, 2, 6, 4, 95.00, '2024-03-11');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (7, 4, 1, 1, 1200.00, '2024-03-12');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (8, 3, 2, 8, 28.00, '2024-03-13');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (9, 4, 4, 1, 120.00, '2024-03-14');
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (10, 2, 3, 2, 450.00, '2024-03-15');

SELECT * FROM Categorias;
SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Ventas;