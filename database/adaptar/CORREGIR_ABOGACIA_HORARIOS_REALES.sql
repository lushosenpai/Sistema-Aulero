-- =====================================================
-- CORRECCIÓN ABOGACÍA - BASADA EN HORARIOS REALES
-- =====================================================
-- Distribución exacta extraída de los horarios del sistema anterior

SELECT '🔧 CORRECCIÓN ABOGACÍA - DISTRIBUCIÓN REAL' as mensaje;

-- =====================================================
-- DISTRIBUCIÓN REAL PRIMER AÑO
-- =====================================================
-- 1° Cuatrimestre: códigos 1, 2, 3, 4
-- 2° Cuatrimestre: códigos 5, 6, 7, 8

-- Verificar estado actual
SELECT 'ESTADO ACTUAL - ANTES DE CORRECCIÓN' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.cuatrimestre,
    CASE 
        WHEN m.cuatrimestre = 1 THEN '1° Cuatrimestre'
        WHEN m.cuatrimestre = 2 THEN '2° Cuatrimestre'
        ELSE 'Sin asignar'
    END as periodo_actual
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' AND m.anio = 1
ORDER BY CAST(m.codigo AS UNSIGNED);

-- CORRECCIÓN: Mover materias 5,6,7,8 al 2° cuatrimestre
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 1
  AND m.codigo IN ('5', '6', '7', '8');

-- Verificar que materias 1,2,3,4 estén en 1° cuatrimestre (ya deberían estar)
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' 
  AND m.anio = 1
  AND m.codigo IN ('1', '2', '3', '4');

-- =====================================================
-- VERIFICACIÓN ESPECÍFICA 1° AÑO
-- =====================================================

SELECT 'VERIFICACIÓN 1° AÑO - DESPUÉS DE CORRECCIÓN' as seccion;

SELECT '1° CUATRIMESTRE (debe coincidir con horario)' as detalle;
SELECT 
    m.codigo,
    m.nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' 
  AND m.anio = 1 
  AND m.cuatrimestre = 1
ORDER BY CAST(m.codigo AS UNSIGNED);

SELECT '2° CUATRIMESTRE (debe coincidir con horario)' as detalle;
SELECT 
    m.codigo,
    m.nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' 
  AND m.anio = 1 
  AND m.cuatrimestre = 2
ORDER BY CAST(m.codigo AS UNSIGNED);

-- =====================================================
-- DISTRIBUCIÓN AÑOS RESTANTES (EQUILIBRADA)
-- =====================================================
-- Para los otros años aplicamos distribución equilibrada
-- hasta tener sus horarios específicos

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
  AND m.codigo IN ('36', '37', '38'); -- Últimas 3 del 5° año (ajustado - hay código 38, no 39)

-- =====================================================
-- RESUMEN FINAL
-- =====================================================

SELECT 'DISTRIBUCIÓN FINAL ABOGACÍA' as seccion;
SELECT 
    CONCAT(m.anio, '° Año - ', m.cuatrimestre, '° Cuatrimestre') as periodo,
    COUNT(*) as cantidad_materias,
    GROUP_CONCAT(CONCAT(m.codigo, '-', LEFT(m.nombre, 25)) ORDER BY CAST(m.codigo AS UNSIGNED) SEPARATOR '; ') as materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO'
GROUP BY m.anio, m.cuatrimestre
ORDER BY m.anio, m.cuatrimestre;

-- Prueba final: el filtro que no funcionaba
SELECT 'PRUEBA FILTRO: Abogacía 1° año 2° cuatrimestre' as prueba_final;
SELECT 
    COUNT(*) as total_encontradas,
    GROUP_CONCAT(m.nombre ORDER BY CAST(m.codigo AS UNSIGNED) SEPARATOR ', ') as materias_encontradas
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' 
  AND m.anio = 1 
  AND m.cuatrimestre = 2;

SELECT '✅ CORRECCIÓN COMPLETADA - BASADA EN HORARIOS REALES' as estado_final;