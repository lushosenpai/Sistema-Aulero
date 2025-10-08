-- =====================================================
-- SCRIPT DE ADAPTACIÓN: CARRERAS
-- Convierte el formato original a la estructura del sistema
-- =====================================================

-- Insertar carreras adaptadas al schema del sistema
-- Mapeo: carrera -> nombre, abreviatura -> codigo, 
--        duracion -> duracion_anios, unidadacademica -> facultad

INSERT INTO carreras (nombre, codigo, duracion_anios, facultad) VALUES
-- FICA (Facultad de Ingeniería, Ciencias Agrarias y Forestales)
('Ingeniería Agronómica', 'IAGR', 5, 'FICA'),
('Ingeniería Electromecánica', 'IEM', 5, 'FICA'),
('Ingeniería Electrónica', 'IE', 5, 'FICA'),
('Ingeniería en Alimentos', 'IAL', 5, 'FICA'),
('Ingeniería Industrial', 'II', 5, 'FICA'),
('Ingeniería Mecatrónica', 'IM', 5, 'FICA'),
('Ingeniería Química', 'IQ', 5, 'FICA'),
('Licenciatura en Bromatología', 'LBRO', 5, 'FICA'),
('Bromatología', 'BRO', 3, 'FICA'),
('Tecnicatura Universitaria en Mantenimiento', 'TUMI', 3, 'FICA'),
('Tecnicatura Universitaria en Automatización Industrial', 'TUAI', 2, 'FICA'),

-- FCEJS (Facultad de Ciencias Económicas, Jurídicas y Sociales)
('Abogacía', 'ABO', 5, 'FCEJS'),
('Contador Público Nacional', 'CPN', 5, 'FCEJS'),
('Licenciatura en Trabajo Social', 'LTS', 5, 'FCEJS'),
('Licenciatura en Administración', 'LA', 5, 'FCEJS'),
('Licenciatura en Análisis y Gestión de Datos', 'LAGD', 4, 'FCEJS'),
('Procurador', 'PRO', 3, 'FCEJS'),
('Martillero y Corredor Público', 'MYCP', 3, 'FCEJS'),
('Tecnicatura Universitaria en Acompañamiento Terapéutico', 'TUAT', 3, 'FCEJS'),
('Tecnicatura Universitaria en Gestión Financiera', 'TUGF', 3, 'FCEJS'),
('Tecnicatura Universitaria en Asistencia Jurídica', 'TUAJ', 3, 'FCEJS'),
('Licenciatura en Seguridad Pública', 'LSP', 2, 'FCEJS'),
('Licenciatura en Administración y Gestión de Instituciones Universitarias', 'LAGIU', 2, 'FCEJS'),
('Licenciatura Acompañamiento Terapéutico', 'LAT', 2, 'FCEJS'),
('Cursos No Docente', 'CND', 2, 'Otros');

-- Verificar inserción
SELECT 
    id,
    codigo,
    nombre,
    duracion_anios,
    facultad
FROM carreras
ORDER BY facultad, nombre;
