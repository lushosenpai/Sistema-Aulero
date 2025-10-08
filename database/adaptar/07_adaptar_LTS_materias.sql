-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS LTS (Licenciatura en Trabajo Social)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 30 materias
-- NOTA: Materias anuales (cuatrimestre=0) se convierten a cuatrimestre=1

-- Licenciatura en Trabajo Social (LTS) - 30 materias
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Fundamentos teórico-prácticos del T.S.', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sociología', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Producción y comunicación del Conoc.', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia Económica y Social Argentina', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Comunicación Social', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Psicología General y Evolutiva', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Filosofía', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Intervención de T. S. con grupos', '8', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estructura Social Argentina', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Psicología Social y Vida Cotidiana', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Epistemología de las Cs. Sociales', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía', '12', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Demografía y Estadística', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Gestión Social y Trabajo Social', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Intervención de T. S. con Comunidades', '15', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Política Social', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Metodología de Inv. Social Cuantitativa', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ciencia Política', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Antropología Social  y Cultural', '19', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Regulaciones Jurídicas Generales', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Salud y Trabajo Social', '21', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Intervención de T. S. con Familias', '22', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Planificación Social', '23', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Regulaciones Jurídicas y Ciudadanía', '24', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Educación y Trabajo Social', '25', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Metodología de Inv. Social Cualitativa', '26', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Electivo', '27', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativo', '28', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Trabajo Social en Instituciones', '29', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Taller Elaboración de Trabajo Final', '30', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LTS'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LTS');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'LTS');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'LTS')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
