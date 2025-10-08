-- =====================================================
-- VERIFICACIÓN COMPLETA: DISTRIBUCIÓN DE MATERIAS POR CUATRIMESTRES
-- =====================================================

SELECT '🔍 DIAGNÓSTICO COMPLETO DE TODAS LAS CARRERAS' as mensaje;

-- =====================================================
-- 1. RESUMEN GENERAL POR CARRERA
-- =====================================================

SELECT 'RESUMEN: CARRERAS CON PROBLEMAS DE DISTRIBUCIÓN' as seccion;

SELECT 
    c.codigo as carrera,
    c.nombre as nombre_carrera,
    COUNT(DISTINCT m.cuatrimestre) as cuatrimestres_usados,
    COUNT(*) as total_materias,
    SUM(CASE WHEN m.cuatrimestre = 1 THEN 1 ELSE 0 END) as materias_cuatrimestre_1,
    SUM(CASE WHEN m.cuatrimestre = 2 THEN 1 ELSE 0 END) as materias_cuatrimestre_2,
    CASE 
        WHEN COUNT(DISTINCT m.cuatrimestre) = 1 THEN '⚠️  PROBLEMA: Solo usa 1 cuatrimestre'
        WHEN SUM(CASE WHEN m.cuatrimestre = 2 THEN 1 ELSE 0 END) = 0 THEN '🚨 CRÍTICO: Todas en cuatrimestre 1'
        ELSE '✅ OK: Distribuida'
    END as estado
FROM carreras c
LEFT JOIN materias m ON c.id = m.carrera_id
GROUP BY c.id, c.codigo, c.nombre
ORDER BY 
    CASE WHEN COUNT(DISTINCT m.cuatrimestre) = 1 THEN 1 ELSE 2 END,
    c.codigo;

-- =====================================================
-- 2. DETALLE DE CARRERAS PROBLEMÁTICAS
-- =====================================================

SELECT 'CARRERAS QUE NECESITAN CORRECCIÓN' as seccion;

SELECT 
    c.codigo,
    c.nombre,
    m.anio,
    COUNT(*) as materias_por_anio,
    GROUP_CONCAT(DISTINCT m.cuatrimestre ORDER BY m.cuatrimestre) as cuatrimestres_usados
FROM carreras c
JOIN materias m ON c.id = m.carrera_id
WHERE c.id IN (
    SELECT DISTINCT c2.id 
    FROM carreras c2
    JOIN materias m2 ON c2.id = m2.carrera_id
    GROUP BY c2.id
    HAVING COUNT(DISTINCT m2.cuatrimestre) = 1
)
GROUP BY c.id, c.codigo, c.nombre, m.anio
ORDER BY c.codigo, m.anio;

-- =====================================================
-- 3. ANÁLISIS ESPECÍFICO POR AÑO
-- =====================================================

SELECT 'DISTRIBUCIÓN DETALLADA POR AÑO Y CUATRIMESTRE' as seccion;

SELECT 
    c.codigo as carrera,
    CONCAT(m.anio, '° año') as año,
    m.cuatrimestre,
    COUNT(*) as cantidad_materias
FROM carreras c
JOIN materias m ON c.id = m.carrera_id
GROUP BY c.id, c.codigo, m.anio, m.cuatrimestre
ORDER BY c.codigo, m.anio, m.cuatrimestre;

SELECT '📊 DIAGNÓSTICO COMPLETADO' as estado_final;