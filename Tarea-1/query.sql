-- ============================================================
-- INF-239 Bases de Datos — Tarea 1
-- Parte 5: Consultas SQL
-- ============================================================

--
-- QUERY 1: Listado general de postulaciones
-- Muestra: Postulación N°, fecha, tipo de iniciativa, sede/campus,
-- región de ejecución, región de impacto, empresa y presupuesto total.
--
SELECT
    pe.P_Id                AS "Postulación N°",
    pe.P_Fecha             AS "Fecha de Postulación",
    ti.TI_Tipo             AS "Tipo de Iniciativa",
    c.C_Nombre             AS "Campus/Sede",
    re.R_Nombre            AS "Región Ejecución",
    ri.R_Nombre            AS "Región Impacto",
    e.E_Nombre             AS "Empresa",
    pe.P_Presupuesto       AS "Presupuesto Total"
FROM postulacion pe
JOIN tipoiniciativa ti  ON ti.TI_Id   = pe.P_Iniciativa_ID
JOIN campus c           ON c.C_Id     = pe.P_ID_Campus
JOIN region re          ON re.R_ID    = pe.P_Region_Realizar
JOIN region ri          ON ri.R_ID    = pe.P_Region_Impacto
JOIN empresaexterna e   ON e.E_Rut    = pe.P_Empresa_Rut;

-- ============================================================

--
-- QUERY 2: Postulaciones por región
-- Lista las postulaciones cuya región de ejecución es Valparaíso (R_ID = 5),
-- mostrando empresa, campus/sede y presupuesto.
--
SELECT
    pe.P_Id          AS "Postulación N°",
    e.E_Nombre       AS "Empresa",
    c.C_Nombre       AS "Campus/Sede",
    pe.P_Presupuesto AS "Presupuesto"
FROM postulacion pe
JOIN empresaexterna e ON e.E_Rut  = pe.P_Empresa_Rut
JOIN campus c         ON c.C_Id   = pe.P_ID_Campus
JOIN region r         ON r.R_ID   = pe.P_Region_Realizar
WHERE r.R_ID = 5; -- Región de Valparaíso

-- ============================================================

--
-- QUERY 3: Conteo por tipo de iniciativa
-- Cuenta cuántas postulaciones son de tipo Nueva y cuántas Existente.
--
SELECT
    ti.TI_Tipo          AS "Tipo de Iniciativa",
    COUNT(pe.P_Id)      AS "N° Postulaciones"
FROM postulacion pe
JOIN tipoiniciativa ti ON ti.TI_Id = pe.P_Iniciativa_ID
GROUP BY ti.TI_Tipo;

-- ============================================================

--
-- QUERY 4: Equipo de trabajo de una postulación
-- Dado el P_Id o el código interno, lista todos los integrantes con
-- su rut, nombre, tipo (Profesor/Estudiante), campus, email y rol.
-- Se puede cambiar el valor del filtro por cualquier postulación.
--
SELECT
    pe.P_Id             AS "Postulación N°",
    pe.P_Codigo_interno AS "Código Interno",
    i.I_Rut             AS "RUT Integrante",
    i.I_Nombre          AS "Nombre",
    tp.TP_Tipo          AS "Tipo",
    c.C_Nombre          AS "Campus",
    eq.EQ_EMAIL         AS "Email",
    eq.EQ_Rol           AS "Rol"
FROM postulacion pe
JOIN equipotrabajo eq  ON eq.EQ_Id_Postulacion = pe.P_Id
JOIN integrantes i     ON i.I_Rut              = eq.EQ_Rut_Integrante
JOIN tipopersona tp    ON tp.TP_Id             = i.I_Tipo_ID
JOIN campus c          ON c.C_Id              = i.I_Campus
WHERE pe.P_Id = 1
   OR pe.P_Codigo_interno = 'proy-001'; -- Cambiar por el proyecto deseado

-- ============================================================

