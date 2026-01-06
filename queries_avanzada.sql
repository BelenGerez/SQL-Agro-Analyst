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
-- 3. QUERIES AVANZADO
-- ================================

-- Cultivos que comienza con M (Uso de LIKE)

SELECT *
FROM cultivos
WHERE nombre LIKE 'M%';

-- Selecciona de la tabla cultivos aquellos que sea tipo cereal

SELECT * FROM cultivos
WHERE tipo IN ('Cereal')

-- UNION 

SELECT * FROM cultivos
WHERE nombre LIKE 'M%'
UNION 
SELECT * FROM cultivos
WHERE tipo IN ('Cereal');

-- GROUP BY
   -- ¿ La empresa esta creciendo en el tiempo?
   SELECT anio, COUNT(*) AS cantidad_campanias
   FROM campanias
   GROUP BY anio;
   
   -- Rendimiento promedio por provincia
   SELECT 
    p.nombre AS provincia,
    AVG(ca.rendimiento_tn) AS rendimiento_promedio
FROM campanias ca
JOIN campos c 
    ON ca.campoID = c.campoID
JOIN provincias p
    ON c.provinciaID = p.provinciaID
GROUP BY p.nombre
ORDER BY rendimiento_promedio DESC;
