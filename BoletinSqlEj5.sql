CREATE DATABASE EmpresaTech;
USE EmpresaTech;

CREATE TABLE Departamentos (
    id_depto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    presupuesto DECIMAL(12,2) NOT NULL,
    CHECK (presupuesto >= 5000)
);

CREATE TABLE Empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nif CHAR(9) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    fecha_alta DATE DEFAULT (CURRENT_DATE),
    id_depto INT,
    id_jefe INT,
    CHECK (salario > 1100),
    FOREIGN KEY (id_depto) REFERENCES Departamentos(id_depto),
    FOREIGN KEY (id_jefe) REFERENCES Empleados(id_empleado)
);

INSERT INTO Departamentos
(nombre, presupuesto)
VALUES
('Informática', 25000),
('Marketing', 15000),
('Administración', 20000);

INSERT INTO Empleados
(nif, nombre, salario, id_depto, id_jefe)
VALUES
('12345678A', 'Carlos Director', 3500, 1, NULL);

INSERT INTO Empleados
(nif, nombre, salario, id_depto, id_jefe)
VALUES
('23456789B', 'Ana López', 1800, 1, 1),
('34567890C', 'Pedro García', 1600, 2, 1);

SELECT * FROM Departamentos;
SELECT * FROM Empleados;

SELECT empleado.nombre AS empleado,
       jefe.nombre AS jefe
FROM Empleados empleado
LEFT JOIN Empleados jefe
ON empleado.id_jefe = jefe.id_empleado;

SELECT Empleados.nombre,
       Empleados.salario,
       Departamentos.nombre AS departamento
FROM Empleados
LEFT JOIN Departamentos
ON Empleados.id_depto = Departamentos.id_depto;