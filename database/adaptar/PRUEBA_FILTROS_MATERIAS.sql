-- =====================================================
-- SCRIPT DE PRUEBA PARA FILTROS DE MATERIAS
-- =====================================================
-- Verifica que los filtros de año y cuatrimestre funcionen correctamente

SELECT '🧪 PRUEBA DE FILTROS DE MATERIAS' as mensaje;

-- =====================================================
-- VERIFICAR DATOS DISPONIBLES
-- =====================================================

SELECT 'AÑOS DISPONIBLES EN EL SISTEMA' as seccion;
SELECT DISTINCT anio, COUNT(*) as total_materias
FROM materias 
GROUP BY anio 
ORDER BY anio;

SELECT 'CUATRIMESTRES DISPONIBLES EN EL SISTEMA' as seccion;
SELECT DISTINCT cuatrimestre, COUNT(*) as total_materias
FROM materias 
GROUP BY cuatrimestre 
ORDER BY cuatrimestre;

SELECT 'DISTRIBUCIÓN POR AÑO Y CUATRIMESTRE' as seccion;
SELECT 
    anio,
    cuatrimestre,
    COUNT(*) as total_materias
FROM materias 
GROUP BY anio, cuatrimestre 
ORDER BY anio, cuatrimestre;

-- =====================================================
-- PRUEBAS ESPECÍFICAS DE FILTROS
-- =====================================================

-- Caso 1: Filtro por carrera específica (ejemplo: Ingeniería Mecatrónica)
SELECT 'PRUEBA 1: Materias de Ingeniería Mecatrónica' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'IM'
ORDER BY m.anio, m.cuatrimestre, m.codigo;

-- Caso 2: Filtro por año específico (1er año)
SELECT 'PRUEBA 2: Todas las materias de 1er año' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.cuatrimestre,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE m.anio = 1
ORDER BY c.codigo, m.cuatrimestre, m.codigo
LIMIT 20;

-- Caso 3: Filtro por cuatrimestre específico (1er cuatrimestre)
SELECT 'PRUEBA 3: Todas las materias de 1er cuatrimestre' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.anio,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE m.cuatrimestre = 1
ORDER BY c.codigo, m.anio, m.codigo
LIMIT 20;

-- Caso 4: Filtro combinado (IM + 1er año + 1er cuatrimestre)
SELECT 'PRUEBA 4: IM - 1er año - 1er cuatrimestre' as seccion;
SELECT 
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'IM' 
  AND m.anio = 1 
  AND m.cuatrimestre = 1
ORDER BY m.codigo;

-- =====================================================
-- VERIFICAR ESTRUCTURA DE RESPUESTA API
-- =====================================================

SELECT 'ESTRUCTURA ESPERADA PARA LA API' as seccion;
SELECT 
    m.id,
    m.nombre,
    m.codigo,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales,
    m.carrera_id,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'IM' 
  AND m.anio = 1 
  AND m.cuatrimestre = 1
ORDER BY m.codigo;

-- =====================================================
-- CONTADORES PARA VALIDACIÓN
-- =====================================================

SELECT 'CONTADORES DE VALIDACIÓN' as seccion;

SELECT 
    'Total materias en sistema' as descripcion,
    COUNT(*) as cantidad
FROM materias
UNION ALL
SELECT 
    'Materias con año válido (1-5)',
    COUNT(*)
FROM materias 
WHERE anio BETWEEN 1 AND 5
UNION ALL
SELECT 
    'Materias con cuatrimestre válido (1-2)',
    COUNT(*)
FROM materias 
WHERE cuatrimestre BETWEEN 1 AND 2
UNION ALL
SELECT 
    'Materias de Ingeniería Mecatrónica total',
    COUNT(*)
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'IM';

SELECT '✅ PRUEBAS DE FILTROS COMPLETADAS' as estado_final;