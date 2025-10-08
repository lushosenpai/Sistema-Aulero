-- =====================================================
-- CORRECCION COMPLETA ABOGACIA - BASADA EN HORARIOS REALES
-- =====================================================

SELECT 'INICIO CORRECCION ABOGACIA' as mensaje;

-- =====================================================
-- DISTRIBUCION REAL EXTRAIDA DE HORARIOS
-- =====================================================

-- PRIMER AÑO
-- 1 Cuatrimestre: 1, 2, 3, 4
-- 2 Cuatrimestre: 5, 6, 7, 8
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 1 AND m.codigo IN ('1', '2', '3', '4');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 1 AND m.codigo IN ('5', '6', '7', '8');

-- SEGUNDO AÑO
-- 1 Cuatrimestre: 9, 10, 11
-- 2 Cuatrimestre: 12, 13, 14, 15
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 2 AND m.codigo IN ('9', '10', '11');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 2 AND m.codigo IN ('12', '13', '14', '15');

-- TERCER AÑO
-- 1 Cuatrimestre: 16, 17, 18, 19
-- 2 Cuatrimestre: 20, 21, 22, 23
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 3 AND m.codigo IN ('16', '17', '18', '19');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 3 AND m.codigo IN ('20', '21', '22', '23');

-- CUARTO AÑO
-- 1 Cuatrimestre: 24, 25, 26, 27
-- 2 Cuatrimestre: 28, 29, 30, 31, 32
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 4 AND m.codigo IN ('24', '25', '26', '27');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 4 AND m.codigo IN ('28', '29', '30', '31', '32');

-- QUINTO AÑO
-- 1 Cuatrimestre: 33, 34, 35
-- 2 Cuatrimestre: 36, 37, 38
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 5 AND m.codigo IN ('33', '34', '35');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 5 AND m.codigo IN ('36', '37', '38');

-- =====================================================
-- VERIFICACION
-- =====================================================

SELECT 'VERIFICACION FINAL' as seccion;

-- Prueba el caso original que fallaba
SELECT 'PRUEBA: 1 año 2 cuatrimestre' as prueba;
SELECT 
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO' AND m.anio = 1 AND m.cuatrimestre = 2
ORDER BY CAST(m.codigo AS UNSIGNED);

-- Resumen por año y cuatrimestre
SELECT 'DISTRIBUCION POR AÑO Y CUATRIMESTRE' as resumen;
SELECT 
    m.anio,
    m.cuatrimestre,
    COUNT(*) as cantidad
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'ABO'
GROUP BY m.anio, m.cuatrimestre
ORDER BY m.anio, m.cuatrimestre;

SELECT 'CORRECCION COMPLETADA' as estado_final;