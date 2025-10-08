-- =====================================================
-- SCRIPT DE ADAPTACIÓN: MATERIAS FCEJS
-- Convierte FCEJS_asignaturas a la tabla materias
-- =====================================================

-- IMPORTANTE: Este script debe ejecutarse DESPUÉS de cargar las carreras
-- Mapeo: numasignatura -> codigo, anioacademico -> anio, carrera(texto) -> carrera_id(FK)
-- NOTA: Las materias anuales (cuatrimestre=0 en origen) se importan como cuatrimestre=1

-- Abogacía (ABO)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 
    'Introducción a los Estudios Universitarios' as nombre,
    '1' as codigo,
    1 as anio,
    1 as cuatrimestre,
    (SELECT id FROM carreras WHERE codigo = 'ABO') as carrera_id,
    4 as horas_semanales
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al Derecho', '2', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia del Derecho y del Pensamiento Político', '3', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Nociones de Sociología', '4', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Historia Institucional Argentina', '5', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Nociones de Economía', '6', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Privado - Parte General', '7', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ciencia Política y Teoría del Estado', '8', 1, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Constitucional', '9', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho de las Obligaciones', '10', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derechos Humanos y Ciudadanía', '11', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Introducción al Conocimiento Científico', '12', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho de los Contratos', '13', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Comercial y de la Empresa', '14', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Penal - Parte General', '15', 2, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Penal - Parte Especial', '16', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal Civil y Comercial', '17', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho del Consumidor y de la Defensa de la Competencia', '18', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Ambiental y de los Recursos Naturales', '19', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derechos Reales', '20', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Filosofía del Derecho', '21', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Internacional Público', '22', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Finanzas Públicas y Derecho Tributario', '23', 3, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho de las Familias', '24', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal Penal', '25', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho de las Personas Jurídicas', '26', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho del Trabajo y de la Seguridad Social', '27', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Administrativo', '28', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho de las Sucesiones', '29', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Procesal Constitucional y Protección de los Derechos Humanos', '30', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Ética Profesional', '31', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica de los Procesos Civiles y Comerciales', '32', 4, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Internacional Privado', '33', 5, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Procedimiento Administrativo', '34', 5, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Derecho Concursal', '35', 5, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica de los Procesos Penales', '36', 5, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Práctica Profesional', '37', 5, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT 'Idioma', '39', 5, 1, (SELECT id FROM carreras WHERE codigo = 'ABO'), 4
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'ABO');

-- Verificar inserción de Abogacía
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
WHERE c.codigo = 'ABO'
ORDER BY m.anio, m.codigo;

-- NOTA: Este archivo contiene solo las materias de Abogacía como ejemplo.
-- Para importar TODAS las materias de FCEJS (289 registros), se necesitaría 
-- crear un script más extenso o usar un proceso de importación masiva.
-- 
-- Las carreras de FCEJS son:
-- - ABO (Abogacía) - 38 materias
-- - CPN (Contador Público Nacional) - 37 materias  
-- - LTS (Licenciatura en Trabajo Social) - 30 materias
-- - PRO (Procurador) - 27 materias
-- - LA (Licenciatura en Administración) - 39 materias
-- - LAGD (Lic. en Análisis y Gestión de Datos) - 29 materias
-- - MYCP (Martillero y Corredor Público) - 21 materias
-- - TUAT (TU en Acompañamiento Terapéutico) - 20 materias
-- - TUGF (TU en Gestión Financiera) - 20 materias
-- - TUAJ (TU en Asistencia Jurídica) - 17 materias
--
-- ¿Desea que genere el script completo para todas las carreras?
