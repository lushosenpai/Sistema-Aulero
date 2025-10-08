-- =====================================================
-- CORRECCION COMPLETA ABOGACIA - CODIGOS REALES
-- =====================================================

SELECT 'INICIO CORRECCION ABOGACIA CON CODIGOS REALES' as mensaje;

-- =====================================================
-- DISTRIBUCION REAL EXTRAIDA DE HORARIOS
-- =====================================================

-- PRIMER AÑO
-- 1 Cuatrimestre: ABO_0001, ABO_0002, ABO_0003, ABO_0004
-- 2 Cuatrimestre: ABO_0005, ABO_0006, ABO_0007, ABO_0008
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 1 AND m.codigo IN ('ABO_0001', 'ABO_0002', 'ABO_0003', 'ABO_0004');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 1 AND m.codigo IN ('ABO_0005', 'ABO_0006', 'ABO_0007', 'ABO_0008');

-- SEGUNDO AÑO
-- 1 Cuatrimestre: ABO_0009, ABO_0010, ABO_0011
-- 2 Cuatrimestre: ABO_0012, ABO_0013, ABO_0014, ABO_0015
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 2 AND m.codigo IN ('ABO_0009', 'ABO_0010', 'ABO_0011');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 2 AND m.codigo IN ('ABO_0012', 'ABO_0013', 'ABO_0014', 'ABO_0015');

-- TERCER AÑO
-- 1 Cuatrimestre: ABO_0016, ABO_0017, ABO_0018, ABO_0019
-- 2 Cuatrimestre: ABO_0020, ABO_0021, ABO_0022, ABO_0023
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 3 AND m.codigo IN ('ABO_0016', 'ABO_0017', 'ABO_0018', 'ABO_0019');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 3 AND m.codigo IN ('ABO_0020', 'ABO_0021', 'ABO_0022', 'ABO_0023');

-- CUARTO AÑO
-- 1 Cuatrimestre: ABO_0024, ABO_0025, ABO_0026, ABO_0027
-- 2 Cuatrimestre: ABO_0028, ABO_0029, ABO_0030, ABO_0031, ABO_0032
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 4 AND m.codigo IN ('ABO_0024', 'ABO_0025', 'ABO_0026', 'ABO_0027');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 4 AND m.codigo IN ('ABO_0028', 'ABO_0029', 'ABO_0030', 'ABO_0031', 'ABO_0032');

-- QUINTO AÑO
-- 1 Cuatrimestre: ABO_0033, ABO_0034, ABO_0035
-- 2 Cuatrimestre: ABO_0036, ABO_0037, ABO_0038
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 1
WHERE c.codigo = 'ABO' AND m.anio = 5 AND m.codigo IN ('ABO_0033', 'ABO_0034', 'ABO_0035');

UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.cuatrimestre = 2
WHERE c.codigo = 'ABO' AND m.anio = 5 AND m.codigo IN ('ABO_0036', 'ABO_0037', 'ABO_0038');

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
ORDER BY m.codigo;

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

SELECT 'CORRECCION COMPLETADA EXITOSAMENTE' as estado_final;