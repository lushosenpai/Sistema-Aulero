-- =====================================================
-- VERIFICACIÓN POST-MIGRACIÓN
-- =====================================================
-- Script para verificar que la migración fue exitosa

SELECT '🎉 VERIFICACIÓN DE MIGRACIÓN EXITOSA 🎉' as mensaje;

-- =====================================================
-- RESUMEN GENERAL
-- =====================================================

SELECT 'TOTAL DE CARRERAS Y MATERIAS POR FACULTAD' as seccion;
SELECT 
    facultad,
    COUNT(DISTINCT c.id) as total_carreras,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY facultad
ORDER BY facultad;

SELECT 'DETALLE POR CARRERA' as seccion;
SELECT 
    c.codigo as codigo_carrera,
    c.nombre as nombre_carrera,
    c.facultad,
    COUNT(m.id) as total_materias,
    MIN(m.codigo) as primer_codigo,
    MAX(m.codigo) as ultimo_codigo
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre, c.facultad
ORDER BY c.facultad, c.nombre;

-- =====================================================
-- VERIFICACIONES ESPECÍFICAS
-- =====================================================

SELECT 'INGENIERÍA MECATRÓNICA (IM) - RECIÉN MIGRADA' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'IM'
ORDER BY m.anio, m.cuatrimestre, m.codigo
LIMIT 10;

SELECT 'VERIFICACIÓN DE CÓDIGOS ÚNICOS' as seccion;
SELECT 
    'Códigos duplicados encontrados' as verificacion,
    COUNT(*) as cantidad
FROM (
    SELECT codigo, carrera_id, COUNT(*) as dups
    FROM materias 
    GROUP BY codigo, carrera_id 
    HAVING COUNT(*) > 1
) duplicados;

SELECT 'CARRERAS SIN MATERIAS' as seccion;
SELECT 
    c.codigo,
    c.nombre,
    c.facultad
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
WHERE m.id IS NULL;

-- =====================================================
-- ESTADÍSTICAS FINALES
-- =====================================================

SELECT 'ESTADÍSTICAS GLOBALES' as seccion;
SELECT 
    (SELECT COUNT(*) FROM carreras) as total_carreras,
    (SELECT COUNT(*) FROM materias) as total_materias,
    (SELECT COUNT(*) FROM aulas) as total_aulas,
    (SELECT COUNT(DISTINCT facultad) FROM carreras) as total_facultades;

SELECT 'DISTRIBUCIÓN POR AÑO ACADÉMICO' as seccion;
SELECT 
    anio as año_academico,
    COUNT(*) as total_materias
FROM materias
GROUP BY anio
ORDER BY anio;

SELECT 'DISTRIBUCIÓN POR CUATRIMESTRE' as seccion;
SELECT 
    cuatrimestre,
    COUNT(*) as total_materias
FROM materias
GROUP BY cuatrimestre
ORDER BY cuatrimestre;

SELECT '✅ MIGRACIÓN COMPLETADA EXITOSAMENTE ✅' as estado_final;