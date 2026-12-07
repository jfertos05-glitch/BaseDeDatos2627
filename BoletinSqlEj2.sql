CREATE DATABASE Academia;
USE Academia;

CREATE TABLE Cursos (
    id_curso INT PRIMARY KEY,
    idioma VARCHAR(50) NOT NULL,
    nivel ENUM('A1', 'A2', 'B1', 'B2', 'C1', 'C2')
);

CREATE TABLE Alumnos (
    id_alumno INT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    id_curso INT,
    FOREIGN KEY (id_curso)
    REFERENCES Cursos(id_curso)
    ON DELETE RESTRICT
);

INSERT INTO Cursos VALUES
(1, 'Inglés', 'A1'),
(2, 'Francés', 'B1'),
(3, 'Alemán', 'A2'),
(4, 'Italiano', 'C1');

INSERT INTO Alumnos VALUES
(1, 'Ana López', 'ana@gmail.com', 1),
(2, 'Carlos Pérez', 'carlos@gmail.com', 1),
(3, 'María García', 'maria@gmail.com', 2),
(4, 'Pedro Sánchez', 'pedro@gmail.com', 3);

SELECT * FROM Cursos;
SELECT * FROM Alumnos;

SELECT Alumnos.nombre_completo,
       Alumnos.email,
       Cursos.idioma,
       Cursos.nivel
FROM Alumnos
INNER JOIN Cursos
ON Alumnos.id_curso = Cursos.id_curso;