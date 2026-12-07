CREATE DATABASE HospitalCentral;
USE HospitalCentral;

CREATE TABLE Pacientes (
    num_historial INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    grupo_sanguineo VARCHAR(3)
);

CREATE TABLE Medicos (
    num_colegiado CHAR(10) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100) NOT NULL
);

CREATE TABLE Consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    num_historial INT NOT NULL,
    num_colegiado CHAR(10) NOT NULL,
    fecha_hora DATETIME NOT NULL,
    diagnostico TEXT,
    UNIQUE (num_colegiado, fecha_hora),
    FOREIGN KEY (num_historial) REFERENCES Pacientes(num_historial),
    FOREIGN KEY (num_colegiado) REFERENCES Medicos(num_colegiado)
);

INSERT INTO Pacientes VALUES
(1001, 'María López', 'A+'),
(1002, 'Juan García', 'O+'),
(1003, 'Ana Martín', 'B-'),
(1004, 'Pedro Sánchez', 'AB+');

INSERT INTO Medicos VALUES
('MED0000001', 'Carlos Pérez', 'Cardiología'),
('MED0000002', 'Laura Gómez', 'Pediatría'),
('MED0000003', 'Antonio Ruiz', 'Dermatología');

INSERT INTO Consultas
(num_historial, num_colegiado, fecha_hora, diagnostico)
VALUES
(1001, 'MED0000001', '2026-03-01 09:00:00', 'Revisión cardíaca'),
(1002, 'MED0000001', '2026-03-01 10:00:00', 'Control general'),
(1003, 'MED0000002', '2026-03-01 09:00:00', 'Revisión pediátrica'),
(1004, 'MED0000003', '2026-03-02 11:00:00', 'Revisión dermatológica');

SELECT * FROM Pacientes;
SELECT * FROM Medicos;
SELECT * FROM Consultas;

SELECT Consultas.id_consulta,
       Pacientes.nombre AS paciente,
       Medicos.nombre AS medico,
       Medicos.especialidad,
       Consultas.fecha_hora,
       Consultas.diagnostico
FROM Consultas
INNER JOIN Pacientes
ON Consultas.num_historial = Pacientes.num_historial
INNER JOIN Medicos
ON Consultas.num_colegiado = Medicos.num_colegiado;