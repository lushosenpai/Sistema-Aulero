-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS LICENCIATURA EN ADMINISTRACIÓN
-- Convierte las materias de LA (FCEJS) al formato del sistema
-- =====================================================

-- IMPORTANTE: Este script debe ejecutarse DESPUÉS de:
-- 1. Importar schema.sql
-- 2. Importar 01_adaptar_carreras.sql (que incluye LA con id asignado)

-- Verificar que la carrera LA exista
SELECT 'Verificando carrera Licenciatura en Administración...' as '';
SELECT id, codigo, nombre, facultad 
FROM carreras 
WHERE codigo = 'LA';

-- Si la consulta anterior no devuelve resultados, necesitas importar primero:
-- 01_adaptar_carreras.sql

-- =====================================================
-- MATERIAS DE LICENCIATURA EN ADMINISTRACIÓN (39 materias)
-- =====================================================

-- 1° AÑO - 1° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático I', '1', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Público', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia Económica y Social', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sociología', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 1° AÑO - 2° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Algebra', '5', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado I', '6', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Lengua extranjera (opcional inglés o portugués)', '7', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía I', '8', 1, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 2° AÑO - 1° CUATRIMESTRE (3 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis Matemático II', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Contabilidad I', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Tecnología de la Información', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 2° AÑO - 2° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estadística y Muestreo', '12', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción a la Administración', '13', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía II', '14', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Metodología de la Investigación', '15', 2, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 3° AÑO - 1° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Contabilidad II', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Economía del Sector Público', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Seminario Optativo 1', '19', 3, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 3° AÑO - 2° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sistema Tributario Argentino', '20', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración General', '21', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Laboral y Previsional', '22', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Cálculo Financiero', '23', 3, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 4° AÑO - 1° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Investigación Operativa', '24', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Gestión de Costos', '25', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Psicología de las Organizaciones', '26', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Sistemas Administrativos', '27', 4, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 4° AÑO - 2° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Estadística para Administración', '28', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Estratégica', '29', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración del Personal', '30', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Análisis e Interpretación de Estados Contables', '31', 4, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 5° AÑO - 1° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Pública', '32', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración Financiera', '33', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración de la Comercialización', '34', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Administración de Operaciones', '35', 5, 1, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- 5° AÑO - 2° CUATRIMESTRE (4 materias)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Dirección General', '36', 5, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Comercio Internacional', '37', 5, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Seminario optativo 2', '38', 5, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Seminario de integración y aplicación', '39', 5, 2, (SELECT id FROM carreras WHERE codigo = 'LA'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'LA');

-- =====================================================
-- VERIFICACIÓN
-- =====================================================

SELECT 'Materias de Licenciatura en Administración importadas:' as '';
SELECT 
    m.id,
    m.codigo,
    m.nombre,
    m.anio,
    m.cuatrimestre,
    m.horas_semanales,
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'LA'
ORDER BY m.anio, m.cuatrimestre, CAST(m.codigo AS UNSIGNED);

SELECT 
    'Total de materias de LA:' as resumen,
    COUNT(*) as cantidad
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'LA';

SELECT 'Materias por año y cuatrimestre:' as '';
SELECT 
    CONCAT(m.anio, '° Año - ', m.cuatrimestre, '° Cuatr.') as periodo,
    COUNT(*) as cantidad_materias
FROM materias m
JOIN carreras c ON m.carrera_id = c.id
WHERE c.codigo = 'LA'
GROUP BY m.anio, m.cuatrimestre
ORDER BY m.anio, m.cuatrimestre;

SELECT '✓ Importación completa de Licenciatura en Administración (39 materias)' as resultado;
