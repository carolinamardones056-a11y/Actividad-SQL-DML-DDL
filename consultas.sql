CREATE TABLE actividad.productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255),
    descripcion VARCHAR(255)
);

CREATE TABLE actividad.facturas (
    id SERIAL PRIMARY KEY,
    rut_comprador VARCHAR(12),
    rut_vendedor VARCHAR(12)
);

CREATE TABLE actividad.existencias (
    id SERIAL PRIMARY KEY,
    id_producto INTEGER REFERENCES actividad.productos(id),
    cantidad INTEGER,
    precio INTEGER,
    pesoKg INTEGER
);

CREATE TABLE actividad.detalle_facturas (
    id SERIAL PRIMARY KEY,
    id_producto INTEGER REFERENCES actividad.productos(id),
    id_factura INTEGER REFERENCES actividad.facturas(id)
); --1. creación de tablas

INSERT INTO actividad.productos (nombre, descripcion) VALUES
('Mouse', 'Mouse óptico'),
('Teclado', 'Teclado mecánico'),
('Monitor', 'Monitor 24 pulgadas'),
('Notebook', 'Notebook i5'),
('Impresora', 'Impresora láser'),
('Router', 'Router WiFi'),
('Disco SSD', 'SSD 1TB'),
('Memoria RAM', 'RAM 16GB'),
('Webcam', 'Webcam HD'),
('Audífonos', 'Audífonos gamer');--2.Insertar datos

INSERT INTO actividad.existencias (id_producto, cantidad, precio, pesoKg)
SELECT id, 5, 50000 + (id * 5000), 1
FROM actividad.productos;--3.crear existencias

INSERT INTO actividad.facturas (rut_comprador, rut_vendedor) VALUES
('11111111-1', '99999999-9'),
('22222222-2', '99999999-9'),
('33333333-3', '99999999-9'),
('44444444-4', '99999999-9'),
('55555555-5', '99999999-9');--4.insertar facturas

INSERT INTO actividad.detalle_facturas (id_factura, id_producto) VALUES
(1,1),(1,2),(1,3),
(2,4),(2,5),(2,6),
(3,7),(3,8),(3,9),
(4,1),(4,5),(4,10),
(5,2),(5,6),(5,7);--5.-insertar detalles

UPDATE actividad.existencias
SET cantidad = 10;--actualizar existencias

ALTER TABLE actividad.facturas
ADD COLUMN fecha DATE;--agregar columna fecha

UPDATE actividad.facturas SET fecha = '2026-01-01' WHERE id = 1;
UPDATE actividad.facturas SET fecha = '2026-01-02' WHERE id = 2;
UPDATE actividad.facturas SET fecha = '2026-01-03' WHERE id = 3;
UPDATE actividad.facturas SET fecha = '2026-01-04' WHERE id = 4;
UPDATE actividad.facturas SET fecha = '2026-01-05' WHERE id = 5;--añadir distintas fechas

ALTER TABLE actividad.existencias
DROP COLUMN pesoKg;--eliminar columna

SELECT 
    f.id AS factura,
    p.nombre,
    e.precio
FROM actividad.facturas f
JOIN actividad.detalle_facturas d ON f.id = d.id_factura
JOIN actividad.productos p ON d.id_producto = p.id
JOIN actividad.existencias e ON p.id = e.id_producto
WHERE f.id = 1; --consultar factura con su detalle

SELECT 
    f.id AS factura,
    SUM(e.precio) AS total
FROM actividad.facturas f
JOIN actividad.detalle_facturas d ON f.id = d.id_factura
JOIN actividad.existencias e ON d.id_producto = e.id_producto
WHERE f.id = 1
GROUP BY f.id;--consultar valor de factura

DELETE FROM actividad.detalle_facturas;
DELETE FROM actividad.existencias;
DELETE FROM actividad.productos;--eliminar todos los productos

