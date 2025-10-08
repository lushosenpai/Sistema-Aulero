-- ============================================
-- Script de Adaptación: Ing. Mecatrónica (IM)
-- Archivo: 14_adaptar_IM_materias.sql
-- Cantidad: 49 materias
-- ============================================

-- Insertar materias de Ing. Mecatrónica
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Introducción a la Ingeniería', '1', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '1' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Análisis Matemático 1', '2', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '2' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Química General Aplicada', '3', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '3' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Fundamentos de Informática', '4', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '4' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Álgebra y Geometría Analítica', '5', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '5' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Física 1', '6', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '6' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Sistemas de Representación', '7', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '7' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Sistemas de Representación Avanzado', '8', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '8' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Análisis Matemático 2', '9', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '9' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Física 2', '10', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '10' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Matemáticas Especiales', '11', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '11' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Probabilidad y Estadística', '12', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '12' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Programación Informática', '13', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '13' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Electrotecnia', '14', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '14' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Cálculo Numérico', '15', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '15' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Ciencia de los Materiales', '16', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '16' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Laboratorio de Mediciones Mecánicas Eléctricas y Electrónicas', '17', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '17' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Gestión de la Calidad', '18', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '18' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Mecánica Racional', '19', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '19' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Electrónica', '20', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '20' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Organización Industrial, Economía y Legislación', '21', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '21' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Higiene, Seguridad Industrial y Gestión Ambiental', '22', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '22' AND m.carrera_id = c.id);

-- Acreditaciones (convertidas a cuatrimestre 1)
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Acreditación Formación humanística y social', '23', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '23' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Acreditación de Inglés', '24', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '24' AND m.carrera_id = c.id);

-- 4to año
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Mecanismos y Elementos de Máquinas', '25', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '25' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Control de Accionamientos Mecatrónicos', '26', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '26' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Robótica Industrial 1', '27', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '27' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Sistemas de Control', '28', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '28' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Automatización Industrial', '29', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '29' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Control Digital de Sistemas Mecatrónicos', '30', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '30' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Tecnología de Fabricación', '31', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '31' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Robótica Industrial 2', '32', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '32' AND m.carrera_id = c.id);

-- 5to año
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Supervisión, Control y Adquisición de Datos', '33', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '33' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Diseño de Sistemas Mecatrónicos', '34', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '34' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Redes de Datos', '35', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '35' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Sistemas Inteligentes', '36', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '36' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Proyecto de Ingeniería Mecatrónica', '38', 5, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '38' AND m.carrera_id = c.id);

-- Optativas
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Formación Emprendedora', 'OPT1', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT1' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Instalaciones Eléctricas', 'OPT2', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT2' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Instalaciones Termomecánicas e Industriales', 'OPT3', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT3' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Mecánica de los Fluidos', 'OPT4', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT4' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Climatización Geotérmica', 'OPT5', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT5' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Administración de Operaciones', 'OPT6', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT6' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Comportamiento Organizacional', 'OPT7', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT7' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Electrónica de Potencia', 'OPT8', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT8' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Evaluación de Proyectos de Inversión', 'OPT9', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT9' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Logística', 'OPT10', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT10' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Teoría de circuitos', 'OPT11', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT11' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Simulación, Análisis y Sistemas Mecánicos Asistidos por Ordenador', 'OPT12', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IM' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = 'OPT12' AND m.carrera_id = c.id);

-- Verificación
SELECT 'IM - Ing. Mecatrónica' as carrera, COUNT(*) as total_materias 
FROM materias m 
JOIN carreras c ON m.carrera_id = c.id 
WHERE c.codigo = 'IM';
