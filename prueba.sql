USE prueba;

-- CREATE TABLE usuarios (
--     id INT PRIMARY KEY,
--     nombre VARCHAR(50),
--     email VARCHAR(100),
--     fecha_registro DATE
-- );

-- INSERT INTO usuarios (id, nombre, email, fecha_registro)
-- VALUES (1, 'Juan Perez', 'juan@gmail.com', '2024-03-12');

SELECT nombre,email FROM usuarios WHERE id=1;
