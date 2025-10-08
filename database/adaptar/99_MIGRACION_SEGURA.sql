-- =====================================================
-- SCRIPT DE MIGRACIÓN SEGURA CON MANEJO DE CONFLICTOS
-- =====================================================
-- Evita errores de duplicación de códigos
-- Tiempo estimado: 1-2 minutos

SET FOREIGN_KEY_CHECKS=0;

-- =====================================================
-- VERIFICACIÓN INICIAL
-- =====================================================

SELECT '=== VERIFICACIÓN DE ESTADO ACTUAL ===' as mensaje;

-- Ver carreras existentes
SELECT 'Carreras existentes:' as info;
SELECT id, codigo, nombre, facultad FROM carreras ORDER BY facultad, nombre;

-- Ver materias por carrera
SELECT 'Resumen de materias por carrera:' as info;
SELECT 
    c.codigo as carrera_codigo,
    c.nombre as carrera_nombre,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre
ORDER BY c.facultad, c.nombre;

-- =====================================================
-- MIGRACIÓN SEGURA DE INGENIERÍA MECATRÓNICA
-- =====================================================

-- Verificar si IM ya tiene materias
SELECT CONCAT('Materias existentes en IM: ', IFNULL(COUNT(*), 0)) as info
FROM materias m 
JOIN carreras c ON m.carrera_id = c.id 
WHERE c.codigo = 'IM';

-- Limpiar materias existentes en IM si las hay (para evitar conflictos)
DELETE m FROM materias m 
JOIN carreras c ON m.carrera_id = c.id 
WHERE c.codigo = 'IM';

SELECT 'Materias de IM limpiadas para evitar conflictos' as info;

-- Insertar materias de Ingeniería Mecatrónica con códigos únicos
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT nombre, numasignatura, anioacademico, cuatrimestre, 
       (SELECT id FROM carreras WHERE codigo = 'IM'), 6
FROM (
    SELECT 'Análisis Matemático 1' as nombre, 'IM001' as numasignatura, 1 as anioacademico, 1 as cuatrimestre UNION ALL
    SELECT 'Programación Orientada a Objetos', 'IM002', 1, 1 UNION ALL
    SELECT 'Sistemas Digitales', 'IM003', 1, 1 UNION ALL
    SELECT 'Química General e Inorgánica', 'IM004', 1, 1 UNION ALL
    SELECT 'Álgebra y Geometría Analítica', 'IM005', 1, 2 UNION ALL
    SELECT 'Física 1', 'IM006', 1, 2 UNION ALL
    SELECT 'Estática', 'IM007', 1, 2 UNION ALL
    SELECT 'Sistemas de Representación', 'IM008', 1, 2 UNION ALL
    SELECT 'Análisis Matemático 2', 'IM009', 2, 1 UNION ALL
    SELECT 'Física 2', 'IM010', 2, 1 UNION ALL
    SELECT 'Introducción a la Electrónica', 'IM011', 2, 1 UNION ALL
    SELECT 'Resistencia de Materiales', 'IM012', 2, 1 UNION ALL
    SELECT 'Mecánica Racional', 'IM013', 2, 2 UNION ALL
    SELECT 'Probabilidad y Estadística', 'IM014', 2, 2 UNION ALL
    SELECT 'Matemáticas Especiales', 'IM015', 2, 2 UNION ALL
    SELECT 'Sistemas de Representación Avanzada', 'IM016', 2, 2 UNION ALL
    SELECT 'Electrotecnia', 'IM017', 3, 1 UNION ALL
    SELECT 'Termodinámica', 'IM018', 3, 1 UNION ALL
    SELECT 'Programación y Cálculo Numérico', 'IM019', 3, 1 UNION ALL
    SELECT 'Ciencias de los Materiales', 'IM020', 3, 1 UNION ALL
    SELECT 'Elementos de Máquinas y Mecanismos', 'IM021', 3, 2 UNION ALL
    SELECT 'Máquinas Eléctricas', 'IM022', 3, 2 UNION ALL
    SELECT 'Mecánica de los Fluidos', 'IM023', 3, 2 UNION ALL
    SELECT 'Higiene, Seguridad Industrial y Gestión Ambiental', 'IM024', 3, 2 UNION ALL
    SELECT 'Formación Humanística y Social', 'IM025', 3, 1 UNION ALL
    SELECT 'Acreditación de Inglés', 'IM026', 3, 1 UNION ALL
    SELECT 'Sistemas de Control', 'IM027', 4, 1 UNION ALL
    SELECT 'Tecnología Mecánica', 'IM028', 4, 1 UNION ALL
    SELECT 'Electrónica 1', 'IM029', 4, 1 UNION ALL
    SELECT 'Instalaciones Eléctricas', 'IM030', 4, 1 UNION ALL
    SELECT 'Máquinas Térmicas', 'IM031', 4, 2 UNION ALL
    SELECT 'Mediciones y Ensayos', 'IM032', 4, 2 UNION ALL
    SELECT 'Electrónica 2', 'IM033', 4, 2 UNION ALL
    SELECT 'Organización Industrial', 'IM034', 4, 2 UNION ALL
    SELECT 'Instrumentación y Control de Procesos', 'IM035', 5, 1 UNION ALL
    SELECT 'Microcontroladores', 'IM036', 5, 1 UNION ALL
    SELECT 'Máquinas Hidráulicas', 'IM037', 5, 1 UNION ALL
    SELECT 'Técnicas Digitales 1', 'IM038', 5, 1 UNION ALL
    SELECT 'Gestión de la Calidad', 'IM039', 5, 1 UNION ALL
    SELECT 'Sistemas Embebidos', 'IM040', 5, 2 UNION ALL
    SELECT 'Sistemas Hidráulicos y Neumáticos', 'IM041', 5, 2 UNION ALL
    SELECT 'Robótica', 'IM042', 5, 2 UNION ALL
    SELECT 'Técnicas Digitales 2', 'IM043', 5, 2 UNION ALL
    SELECT 'Generación, Transmisión y Distribución de la Energía Eléctrica', 'IM044', 5, 2 UNION ALL
    SELECT 'Procesamiento de Señales', 'IM045', 5, 2 UNION ALL
    SELECT 'Proyecto y Diseño', 'IM046', 5, 2 UNION ALL
    SELECT 'Economía y Legislación', 'IM047', 5, 2 UNION ALL
    SELECT 'Práctica Profesional Supervisada', 'IM048', 5, 2 UNION ALL
    SELECT 'Trabajo Final', 'IM049', 5, 2
) AS source_data
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IM');

