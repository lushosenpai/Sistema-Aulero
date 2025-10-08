-- =====================================================
-- SCRIPT SIMPLIFICADO DE RESOLUCIÓN DE CONFLICTOS
-- =====================================================
-- Compatible con todas las versiones de MySQL
-- Resuelve el error: #1062 - Entrada duplicada para unique_codigo_carrera

SET FOREIGN_KEY_CHECKS=0;

-- =====================================================
-- DIAGNÓSTICO RÁPIDO
-- =====================================================

SELECT '=== DIAGNÓSTICO DE CÓDIGOS DUPLICADOS ===' as mensaje;

-- Ver carrera ID 6
SELECT 'Carrera con ID 6:' as info;
SELECT id, codigo, nombre, facultad FROM carreras WHERE id = 6;

-- Ver materias problemáticas
SELECT 'Materias en carrera ID 6:' as info;
SELECT id, nombre, codigo, anio, cuatrimestre 
FROM materias 
WHERE carrera_id = 6 
ORDER BY id;

-- =====================================================
-- SOLUCIÓN SIMPLE: CÓDIGOS ÚNICOS SECUENCIALES
-- =====================================================

SELECT '=== APLICANDO SOLUCIÓN SIMPLE ===' as mensaje;

-- Crear tabla temporal para generar códigos únicos
CREATE TEMPORARY TABLE temp_codigos AS
SELECT 
    m.id,
    m.carrera_id,
    c.codigo as carrera_codigo,
    CONCAT(c.codigo, LPAD(
        (SELECT COUNT(*) FROM materias m2 WHERE m2.carrera_id = m.carrera_id AND m2.id <= m.id), 
        3, '0'
    )) as nuevo_codigo
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
ORDER BY m.carrera_id, m.id;

-- Mostrar algunos ejemplos de códigos que se generarán
SELECT 'Ejemplos de nuevos códigos:' as info;
SELECT carrera_codigo, nuevo_codigo, id
FROM temp_codigos 
WHERE carrera_id = 6
LIMIT 10;

-- Backup de códigos originales si no existe la columna
SET @column_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS 
                     WHERE table_name = 'materias' AND column_name = 'codigo_original');

SET @sql = IF(@column_exists = 0, 
    'ALTER TABLE materias ADD COLUMN codigo_original VARCHAR(20) AFTER codigo',
    'SELECT "Columna codigo_original ya existe" as info');

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Guardar códigos originales
UPDATE materias SET codigo_original = codigo WHERE codigo_original IS NULL OR codigo_original = '';

-- Aplicar nuevos códigos únicos
UPDATE materias m
JOIN temp_codigos t ON m.id = t.id
SET m.codigo = t.nuevo_codigo;

SELECT 'Nuevos códigos aplicados exitosamente' as info;

-- =====================================================
-- VERIFICACIÓN FINAL
-- =====================================================

SELECT '=== VERIFICACIÓN FINAL ===' as mensaje;

-- Verificar que no hay duplicados
SELECT 'Códigos duplicados (debe estar vacío):' as info;
SELECT 
    codigo, 
    carrera_id,
    COUNT(*) as cantidad
FROM materias 
GROUP BY codigo, carrera_id 
HAVING COUNT(*) > 1;

-- Estado de carrera ID 6
SELECT 'Estado final carrera ID 6:' as info;
SELECT id, nombre, codigo, codigo_original, anio, cuatrimestre 
FROM materias 
WHERE carrera_id = 6 
ORDER BY id
LIMIT 10;

-- Resumen general
SELECT 'Resumen por carrera:' as info;
SELECT 
    c.codigo as carrera,
    c.nombre,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre
ORDER BY c.facultad, c.nombre;

-- Limpiar tabla temporal
DROP TEMPORARY TABLE temp_codigos;

SET FOREIGN_KEY_CHECKS=1;

SELECT '✅ CONFLICTOS RESUELTOS - SISTEMA LISTO PARA MIGRACIÓN' as estado;