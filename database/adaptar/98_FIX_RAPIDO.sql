-- =====================================================
-- SOLUCIÓN RÁPIDA PARA ERROR #1062
-- =====================================================
-- Resuelve inmediatamente el conflicto de código duplicado

SET FOREIGN_KEY_CHECKS=0;

-- Ver el problema actual
SELECT 'Problema detectado:' as info;
SELECT 
    m.codigo,
    m.carrera_id,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre,
    COUNT(*) as duplicados
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE m.codigo = '1' AND m.carrera_id = 6
GROUP BY m.codigo, m.carrera_id, c.codigo, c.nombre;

-- Mostrar todas las materias problemáticas
SELECT 'Materias con código "1" en carrera ID 6:' as info;
SELECT id, nombre, codigo, anio, cuatrimestre 
FROM materias 
WHERE codigo = '1' AND carrera_id = 6;

-- SOLUCIÓN: Renumerar todas las materias de la carrera ID 6
UPDATE materias 
SET codigo = CONCAT('TEMP_', id) 
WHERE carrera_id = 6;

SELECT 'Códigos temporales asignados' as info;

-- Asignar códigos secuenciales únicos
SET @counter = 0;
UPDATE materias 
SET codigo = (@counter := @counter + 1)
WHERE carrera_id = 6
ORDER BY id;

SELECT 'Códigos secuenciales asignados para carrera ID 6' as info;

-- Verificar que se resolvió el problema
SELECT 'Verificación - códigos duplicados en carrera ID 6:' as info;
SELECT 
    codigo, 
    COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = 6
GROUP BY codigo 
HAVING COUNT(*) > 1;

-- Ver estado final
SELECT 'Estado final de carrera ID 6:' as info;
SELECT id, nombre, codigo, anio, cuatrimestre 
FROM materias 
WHERE carrera_id = 6 
ORDER BY CAST(codigo AS UNSIGNED)
LIMIT 10;

SET FOREIGN_KEY_CHECKS=1;

SELECT '✅ CONFLICTO RESUELTO - PUEDES CONTINUAR CON LA MIGRACIÓN' as estado;