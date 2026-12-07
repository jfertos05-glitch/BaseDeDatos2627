CREATE DATABASE Libreria;
USE Libreria;

CREATE TABLE Autores (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50)
);

CREATE TABLE Libros (
    isbn CHAR(13) PRIMARY KEY NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    stock INT DEFAULT 0,
    id_autor INT,
    CHECK (precio > 0),
    FOREIGN KEY (id_autor) REFERENCES Autores(id_autor)
);

INSERT INTO Autores (nombre, nacionalidad) VALUES
('Miguel de Cervantes', 'Española'),
('Gabriel García Márquez', 'Colombiana'),
('J.K. Rowling', 'Británica');

INSERT INTO Libros
(isbn, titulo, precio, stock, id_autor)
VALUES
('9788420412146', 'Don Quijote', 25.50, 10, 1),
('9780307474728', 'Cien años de soledad', 19.90, 15, 2),
('9780747532699', 'Harry Potter y la piedra filosofal', 22.00, 20, 3),
('9788497592208', 'El amor en los tiempos del cólera', 18.50, 8, 2);

SELECT * FROM Autores;
SELECT * FROM Libros;

SELECT Libros.titulo,
       Libros.precio,
       Autores.nombre AS autor
FROM Libros
INNER JOIN Autores
ON Libros.id_autor = Autores.id_autor;