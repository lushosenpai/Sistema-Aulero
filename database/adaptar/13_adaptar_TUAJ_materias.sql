-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS TUAJ (Tec. Asistencia Jurídica)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 20 materias (17 regulares + 3 Ciclo Introductorio)
-- NOTA: Materias anuales (cuatrimestre=0) y Ciclo Introductorio se convierten a cuatrimestre=1

-- Tecnicatura Universitaria en Asistencia Jurídica (TUAJ) - Ciclo Introductorio
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia Argentina', 'CI1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Comunicación del conocimiento', 'CI2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Nociones de sociología', 'CI3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

-- Tecnicatura Universitaria en Asistencia Jurídica (TUAJ) - Materias regulares
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Principios generales del Derecho', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia del pensamiento político y jurídico', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ciencia Política y Teoría del Estado', '3', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al  Análisis Económico', '4', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil   I', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil II', '6', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Penal  I', '7', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derechos Humanos y Garantías', '8', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derechos Comercial I', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil III', '10', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Constitucional', '11', 2, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil  IV', '12', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal I', '13', 3, 1, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Finanzas Públicas y Derecho Tributario', '14', 3, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Comercial II', '15', 3, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Seminario de Computación', '16', 3, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ética  profesional', '17', 3, 2, (SELECT id FROM carreras WHERE codigo = 'TUAJ'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'TUAJ');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'TUAJ');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'TUAJ')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
