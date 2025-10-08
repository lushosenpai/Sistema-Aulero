-- ============================================
-- MIGRACIÓN: Sistema de Reservas Mejorado
-- Fecha: 8 de Octubre, 2025
-- Descripción: Agrega soporte para dos tipos de reservas
-- ============================================

-- 1. Agregar columna tipo_reserva
ALTER TABLE reservas 
ADD COLUMN tipo_reserva ENUM('cuatrimestre', 'eventual') NOT NULL DEFAULT 'cuatrimestre' 
AFTER id;

-- 2. Modificar fecha_reserva para que sea opcional (solo eventual)
ALTER TABLE reservas 
MODIFY COLUMN fecha_reserva DATE NULL;

-- 3. Agregar campos para préstamo eventual
ALTER TABLE reservas 
ADD COLUMN fecha_inicio DATE NULL AFTER descripcion,
ADD COLUMN fecha_fin DATE NULL AFTER fecha_inicio;

-- 4. Agregar campos para reserva por cuatrimestre
ALTER TABLE reservas 
ADD COLUMN cuatrimestre VARCHAR(20) NULL AFTER fecha_fin,
ADD COLUMN anio VARCHAR(10) NULL AFTER cuatrimestre,
ADD COLUMN asignatura_id INT NULL AFTER anio,
ADD COLUMN carreras_ids TEXT NULL COMMENT 'JSON array de IDs de carreras' AFTER asignatura_id;

-- 5. Agregar índices para mejorar rendimiento
CREATE INDEX idx_tipo_reserva ON reservas(tipo_reserva);
CREATE INDEX idx_fecha_inicio ON reservas(fecha_inicio);
CREATE INDEX idx_fecha_fin ON reservas(fecha_fin);
CREATE INDEX idx_cuatrimestre ON reservas(cuatrimestre);
CREATE INDEX idx_anio ON reservas(anio);
CREATE INDEX idx_asignatura_id ON reservas(asignatura_id);

-- 6. Agregar foreign key para asignatura (si existe la tabla materias)
-- Descomentar si la tabla materias existe:
-- ALTER TABLE reservas 
-- ADD CONSTRAINT fk_reservas_asignatura 
-- FOREIGN KEY (asignatura_id) REFERENCES materias(id) ON DELETE SET NULL;

-- ============================================
-- DATOS DE PRUEBA (Opcional)
-- ============================================

-- Ejemplo: Reserva por Cuatrimestre
INSERT INTO reservas (
  tipo_reserva, 
  aula_id, 
  solicitante_nombre, 
  solicitante_email,
  motivo,
  descripcion,
  cuatrimestre,
  anio,
  carreras_ids,
  hora_inicio,
  hora_fin,
  estado
) VALUES (
  'cuatrimestre',
  1,
  'Juan Pérez',
  'juan.perez@email.unsl.edu.ar',
  'Clase de Programación I',
  'Clases teórico-prácticas',
  '1',
  '2',
  '["1", "2", "3"]',  -- IDs de carreras en formato JSON
  '08:00:00',
  '10:00:00',
  'pendiente'
);

-- Ejemplo: Préstamo Eventual
INSERT INTO reservas (
  tipo_reserva,
  aula_id,
  solicitante_nombre,
  solicitante_email,
  motivo,
  descripcion,
  fecha_inicio,
  fecha_fin,
  hora_inicio,
  hora_fin,
  estado
) VALUES (
  'eventual',
  2,
  'María González',
  'maria.gonzalez@email.unsl.edu.ar',
  'Reunión de Centro de Estudiantes',
  'Asamblea general de estudiantes',
  '2025-10-15',
  '2025-10-15',
  '14:00:00',
  '18:00:00',
  'pendiente'
);

-- ============================================
-- VERIFICACIÓN
-- ============================================

-- Verificar estructura de la tabla
DESCRIBE reservas;

-- Ver todas las reservas con su tipo
SELECT 
  id,
  tipo_reserva,
  motivo,
  CASE 
    WHEN tipo_reserva = 'cuatrimestre' THEN CONCAT('Cuatrimestre ', cuatrimestre, ' - Año ', anio)
    WHEN tipo_reserva = 'eventual' THEN CONCAT(fecha_inicio, ' al ', fecha_fin)
  END as periodo,
  estado
FROM reservas;

-- ============================================
-- ROLLBACK (En caso de necesitar revertir)
-- ============================================
-- ⚠️ CUIDADO: Esto eliminará los nuevos campos
-- Solo ejecutar si es necesario revertir cambios

/*
ALTER TABLE reservas DROP COLUMN tipo_reserva;
ALTER TABLE reservas DROP COLUMN fecha_inicio;
ALTER TABLE reservas DROP COLUMN fecha_fin;
ALTER TABLE reservas DROP COLUMN cuatrimestre;
ALTER TABLE reservas DROP COLUMN anio;
ALTER TABLE reservas DROP COLUMN asignatura_id;
ALTER TABLE reservas DROP COLUMN carreras_ids;
ALTER TABLE reservas MODIFY COLUMN fecha_reserva DATE NOT NULL;

DROP INDEX idx_tipo_reserva ON reservas;
DROP INDEX idx_fecha_inicio ON reservas;
DROP INDEX idx_fecha_fin ON reservas;
DROP INDEX idx_cuatrimestre ON reservas;
DROP INDEX idx_anio ON reservas;
DROP INDEX idx_asignatura_id ON reservas;
*/
