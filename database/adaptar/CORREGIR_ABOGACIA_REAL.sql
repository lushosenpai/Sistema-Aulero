-- =====================================================
-- CORRECCIÓN BASADA EN HORARIO REAL DE ABOGACÍA
-- =====================================================
-- Basado en el sistema anterior que muestra la distribución real

SELECT '🔧 CORRECCIÓN ABOGACÍA BASADA EN HORARIO REAL' as mensaje;

-- =====================================================
-- ANÁLISIS DEL HORARIO REAL
-- =====================================================
-- Del horario mostrado para "1° año - 2° cuatrimestre":
-- - Historia Institucional Argentina (código 5)
-- - Ciencia Política y Teoría del Estado (código 8) 
-- - Nociones de Economía (código 6)
-- - Derecho Privado - Parte General (código 7)

-- Esto significa que las materias 5,6,7,8 del 1° año VAN al 2° cuatrimestre
-- Las materias 1,2,3,4 del 1° año quedarían en el 1° cuatrimestre

-- =====================================================
-- CORRECCIÓN ESPECÍFICA PRIMER AÑO
-- =====================================================

-- Verificar estado actual
SELECT 'ESTADO ACTUAL 1° AÑO ABOGACÍA' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.cuatrimestre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' AND m.anio = 1
ORDER BY CAST(m.codigo AS UNSIGNED);

-- Mover materias 5,6,7,8 al 2° cuatrimestre (según horario real)
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 1
  AND m.codigo IN ('5', '6', '7', '8');

-- Verificar resultado
SELECT 'DESPUÉS DE CORRECCIÓN 1° AÑO' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.cuatrimestre,
    CASE 
        WHEN m.cuatrimestre = 1 THEN '1° Cuatrimestre'
        WHEN m.cuatrimestre = 2 THEN '2° Cuatrimestre'
    END as periodo
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' AND m.anio = 1
ORDER BY m.cuatrimestre, CAST(m.codigo AS UNSIGNED);

-- =====================================================
-- PARA LOS OTROS AÑOS - DISTRIBUCIÓN EQUILIBRADA
-- =====================================================
-- Sin el horario específico de otros años, aplicamos distribución equilibrada

-- 2° AÑO: 7 materias total - 4 en 1°, 3 en 2°
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 2
  AND m.codigo IN ('13', '14', '15'); -- Últimas 3 del 2° año

-- 3° AÑO: 8 materias total - 4 en cada cuatrimestre  
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 3
  AND m.codigo IN ('20', '21', '22', '23'); -- Últimas 4 del 3° año

-- 4° AÑO: 9 materias total - 4 en 1°, 5 en 2°
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 4
  AND m.codigo IN ('28', '29', '30', '31', '32'); -- Últimas 5 del 4° año

-- 5° AÑO: 6 materias total - 3 en cada cuatrimestre
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 5
  AND m.codigo IN ('36', '37', '38'); -- Últimas 3 del 5° año

-- =====================================================
-- VERIFICACIÓN FINAL
-- =====================================================

SELECT 'DISTRIBUCIÓN FINAL POR AÑO Y CUATRIMESTRE' as seccion;
SELECT 
    CONCAT(m.anio, '° Año - ', m.cuatrimestre, '° Cuatrimestre') as periodo,
    COUNT(*) as cantidad_materias,
    GROUP_CONCAT(CONCAT(m.codigo, '-', LEFT(m.nombre, 25)) ORDER BY CAST(m.codigo AS UNSIGNED) SEPARATOR '; ') as materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO'
GROUP BY m.anio, m.cuatrimestre
ORDER BY m.anio, m.cuatrimestre;

-- Verificar específicamente 1° año 2° cuatrimestre
SELECT 'VERIFICACIÓN: 1° AÑO 2° CUATRIMESTRE (debe coincidir con horario)' as seccion;
SELECT 
    m.codigo,
    m.nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' 
  AND m.anio = 1 
  AND m.cuatrimestre = 2
ORDER BY CAST(m.codigo AS UNSIGNED);

SELECT '✅ CORRECCIÓN COMPLETADA - BASADA EN HORARIO REAL' as estado_final;