--
-- QUERY 5: Empresas con postulaciones y convenio
-- Lista todas las empresas indicando tamaño, convenio con USM (Sí/No)
-- y cantidad de postulaciones asociadas, ordenado de mayor a menor.
--
SELECT
    e.E_Nombre                                              AS "Nombre Empresa",
    t.T_Tamaño                                             AS "Tamaño Empresa",
    CASE WHEN e.E_ConvenioUSM = 1 THEN 'Sí' ELSE 'No' END AS "Convenio USM",
    COUNT(pe.P_Id)                                          AS "N° Postulaciones"
FROM empresaexterna e
JOIN tamañoempresa t        ON t.T_Id           = e.E_Tamaño
LEFT JOIN postulacion pe    ON pe.P_Empresa_Rut = e.E_Rut
GROUP BY e.E_Nombre, t.T_Tamaño, e.E_ConvenioUSM
ORDER BY COUNT(pe.P_Id) DESC;

-- ============================================================

--
-- QUERY 6: Postulaciones con presupuesto sobre el promedio
-- Lista las postulaciones cuyo presupuesto supera el promedio general,
-- mostrando N° de postulación, nombre de empresa y presupuesto.
--
SELECT
    pe.P_Id          AS "Postulación N°",
    pe.P_Nombre      AS "Nombre Postulación",
    e.E_Nombre       AS "Empresa",
    pe.P_Presupuesto AS "Presupuesto Total"
FROM postulacion pe
JOIN empresaexterna e ON e.E_Rut = pe.P_Empresa_Rut
WHERE pe.P_Presupuesto > (
    SELECT AVG(P_Presupuesto)
    FROM postulacion
)
ORDER BY pe.P_Presupuesto DESC;

-- ============================================================

--
-- QUERY 7: Cantidad de integrantes por postulación y tipo
-- Muestra cuántos Profesores y cuántos Estudiantes tiene cada postulación,
-- agrupando por N° de postulación y tipo de persona.
--
SELECT
    eq.EQ_Id_Postulacion        AS "Postulación N°",
    pe.P_Nombre                 AS "Nombre Postulación",
    tp.TP_Tipo                  AS "Tipo de Integrante",
    COUNT(eq.EQ_Rut_Integrante) AS "N° Integrantes"
FROM equipotrabajo eq
JOIN postulacion pe  ON pe.P_Id    = eq.EQ_Id_Postulacion
JOIN integrantes i   ON i.I_Rut    = eq.EQ_Rut_Integrante
JOIN tipopersona tp  ON tp.TP_Id   = i.I_Tipo_ID
GROUP BY eq.EQ_Id_Postulacion, pe.P_Nombre, tp.TP_Tipo
ORDER BY eq.EQ_Id_Postulacion ASC, COUNT(eq.EQ_Rut_Integrante) DESC;

-- ============================================================

--
-- QUERY 8: Postulaciones que NO cumplen el mínimo de equipo
-- Identifica postulaciones con menos de 3 profesores o menos de 5 estudiantes.
-- Muestra N° de postulación, cantidad de profesores y cantidad de estudiantes.
--
SELECT
    eq.EQ_Id_Postulacion AS "Postulación N°",
    SUM(CASE WHEN tp.TP_Tipo = 'Profesor'   THEN 1 ELSE 0 END) AS "N° Profesores",
    SUM(CASE WHEN tp.TP_Tipo = 'estudiante' THEN 1 ELSE 0 END) AS "N° Estudiantes"
FROM equipotrabajo eq
JOIN integrantes i  ON i.I_Rut  = eq.EQ_Rut_Integrante
JOIN tipopersona tp ON tp.TP_Id = i.I_Tipo_ID
GROUP BY eq.EQ_Id_Postulacion
HAVING
    SUM(CASE WHEN tp.TP_Tipo = 'Profesor'   THEN 1 ELSE 0 END) < 3
    OR
    SUM(CASE WHEN tp.TP_Tipo = 'estudiante' THEN 1 ELSE 0 END) < 5;

-- ============================================================

