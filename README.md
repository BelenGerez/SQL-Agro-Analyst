# SQL-Agro-Analyst
# 🌱 Agro Analyst — SQL Portfolio

<p align="center">
  <strong>Proyecto de Análisis de Datos con SQL</strong><br/>
  <em>Industria Agronómica · MySQL</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL-MySQL-blue" />
  <img src="https://img.shields.io/badge/Level-Advanced-success" />
  <img src="https://img.shields.io/badge/Focus-Data%20Analytics-orange" />
</p>

---

## 👩‍💻 Autor

**Belu Data Analyst**
Data Analyst / Business Analyst

---

## 📌 Descripción del proyecto

> **Agro Analyst** es un proyecto **end‑to‑end de SQL** orientado a **Data Analytics**, que simula datos reales de la industria agronómica para obtener insights mediante consultas analíticas.

El foco del proyecto no es solo la sintaxis, sino **el razonamiento analítico**, el modelado relacional y la interpretación de resultados como en un entorno laboral real.

---

## 🎯 Objetivos

* Diseñar una base de datos relacional normalizada (3FN)
* Poblar tablas con datos ficticios pero realistas
* Aplicar consultas SQL básicas y avanzadas
* Utilizar `JOIN`, `GROUP BY`, `HAVING` y subconsultas
* Simular análisis reales de negocio
* Documentar insights como en un proyecto profesional

---

## 🗂️ Modelo de datos

### Tablas principales

* **provincias**
  Dimensión geográfica.

* **campos**
  Campos agrícolas asociados a una provincia.

* **campanias**
  Campañas productivas por campo, año y rendimiento.

### Relaciones

```
provincias (provinciaID)
    ↑
campos (campoID, provinciaID)
    ↑
campanias (campaniaID, campoID)
```

---

## 🧪 Estructura del repositorio

```
📁 agro-analyst
│
├── 01_create_schema.sql        # Creación de la base y tablas
├── 02_insert_data.sql          # Inserts con datos ficticios
├── 03_basic_queries.sql        # SELECT, WHERE, ORDER BY, LIMIT
├── 04_aggregations.sql         # COUNT, SUM, AVG, MIN, MAX
├── 05_joins.sql                # INNER, LEFT, RIGHT JOIN
├── 06_group_by_having.sql      # GROUP BY + HAVING
├── 07_subqueries.sql           # Subconsultas, SEMI y ANTI JOIN
└── README.md
```

---

## 📊 Análisis realizados

### 🔹 Actividad agrícola

* Cantidad de campañas por provincia
* Provincias con mayor nivel de actividad

### 🔹 Rendimiento productivo

* Rendimiento promedio por provincia
* Mejor y peor campaña registrada

### 🔹 Calidad de datos

* Campos sin campañas asociadas (LEFT JOIN)
* Provincias sin campos registrados

### 🔹 Análisis avanzado

* Subconsultas para filtrado analítico
* SEMI JOIN: provincias con campañas
* ANTI JOIN: provincias sin campañas

---

## 🧠 Ejemplo de consulta analítica

```sql
SELECT 
    p.nombre AS provincia,
    AVG(ca.rendimiento_tn) AS rendimiento_promedio
FROM campanias ca
JOIN campos c ON ca.campoID = c.campoID
JOIN provincias p ON c.provinciaID = p.provinciaID
GROUP BY p.nombre
ORDER BY rendimiento_promedio DESC;
```

📌 **Insight:** Ranking de provincias según rendimiento agrícola promedio.

---

## 🚀 Próximos pasos

* Incrementar volumen de datos
* Agregar métricas económicas (costos / ingresos)
* Conectar la base con Power BI
* Extender el análisis con Python

---

## 📬 Contacto

* LinkedIn: **Belu Data Analyst**
* GitHub: este repositorio

---

> *Proyecto desarrollado con fines educativos y de demostración profesional.*
