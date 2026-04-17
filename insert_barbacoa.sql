USE GestionProveedores;

-- =========================
-- TIPOS
-- =========================
INSERT INTO Tipo (nombre) VALUES
('Carne'),
('Verdura'),
('Bebida'),
('Salsa'),
('Lácteo'),
('Otros');

-- =========================
-- PROVEEDORES
-- =========================
INSERT INTO Proveedor (url, nombre, alumno_id) VALUES
('https://www.bonarea-online.com/es', 'BonArea', NULL),
('https://tienda.mercadona.es/#content', 'Mercadona', NULL);

-- =========================
-- SUMINISTROS BONAREA
-- =========================
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id) VALUES
('Churrasco de añojo', 6.25, 418, 1, 1),
('Chuletón de ternera Angus', 14.89, 649, 1, 1),
('Tira de añojo', 45.29, 3400, 1, 1),
('Lagarto de lomo de cerdo', 4.46, 638, 1, 1),
('Panceta de cerdo fileteada', 4.19, 616, 1, 1),
('Alas de pollo amarillo', 4.43, 1000, 1, 1),
('Alas partidas de pollo blanco', 2.72, 539, 1, 1),
('Contramuslos de pollo amarillo', 2.46, 594, 1, 1),
('Alas de pollo amarillas partidas', 2.89, 572, 1, 1),
('Pollo amarillo 65% cereales', 8.01, 2200, 1, 1),
('Lomo bajo de añojo', 29.40, 1400, 1, 1),

('Patata malla', 4.20, 3000, 1, 2),
('Alcachofa', 2.06, 748, 1, 2),
('Combinado de pimientos', 4.00, 825, 1, 2),
('Cebolla tierna', 2.45, 400, 1, 2),
('Patata malla grande', 5.50, 5000, 1, 2),
('Tomate maduro', 4.82, 1200, 1, 2),
('Tomate pera', 2.91, 583, 1, 2),
('Limón malla', 1.49, 500, 1, 2),
('Arroz largo Arrullo', 6.76, 5000, 1, 2);

-- =========================
-- SUMINISTROS MERCADONA
-- =========================
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id) VALUES
('Entrecot vacuno añojo fino', 12.85, 500, 2, 1),
('Entrecot vacuno añojo grueso', 9.77, 380, 2, 1),
('Filetes vacuno añojo', 10.01, 550, 2, 1),
('Filetes vacuno marinado', 8.85, 500, 2, 1),
('Churrasco de ternera', 6.24, 390, 2, 1),
('Costilla de cerdo churrasco', 5.13, 900, 2, 1),
('Chuletas lomo de cerdo', 3.11, 450, 2, 1),
('Solomillo de cerdo', 4.84, 620, 2, 1),

('Burger vacuno y cerdo', 4.20, 540, 2, 1),
('Burger vacuno', 6.20, 540, 2, 1),
('Burger cerdo', 2.70, 540, 2, 1),
('Alas de pollo', 4.07, 980, 2, 1),
('Butifarra fresca', 3.46, 640, 2, 1),
('Longaniza de pollo', 4.13, 550, 2, 1),
('Longaniza magro fresca', 3.21, 535, 2, 1),
('Longaniza sin tripa', 3.30, 560, 2, 1),

('Queso tierno de vaca', 6.50, 1050, 2, 5),
('Queso lonchas fundido', 1.25, 200, 2, 5),

('Lechugas corazón romana', 1.75, 2, 2, 2),

('Mayonesa Hellmanns', 2.95, 450, 2, 4),
('Ketchup', 1.15, 600, 2, 4),
('Mostaza clásica', 1.35, 388, 2, 4);

-- ====================================================================
-- SCRIPT COMPLETO PARA GestionProveedores
-- 1. Vacía las tablas (respeta integridad referencial)
-- 2. Inserta tipos, proveedores y suministros de todos los compañeros
-- ====================================================================

USE GestionProveedores;

-- Desactivar temporalmente las restricciones de claves foráneas para el vaciado
SET FOREIGN_KEY_CHECKS = 0;

-- =========================
-- VACIADO DE TABLAS
-- =========================
TRUNCATE TABLE Suministro;
TRUNCATE TABLE Proveedor;
TRUNCATE TABLE Tipo;

-- Reactivar restricciones
SET FOREIGN_KEY_CHECKS = 1;

-- Reiniciar autoincrementales (opcional)
ALTER TABLE Tipo AUTO_INCREMENT = 1;
ALTER TABLE Proveedor AUTO_INCREMENT = 1;
ALTER TABLE Suministro AUTO_INCREMENT = 1;

