-- =====================================================
-- SCRIPT DE ADAPTACIÓN: AULAS
-- Convierte el formato original a la estructura del sistema
-- =====================================================

-- Insertar aulas adaptadas al schema del sistema
-- Mapeo: ubicacion -> edificio, tipo -> tipo_aula

INSERT INTO aulas (nombre, capacidad, edificio, tipo_aula) VALUES
-- Campus Principal
('Aula 1', 60, 'Campus Universitario', 'Aula'),
('Aula 2', 75, 'Campus Universitario', 'Aula'),
('Aula 3', 40, 'Campus Universitario', 'Aula'),
('Aula 4', 35, 'Campus Universitario', 'Aula'),
('Aula 5', 50, 'Campus Universitario', 'Aula'),
('Aula 6', 45, 'Campus Universitario', 'Aula'),
('Aula 7', 50, 'Campus Universitario', 'Aula'),
('Aula 9', 50, 'Campus Universitario', 'Aula'),
('Aula 8', 170, 'Campus Universitario', 'Aula'),
('Aula 10', 45, 'Campus Universitario', 'Aula'),
('Aula 11', 50, 'Campus Universitario', 'Aula'),
('Aula 12', 60, 'Campus Universitario', 'Aula'),
('Aula 13', 40, 'Campus Universitario', 'Aula'),
('Aula 16', 220, 'Campus Universitario', 'Aula'),
('Aula 17', 90, 'Campus Universitario', 'Aula'),
('Aula 18', 110, 'Campus Universitario', 'Aula'),
('Aula 19', 125, 'Campus Universitario', 'Aula'),
('Aula 20 - Área Computación', 33, 'Campus Universitario', 'Gabinete de Computación'),
('Aula 132 - Física', 70, 'Campus Universitario', 'Laboratorio'),
('Aula 133 - Ingeniería', 15, 'Campus Universitario', 'Gabinete de Computación'),
('Aula 135 - CAD', 30, 'Campus Universitario', 'Laboratorio'),
('Aula 137 - ADT', 50, 'Campus Universitario', 'Aula'),
('Aula 139 - Electricidad', 50, 'Campus Universitario', 'Laboratorio'),
('Aula 142', 30, 'Campus Universitario', 'Aula'),
('Aula 147 - Matematicas', 20, 'Campus Universitario', 'Gabinete de Computación'),
('Aula 202 - LER', 35, 'Campus Universitario', 'Laboratorio'),
('Aula 204 - Tecnicaturas', 14, 'Campus Universitario', 'Gabinete de Computación'),
('Aula 206 - Mecatrónica', 40, 'Campus Universitario', 'Laboratorio'),
('Aula 301 - CIEM', 45, 'Campus Universitario', 'Laboratorio'),
('Box 102', 10, 'Campus Universitario', 'Aula'),
('Box 104', 10, 'Campus Universitario', 'Aula'),
('Box 106', 10, 'Campus Universitario', 'Aula'),
('Box 111', 10, 'Campus Universitario', 'Aula'),
('Box 115', 10, 'Campus Universitario', 'Aula'),
('Extensión FCEJS', 12, 'Campus Universitario', 'Aula'),
('L. M. Früm', 55, 'Campus Universitario', 'Aula'),
('Posgrado', 60, 'Campus Universitario', 'Aula'),
('Cómputos FCEJS', 30, 'Campus Universitario', 'Gabinete de Computación'),
('Consultorio Abogacía', 30, 'Campus Universitario', 'Aula'),
('Laboratorio Electrónica', 35, 'Campus Universitario', 'Laboratorio'),
('Aula Taller de Máquinas y Equipos', 20, 'Campus Universitario', 'Aula'),
('Laboratorio Máquinas Térmicas', 25, 'Campus Universitario', 'Laboratorio'),
('Taller de Mecánica', 75, 'Campus Universitario', 'Taller'),

-- Edificio Ciencias Agropecuarias
('Aula Magna', 220, 'Edificio Ciencias Agropecuarias', 'Aula'),
('Aula de 1 - Agronomía', 30, 'Edificio Ciencias Agropecuarias', 'Aula'),
('Aula de 2 - Agronomía', 40, 'Edificio Ciencias Agropecuarias', 'Aula'),
('Aula de 3 - Agronomía', 37, 'Edificio Ciencias Agropecuarias', 'Aula'),
('Aula de 4 - Agronomía', 40, 'Edificio Ciencias Agropecuarias', 'Aula'),
('Aula de 5 - Agronomía', 40, 'Edificio Ciencias Agropecuarias', 'Aula'),
('Laboratorio 1', 50, 'Edificio Ciencias Agropecuarias', 'Laboratorio'),
('Laboratorio 2', 30, 'Edificio Ciencias Agropecuarias', 'Laboratorio'),

-- Edificio Laboratorio Química
('Lab. de Química 1', 30, 'Edificio Laboratorio Química', 'Laboratorio'),
('Aula Química Bloque 2', 13, 'Edificio Laboratorio Química', 'Aula'),
('Laboratorio IRQUI', 50, 'Edificio Laboratorio Química', 'Laboratorio'),
('Lab-2B', 20, 'Edificio Laboratorio Química', 'Laboratorio'),
('Laboratorio de Microbiología', 20, 'Edificio Laboratorio Química', 'Laboratorio'),

-- Edificio Programas Especiales
('Aula Litigacion Penal', 20, 'Edificio Programas Especiales', 'Aula'),
('Observatorio Social FCEJS', 6, 'Edificio Programas Especiales', 'Aula'),
('Investigacion FCEJS', 25, 'Edificio Programas Especiales', 'Aula'),

-- Biblioteca
('Consultorio Jurídico Gratuito', 15, 'Biblioteca Bernardino Rivadavia', 'Aula'),

-- Aulas Virtuales
('Zoom Central', 300, 'Campus Universitario', 'Aula Virtual'),
('Zoom 1', 300, 'Campus Universitario', 'Aula Virtual'),
('Zoom 2', 300, 'Campus Universitario', 'Aula Virtual'),
('Zoom 3', 300, 'Campus Universitario', 'Aula Virtual'),
('Zoom 4', 300, 'Campus Universitario', 'Aula Virtual');

-- Verificar inserción
SELECT 
    id,
    nombre,
    capacidad,
    edificio,
    tipo_aula
FROM aulas
ORDER BY edificio, nombre;
