-- =====================================================
-- DIAGNÓSTICO GENERAL: DISTRIBUCIÓN DE CUATRIMESTRES
-- =====================================================
-- Verificar si otras carreras tienen el mismo problema

SELECT '🔍 DIAGNÓSTICO DISTRIBUCIÓN CUATRIMESTRES - TODAS LAS CARRERAS' as mensaje;

-- =====================================================
-- CARRERAS CON PROBLEMAS DE DISTRIBUCIÓN
-- =====================================================

SELECT 'CARRERAS CON TODAS LAS MATERIAS EN CUATRIMESTRE 1' as seccion;
SELECT 
    c.codigo,
    c.nombre,
    COUNT(m.id) as total_materias,
    COUNT(CASE WHEN m.cuatrimestre = 1 THEN 1 END) as materias_cuatr_1,
    COUNT(CASE WHEN m.cuatrimestre = 2 THEN 1 END) as materias_cuatr_2,
    CASE 
        WHEN COUNT(CASE WHEN m.cuatrimestre = 2 THEN 1 END) = 0 THEN '⚠️ PROBLEMA'
        ELSE '✅ OK'
    END as estado
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre
HAVING COUNT(m.id) > 0
ORDER BY estado DESC, c.codigo;

-- =====================================================
-- DISTRIBUCIÓN DETALLADA POR CARRERA
-- =====================================================

SELECT 'DISTRIBUCIÓN DETALLADA POR CARRERA Y AÑO' as seccion;
SELECT 
    c.codigo as carrera,
    c.nombre as carrera_nombre,
    m.anio,
    m.cuatrimestre,
    COUNT(*) as total_materias
FROM carreras c
JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre, m.anio, m.cuatrimestre
ORDER BY c.codigo, m.anio, m.cuatrimestre;

-- =====================================================
-- AÑOS SIN SEGUNDO CUATRIMESTRE
-- =====================================================

SELECT 'AÑOS QUE NO TIENEN MATERIAS EN 2° CUATRIMESTRE' as seccion;
SELECT 
    c.codigo,
    c.nombre as carrera_nombre,
    m.anio,
    COUNT(CASE WHEN m.cuatrimestre = 1 THEN 1 END) as materias_1er_cuatr,
    COUNT(CASE WHEN m.cuatrimestre = 2 THEN 1 END) as materias_2do_cuatr
FROM carreras c
JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre, m.anio
HAVING COUNT(CASE WHEN m.cuatrimestre = 2 THEN 1 END) = 0
ORDER BY c.codigo, m.anio;

-- =====================================================
-- RESUMEN EJECUTIVO
-- =====================================================

SELECT 'RESUMEN: CARRERAS QUE NECESITAN CORRECCIÓN' as seccion;
SELECT 
    COUNT(DISTINCT c.id) as total_carreras_problema
FROM carreras c
JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id
HAVING COUNT(CASE WHEN m.cuatrimestre = 2 THEN 1 END) = 0;

SELECT 'TOTAL DE MATERIAS MAL DISTRIBUIDAS' as seccion;
SELECT 
    COUNT(*) as materias_solo_cuatrimestre_1
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.id IN (
    SELECT c2.id
    FROM carreras c2
    JOIN materias m2 ON m2.carrera_id = c2.id
    GROUP BY c2.id
    HAVING COUNT(CASE WHEN m2.cuatrimestre = 2 THEN 1 END) = 0
);

SELECT '🔍 DIAGNÓSTICO COMPLETADO' as estado_final;