-- =========================
-- INSERCIÓN DE TIPOS
-- =========================
INSERT INTO Tipo (nombre, unidades) VALUES
('Carne',           'KG'),
('Verdura',         'KG'),
('Bebida',          'L'),
('Salsa',           'L'),
('Lácteo',          'U'),
('Otros',           'U'),
('Embutido',        'KG'),
('Postre',          'U'),
('Especias',        'KG'),
('Condimentos',     'L'),
('Pan',             'U'),
('Carbón',          'U');

-- =========================
-- INSERCIÓN DE PROVEEDORES
-- =========================
-- Se consolidan nombres repetidos (Mercadona, Bonarea, Qualittat, etc.)
INSERT INTO Proveedor (url, nombre, alumno_id) VALUES
('https://micharcuteria.com/barcelona/barcelona/mon-de-la-carn-carnisseria/#google_vignette', 'MÓN DE LA CARN', NULL),
('https://www.mercadona.es/', 'Mercadona', NULL),
('https://qualittat.com/', 'Qualittat', NULL),
('https://www.bonarea-online.com/categorias/carnes/13_240_010', 'Bonarea', NULL),
('https://cecarn.com/?srsltid=AfmBOoq4RSZd6GHUrM4Affoj6fuDK7fgbV7DFveb3ZtKVI4IJdUTNa2b', 'Cecarn', NULL),
('https://bebidasbarcelona.com/es/?utm_source=chatgpt.com', 'Bebidas Barcelona', NULL),
('https://www.espucarn.com/ca/', 'Espucarn', NULL),
('https://www.carniceriajroca.com/barcelona', 'Carnicería J. Roca', NULL),
('https://www.cervezasartesanasbcn.com', 'Cervezas Artesanas Barcelona', NULL),
('https://www.laboqueria.barcelona/frutas-verduras', 'Frutas y Verduras La Boqueria', NULL),
('https://www.bonarea.es', 'Bon Àrea', NULL),
('https://www.campofrio.es', 'Campofrío', NULL),
('https://www.carrefour.es', 'Carrefour', NULL),
('https://www.elcorteingles.es', 'El Corte Inglés', NULL),
('https://www.carniceriamodesto.com/20-carne-para-barbacoa', 'Carnicería Modesto', NULL),
('https://www.arderiu.net/cas/packs-de-carne-para-barbacoas', 'Arderiu La Carn', NULL),
('https://carniceriavictorsalvo.com/comprar-carne-para-barbacoa/', 'Carnicería Victor Salvo', NULL),
('https://carnsromeuonline.com/ca/collections/pack', 'Carns Romeu', NULL),
('https://compra.boqueria.barcelona/ca/parades/soley-la-boqueria', 'La Boqueria - Productes de Soley', NULL),
('https://elalmacendebebidas.es/es/21-coca-cola', 'El almacén de bebidas', NULL);

-- ====================================================================
-- INSERCIÓN DE SUMINISTROS
-- Cada INSERT utiliza subconsultas para obtener:
--   proveedor_id a partir del nombre del proveedor
--   tipo_id      a partir del nombre del tipo
-- ====================================================================

-- ------------------------------------------------------------
-- Ronald
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo', 12.50, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'MÓN DE LA CARN' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Brocoli', 3.20, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Refresco', 1.80, 50, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'MÓN DE LA CARN' AND t.nombre = 'Bebida';

-- ------------------------------------------------------------
-- Víctor (productos sin proveedor -> asignamos a Mercadona)
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo', 11.00, 1.2, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Panceta', 3.80, 0.75, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa', 10.50, 0.4, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack de barbacoa clasica', 47.90, 2.5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

-- ------------------------------------------------------------
-- Asier
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot bajo de ternera ecológica', 24.90, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot alto de Angus Argentina', 28.50, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot Angus bajo Argentina', 26.90, 14, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Ternera ecológica entrecot alto 30 días', 22.50, 11, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Ternera ecológica entrecot bajo 30 días', 21.50, 13, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletón de vaca vieja madurado', 34.90, 8, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Solomillo premium de ternera', 29.00, 9, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa ecológica Vedella de Proximitat', 9.80, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cortes argentinos de carne', 18.90, 16, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Burguers eco de proximidad', 8.90, 24, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Aceitunas verdes Qualittat', 5.50, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pan artesano para barbacoa', 3.20, 35, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Pan';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot de ternera bonarea', 19.50, 18, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletas de cerdo bonarea', 12.00, 22, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pollo entero bonarea', 10.20, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Jamón serrano bonarea', 15.00, 14, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo fresco bonarea', 7.80, 28, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Lomo de cerdo bonarea', 13.20, 16, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Costillas de cerdo bonarea', 11.90, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Alitas de pollo bonarea', 9.10, 24, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa ternera 100% bonarea', 8.40, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Presa ibérica bonarea', 17.50, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Patatas fritas bonarea', 3.00, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Salsa barbacoa bonarea', 2.10, 45, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Salsa';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Agua mineral natural 1.5L', 1.10, 120, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bebidas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Refresco cola 2L', 2.20, 90, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bebidas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Zumo naranja natural 1L', 2.60, 55, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bebidas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Tónica premium 1L', 2.30, 50, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bebidas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cerveza sin alcohol 33cl', 2.60, 34, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bebidas Barcelona' AND t.nombre = 'Bebida';

