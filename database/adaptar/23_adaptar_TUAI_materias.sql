-- ============================================
-- Script de Adaptación: Tec. Automatización Industrial (TUAI)
-- Archivo: 23_adaptar_TUAI_materias.sql
-- Cantidad: 16 materias
-- ============================================

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Inglés', '1', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '1' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Matemática', '2', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '2' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Informática', '3', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '3' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Introducción a la programación', '4', 1, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '4' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Física General', '5', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '5' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Electrónica General Aplicada', '6', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '6' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Electricidad General Aplicada', '7', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '7' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Automatización Industrial I', '8', 1, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '8' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Automatización Industrial II', '9', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '9' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Programación y Desarrollo con Microcontroladores I', '10', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '10' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Supervisión, Adquisición y Control de Datos', '11', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '11' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Equipos y Dispositivos Industriales', '12', 2, 1, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '12' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Automatización Electroneumática', '13', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '13' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Programación y Desarrollo con Microcontroladores II', '14', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '14' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Mantenimiento de PC y Periféricos', '15', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '15' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Proyectos Integradores', '16', 2, 2, c.id FROM carreras c WHERE c.codigo = 'TUAI' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '16' AND m.carrera_id = c.id);

SELECT 'TUAI - Tec. Automatización Industrial' as carrera, COUNT(*) as total_materias FROM materias m JOIN carreras c ON m.carrera_id = c.id WHERE c.codigo = 'TUAI';
