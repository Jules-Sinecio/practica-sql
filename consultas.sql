.headers on
.mode column

-- Ejemplo 5.1: Cursos de inglés, del más reciente al más antiguo
SELECT nombre_curso, nivel, fecha_inicio
FROM Curso
WHERE idioma = 'Inglés'
ORDER BY fecha_inicio DESC;

-- Ejercicio 5.1.1: Nombre y duración de los cursos de 15 semanas o más, de mayor a menor duración 
SELECT nombre_curso, duracion_semanas
FROM Curso
WHERE duracion_semanas >= 15
ORDER BY duracion_semanas DESC;

-- Ejercicio 5.1.2: Nombre de los cursos que se dan en la escuela 
SELECT nombre_curso
FROM Curso
WHERE en_escuela = 1;

-- Ejemplo 5.2: Profesores que enseñan un solo idioma 
SELECT nombre, apellido
FROM Profesor
WHERE idioma_2 IS NULL;

-- Ejercicio 5.2.1: Nombre y apellido de los profesores que enseñan inglés, como primer o como segundo idioma 
SELECT nombre, apellido
FROM Profesor
WHERE idioma_1 = 'Inglés' OR idioma_2 = 'Inglés';

-- Ejercicio 5.2.2: Profesores nacidos antes de 1990 (4 filas)
SELECT *
FROM Profesor
WHERE fecha_nacimiento < '1990-01-01';

-- Ejercicio 5.2.3: Cursos que empiezan entre el 1 de enero y el 31 de marzo de 2020, ordenados por fecha 
SELECT *
FROM Curso
WHERE fecha_inicio BETWEEN '2020-01-01' AND '2020-03-31'
ORDER BY fecha_inicio;

-- Ejercicio 5.2.4: Nombre y nivel de los cursos cuyo nombre contiene "intermedio" 
SELECT nombre_curso, nivel
FROM Curso
WHERE nombre_curso LIKE '%intermedio%';

-- Ejemplo 5.3: Número de cursos por idioma 
SELECT idioma, COUNT(*) AS cursos
FROM Curso
GROUP BY idioma;

-- Ejercicio 5.3.1: Duración promedio de los cursos de cada idioma (5 filas; la de Inglés es 28.0)
SELECT idioma, AVG(duracion_semanas) AS duracion_promedio
FROM Curso
GROUP BY idioma;

-- Ejemplo 5.4.1: Cada curso con el nombre de su profesor (9 filas)
SELECT Curso.nombre_curso, Profesor.nombre, Profesor.apellido
FROM Curso
JOIN Profesor ON Curso.id_profesor = Profesor.id_profesor;

-- Ejercicio 5.4.1: Nombre del curso y nombre de la empresa de los cursos contratados por empresas del sector Automotriz 
SELECT Curso.nombre_curso, Cliente.nombre_empresa
FROM Curso
JOIN Cliente ON Curso.id_cliente = Cliente.id_cliente
WHERE Cliente.sector = 'Automotriz';

-- Ejercicio 5.4.2: Número de participantes de cada empresa (con el nombre de la empresa), de mayor a menor 
SELECT Cliente.nombre_empresa, COUNT(*) AS total_participantes
FROM Cliente
JOIN Participante ON Cliente.id_cliente = Participante.id_cliente
GROUP BY Cliente.id_cliente, Cliente.nombre_empresa
ORDER BY total_participantes DESC;

-- Ejemplo 5.4.2: Participantes de los cursos de la profesora 6 
SELECT Participante.nombre, Participante.apellido, Curso.nombre_curso
FROM Participante
JOIN Tomar_curso ON Participante.id_participante = Tomar_curso.id_participante
JOIN Curso ON Tomar_curso.id_curso = Curso.id_curso
WHERE Curso.id_profesor = 6;

-- Ejercicio 5.4.3: Nombre de los cursos que toma Marina 
SELECT Curso.nombre_curso
FROM Participante
JOIN Tomar_curso ON Participante.id_participante = Tomar_curso.id_participante
JOIN Curso ON Tomar_curso.id_curso = Curso.id_curso
WHERE Participante.nombre = 'Marina';