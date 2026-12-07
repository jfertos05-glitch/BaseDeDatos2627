CREATE DATABASE ClinicaVeterinaria;
USE ClinicaVeterinaria;

CREATE TABLE Propietarios (
    id_propietario INT PRIMARY KEY AUTO_INCREMENT,
    dni_nie VARCHAR(15) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(15)
);

CREATE TABLE Mascotas (
    id_mascota INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE,
    id_propietario INT NOT NULL,
    FOREIGN KEY (id_propietario)
    REFERENCES Propietarios(id_propietario)
    ON DELETE RESTRICT
);

CREATE TABLE Visitas (
    id_visita INT PRIMARY KEY AUTO_INCREMENT,
    id_mascota INT NOT NULL,
    fecha_visita DATE NOT NULL,
    motivo TEXT,
    coste DECIMAL(8,2) NOT NULL,
    CHECK (coste >= 0),
    FOREIGN KEY (id_mascota) REFERENCES Mascotas(id_mascota)
);

INSERT INTO Propietarios
(dni_nie, nombre, telefono)
VALUES
('12345678A', 'Laura Martín', '600123456'),
('23456789B', 'Pedro Gómez', '611222333'),
('34567890C', 'Ana Sánchez', '622333444');

INSERT INTO Mascotas
(nombre, especie, fecha_nacimiento, id_propietario)
VALUES
('Luna', 'Perro', '2020-05-10', 1),
('Michi', 'Gato', '2022-03-15', 2),
('Rocky', 'Perro', '2019-08-20', 1),
('Nala', 'Gato', '2021-11-12', 3);

INSERT INTO Visitas
(id_mascota, fecha_visita, motivo, coste)
VALUES
(1, '2026-01-10', 'Vacunación', 35.00),
(2, '2026-01-12', 'Revisión general', 25.00),
(3, '2026-01-15', 'Problemas digestivos', 45.00),
(4, '2026-01-20', 'Desparasitación', 20.00);

SELECT * FROM Propietarios;
SELECT * FROM Mascotas;
SELECT * FROM Visitas;

SELECT Mascotas.nombre AS mascota,
       Mascotas.especie,
       Propietarios.nombre AS propietario,
       Propietarios.telefono
FROM Mascotas
INNER JOIN Propietarios
ON Mascotas.id_propietario = Propietarios.id_propietario;

SELECT Mascotas.nombre AS mascota,
       Visitas.fecha_visita,
       Visitas.motivo,
       Visitas.coste
FROM Visitas
INNER JOIN Mascotas
ON Visitas.id_mascota = Mascotas.id_mascota;