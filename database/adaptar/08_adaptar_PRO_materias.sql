-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS PRO (Procurador)
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================
-- Total: 30 materias (27 regulares + 3 Ciclo Introductorio)
-- NOTA: Materias anuales (cuatrimestre=0) y Ciclo Introductorio se convierten a cuatrimestre=1

-- Procurador (PRO) - Ciclo Introductorio
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia Argentina', 'CI1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Comunicación del conocimiento', 'CI2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Nociones de sociología', 'CI3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

-- Procurador (PRO) - Materias regulares
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Principios generales del Derecho', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia del pensamiento político y jurídico', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ciencia Política y Teoría del Estado', '3', 1, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al  Análisis Económico', '4', 1, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil   I', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil II', '6', 2, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Penal  I', '7', 2, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derechos Humanos y Ciudadanía', '8', 2, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil III', '9', 2, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derechos Penal II', '10', 2, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Constitucional', '11', 2, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil  IV', '12', 3, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal I', '13', 3, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Comercial I', '14', 3, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Medio ambiente y Legislación  de los Recursos Naturales', '15', 3, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Comercial II', '16', 3, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Finanzas Públicas y Derecho Tributario', '17', 3, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Internacional Público', '18', 3, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ética  profesional', '19', 3, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica   I', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Civil V', '21', 4, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Laboral y de la seguridad social', '22', 4, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Internacional Privado.', '23', 4, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal II', '24', 4, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho administrativo', '25', 4, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Comercial III', '26', 4, 2, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Practica II', '27', 4, 1, (SELECT id FROM carreras WHERE codigo = 'PRO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'PRO');

-- Verificar inserción
SELECT 
    COUNT(*) as total_materias,
    MIN(anio) as anio_min,
    MAX(anio) as anio_max
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'PRO');

SELECT anio, cuatrimestre, COUNT(*) as cantidad
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'PRO')
GROUP BY anio, cuatrimestre
ORDER BY anio, cuatrimestre;
