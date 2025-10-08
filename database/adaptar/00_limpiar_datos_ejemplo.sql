-- =====================================================
-- SCRIPT DE LIMPIEZA: DATOS DE EJEMPLO
-- Elimina todos los datos de ejemplo para empezar limpio
-- =====================================================

-- IMPORTANTE: Este script elimina TODOS los datos actuales
-- Úsalo solo si quieres empezar desde cero

-- Desactivar verificación de claves foráneas temporalmente
SET FOREIGN_KEY_CHECKS = 0;

-- Eliminar datos en orden inverso a las dependencias
-- (de hijo a padre para evitar problemas de FK)

-- 1. Eliminar horarios (depende de materias, profesores, aulas)
DELETE FROM horarios;

-- 2. Eliminar reservas (depende de aulas)
DELETE FROM reservas;

-- 3. Eliminar materias (depende de carreras)
DELETE FROM materias;

-- 4. Eliminar aulas (independiente)
DELETE FROM aulas;

-- 5. Eliminar profesores (independiente)
DELETE FROM profesores;

-- 6. Eliminar carreras (padre de materias)
DELETE FROM carreras;

-- Reactivar verificación de claves foráneas
SET FOREIGN_KEY_CHECKS = 1;

-- Resetear los contadores AUTO_INCREMENT para empezar desde 1
ALTER TABLE horarios AUTO_INCREMENT = 1;
ALTER TABLE reservas AUTO_INCREMENT = 1;
ALTER TABLE materias AUTO_INCREMENT = 1;
ALTER TABLE aulas AUTO_INCREMENT = 1;
ALTER TABLE profesores AUTO_INCREMENT = 1;
ALTER TABLE carreras AUTO_INCREMENT = 1;

-- Verificar que las tablas estén vacías
SELECT 'Verificación de limpieza:' as '';
SELECT 'carreras' as tabla, COUNT(*) as registros FROM carreras
UNION ALL
SELECT 'aulas', COUNT(*) FROM aulas
UNION ALL
SELECT 'materias', COUNT(*) FROM materias
UNION ALL
SELECT 'profesores', COUNT(*) FROM profesores
UNION ALL
SELECT 'horarios', COUNT(*) FROM horarios
UNION ALL
SELECT 'reservas', COUNT(*) FROM reservas;

-- Mensaje de confirmación
SELECT '✓ Base de datos limpiada correctamente' as resultado;
SELECT '✓ Ahora puedes importar los scripts de adaptación' as siguiente_paso;
