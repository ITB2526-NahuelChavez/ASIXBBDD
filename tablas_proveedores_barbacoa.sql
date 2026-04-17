Drop database if exists GestionProveedores;
CREATE DATABASE IF NOT EXISTS GestionProveedores;
USE GestionProveedores;

-- 1. Tabla Tipo (Carne, Bebida, etc.)
CREATE TABLE Tipo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

-- 2. Tabla Proveedor
CREATE TABLE Proveedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    url VARCHAR(255),
    nombre VARCHAR(100) NOT NULL,
    alumno_id INT 
);

-- 3. Tabla Suministro
CREATE TABLE Suministro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2),
    cantidad INT,
    proveedor_id INT,
    tipo_id INT,
    CONSTRAINT fk_suministro_proveedor 
        FOREIGN KEY (proveedor_id) REFERENCES Proveedor(id),
    CONSTRAINT fk_suministro_tipo 
        FOREIGN KEY (tipo_id) REFERENCES Tipo(id)
);

ALTER TABLE Tipo
ADD COLUMN unidades VARCHAR(5);
UPDATE Tipo SET unidades = 'KG' WHERE nombre = 'Carne';
UPDATE Tipo SET unidades = 'KG' WHERE nombre = 'Verdura';
UPDATE Tipo SET unidades = 'L'  WHERE nombre = 'Bebida';
UPDATE Tipo SET unidades = 'U'  WHERE nombre = 'Salsa';
UPDATE Tipo SET unidades = 'U'  WHERE nombre = 'Lácteo';
UPDATE Tipo SET unidades = 'U'  WHERE nombre = 'Otros';

SELECT * FROM Suministro;