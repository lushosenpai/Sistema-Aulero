-- =====================================================
-- CORRECCIÓN MASIVA: DISTRIBUCIÓN DE MATERIAS POR CUATRIMESTRES
-- =====================================================
-- Detecta y corrige automáticamente todas las carreras con problemas

SELECT '🔧 CORRECCIÓN MASIVA DE DISTRIBUCIÓN POR CUATRIMESTRES' as mensaje;

-- =====================================================
-- 1. DIAGNÓSTICO INICIAL
-- =====================================================

SELECT 'ESTADO ANTES DE LA CORRECCIÓN' as seccion;

CREATE TEMPORARY TABLE carreras_problematicas AS
SELECT 
    c.id as carrera_id,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre,
    COUNT(*) as total_materias,
    COUNT(DISTINCT m.cuatrimestre) as cuatrimestres_usados
FROM carreras c
JOIN materias m ON c.id = m.carrera_id
GROUP BY c.id, c.codigo, c.nombre
HAVING COUNT(DISTINCT m.cuatrimestre) = 1;

SELECT 
    carrera_codigo,
    carrera_nombre,
    total_materias,
    'Todas en cuatrimestre 1' as problema
FROM carreras_problematicas
ORDER BY carrera_codigo;

-- =====================================================
-- 2. CORRECCIÓN AUTOMÁTICA POR CARRERA
-- =====================================================

-- Para cada carrera problemática, redistribuir materias:
-- - Si el año tiene materias pares: mitad en cada cuatrimestre
-- - Si el año tiene materias impares: 
--   * 1 materia menos en cuatrimestre 1
--   * 1 materia más en cuatrimestre 2

-- CORRECCIÓN PARA TODAS LAS CARRERAS PROBLEMÁTICAS
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
JOIN carreras_problematicas cp ON c.id = cp.carrera_id
SET m.cuatrimestre = 2
WHERE m.id IN (
    -- Seleccionar aproximadamente la mitad de las materias de cada año
    -- usando el ID como criterio para una distribución equilibrada
    SELECT sub.id FROM (
        SELECT 
            m2.id,
            m2.carrera_id,
            m2.anio,
            ROW_NUMBER() OVER (PARTITION BY m2.carrera_id, m2.anio ORDER BY m2.id) as rn,
            COUNT(*) OVER (PARTITION BY m2.carrera_id, m2.anio) as total_anio
        FROM materias m2
        JOIN carreras_problematicas cp2 ON m2.carrera_id = cp2.carrera_id
    ) sub
    WHERE sub.rn > FLOOR(sub.total_anio / 2)
);

-- =====================================================
-- 3. VERIFICACIÓN POST-CORRECCIÓN
-- =====================================================

SELECT 'ESTADO DESPUÉS DE LA CORRECCIÓN' as seccion;

SELECT 
    c.codigo as carrera,
    c.nombre,
    COUNT(*) as total_materias,
    SUM(CASE WHEN m.cuatrimestre = 1 THEN 1 ELSE 0 END) as cuatrimestre_1,
    SUM(CASE WHEN m.cuatrimestre = 2 THEN 1 ELSE 0 END) as cuatrimestre_2,
    COUNT(DISTINCT m.cuatrimestre) as cuatrimestres_usados
FROM carreras c
JOIN materias m ON c.id = m.carrera_id
WHERE c.id IN (SELECT carrera_id FROM carreras_problematicas)
GROUP BY c.id, c.codigo, c.nombre
ORDER BY c.codigo;

-- =====================================================
-- 4. RESUMEN FINAL DE TODAS LAS CARRERAS
-- =====================================================

SELECT 'RESUMEN FINAL: TODAS LAS CARRERAS' as seccion;

SELECT 
    c.codigo as carrera,
    COUNT(*) as total_materias,
    SUM(CASE WHEN m.cuatrimestre = 1 THEN 1 ELSE 0 END) as cuatrimestre_1,
    SUM(CASE WHEN m.cuatrimestre = 2 THEN 1 ELSE 0 END) as cuatrimestre_2,
    COUNT(DISTINCT m.cuatrimestre) as cuatrimestres_activos,
    CASE 
        WHEN COUNT(DISTINCT m.cuatrimestre) = 2 THEN '✅ OK'
        ELSE '⚠️  REVISAR'
    END as estado
FROM carreras c
LEFT JOIN materias m ON c.id = m.carrera_id
GROUP BY c.id, c.codigo
ORDER BY c.codigo;

-- Limpiar tabla temporal
DROP TEMPORARY TABLE carreras_problematicas;

SELECT '✅ CORRECCIÓN MASIVA COMPLETADA' as estado_final;