SELECT CONCAT('✅ Migradas ', ROW_COUNT(), ' materias de Ingeniería Mecatrónica') as resultado;

-- =====================================================
-- VERIFICACIÓN DE OTRAS CARRERAS CON POSIBLES CONFLICTOS
-- =====================================================

-- Verificar códigos duplicados en toda la base
SELECT 'Verificando códigos duplicados...' as info;
SELECT 
    codigo, 
    carrera_id,
    COUNT(*) as duplicados
FROM materias 
GROUP BY codigo, carrera_id 
HAVING COUNT(*) > 1;

-- =====================================================
-- CORRECCIÓN DE CÓDIGOS NUMÉRICOS A FORMATO ESTÁNDAR
-- =====================================================

-- Actualizar códigos numéricos simples a formato con prefijo de carrera
UPDATE materias m
JOIN carreras c ON m.carrera_id = c.id
SET m.codigo = CONCAT(c.codigo, LPAD(m.codigo, 3, '0'))
WHERE m.codigo REGEXP '^[0-9]+$'
  AND LENGTH(m.codigo) <= 3
  AND m.codigo NOT LIKE CONCAT(c.codigo, '%');

SELECT 'Códigos actualizados a formato estándar' as info;

-- =====================================================
-- RESUMEN FINAL
-- =====================================================

SELECT '=== RESUMEN FINAL DE MIGRACIÓN ===' as mensaje;

-- Resumen por carrera
SELECT 
    c.codigo as codigo_carrera,
    c.nombre as nombre_carrera,
    c.facultad,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre, c.facultad
ORDER BY c.facultad, c.nombre;

-- Resumen por facultad
SELECT 
    facultad,
    COUNT(DISTINCT c.id) as total_carreras,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY facultad;

-- Total general
SELECT 
    COUNT(DISTINCT c.id) as total_carreras,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id;

SET FOREIGN_KEY_CHECKS=1;

SELECT '✅ MIGRACIÓN COMPLETADA EXITOSAMENTE' as estado;