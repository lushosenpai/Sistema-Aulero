-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS TUAT (Tec. Acompañamiento Terapéutico)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 20 materias
-- NOTA: Materias anuales (cuatrimestre=0) se convierten a cuatrimestre=1

-- Tecnicatura Universitaria en Acompañamiento Terapéutico (TUAT) - 20 materias
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Acompañamiento Terapéutico I', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Psicología General y del Desarrollo', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'El Arte como Herramienta Terapéutica', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Comprensión y Producción de Textos', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sociología de la Salud', '5', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al Pensamiento Científico', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Trabajo Corporal I', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Acompañamiento Terapéutico II', '8', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Niveles de Acompañamiento Terapéutico (grupal, familiar y comunitario)', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Psicopatologia', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Desarrollo del Sujeto y ía familia', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Trabajo Corporal ll', '12', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Biología General', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Conocimientos y Asistencia I', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Taller de Proyecto de Práctica', '15', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Acompañamiento Terapéutico III. Práctica de Intervención', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 8
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Neuroanatomia y Neurofisiopatología', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ética y Deontología Profesional', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Conocimientos y Asistencia II', '19', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Nociones Básicas de Farmacología. Herramientas para el AT', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'TUAT'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAT');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'TUAT');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'TUAT')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
