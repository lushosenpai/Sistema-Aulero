-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS TUGF (Tec. Gestión Financiera)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 20 materias

-- Tecnicatura Universitaria en Gestión Financiera (TUGF) - 20 materias
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción a la Administración', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Instituciones del Derecho Privado', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Teoría Contable', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Gestión de Recursos Humanos', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Elementos del Mercado Financiero', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Computación I', '8', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estadística y Muestreo', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sistema Financiero Argentino', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Financiera I', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Legislación y Técnica Fiscal', '12', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Cálculo Financiero', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis e Interpretación de Estados Contables', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sociología', '15', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Inglés', '16', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Estratégica', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Financiera II', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Computación II', '19', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Seminario de Práctica de Gestión', '20', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUGF'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUGF');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'TUGF');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'TUGF')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
