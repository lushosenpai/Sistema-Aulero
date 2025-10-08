-- ============================================
-- Script de Adaptación: Bromatología (BRO)
-- Archivo: 21_adaptar_BRO_materias.sql
-- Cantidad: 20 materias (tecnicatura 3 años)
-- ============================================

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Matemática', '1', 1, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '1' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química General e Inorgánica', '2', 1, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '2' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Biología', '3', 1, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '3' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Física', '4', 1, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '4' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química Orgánica', '5', 1, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '5' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Elementos de Computación', '6', 1, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '6' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química Analítica General', '7', 2, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '7' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Estadística', '8', 2, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '8' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química Biológica Elemental', '9', 2, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '9' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Microbiología de Alimentos', '10', 2, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '10' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química Analítica Instrumental', '11', 2, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '11' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Materias Primas', '12', 2, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '12' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Acreditación de Inglés', '13', 2, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '13' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Legislación', '14', 3, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '14' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Manufactura de los Alimentos', '15', 3, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '15' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Química y Bioquímica de Alimentos', '16', 3, 1, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '16' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Análisis de Alimentos', '17', 3, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '17' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Saneamiento, Seguridad y Gestión Ambiental', '18', 3, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '18' AND m.carrera_id = c.id);
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id) SELECT 'Análisis Sensorial de Alimentos', '19', 3, 2, c.id FROM carreras c WHERE c.codigo = 'BRO' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '19' AND m.carrera_id = c.id);

SELECT 'BRO - Bromatología' as carrera, COUNT(*) as total_materias FROM materias m JOIN carreras c ON m.carrera_id = c.id WHERE c.codigo = 'BRO';
