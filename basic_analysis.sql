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
-- 3. QUERIES
-- ================================

-- Cantidad de campañas registradas en la base.

SELECT COUNT(*) AS total_campanias
FROM campanias;

-- Permite ver crecimiento o estabilidad de operaciones por año.
SELECT anio, COUNT(*) AS cantidad
FROM campanias
group by anio;