-- ------------------------------------------------------------
-- Gerard
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Panceta adobada de Cerdo DUROC', 9.10, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Espucarn' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Lacon canario sin hueso', 7.10, 2.5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Espucarn' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Flamenquines de Cerdo', 2.89, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Espucarn' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Morro de cerdo bandeja', 3.10, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Espucarn' AND t.nombre = 'Carne';

-- ------------------------------------------------------------
-- Sorin (productos sin proveedor -> Mercadona)
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chistorra', 10.50, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Panceta', 3.15, 0.5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa tern.', 11.17, 0.5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack de barbacoa clasica', 50.95, 3.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

-- ------------------------------------------------------------
-- Eitan
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Botifarra fresca de porc', 5.54, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletas aguja de cerdo', 3.92, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Burger de vacuno y cerdo', 4.20, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cebollas', 2.40, 1.0, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Verdura';

-- ------------------------------------------------------------
-- Aleix
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Butifarra catalana barbacoa', 8.90, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Costillas de cerdo ibérico', 14.50, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot de ternera ecológica', 24.90, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletón de vaca vieja', 34.90, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pechuga de pollo marinada', 9.20, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo criollo para barbacoa', 12.50, 18, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Morcilla de Burgos', 7.80, 22, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Solomillo de cerdo ibérico', 18.90, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot alto de Angus Argentina', 28.50, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Ternera ecológica entrecot 30 días', 22.50, 14, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa ecológica Vedella', 9.80, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Presa ibérica', 17.50, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot de ternera Bonarea', 19.50, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletas de cerdo Bonarea', 12.00, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Alitas de pollo Bonarea', 9.10, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa ternera 100% Bonarea', 8.40, 35, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pollo entero para barbacoa', 10.20, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cerveza Moritz tostada', 2.30, 120, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cerveza IPA artesana', 3.50, 80, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Refresco de cola 2L', 2.20, 60, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Tónica premium 1L', 2.30, 50, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Agua mineral 1.5L', 1.10, 100, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Vermut de Reus', 5.90, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cava Corpinnat', 12.50, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Calçots para barbacoa', 4.50, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pimientos de padrón', 5.80, 35, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Brocoli a la brasa', 3.20, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Mazorcas de maíz dulce', 2.50, 50, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pan de pagès artesano', 3.20, 45, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Pan';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Salsa barbacoa casera', 2.80, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Salsa';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Allioli artesano', 2.50, 45, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Salsa';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Patatas para hornear', 2.90, 60, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Aceitunas verdes', 5.50, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

-- ------------------------------------------------------------
-- Elian (productos sin proveedor -> Carnicería J. Roca)
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletón de Ternera', 24.90, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Lomo de Cerdo', 8.75, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pechuga de Pollo', 6.50, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Costillas de Cordero', 18.20, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

-- ------------------------------------------------------------
-- Raul
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Lomo de Res Bon Àrea', 52.99, 150, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bon Àrea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entrecot Bon Àrea', 48.50, 80, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bon Àrea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Jamón Serrano Campofrío', 34.99, 60, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Campofrío' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Carne Picada Campofrío', 18.75, 200, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Campofrío' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Brazola de Cerdo Mercadona', 22.50, 120, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Mercadona' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pechuga de Pollo Fresca Carrefour', 12.99, 300, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carrefour' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo Ibérico de Bellota', 28.00, 90, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Campofrío' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Morcilla de Burgos', 9.50, 110, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El Corte Inglés' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Sal de Guérande El Corte Inglés', 5.99, 500, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El Corte Inglés' AND t.nombre = 'Especias';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Salsa BBQ American Style', 15.75, 200, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carrefour' AND t.nombre = 'Salsa';

