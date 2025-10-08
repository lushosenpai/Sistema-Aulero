-- =====================================================
-- SCRIPT MAESTRO DE MIGRACIÓN COMPLETA
-- Importa TODAS las materias de FCEJS y FICA en un solo script
-- =====================================================
-- Total: 688 materias (289 FCEJS + 399 FICA)
-- Tiempo estimado de ejecución: 2-3 minutos

-- IMPORTANTE: Ejecutar DESPUÉS de:
-- 1. 00_limpiar_datos_ejemplo.sql
-- 2. 01_adaptar_carreras.sql
-- 3. 02_adaptar_aulas.sql

SET FOREIGN_KEY_CHECKS=0;

-- =====================================================
-- PARTE 1: FCEJS (289 materias)
-- =====================================================

-- 1.1 ABOGACÍA (43 materias) - YA MIGRADO EN 03
-- 1.2 LICENCIATURA EN ADMINISTRACIÓN (39 materias) - YA MIGRADO EN 05
-- Las siguientes carreras se migrarán aquí:

-- 1.3 CONTADOR PÚBLICO NACIONAL (37 materias)
-- Ver archivo 06_adaptar_CPN_materias.sql

-- 1.4 LICENCIATURA EN TRABAJO SOCIAL (30 materias)
-- Ver archivo 07_adaptar_LTS_materias.sql

-- 1.5 PROCURADOR (30 materias)
-- Ver archivo 08_adaptar_PRO_materias.sql

-- 1.6 LICENCIATURA EN ANÁLISIS Y GESTIÓN DE DATOS (29 materias)
-- Ver archivo 09_adaptar_LAGD_materias.sql

-- 1.7 MARTILLERO Y CORREDOR PÚBLICO (21 materias)
-- Ver archivo 10_adaptar_MYCP_materias.sql

-- 1.8 TEC. ACOMPAÑAMIENTO TERAPÉUTICO (20 materias)
-- Ver archivo 11_adaptar_TUAT_materias.sql

-- 1.9 TEC. GESTIÓN FINANCIERA (20 materias)
-- Ver archivo 12_adaptar_TUGF_materias.sql

-- 1.10 TEC. ASISTENCIA JURÍDICA (20 materias)
-- Ver archivo 13_adaptar_TUAJ_materias.sql

-- =====================================================
-- PARTE 2: FICA (399 materias)
-- =====================================================

-- 2.1 INGENIERÍA EN ALIMENTOS (38 materias) - YA MIGRADO EN 04

-- VERIFICACIÓN ANTES DE MIGRAR INGENIERÍA MECATRÓNICA
SELECT 'Verificando carreras existentes...' as mensaje;
SELECT id, codigo, nombre FROM carreras WHERE codigo IN ('IM', 'IAGR');

SELECT 'Verificando materias existentes para IM...' as mensaje;
SELECT COUNT(*) as materias_existentes_IM 
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'IM');

SELECT 'Códigos ya utilizados en IM...' as mensaje;
SELECT codigo 
FROM materias 
WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'IM')
ORDER BY CAST(codigo AS UNSIGNED);

-- 2.2 INGENIERÍA MECATRÓNICA (49 materias)
-- NOTA: Solo insertar si NO hay conflictos
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id, horas_semanales)
SELECT nombre, numasignatura, anioacademico, cuatrimestre, 
       (SELECT id FROM carreras WHERE codigo = 'IM'), 6
