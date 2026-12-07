CREATE DATABASE BibliotecaUni;
USE BibliotecaUni;

CREATE TABLE Socios (
    id_socio INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    carrera VARCHAR(100)
);

CREATE TABLE Ejemplares (
    codigo_barras VARCHAR(30) PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    estado VARCHAR(20) DEFAULT 'Disponible'
);

CREATE TABLE Prestamos (
    id_prestamo INT PRIMARY KEY AUTO_INCREMENT,
    id_socio INT NOT NULL,
    codigo_barras VARCHAR(30) NOT NULL,
    fecha_salida DATE NOT NULL,
    fecha_devolucion DATE,
    FOREIGN KEY (id_socio) REFERENCES Socios(id_socio),
    FOREIGN KEY (codigo_barras) REFERENCES Ejemplares(codigo_barras)
);

INSERT INTO Socios VALUES
(1, 'Ana López', 'Informática'),
(2, 'Pedro García', 'Administración'),
(3, 'Laura Martín', 'Derecho');

INSERT INTO Ejemplares
(codigo_barras, titulo)
VALUES
('LIB001', 'Bases de datos'),
('LIB002', 'Programación SQL'),
('LIB003', 'Sistemas informáticos'),
('LIB004', 'Redes de ordenadores');

INSERT INTO Prestamos
(id_socio, codigo_barras, fecha_salida, fecha_devolucion)
VALUES
(1, 'LIB001', '2026-03-01', '2026-03-10'),
(2, 'LIB002', '2026-03-02', NULL),
(3, 'LIB003', '2026-03-03', '2026-03-12');

ALTER TABLE Socios
ADD COLUMN email VARCHAR(100) NOT NULL UNIQUE;

UPDATE Socios
SET email = 'ana@gmail.com'
WHERE id_socio = 1;

UPDATE Socios
SET email = 'pedro@gmail.com'
WHERE id_socio = 2;

UPDATE Socios
SET email = 'laura@gmail.com'
WHERE id_socio = 3;

ALTER TABLE Ejemplares
ADD CONSTRAINT chk_estado
CHECK (estado IN ('Disponible', 'Prestado', 'Reparacion'));

SELECT * FROM Socios;
SELECT * FROM Ejemplares;
SELECT * FROM Prestamos;