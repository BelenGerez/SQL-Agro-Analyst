/*
====================================================
 Proyecto: Sistema AgroIndustria
 Autora: Belén
 Rol: Data Analyst Jr / Business Analyst
 Base de datos: MySQL
 Descripción:
   Archivo de consultas SQL para análisis y gestión
   del sistema de alquileres de vehículos.
====================================================
*/
USE  agro_analyst;
-- ================================
-- 1. INSERT DE TABLAS
-- ================================
INSERT INTO provincias (nombre) VALUES
('Buenos Aires'),
('Córdoba'),
('Santa Fe'),
('Entre Ríos'),
('La Pampa');
-- ================================
INSERT INTO campos (nombre, provinciaId, hectareas) VALUES
('Campo El Trébol', 1, 500),
('Estancia La Esperanza', 2, 750),
('Campo San José', 3, 620),
('La Primavera', 4, 430),
('Campo Don Pedro', 1, 900),
('La Emilia', 5, 560);
-- ================================
INSERT INTO cultivos (nombre, tipo) VALUES
('Soja', 'Oleaginosa'),
('Maíz', 'Cereal'),
('Trigo', 'Cereal'),
('Girasol', 'Oleaginosa');

-- ================================
INSERT INTO proveedores (nombre, tipo) VALUES
('AgroFert SA', 'Fertilizantes'),
('Semillas del Sur', 'Semillas'),
('CampoFértil', 'Agroquímicos'),
('AgroGlobal', 'Insumos generales');

-- ================================
INSERT INTO insumos (nombre, tipo) VALUES
('Urea', 'Fertilizante'),
('Fosfato Diamónico', 'Fertilizante'),
('Semilla Soja RR', 'Semilla'),
('Semilla Maíz Híbrido', 'Semilla'),
('Herbicida Glifosato', 'Agroquímico');

-- ================================
INSERT INTO maquinaria (tipo, costo_hora) VALUES
('Tractor', 50),
('Cosechadora', 120),
('Sembradora', 80),
('Pulverizadora', 70);
-- ================================
INSERT INTO campanias 
(anio, campoId, cultivoId, fecha_siembra, fecha_cosecha, rendimiento_tn)
VALUES
(2022, 1, 1, '2022-10-15', '2023-03-20', 3.2),
(2022, 2, 2, '2022-09-10', '2023-02-15', 7.5),
(2022, 3, 3, '2022-06-01', '2022-11-10', 4.8),

(2023, 1, 2, '2023-09-12', '2024-02-18', 8.1),
(2023, 4, 1, '2023-10-20', '2024-03-25', 3.6),
(2023, 5, 4, '2023-10-05', '2024-03-10', 2.9);

-- ================================
INSERT INTO compras_insumos 
(proveedorId, insumoId, fecha, cantidad, costo_unitario)
VALUES
(1, 1, '2022-09-01', 1000, 0.85),
(1, 2, '2022-09-05', 800, 1.10),
(2, 3, '2022-09-10', 500, 2.50),
(2, 4, '2023-09-01', 600, 3.20),
(3, 5, '2023-09-15', 300, 4.50);

-- ================================
INSERT INTO uso_insumos 
(campaniaId, insumoId, cantidad_usada)
VALUES
(1, 1, 400),
(1, 3, 200),
(2, 2, 350),
(3, 1, 300),
(4, 4, 250),
(5, 3, 180),
(6, 5, 120);

-- ================================
INSERT INTO uso_maquinaria 
(campaniaId, maquinaId, horas)
VALUES
(1, 1, 50),
(1, 3, 30),
(2, 2, 40),
(3, 4, 25),
(4, 2, 45),
(5, 1, 60),
(6, 3, 35);

-- ================================
INSERT INTO ventas 
(campaniaId, fecha, precio_tn, toneladas)
VALUES
(1, '2023-03-25', 320, 160),
(2, '2023-02-20', 210, 420),
(3, '2022-11-15', 250, 300),
(4, '2024-02-25', 215, 500),
(5, '2024-03-30', 330, 180),
(6, '2024-03-15', 400, 140);

-- ================================
INSERT INTO clima 
(campaniaId, precipitaciones_mm, temperatura_promedio)
VALUES
(1, 520, 22.5),
(2, 610, 24.1),
(3, 480, 18.3),
(4, 590, 23.8),
(5, 540, 22.0),
(6, 500, 21.5);

-- ================================
SELECT * FROM provincias;