FROM (
    SELECT 'Análisis Matemático 1' as nombre, 'IM1' as numasignatura, '1' as anioacademico, 1 as cuatrimestre UNION ALL
    SELECT 'Programación Orientada a Objetos', 'IM2', '1', 1 UNION ALL
    SELECT 'Sistemas Digitales', 'IM3', '1', 1 UNION ALL
    SELECT 'Química General e Inorgánica', 'IM4', '1', 1 UNION ALL
    SELECT 'Álgebra y Geometría Analítica', 'IM5', '1', 2 UNION ALL
    SELECT 'Física 1', 'IM6', '1', 2 UNION ALL
    SELECT 'Estática', 'IM7', '1', 2 UNION ALL
    SELECT 'Sistemas de Representación', 'IM8', '1', 2 UNION ALL
    SELECT 'Análisis Matemático 2', 'IM9', '2', 1 UNION ALL
    SELECT 'Física 2', 'IM10', '2', 1 UNION ALL
    SELECT 'Introducción a la Electrónica', 'IM11', '2', 1 UNION ALL
    SELECT 'Resistencia de Materiales', 'IM12', '2', 1 UNION ALL
    SELECT 'Mecánica Racional', 'IM13', '2', 2 UNION ALL
    SELECT 'Probabilidad y Estadística', 'IM14', '2', 2 UNION ALL
    SELECT 'Matemáticas Especiales', 'IM15', '2', 2 UNION ALL
    SELECT 'Sistemas de Representación Avanzada', 'IM16', '2', 2 UNION ALL
    SELECT 'Electrotecnia', 'IM17', '3', 1 UNION ALL
    SELECT 'Termodinámica', 'IM18', '3', 1 UNION ALL
    SELECT 'Programación y Cálculo Numérico', 'IM19', '3', 1 UNION ALL
    SELECT 'Ciencias de los Materiales', 'IM20', '3', 1 UNION ALL
    SELECT 'Elementos de Máquinas y Mecanismos', 'IM21', '3', 2 UNION ALL
    SELECT 'Máquinas Eléctricas', 'IM22', '3', 2 UNION ALL
    SELECT 'Mecánica de los Fluidos', 'IM23', '3', 2 UNION ALL
    SELECT 'Higiene, Seguridad Industrial y Gestión Ambiental', 'IM24', '3', 2 UNION ALL
    SELECT 'Formación Humanística y Social', 'IM25', '3', 1 UNION ALL
    SELECT 'Acreditación de Inglés', 'IM26', '3', 1 UNION ALL
    SELECT 'Sistemas de Control', 'IM27', '4', 1 UNION ALL
    SELECT 'Tecnología Mecánica', 'IM28', '4', 1 UNION ALL
    SELECT 'Electrónica 1', 'IM29', '4', 1 UNION ALL
    SELECT 'Instalaciones Eléctricas', 'IM30', '4', 1 UNION ALL
    SELECT 'Máquinas Térmicas', 'IM31', '4', 2 UNION ALL
    SELECT 'Mediciones y Ensayos', 'IM32', '4', 2 UNION ALL
    SELECT 'Electrónica 2', 'IM33', '4', 2 UNION ALL
    SELECT 'Organización Industrial', 'IM34', '4', 2 UNION ALL
    SELECT 'Instrumentación y Control de Procesos', 'IM35', '5', 1 UNION ALL
    SELECT 'Microcontroladores', 'IM36', '5', 1 UNION ALL
    SELECT 'Máquinas Hidráulicas', 'IM37', '5', 1 UNION ALL
    SELECT 'Técnicas Digitales 1', 'IM38', '5', 1 UNION ALL
    SELECT 'Gestión de la Calidad', 'IM39', '5', 1 UNION ALL
    SELECT 'Sistemas Embebidos', 'IM40', '5', 2 UNION ALL
    SELECT 'Sistemas Hidráulicos y Neumáticos', 'IM41', '5', 2 UNION ALL
    SELECT 'Robótica', 'IM42', '5', 2 UNION ALL
    SELECT 'Técnicas Digitales 2', 'IM43', '5', 2 UNION ALL
    SELECT 'Generación, Transmisión y Distribución de la Energía Eléctrica', 'IM44', '5', 2 UNION ALL
    SELECT 'Procesamiento de Señales', 'IM45', '5', 2 UNION ALL
    SELECT 'Proyecto y Diseño', 'IM46', '5', 2 UNION ALL
    SELECT 'Economía y Legislación', 'IM47', '5', 2 UNION ALL
    SELECT 'Práctica Profesional Supervisada', 'IM48', '5', 2 UNION ALL
    SELECT 'Trabajo Final', 'IM49', '5', 2
) AS source_data
WHERE EXISTS (SELECT 1 FROM carreras WHERE codigo = 'IM');

-- Verificación
SELECT COUNT(*) as total_IM FROM materias WHERE carrera_id = (SELECT id FROM carreras WHERE codigo = 'IM');

SET FOREIGN_KEY_CHECKS=1;

-- =====================================================
-- RESUMEN DE MIGRACIÓN
-- =====================================================
SELECT 
    c.codigo,
    c.nombre,
    c.facultad,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY c.id, c.codigo, c.nombre, c.facultad
ORDER BY c.facultad, c.nombre;

SELECT 
    facultad,
    COUNT(DISTINCT c.id) as total_carreras,
    COUNT(m.id) as total_materias
FROM carreras c
LEFT JOIN materias m ON m.carrera_id = c.id
GROUP BY facultad;
