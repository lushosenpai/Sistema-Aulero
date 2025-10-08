-- =====================================================
-- CORRECCIÓN: DISTRIBUCIÓN DE MATERIAS ABOGACÍA POR CUATRIMESTRES
-- =====================================================
-- Problema: Todas las materias están en cuatrimestre 1
-- Solución: Redistribuir materias entre cuatrimestre 1 y 2

SELECT '🔧 CORRECCIÓN DISTRIBUCIÓN ABOGACÍA' as mensaje;

-- =====================================================
-- DIAGNÓSTICO ACTUAL
-- =====================================================

SELECT 'ESTADO ACTUAL - ANTES DE LA CORRECCIÓN' as seccion;
SELECT 
    anio,
    cuatrimestre,
    COUNT(*) as total_materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO'
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;

-- =====================================================
-- REDISTRIBUCIÓN PROPUESTA
-- =====================================================
-- 1° Año: Dividir 8 materias (4 en c/cuatrimestre)
-- 2° Año: Dividir 7 materias (3 en 1°, 4 en 2°)  
-- 3° Año: Dividir 8 materias (4 en c/cuatrimestre)
-- 4° Año: Dividir 9 materias (4 en 1°, 5 en 2°)
-- 5° Año: Dividir 6 materias (3 en c/cuatrimestre)

-- PRIMER AÑO: Pasar últimas 4 materias al 2° cuatrimestre
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 1
  AND m.codigo IN ('5', '6', '7', '8'); -- Últimas 4 materias del 1° año

-- SEGUNDO AÑO: Pasar últimas 4 materias al 2° cuatrimestre  
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 2
  AND m.codigo IN ('13', '14', '15'); -- Últimas 3 materias del 2° año
-- (El 2° año tiene 7 materias, dejamos 4 en 1° y 3 en 2°)

-- TERCER AÑO: Pasar últimas 4 materias al 2° cuatrimestre
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 3
  AND m.codigo IN ('20', '21', '22', '23'); -- Últimas 4 materias del 3° año

-- CUARTO AÑO: Pasar últimas 5 materias al 2° cuatrimestre
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 4
  AND m.codigo IN ('28', '29', '30', '31', '32'); -- Últimas 5 materias del 4° año

-- QUINTO AÑO: Pasar últimas 3 materias al 2° cuatrimestre
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' 
  AND m.anio = 5
  AND m.codigo IN ('36', '37', '39'); -- Últimas 3 materias del 5° año

-- =====================================================
-- VERIFICACIÓN POST-CORRECCIÓN
-- =====================================================

SELECT 'ESTADO DESPUÉS DE LA CORRECCIÓN' as seccion;
SELECT 
    anio,
    cuatrimestre,
    COUNT(*) as total_materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO'
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;

SELECT 'DETALLE POR AÑO Y CUATRIMESTRE' as seccion;
SELECT 
    CONCAT(anio, '° Año - ', cuatrimestre, '° Cuatrimestre') as periodo,
    GROUP_CONCAT(CONCAT(m.codigo, '-', LEFT(m.nombre, 30)) ORDER BY m.codigo SEPARATOR '; ') as materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO'
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;

-- =====================================================
-- PRUEBA ESPECÍFICA: 1° AÑO, 2° CUATRIMESTRE
-- =====================================================

SELECT 'PRUEBA: MATERIAS 1° AÑO, 2° CUATRIMESTRE ABOGACÍA' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' 
  AND m.anio = 1 
  AND m.cuatrimestre = 2
ORDER BY m.codigo;

SELECT '✅ CORRECCIÓN COMPLETADA - ABOGACÍA DISTRIBUIDA CORRECTAMENTE' as estado_final;