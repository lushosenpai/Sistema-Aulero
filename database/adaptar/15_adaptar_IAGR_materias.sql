-- ============================================
-- Script de Adaptación: Ing. Agronómica (IAGR)
-- Archivo: 15_adaptar_IAGR_materias.sql
-- Cantidad: 46 materias
-- ============================================

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Biología Celular', '1', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '1' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Introducción a la Agronomía', '2', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '2' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Matemática', '3', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '3' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Química General e Inorgánica', '4', 1, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '4' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Física', '5', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '5' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Fundamentos de Informática', '6', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '6' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Morfología Vegetal', '7', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '7' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Química Orgánica', '8', 1, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '8' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Agrometeorología', '9', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '9' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Biometría y Diseño Experimental', '10', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '10' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Botánica Sistemática', '11', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '11' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Química Biológica', '12', 2, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '12' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Fisiología Vegetal', '13', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '13' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Inglés', '14', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '14' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Microbiología General y Agrícola', '15', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '15' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Química Agrícola', '16', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '16' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Topografía Agrícola', '17', 2, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '17' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Ecología', '18', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '18' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Edafología', '19', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '19' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Genética', '20', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '20' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Maquinaria Agrícola', '21', 3, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '21' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Malezas', '22', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '22' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Manejo y Conservación de Suelos', '23', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '23' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Mejoramiento Genético Vegetal', '24', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '24' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Zoología Agrícola', '25', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '25' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Fitopatología', '26', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '26' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Zootecnia General', '27', 3, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '27' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Forrajes', '28', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '28' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Hidrología Agrícola', '29', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '29' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Metodología de la Investigación Biológica Aplicada', '30', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '30' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Nodo de Integración I', '31', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '31' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Terapéutica Vegetal', '32', 4, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '32' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Fruticultura', '33', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '33' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Horticultura', '34', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '34' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Nutrición Animal', '35', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '35' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Pastizales Naturales', '36', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '36' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Protección Vegetal', '37', 4, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '37' AND m.carrera_id = c.id);

-- Anual convertida a cuatrimestre 1
INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Cereales y Oleaginosas', '38', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '38' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Economía Agraria', '39', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '39' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Extensión Rural', '40', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '40' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Política y Legislación Agraria', '41', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '41' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Producción Animal I', '42', 5, 1, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '42' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Administración Rural', '43', 5, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '43' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Dasonomía', '44', 5, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '44' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Nodo de Integración II', '45', 5, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '45' AND m.carrera_id = c.id);

INSERT INTO materias (nombre, codigo, anio, cuatrimestre, carrera_id)
SELECT 'Producción Animal II', '46', 5, 2, c.id FROM carreras c WHERE c.codigo = 'IAGR' AND NOT EXISTS (SELECT 1 FROM materias m WHERE m.codigo = '46' AND m.carrera_id = c.id);

-- Verificación
SELECT 'IAGR - Ing. Agronómica' as carrera, COUNT(*) as total_materias 
FROM materias m 
JOIN carreras c ON m.carrera_id = c.id 
WHERE c.codigo = 'IAGR';
