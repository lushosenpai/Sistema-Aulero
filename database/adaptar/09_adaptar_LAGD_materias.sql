-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS LAGD (Lic. Análisis y Gestión de Datos)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 29 materias
-- NOTA: Materias anuales (cuatrimestre=0) se convierten a cuatrimestre=1

-- Licenciatura en Análisis y Gestión de Datos (LAGD) - 29 materias
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ciencia, Tecnología y Sociedad', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al Álgebra', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Cálculo I', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Álgebra Matricial', '4', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Elementos de Programación', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al Análisis y Gestión de Datos', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Laboratorio de Datos', '7', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Probabilidad Aplicada', '8', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Modelos Paramétricos', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Inglés', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Técnicas de Muestreo', '11', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Modelos No Paramétricos', '12', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Cálculo II', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Taller Integrador I', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis de Datos I', '15', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estimación Bayesiana', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Datos Categóricos', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis de Datos II', '18', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Modelos y Simulación', '19', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Taller Integrador II', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Descripción y Modelización de Datos', '21', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativa I', '22', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Multivariado', '23', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Series de Tiempo', '24', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativa II', '25', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Diseño de Experimentos', '26', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Construcción TeóricaMetodológica del Trabajo Final', '27', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativa III', '28', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Optativa IV', '29', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LAGD'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LAGD');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'LAGD');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'LAGD')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
