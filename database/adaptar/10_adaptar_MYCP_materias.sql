-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS MYCP (Martillero y Corredor Público)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 21 materias

-- Martillero y Corredor Público (MYCP) - 21 materias
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado I', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción a la Economía', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Comunicación del Conocimiento', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Seminario de Computación', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado II', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Elementos de Matemática', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Elementos de Derecho Tributario', '8', 1, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado III - Contratos', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Constitucional y Administrativo', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Subasta y Remate', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Cálculo Financiero', '12', 2, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado IV - Derechos Reales', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Topografía y geodesia', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Tasaciones', '15', 2, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica I', '16', 2, 2, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado V  Derecho Registral', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sociología', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Técnicas de Comercialización', '19', 3, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Organización y Ética', '20', 3, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica II', '21', 3, 1, (SELECT id FROM carreras WHERE codigo = 'MYCP'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'MYCP');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'MYCP');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'MYCP')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
