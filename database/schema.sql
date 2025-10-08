-- Schema para Sistema de Aulero Universitario
-- MySQL Database Schema

-- Eliminar tablas si existen (para desarrollo)
DROP TABLE IF EXISTS horarios;
DROP TABLE IF EXISTS materias;
DROP TABLE IF EXISTS carreras;
DROP TABLE IF EXISTS aulas;
DROP TABLE IF EXISTS profesores;

-- Configurar charset y collation
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- Tabla de Carreras
CREATE TABLE carreras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    duracion_anios INT NOT NULL DEFAULT 5,
    facultad VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Profesores
CREATE TABLE profesores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    telefono VARCHAR(20),
    departamento VARCHAR(255),
    titulo VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Aulas
CREATE TABLE aulas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    capacidad INT NOT NULL DEFAULT 30,
    edificio VARCHAR(100) NOT NULL,
    piso INT,
    tipo_aula VARCHAR(50) DEFAULT 'Aula común',
    equipamiento JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Materias
CREATE TABLE materias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    codigo VARCHAR(20) NOT NULL,
    anio INT NOT NULL CHECK (anio BETWEEN 1 AND 6),
    cuatrimestre INT NOT NULL CHECK (cuatrimestre IN (1, 2)),
    horas_semanales INT NOT NULL DEFAULT 4,
    carrera_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY unique_codigo_carrera (codigo, carrera_id),
    FOREIGN KEY (carrera_id) REFERENCES carreras(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Horarios
CREATE TABLE horarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    materia_id INT NOT NULL,
    profesor_id INT NOT NULL,
    aula_id INT NOT NULL,
    dia_semana INT NOT NULL CHECK (dia_semana BETWEEN 1 AND 7), -- 1=Lunes, 7=Domingo
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    tipo_clase VARCHAR(50) DEFAULT 'Teórica',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT valid_time_range CHECK (hora_fin > hora_inicio),
    UNIQUE KEY no_overlap_aula (aula_id, dia_semana, hora_inicio),
    UNIQUE KEY no_overlap_profesor (profesor_id, dia_semana, hora_inicio),
    FOREIGN KEY (materia_id) REFERENCES materias(id) ON DELETE CASCADE,
    FOREIGN KEY (profesor_id) REFERENCES profesores(id) ON DELETE RESTRICT,
    FOREIGN KEY (aula_id) REFERENCES aulas(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Índices para mejorar el rendimiento
CREATE INDEX idx_materias_carrera ON materias(carrera_id);
CREATE INDEX idx_materias_anio_cuatrimestre ON materias(anio, cuatrimestre);
CREATE INDEX idx_horarios_materia ON horarios(materia_id);
CREATE INDEX idx_horarios_profesor ON horarios(profesor_id);
CREATE INDEX idx_horarios_aula ON horarios(aula_id);
CREATE INDEX idx_horarios_dia_hora ON horarios(dia_semana, hora_inicio);

-- Comentarios en las tablas (MySQL style)
ALTER TABLE carreras COMMENT = 'Tabla de carreras universitarias';
ALTER TABLE profesores COMMENT = 'Tabla de profesores/docentes';
ALTER TABLE aulas COMMENT = 'Tabla de aulas y espacios físicos';
ALTER TABLE materias COMMENT = 'Tabla de materias/asignaturas por carrera';
ALTER TABLE horarios COMMENT = 'Tabla de horarios de clases';

-- Nota: En MySQL los comentarios de columnas se definen en la creación de la tabla
-- dia_semana: 1=Lunes, 2=Martes, 3=Miércoles, 4=Jueves, 5=Viernes, 6=Sábado, 7=Domingo
-- tipo_clase: Tipo de clase: Teórica, Práctica, Laboratorio, Seminario, etc.
-- cuatrimestre: 1=Primer cuatrimestre, 2=Segundo cuatrimestre