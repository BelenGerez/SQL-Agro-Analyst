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
-- 1. CREACIÓN DE TABLAS
-- ================================

CREATE TABLE provincias (
	provinciaID INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR (50)
);

CREATE TABLE campos (
    campoId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    provinciaId INT,
    hectareas INT,
    FOREIGN KEY (provinciaId) REFERENCES provincias(provinciaId)
);

CREATE TABLE cultivos (
    cultivoId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    tipo VARCHAR(30) -- cereal, oleaginosa
);

CREATE TABLE proveedores (
    proveedorId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(50) -- semillas, fertilizantes, agroquímicos
);

CREATE TABLE campanias (
    campaniaId INT AUTO_INCREMENT PRIMARY KEY,
    anio INT,
    campoId INT,
    cultivoId INT,
    fecha_siembra DATE,
    fecha_cosecha DATE,
    rendimiento_tn DECIMAL(6,2),
    FOREIGN KEY (campoId) REFERENCES campos(campoId),
    FOREIGN KEY (cultivoId) REFERENCES cultivos(cultivoId)
);

CREATE TABLE insumos (
    insumoId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(50)
);

CREATE TABLE compras_insumos (
    compraId INT AUTO_INCREMENT PRIMARY KEY,
    proveedorId INT,
    insumoId INT,
    fecha DATE,
    cantidad DECIMAL(8,2),
    costo_unitario DECIMAL(10,2),
    FOREIGN KEY (proveedorId) REFERENCES proveedores(proveedorId),
    FOREIGN KEY (insumoId) REFERENCES insumos(insumoId)
);

CREATE TABLE uso_insumos (
    usoId INT AUTO_INCREMENT PRIMARY KEY,
    campaniaId INT,
    insumoId INT,
    cantidad_usada DECIMAL(8,2),
    FOREIGN KEY (campaniaId) REFERENCES campanias(campaniaId),
    FOREIGN KEY (insumoId) REFERENCES insumos(insumoId)
);

CREATE TABLE maquinaria (
    maquinaId INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50),
    costo_hora DECIMAL(10,2)
);

CREATE TABLE uso_maquinaria (
    usoMaquinaId INT AUTO_INCREMENT PRIMARY KEY,
    campaniaId INT,
    maquinaId INT,
    horas DECIMAL(6,2),
    FOREIGN KEY (campaniaId) REFERENCES campanias(campaniaId),
    FOREIGN KEY (maquinaId) REFERENCES maquinaria(maquinaId)
);

CREATE TABLE ventas (
    ventaId INT AUTO_INCREMENT PRIMARY KEY,
    campaniaId INT,
    fecha DATE,
    precio_tn DECIMAL(10,2),
    toneladas DECIMAL(6,2),
    FOREIGN KEY (campaniaId) REFERENCES campanias(campaniaId)
);

CREATE TABLE clima (
    climaId INT AUTO_INCREMENT PRIMARY KEY,
    campaniaId INT,
    precipitaciones_mm DECIMAL(6,2),
    temperatura_promedio DECIMAL(4,1),
    FOREIGN KEY (campaniaId) REFERENCES campanias(campaniaId)
);


