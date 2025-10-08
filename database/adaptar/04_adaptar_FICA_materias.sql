-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS FICA
-- Convierte FICA_asignaturas a la tabla materias
-- =====================================================

-- IMPORTANTE: Este script debe ejecutarse DESPUÉS de cargar las carreras
-- Mapeo: numasignatura -> codigo, anioacademico -> anio, carrera(texto) -> carrera_id(FK)

-- Ingeniería en Alimentos (IAL)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático 1', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Química General e Inorgánica A', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción a la Ingeniería en Alimentos', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Fundamentos de Informática', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Álgebra y Geometría Analítica', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Física 1', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Química General e Inorgánica B', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático 2', '8', 2, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Física 2', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sistemas de Representación', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Biología General', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Matemáticas Especiales', '12', 2, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Probabilidad y Estadística', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Química Orgánica', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Termodinámica', '15', 2, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Fisicoquímica Aplicada', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Química Analítica 1', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Métodos Numéricos', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Balances de Materia y Energía', '19', 3, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Propiedades y Tecnología de los Materiales', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Química Analítica 2', '21', 3, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Química Biológica de Alimentos', '22', 3, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Microbiología General', '23', 3, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Operaciones de Transporte de cantidad de movimiento', '26', 4, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Higiene, Seguridad y Gestión Ambiental', '27', 4, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Bromatología', '28', 4, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía y Organización Industrial', '29', 4, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Preservación de los Alimentos', '30', 4, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Microbiología Industrial', '31', 4, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Operaciones de Transferencia de energía', '32', 4, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Tecnología de los Alimentos', '33', 5, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Operaciones de Transferencia de materia', '34', 5, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Tecnología de los Servicios Industriales', '35', 5, 1, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Proyecto Industrial', '36', 5, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Dinámica y Control de Procesos', '37', 5, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 6
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Gestión de Calidad en la Industria Alimentaria', '38', 5, 2, (SELECT id FROM carreras WHERE codigo = 'IAL'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IAL');

-- Verificar inserción de Ingeniería en Alimentos
SELECT 
    m.id,
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'IAL'
ORDER BY m.anio, m.cuatrimestre, CAST(m.codigo AS UNSIGNED);

-- NOTA: Este archivo contiene solo las materias de Ingeniería en Alimentos como ejemplo.
-- Para importar TODAS las materias de FICA (399 registros), se necesitaría 
-- crear un script más extenso o usar un proceso de importación masiva.
-- 
-- Las carreras de FICA son:
-- - IAL (Ingeniería en Alimentos) - 38 materias
-- - IAGR (Ingeniería Agronómica) - 46 materias
-- - IE (Ingeniería Electrónica) - 35 materias + optativas
-- - IEM (Ingeniería Electromecánica) - 37 materias
-- - II (Ingeniería Industrial) - 40 materias
-- - IM (Ingeniería Mecatrónica) - 38 materias + optativas
-- - LBRO (Licenciatura en Bromatología) - 39 materias + optativas
-- - IQ (Ingeniería Química) - 36 materias
-- - BRO (Bromatología) - 19 materias + optativas
-- - TUAI (TU en Automatización Industrial) - 16 materias
-- - TUMI (TU en Mantenimiento) - 19 materias
-- - Materias FHyS (Formación Humanística y Social) - 12 materias compartidas
--
-- ¿Desea que genere el script completo para todas las carreras?
