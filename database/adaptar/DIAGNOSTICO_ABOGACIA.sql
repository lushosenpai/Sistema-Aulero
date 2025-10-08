-- =====================================================
-- DIAGNÓSTICO: MATERIAS DE ABOGACÍA NO ENCONTRADAS
-- =====================================================
-- Investigar por qué no hay materias para Abogacía 1° año 2° cuatrimestre

SELECT '🔍 DIAGNÓSTICO DE MATERIAS ABOGACÍA' as mensaje;

-- =====================================================
-- VERIFICAR CARRERA ABOGACÍA
-- =====================================================

SELECT 'INFORMACIÓN DE CARRERA ABOGACÍA' as seccion;
SELECT 
    id,
    codigo,
    nombre,
    facultad
FROM carreras 
WHERE nombre LIKE '%Abogac%' OR codigo LIKE '%ABO%' OR codigo LIKE '%DER%';

-- =====================================================
-- VERIFICAR TODAS LAS MATERIAS DE ABOGACÍA
-- =====================================================

SELECT 'TODAS LAS MATERIAS DE ABOGACÍA (SIN FILTROS)' as seccion;
SELECT 
    m.id,
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.nombre LIKE '%Abogac%' OR c.codigo LIKE '%ABO%' OR c.codigo LIKE '%DER%'
ORDER BY m.anio, m.cuatrimestre, m.codigo;

-- =====================================================
-- VERIFICAR DISTRIBUCIÓN POR AÑO Y CUATRIMESTRE
-- =====================================================

SELECT 'DISTRIBUCIÓN DE MATERIAS ABOGACÍA POR AÑO/CUATRIMESTRE' as seccion;
SELECT 
    m.anio,
    m.cuatrimestre,
    COUNT(*) as total_materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.nombre LIKE '%Abogac%' OR c.codigo LIKE '%ABO%' OR c.codigo LIKE '%DER%'
GROUP BY m.anio, m.cuatrimestre
ORDER BY m.anio, m.cuatrimestre;

-- =====================================================
-- BÚSQUEDA ESPECÍFICA: 1° AÑO, 2° CUATRIMESTRE
-- =====================================================

SELECT 'MATERIAS ABOGACÍA - 1° AÑO, 2° CUATRIMESTRE' as seccion;
SELECT 
    m.id,
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE (c.nombre LIKE '%Abogac%' OR c.codigo LIKE '%ABO%' OR c.codigo LIKE '%DER%')
  AND m.anio = 1
  AND m.cuatrimestre = 2;

-- =====================================================
-- VERIFICAR TODAS LAS MATERIAS DE 1° AÑO ABOGACÍA
-- =====================================================

SELECT 'TODAS LAS MATERIAS DE 1° AÑO ABOGACÍA (AMBOS CUATRIMESTRES)' as seccion;
SELECT 
    m.id,
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE (c.nombre LIKE '%Abogac%' OR c.codigo LIKE '%ABO%' OR c.codigo LIKE '%DER%')
  AND m.anio = 1
ORDER BY m.cuatrimestre, m.codigo;

-- =====================================================
-- VERIFICAR CÓDIGOS DE CARRERA EXACTOS
-- =====================================================

SELECT 'CÓDIGOS EXACTOS DE CARRERAS RELACIONADAS CON DERECHO' as seccion;
SELECT DISTINCT
    c.id,
    c.codigo,
    c.nombre,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
WHERE c.nombre LIKE '%bog%' 
   OR c.nombre LIKE '%erecho%'
   OR c.nombre LIKE '%Jur%'
   OR c.codigo IN ('ABO', 'DER', 'ABOG', 'DERECHO')
GROUP BY c.id, c.codigo, c.nombre
ORDER BY c.nombre;

-- =====================================================
-- VERIFICAR ESTRUCTURA DE DATOS
-- =====================================================

SELECT 'VERIFICAR TIPOS DE DATOS EN CAMPOS AÑO Y CUATRIMESTRE' as seccion;
SELECT 
    'Valores únicos en campo año' as descripcion,
    GROUP_CONCAT(DISTINCT anio ORDER BY anio) as valores
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.nombre LIKE '%bog%'
UNION ALL
SELECT 
    'Valores únicos en campo cuatrimestre',
    GROUP_CONCAT(DISTINCT cuatrimestre ORDER BY cuatrimestre)
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.nombre LIKE '%bog%';

-- =====================================================
-- QUERY DE PRUEBA CON CONVERSIÓN DE TIPOS
-- =====================================================

SELECT 'PRUEBA CON CONVERSIÓN DE TIPOS' as seccion;
SELECT 
    m.id,
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    CAST(m.anio AS CHAR) as anio_str,
    CAST(m.cuatrimestre AS CHAR) as cuatrimestre_str
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.nombre LIKE '%bog%'
  AND CAST(m.anio AS UNSIGNED) = 1
  AND CAST(m.cuatrimestre AS UNSIGNED) = 2;

SELECT '🔍 DIAGNÓSTICO COMPLETADO' as estado_final;