--
-- QUERY 9: Empresas sin postulaciones registradas
-- Lista las empresas que están en la BD pero no tienen ninguna postulación.
-- Muestra nombre, RUT y tamaño de empresa.
--
SELECT
    e.E_Nombre  AS "Nombre Empresa",
    e.E_Rut     AS "RUT Empresa",
    t.T_Tamaño AS "Tamaño Empresa"
FROM empresaexterna e
JOIN tamañoempresa t     ON t.T_Id           = e.E_Tamaño
LEFT JOIN postulacion pe ON pe.P_Empresa_Rut = e.E_Rut
WHERE pe.P_Id IS NULL;

-- ============================================================

--
-- QUERY 10: Postulaciones que exceden el plazo máximo (36 semanas)
-- Muestra las postulaciones cuya suma de semanas del cronograma supera 36.
-- Incluye: N° postulación, código interno, total de etapas y total de semanas.
--
SELECT
    pe.P_Id             AS "Postulación N°",
    pe.P_Codigo_interno AS "Código Interno",
    COUNT(et.ET_Id)     AS "N° Etapas",
    SUM(et.ET_Semanas)  AS "Semanas Totales"
FROM postulacion pe
JOIN etapa et ON et.ET_Postulacion_ID = pe.P_Id
GROUP BY pe.P_Id, pe.P_Codigo_interno
HAVING SUM(et.ET_Semanas) > 36
ORDER BY SUM(et.ET_Semanas) DESC;


---=======Querys de evidencias======----

---Evidencia 1---
SELECT 'postulacion'    AS Tabla, COUNT(*) AS Total FROM postulacion    UNION
SELECT 'empresaexterna' AS Tabla, COUNT(*) AS Total FROM empresaexterna UNION
SELECT 'integrantes'    AS Tabla, COUNT(*) AS Total FROM integrantes    UNION
SELECT 'etapa'          AS Tabla, COUNT(*) AS Total FROM etapa          UNION
SELECT 'equipotrabajo'  AS Tabla, COUNT(*) AS Total FROM equipotrabajo;

---Evidencia 2--
--Query del 1--
SELECT
    pe.P_Id                AS "Postulación N°",
    pe.P_Fecha             AS "Fecha de Postulación",
    ti.TI_Tipo             AS "Tipo de Iniciativa",
    c.C_Nombre             AS "Campus/Sede",
    re.R_Nombre            AS "Región Ejecución",
    ri.R_Nombre            AS "Región Impacto",
    e.E_Nombre             AS "Empresa",
    pe.P_Presupuesto       AS "Presupuesto Total"
FROM postulacion pe
JOIN tipoiniciativa ti  ON ti.TI_Id   = pe.P_Iniciativa_ID
JOIN campus c           ON c.C_Id     = pe.P_ID_Campus
JOIN region re          ON re.R_ID    = pe.P_Region_Realizar
JOIN region ri          ON ri.R_ID    = pe.P_Region_Impacto
JOIN empresaexterna e   ON e.E_Rut    = pe.P_Empresa_Rut
WHERE pe.P_Id = 1;

---Evidencia 3--
SELECT
    eq.EQ_Id_Postulacion                                                        AS "Postulación N°",
    SUM(CASE WHEN tp.TP_Tipo = 'Profesor'   THEN 1 ELSE 0 END)                 AS "N° Profesores",
    SUM(CASE WHEN tp.TP_Tipo = 'estudiante' THEN 1 ELSE 0 END)                 AS "N° Estudiantes",
    CASE WHEN SUM(CASE WHEN tp.TP_Tipo = 'Profesor'   THEN 1 ELSE 0 END) >= 3
              AND SUM(CASE WHEN tp.TP_Tipo = 'estudiante' THEN 1 ELSE 0 END) >= 5
         THEN 'Cumple' ELSE 'No cumple' END                                     AS "Estado"
FROM equipotrabajo eq
JOIN integrantes i  ON i.I_Rut  = eq.EQ_Rut_Integrante
JOIN tipopersona tp ON tp.TP_Id = i.I_Tipo_ID
GROUP BY eq.EQ_Id_Postulacion
ORDER BY eq.EQ_Id_Postulacion ASC;
