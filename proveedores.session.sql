SELECT nombre, id FROM Proveedor WHERE nombre LIKE "C%";
SELECT nombre, id FROM Suministro where id in (5,8,9,11,12,14);
SELECT Proveedor.id, Proveedor.nombre, Suministro.id, Suministro.nombre, Suministro.proveedor_id from Proveedor, Suministro where Proveedor.id = proveedor_id  ORDER BY Proveedor.id, Suministro.id;
SELECT Proveedor.id, Proveedor.nombre, Suministro.id, Suministro.nombre, Suministro.proveedor_id from Proveedor JOIN Suministro ON Proveedor.id = proveedor_id WHERE Suministro.nombre like "%chorizo%" ORDER BY Proveedor.id, Suministro.id;

SELECT * FROM perro;