-- ------------------------------------------------------------
-- Max
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Longaniza de payés artesana', 9.25, 35, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Secreto ibérico de bellota', 16.80, 18, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Vacío de ternera nacional', 22.40, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Tomahawk de vaca madurada', 38.50, 8, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Alitas picantes adobadas', 8.75, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo parrillero argentino', 11.90, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Morcilla de cebolla', 6.50, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Presa de cerdo Duroc', 19.10, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería J. Roca' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Picanha de Black Angus', 31.20, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletón de buey gallego', 42.00, 6, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa de Wagyu', 14.50, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pluma ibérica premium', 21.30, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Qualittat' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Bistec de ternera extra', 18.20, 22, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Lomo alto de cerdo', 11.50, 28, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Muslos de pollo deshuesados', 8.90, 35, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa mixta especial', 7.95, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Costillar de cerdo BBQ', 13.40, 18, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Bonarea' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cerveza Lager artesanal', 2.50, 100, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cerveza Stout negra', 3.80, 60, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Refresco de limón 2L', 2.10, 55, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Ginger Beer premium', 2.75, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Agua con gas 1.25L', 1.30, 80, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Vino tinto Priorat', 14.20, 24, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Cava Brut Nature', 11.80, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Cervezas Artesanas Barcelona' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Espárragos trigueros', 4.80, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Tomates de colgar', 3.95, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Champiñones grandes', 3.50, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pimientos rojos asar', 2.80, 45, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pan de cristal tostado', 3.50, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Pan';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Salsa Chimichurri casera', 3.20, 35, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Salsa';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Salsa Romesco artesana', 3.50, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Salsa';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Batatas dulces', 3.10, 50, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Gildas y encurtidos', 6.20, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Frutas y Verduras La Boqueria' AND t.nombre = 'Verdura';

-- ------------------------------------------------------------
-- Iván
-- ------------------------------------------------------------
INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack Barbacoa Premium (Chuletón y Entrecot)', 55.50, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chistorra de Arbizu (Pack 3 unidades)', 4.95, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Hamburguesa de Ternera Gallega 150g', 2.50, 40, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pinchos Morunos de Pollo (Halal)', 8.90, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Arderiu La Carn' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Costillar de Cerdo Ibérico', 12.75, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Victor Salvo' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Butifarra Blanca Tradicional', 6.20, 25, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carns Romeu' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack Parrillada Vegetal (Pimientos y Berenjena)', 14.00, 5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chorizo Criollo Argentino', 5.80, 30, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Entraña de Ternera (Corte Argentino)', 18.90, 8, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack Barbacoa Ahorro (20 personas)', 85.00, 3, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Secreto Ibérico de Bellota', 22.50, 6, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Victor Salvo' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pinchos Morunos de Cordero (Halal)', 11.20, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Arderiu La Carn' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Morcilla de Cebolla (Pack 4 unidades)', 5.40, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carns Romeu' AND t.nombre = 'Embutido';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Panceta de Cerdo Curada', 7.80, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carns Romeu' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Bolsa de Carbón Vegetal 5kg', 6.50, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Carbón';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack Mazorcas de Maíz (2 unidades)', 3.20, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Chuletillas de Cordero Lechal', 28.90, 8, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Modesto' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Muslitos de Pollo Marinados', 7.50, 18, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'Carnicería Victor Salvo' AND t.nombre = 'Carne';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Sal gorda para brasas 1kg', 1.10, 5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Especias';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Caja de Tomates de Montserrat 2kg', 8.50, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Espárragos Trigueros Extra', 3.95, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack de Setas Variadas para Brasa', 12.00, 8, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Piña Tropical Madura (Troceada)', 5.50, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Postre';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Aguacate Hass (Pack 3 unidades)', 4.80, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'La Boqueria - Productes de Soley' AND t.nombre = 'Verdura';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Caja de Coca-Cola Original (24 latas)', 18.90, 5, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El almacén de bebidas' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Pack Cerveza Estrella Damm (12 latas)', 10.50, 10, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El almacén de bebidas' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Agua Mineral 1.5L (Pack 6)', 3.60, 15, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El almacén de bebidas' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Vino Tinto Rioja Crianza 75cl', 7.25, 12, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El almacén de bebidas' AND t.nombre = 'Bebida';

INSERT INTO Suministro (nombre, precio, cantidad, proveedor_id, tipo_id)
SELECT 'Zumo de Naranja Natural 1L', 2.10, 20, p.id, t.id
FROM Proveedor p, Tipo t
WHERE p.nombre = 'El almacén de bebidas' AND t.nombre = 'Bebida';

-- ====================================================================
-- FIN DEL SCRIPT
-- ====================================================================