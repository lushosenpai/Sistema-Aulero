-- =====================================================
-- SCRIPT DE RESOLUCIÓN DE CONFLICTOS DE CÓDIGOS
-- =====================================================
-- Ejecutar ANTES del script de migración principal
-- Resuelve el error: #1062 - Entrada duplicada '1-6' para la clave 'unique_codigo_carrera'

SET FOREIGN_KEY_CHECKS=0;

-- =====================================================
-- DIAGNÓSTICO DEL PROBLEMA
-- =====================================================

SELECT '=== DIAGNÓSTICO DE CÓDIGOS DUPLICADOS ===' as mensaje;

-- Identificar la carrera con ID 6
SELECT 'Carrera con ID 6:' as info;
SELECT id, codigo, nombre, facultad FROM carreras WHERE id = 6;

-- Ver materias en esa carrera
SELECT 'Materias en carrera ID 6:' as info;
SELECT id, nombre, codigo, anio, cuatrimestre 
FROM materias 
WHERE carrera_id = 6 
ORDER BY CAST(codigo AS UNSIGNED);

-- Buscar códigos duplicados globalmente
SELECT 'Códigos duplicados en el sistema:' as info;
SELECT 
    m.codigo,
    m.carrera_id,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre,
    COUNT(*) as cantidad
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
GROUP BY m.codigo, m.carrera_id, c.codigo, c.nombre
HAVING COUNT(*) > 1
ORDER BY m.codigo;

-- =====================================================
-- RESOLUCIÓN: NORMALIZAR CÓDIGOS DE MATERIAS
-- =====================================================

SELECT '=== INICIANDO NORMALIZACIÓN DE CÓDIGOS ===' as mensaje;

-- PASO 1: Backup de códigos actuales
ALTER TABLE materias ADD COLUMN codigo_original VARCHAR(20) AFTER codigo;
UPDATE materias SET codigo_original = codigo WHERE codigo_original IS NULL;

SELECT 'Backup de códigos originales completado' as info;

-- PASO 2: Generar códigos únicos por carrera usando prefijo
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.codigo = CONCAT(c.codigo, '_', LPAD(m.id, 4, '0'))
WHERE m.codigo REGEXP '^[0-9]+$';

SELECT 'Códigos numéricos convertidos a formato único' as info;

-- PASO 3: Resolver códigos ya con prefijo que puedan tener conflictos
-- Usar una aproximación compatible con MySQL sin ROW_NUMBER en UPDATE
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
JOIN (
    SELECT 
        m2.id,
        CONCAT(c2.codigo, '_', LPAD(
            (SELECT COUNT(*) FROM materias m3 WHERE m3.carrera_id = m2.carrera_id AND m3.id <= m2.id), 
            3, '0'
        )) as nuevo_codigo
    FROM materias m2
    JOIN carreras c2 ON m2.carrera_id = c2.id
    WHERE m2.codigo LIKE CONCAT(c2.codigo, '%')
      AND EXISTS (
        SELECT 1 FROM materias m4 
        WHERE m4.codigo = m2.codigo 
        AND m4.carrera_id = m2.carrera_id 
        AND m4.id != m2.id
      )
) seq ON m.id = seq.id
SET m.codigo = seq.nuevo_codigo;

SELECT 'Códigos con prefijo duplicados resueltos' as info;

-- =====================================================
-- VERIFICACIÓN FINAL
-- =====================================================

SELECT '=== VERIFICACIÓN POST-NORMALIZACIÓN ===' as mensaje;

-- Verificar que no hay más duplicados
SELECT 'Códigos duplicados restantes:' as info;
SELECT 
    codigo, 
    carrera_id,
    COUNT(*) as cantidad
FROM materias 
GROUP BY codigo, carrera_id 
HAVING COUNT(*) > 1;

-- Ver estado de la carrera ID 6
SELECT 'Estado final de carrera ID 6:' as info;
SELECT id, nombre, codigo, codigo_original, anio, cuatrimestre 
FROM materias 
WHERE carrera_id = 6 
ORDER BY id;

-- Resumen por carrera
SELECT 'Resumen de materias por carrera:' as info;
SELECT 
    c.codigo as carrera,
    c.nombre,
    COUNT(m.id) as total_materias,
    MIN(m.codigo) as primer_codigo,
    MAX(m.codigo) as ultimo_codigo
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre
ORDER BY c.facultad, c.nombre;

SET FOREIGN_KEY_CHECKS=1;

SELECT '✅ CONFLICTOS DE CÓDIGOS RESUELTOS' as estado;
SELECT 'Ahora puedes ejecutar el script de migración principal' as instruccion;