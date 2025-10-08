-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS CPN (Contador Público Nacional)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 37 materias

-- Contador Público Nacional (CPN) - 37 materias
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático I', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Público', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia Económica y Social', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sociología', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Algebra', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado I', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Lengua extranjera (opcional inglés o portugués)', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía I', '8', 1, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático II', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Contabilidad I', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Tecnología de la Información', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estadística y Muestreo', '12', 2, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción a la Administración', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía II Macroeconomía', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Metodología de la Investigación', '15', 2, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Contabilidad II', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía del Sector Público', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado II', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sistemas de Costos', '19', 3, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Financiera del Sector Público', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Matemática Financiera', '21', 3, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Costos para la Gestión', '22', 4, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado III', '23', 4, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estadística para Contadores', '24', 4, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Legislación y Técnica Fiscal I', '25', 4, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Legislación y Práctica Laboral', '26', 4, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Contabilidad III', '27', 4, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Legislación y Técnica Fiscal II', '28', 4, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis e Interpretación de Estados Contables', '29', 4, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Legislación y Técnica Fiscal III', '30', 5, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sindicatura Concursal', '31', 5, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Financiera', '32', 5, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Tecnología de la Información para Contadores', '33', 5, 1, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Auditoría', '34', 5, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica Profesional Supervisada', '35', 5, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativa I', '36', 5, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativa II', '37', 5, 2, (SELECT id FROM carreras WHERE codigo = 'CPN'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'CPN');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'CPN');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'CPN')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
