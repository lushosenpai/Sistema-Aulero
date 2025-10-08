-- ============================================
-- Script de Adaptación: Tec. Mantenimiento Industrial (TUMI)
-- Archivo: 22_adaptar_TUMI_materias.sql
-- Cantidad: 19 materias
-- ============================================

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Matemáticas', '1', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '1' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química General e Industrial', '2', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '2' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Fundamentos de Informática', '3', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '3' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Inglés Técnico', '4', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '4' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Organización Industrial y Costos', '5', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '5' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Física Básica', '6', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '6' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Sistemas de Representación', '7', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '7' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Sistemas de Representación Avanzado', '8', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '8' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Electricidad Básica', '9', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '9' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Electrónica General', '10', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '10' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Higiene y Seguridad Industrial', '11', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '11' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Mecánica Básica', '12', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '12' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Fundamentos de Ciencia y Resistencia de Materiales', '13', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '13' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Mantenimiento Eléctrico', '14', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '14' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Mecanismos y Elementos de Máquinas', '15', 3, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '15' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Máquinas, Herramientas y Soldadura en Mantenimiento Industrial', '16', 3, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '16' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Neumática Industrial', '17', 3, 1, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '17' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Gestión del Mantenimiento Industrial', '18', 3, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '18' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Mantenimiento Mecánico', '19', 3, 2, c.id FROM carreras c WHERE c.codigo = 'TUMI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '19' AND m.carrera_id = c.id);

SELECT 'TUMI - Tec. Mantenimiento Industrial' as carrera, COUNT(*) as total_materias FROM materias m JOIN carreras c ON m.carrera_id = c.id WHERE c.codigo = 'TUMI';
