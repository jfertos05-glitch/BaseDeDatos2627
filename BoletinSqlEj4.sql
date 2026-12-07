CREATE DATABASE TiendaOnline;
USE TiendaOnline;

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    fecha_registro DATE NOT NULL
);

CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CHECK (precio_unitario > 0)
);

CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE Detalle_Pedido (
    id_pedido INT,
    id_producto INT,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_pedido, id_producto),
    CHECK (cantidad > 0),
    FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

INSERT INTO Clientes
(nombre, correo, fecha_registro)
VALUES
('Juan Pérez', 'juan@gmail.com', '2026-01-01'),
('Laura Gómez', 'laura@gmail.com', '2026-01-05');

INSERT INTO Productos
(nombre, precio_unitario)
VALUES
('Teclado', 25.99),
('Ratón', 15.50),
('Monitor', 150.00),
('Auriculares', 35.00);

INSERT INTO Pedidos
(id_cliente, fecha_pedido)
VALUES
(1, '2026-02-01'),
(2, '2026-02-02');

INSERT INTO Detalle_Pedido VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(2, 4, 2);

SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Pedidos;
SELECT * FROM Detalle_Pedido;

SELECT Pedidos.id_pedido,
       Clientes.nombre AS cliente,
       Productos.nombre AS producto,
       Detalle_Pedido.cantidad,
       Productos.precio_unitario,
       Detalle_Pedido.cantidad * Productos.precio_unitario AS total
FROM Pedidos
INNER JOIN Clientes
ON Pedidos.id_cliente = Clientes.id_cliente
INNER JOIN Detalle_Pedido
ON Pedidos.id_pedido = Detalle_Pedido.id_pedido
INNER JOIN Productos
ON Detalle_Pedido.id_producto = Productos.id_producto;