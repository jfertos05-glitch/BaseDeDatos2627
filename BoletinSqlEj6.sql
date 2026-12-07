CREATE DATABASE CineStream;
USE CineStream;

CREATE TABLE Usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE Perfiles_Facturacion (
    id_usuario INT PRIMARY KEY,
    titular VARCHAR(100) NOT NULL,
    plan ENUM('Basico', 'Estandar', 'Premium') NOT NULL,
    metodo_pago VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_usuario)
    REFERENCES Usuarios(id_usuario)
    ON DELETE CASCADE
);

INSERT INTO Usuarios
(email, password_hash)
VALUES
('ana@gmail.com', 'hash_ana_123'),
('pedro@gmail.com', 'hash_pedro_456'),
('laura@gmail.com', 'hash_laura_789');

INSERT INTO Perfiles_Facturacion
(id_usuario, titular, plan, metodo_pago)
VALUES
(1, 'Ana López', 'Premium', 'Tarjeta'),
(2, 'Pedro García', 'Basico', 'PayPal'),
(3, 'Laura Martín', 'Estandar', 'Tarjeta');

SELECT * FROM Usuarios;
SELECT * FROM Perfiles_Facturacion;

SELECT Usuarios.email,
       Perfiles_Facturacion.titular,
       Perfiles_Facturacion.plan,
       Perfiles_Facturacion.metodo_pago
FROM Usuarios
INNER JOIN Perfiles_Facturacion
ON Usuarios.id_usuario = Perfiles_Facturacion.id_usuario;