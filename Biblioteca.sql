CREATE DATABASE Biblioteca_Universitaria

USE Biblioteca_Universitaria

-- 1. Tabla Autor
CREATE TABLE Autor (
    ID_Autor INT PRIMARY KEY,
    Nombre VARCHAR(100),
    Nacionalidad VARCHAR(50)
);

-- 2. Tabla Libro
CREATE TABLE Libro (
    ID_Libro INT PRIMARY KEY,
    Titulo VARCHAR(200),
    Anio INT,
    Editorial VARCHAR(100),
    Categoria VARCHAR(50),
    ID_Autor INT,
    FOREIGN KEY (ID_Autor) REFERENCES Autor(ID_Autor)
);

-- 3. Tabla Estudiante
CREATE TABLE Estudiante (
    ID_Estudiante INT PRIMARY KEY,
    Nombre VARCHAR(100),
    Carrera VARCHAR(100),
    Telefono VARCHAR(20),
    Email VARCHAR(100)
);

-- 4. Tabla Prestamo
CREATE TABLE Prestamo (
    ID_Prestamo INT PRIMARY KEY,
    FechaInicio DATE,
    FechaDevolucion DATE,
    Estado VARCHAR(20),
    ID_Estudiante INT,
    ID_Libro INT,
    FOREIGN KEY (ID_Estudiante) REFERENCES Estudiante(ID_Estudiante),
    FOREIGN KEY (ID_Libro) REFERENCES Libro(ID_Libro)
);

-- 5. Tabla Multa
CREATE TABLE Multa (
    ID_Multa INT PRIMARY KEY,
    Monto DECIMAL(10, 2),
    FechaPago DATE,
    Motivo VARCHAR(255),
    ID_Prestamo INT,
    FOREIGN KEY (ID_Prestamo) REFERENCES Prestamo(ID_Prestamo)
);


-- 1. Listar todos los libros disponibles
SELECT * FROM Libro;

-- 2. Mostrar los estudiantes registrados
SELECT * FROM Estudiante;

-- 3. Ver los préstamos activos (Asumiendo que el estado es 'Activo' o 'Pendiente')
SELECT * FROM Prestamo 
WHERE Estado = 'Activo';

-- 4. Obtener las multas pagadas (Donde la fecha de pago no es nula)
SELECT * FROM Multa 
WHERE FechaPago IS NOT NULL;

-- 5. Listar los autores y su nacionalidad
SELECT Nombre, Nacionalidad FROM Autor;


-- 6. Mostrar los libros prestados por cada estudiante
SELECT E.Nombre AS Estudiante, L.Titulo AS Libro
FROM Estudiante E
JOIN Prestamo P ON E.ID_Estudiante = P.ID_Estudiante
JOIN Libro L ON P.ID_Libro = L.ID_Libro;

-- 7. Contar cuántos préstamos ha realizado cada estudiante
SELECT E.Nombre, COUNT(P.ID_Prestamo) AS Total_Prestamos
FROM Estudiante E
LEFT JOIN Prestamo P ON E.ID_Estudiante = P.ID_Estudiante
GROUP BY E.ID_Estudiante, E.Nombre;

-- 8. Identificar los libros más prestados
SELECT L.Titulo, COUNT(P.ID_Prestamo) AS Veces_Prestado
FROM Libro L
JOIN Prestamo P ON L.ID_Libro = P.ID_Libro
GROUP BY L.ID_Libro, L.Titulo
ORDER BY Veces_Prestado DESC;

-- 9. Calcular el total de multas generadas por estudiante
SELECT E.Nombre, SUM(M.Monto) AS Total_Multas
FROM Estudiante E
JOIN Prestamo P ON E.ID_Estudiante = P.ID_Estudiante
JOIN Multa M ON P.ID_Prestamo = M.ID_Prestamo
GROUP BY E.ID_Estudiante, E.Nombre;

-- 10. Listar los autores cuyos libros han sido prestados más de 50 veces
SELECT A.Nombre, COUNT(P.ID_Prestamo) AS Total_Prestamos
FROM Autor A
JOIN Libro L ON A.ID_Autor = L.ID_Autor
JOIN Prestamo P ON L.ID_Libro = P.ID_Libro
GROUP BY A.ID_Autor, A.Nombre
HAVING COUNT(P.ID_Prestamo) > 50;