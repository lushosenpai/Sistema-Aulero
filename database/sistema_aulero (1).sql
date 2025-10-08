-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-10-2025 a las 13:47:39
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistema_aulero`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aulas`
--

CREATE TABLE `aulas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `capacidad` int(11) NOT NULL DEFAULT 30,
  `edificio` varchar(100) NOT NULL,
  `piso` int(11) DEFAULT NULL,
  `tipo_aula` varchar(50) DEFAULT 'Aula común',
  `equipamiento` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`equipamiento`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tabla de aulas y espacios físicos';

--
-- Volcado de datos para la tabla `aulas`
--

INSERT INTO `aulas` (`id`, `nombre`, `capacidad`, `edificio`, `piso`, `tipo_aula`, `equipamiento`, `created_at`, `updated_at`) VALUES
(1, 'A101', 40, 'Edificio A', 1, 'Aula común', '[\"Proyector\", \"Pizarrón\", \"Aire acondicionado\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(2, 'A102', 35, 'Edificio A', 1, 'Aula común', '[\"Proyector\", \"Pizarrón\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(3, 'A201', 50, 'Edificio A', 2, 'Aula magna', '[\"Proyector\", \"Sistema de sonido\", \"Aire acondicionado\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(4, 'B101', 30, 'Edificio B', 1, 'Laboratorio', '[\"Computadoras\", \"Proyector\", \"Red\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(5, 'B102', 25, 'Edificio B', 1, 'Laboratorio', '[\"Computadoras\", \"Software especializado\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(6, 'B201', 45, 'Edificio B', 2, 'Aula común', '[\"Proyector\", \"Pizarrón\", \"Aire acondicionado\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(7, 'C101', 60, 'Edificio C', 1, 'Aula magna', '[\"Proyector\", \"Sistema de sonido\", \"Micrófonos\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(8, 'C201', 35, 'Edificio C', 2, 'Seminario', '[\"Mesa redonda\", \"Proyector\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(9, 'D101', 40, 'Edificio D', 1, 'Aula común', '[\"Proyector\", \"Pizarrón\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(10, 'D102', 30, 'Edificio D', 1, 'Aula común', '[\"Pizarrón\", \"Ventiladores\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(11, 'LAB1', 20, 'Edificio Laboratorios', 1, 'Laboratorio', '[\"Equipos médicos\", \"Microscopios\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(12, 'LAB2', 15, 'Edificio Laboratorios', 1, 'Laboratorio', '[\"Computadoras\", \"CAD Software\"]', '2025-09-15 12:49:47', '2025-09-15 12:49:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carreras`
--

CREATE TABLE `carreras` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `duracion_anios` int(11) NOT NULL DEFAULT 5,
  `facultad` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tabla de carreras universitarias';

--
-- Volcado de datos para la tabla `carreras`
--

INSERT INTO `carreras` (`id`, `nombre`, `codigo`, `duracion_anios`, `facultad`, `created_at`, `updated_at`) VALUES
(1, 'Ingeniería en Sistemas', 'IS', 5, 'Facultad de Ingeniería', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(2, 'Licenciatura en Administración', 'LA', 4, 'Facultad de Ciencias Económicas', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(3, 'Medicina', 'MED', 6, 'Facultad de Medicina', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(4, 'Derecho', 'DER', 5, 'Facultad de Derecho', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(5, 'Psicología', 'PSI', 5, 'Facultad de Psicología', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(6, 'Arquitectura', 'ARQ', 6, 'Facultad de Arquitectura', '2025-09-15 12:49:47', '2025-09-15 12:49:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios`
--

CREATE TABLE `horarios` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `profesor_id` int(11) NOT NULL,
  `aula_id` int(11) NOT NULL,
  `dia_semana` int(11) NOT NULL CHECK (`dia_semana` between 1 and 7),
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `tipo_clase` varchar(50) DEFAULT 'Teórica',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Volcado de datos para la tabla `horarios`
--

INSERT INTO `horarios` (`id`, `materia_id`, `profesor_id`, `aula_id`, `dia_semana`, `hora_inicio`, `hora_fin`, `tipo_clase`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 1, 1, '08:00:00', '10:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(2, 1, 2, 1, 3, '08:00:00', '10:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(3, 1, 2, 1, 5, '08:00:00', '10:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(4, 2, 2, 2, 1, '10:00:00', '12:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(5, 2, 2, 2, 3, '10:00:00', '12:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(6, 2, 2, 2, 5, '10:00:00', '12:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(7, 3, 1, 3, 2, '14:00:00', '16:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(8, 3, 1, 3, 4, '14:00:00', '16:00:00', 'Seminario', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(9, 4, 3, 4, 1, '14:00:00', '16:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(10, 4, 3, 4, 3, '14:00:00', '16:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(11, 4, 3, 5, 5, '14:00:00', '16:00:00', 'Laboratorio', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(12, 5, 2, 6, 1, '16:00:00', '18:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(13, 5, 2, 6, 3, '16:00:00', '18:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(14, 5, 2, 6, 5, '16:00:00', '18:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(15, 7, 3, 5, 2, '08:00:00', '10:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(16, 7, 3, 5, 4, '08:00:00', '10:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(17, 7, 3, 5, 6, '08:00:00', '10:00:00', 'Laboratorio', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(18, 17, 4, 7, 1, '18:00:00', '20:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(19, 17, 4, 7, 3, '18:00:00', '20:00:00', 'Seminario', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(20, 18, 11, 9, 2, '18:00:00', '20:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(21, 18, 11, 9, 4, '18:00:00', '20:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(22, 18, 11, 9, 6, '18:00:00', '20:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(23, 19, 12, 10, 1, '20:00:00', '22:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(24, 19, 12, 10, 3, '20:00:00', '22:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(25, 19, 12, 10, 5, '20:00:00', '22:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(26, 20, 12, 8, 2, '20:00:00', '22:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(27, 20, 12, 8, 4, '20:00:00', '22:00:00', 'Seminario', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(28, 9, 1, 1, 2, '10:00:00', '12:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(29, 9, 1, 1, 4, '10:00:00', '12:00:00', 'Seminario', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(30, 9, 1, 8, 6, '10:00:00', '12:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(31, 11, 3, 5, 1, '12:00:00', '14:00:00', 'Teórica', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(32, 11, 3, 5, 3, '12:00:00', '14:00:00', 'Práctica', '2025-09-15 12:49:47', '2025-09-15 12:49:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `anio` int(11) NOT NULL CHECK (`anio` between 1 and 6),
  `cuatrimestre` int(11) NOT NULL CHECK (`cuatrimestre` in (1,2)),
  `horas_semanales` int(11) NOT NULL DEFAULT 4,
  `carrera_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tabla de materias/asignaturas por carrera';

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`id`, `nombre`, `codigo`, `anio`, `cuatrimestre`, `horas_semanales`, `carrera_id`, `created_at`, `updated_at`) VALUES
(1, 'Análisis Matemático I', 'AM1', 1, 1, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(2, 'Álgebra y Geometría Analítica', 'AGA', 1, 1, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(3, 'Sistemas y Organizaciones', 'SYO', 1, 1, 4, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(4, 'Arquitectura de Computadoras I', 'AC1', 1, 1, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(5, 'Análisis Matemático II', 'AM2', 1, 2, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(6, 'Física I', 'FIS1', 1, 2, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(7, 'Algoritmos y Estructuras de Datos', 'AED', 1, 2, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(8, 'Ingeniería y Sociedad', 'IYS', 1, 2, 2, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(9, 'Análisis de Sistemas', 'AS', 2, 1, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(10, 'Sintaxis y Semántica de Lenguajes', 'SSL', 2, 1, 4, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(11, 'Paradigmas de Programación', 'PP', 2, 1, 4, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(12, 'Física II', 'FIS2', 2, 1, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(13, 'Diseño de Sistemas', 'DS', 2, 2, 6, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(14, 'Matemática Superior', 'MS', 2, 2, 4, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(15, 'Gestión de Datos', 'GD', 2, 2, 4, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(16, 'Comunicaciones', 'COM', 2, 2, 4, 1, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(17, 'Introducción a la Administración', 'IA', 1, 1, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(18, 'Matemática I', 'MAT1', 1, 1, 6, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(19, 'Contabilidad I', 'CONT1', 1, 1, 6, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(20, 'Economía I', 'ECO1', 1, 1, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(21, 'Estadística I', 'EST1', 1, 2, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(22, 'Derecho I', 'DER1', 1, 2, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(23, 'Matemática II', 'MAT2', 1, 2, 6, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(24, 'Contabilidad II', 'CONT2', 1, 2, 6, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(25, 'Administración de Personal', 'AP', 2, 1, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(26, 'Marketing I', 'MKT1', 2, 1, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(27, 'Finanzas I', 'FIN1', 2, 1, 6, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(28, 'Economía II', 'ECO2', 2, 1, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(29, 'Administración de la Producción', 'APROD', 2, 2, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(30, 'Marketing II', 'MKT2', 2, 2, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(31, 'Finanzas II', 'FIN2', 2, 2, 6, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(32, 'Estadística II', 'EST2', 2, 2, 4, 2, '2025-09-15 12:49:47', '2025-09-15 12:49:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `profesores`
--

CREATE TABLE `profesores` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `departamento` varchar(255) DEFAULT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tabla de profesores/docentes';

--
-- Volcado de datos para la tabla `profesores`
--

INSERT INTO `profesores` (`id`, `nombre`, `apellido`, `email`, `telefono`, `departamento`, `titulo`, `created_at`, `updated_at`) VALUES
(1, 'Carlos', 'González', 'carlos.gonzalez@universidad.edu', '1234567890', 'Sistemas', 'Ing. en Sistemas', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(2, 'María', 'López', 'maria.lopez@universidad.edu', '1234567891', 'Matemática', 'Lic. en Matemática', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(3, 'Juan', 'Pérez', 'juan.perez@universidad.edu', '1234567892', 'Programación', 'Mg. en Informática', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(4, 'Ana', 'Martínez', 'ana.martinez@universidad.edu', '1234567893', 'Administración', 'MBA', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(5, 'Roberto', 'Silva', 'roberto.silva@universidad.edu', '1234567894', 'Medicina', 'Dr. en Medicina', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(6, 'Laura', 'Rodríguez', 'laura.rodriguez@universidad.edu', '1234567895', 'Derecho', 'Abogada', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(7, 'Miguel', 'Torres', 'miguel.torres@universidad.edu', '1234567896', 'Psicología', 'Lic. en Psicología', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(8, 'Carmen', 'Flores', 'carmen.flores@universidad.edu', '1234567897', 'Arquitectura', 'Arq.', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(9, 'Diego', 'Morales', 'diego.morales@universidad.edu', '1234567898', 'Física', 'Dr. en Física', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(10, 'Valeria', 'Castro', 'valeria.castro@universidad.edu', '1234567899', 'Química', 'Lic. en Química', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(11, 'Fernando', 'Herrera', 'fernando.herrera@universidad.edu', '1234567800', 'Estadística', 'Mg. en Estadística', '2025-09-15 12:49:47', '2025-09-15 12:49:47'),
(12, 'Patricia', 'Vega', 'patricia.vega@universidad.edu', '1234567801', 'Economía', 'Lic. en Economía', '2025-09-15 12:49:47', '2025-09-15 12:49:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `id` int(11) NOT NULL,
  `aula_id` int(11) NOT NULL,
  `solicitante_nombre` varchar(100) NOT NULL,
  `solicitante_email` varchar(255) NOT NULL,
  `solicitante_telefono` varchar(20) DEFAULT NULL,
  `motivo` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_reserva` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `estado` enum('pendiente','aprobada','rechazada','cancelada') NOT NULL DEFAULT 'pendiente',
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`id`, `aula_id`, `solicitante_nombre`, `solicitante_email`, `solicitante_telefono`, `motivo`, `descripcion`, `fecha_reserva`, `hora_inicio`, `hora_fin`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
(1, 1, 'Juan P??rez', 'juan.perez@estudiante.edu', '1234567890', 'Reuni??n de grupo de estudio', 'Preparaci??n para examen final de An??lisis Matem??tico', '2025-09-20', '14:00:00', '16:00:00', 'aprobada', 'Confirmada para grupo de 8 estudiantes', '2025-09-18 14:47:50', '2025-09-18 14:47:50'),
(2, 3, 'Mar??a Garc??a', 'maria.garcia@profesor.edu', '1234567891', 'Conferencia magistral', 'Conferencia sobre nuevas tecnolog??as en educaci??n', '2025-09-22', '10:00:00', '12:00:00', 'aprobada', 'Requiere proyector y sonido', '2025-09-18 14:47:50', '2025-09-18 14:47:50'),
(3, 2, 'Carlos Rodr??guez', 'carlos.rodriguez@estudiante.edu', '1234567892', 'Defensa de tesis', 'Presentaci??n de proyecto final de carrera', '2025-09-25', '15:00:00', '17:00:00', 'aprobada', 'Reserva aprobada', '2025-09-18 14:47:50', '2025-09-19 12:35:23'),
(4, 4, 'Ana L??pez', 'ana.lopez@investigador.edu', '1234567893', 'Workshop de programaci??n', 'Taller pr??ctico de desarrollo web', '2025-09-23', '08:00:00', '12:00:00', 'aprobada', 'Laboratorio reservado para 20 participantes', '2025-09-18 14:47:50', '2025-09-18 14:47:50'),
(5, 5, 'Roberto Silva', 'roberto.silva@estudiante.edu', '1234567894', 'Presentaci??n de proyecto', 'Demo del sistema de gesti??n desarrollado', '2025-09-24', '16:00:00', '18:00:00', 'rechazada', 'Reserva rechazada', '2025-09-18 14:47:50', '2025-09-23 11:38:26');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aulas`
--
ALTER TABLE `aulas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `carreras`
--
ALTER TABLE `carreras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_overlap_aula` (`aula_id`,`dia_semana`,`hora_inicio`),
  ADD UNIQUE KEY `no_overlap_profesor` (`profesor_id`,`dia_semana`,`hora_inicio`),
  ADD KEY `idx_horarios_materia` (`materia_id`),
  ADD KEY `idx_horarios_profesor` (`profesor_id`),
  ADD KEY `idx_horarios_aula` (`aula_id`),
  ADD KEY `idx_horarios_dia_hora` (`dia_semana`,`hora_inicio`);

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_codigo_carrera` (`codigo`,`carrera_id`),
  ADD KEY `idx_materias_carrera` (`carrera_id`),
  ADD KEY `idx_materias_anio_cuatrimestre` (`anio`,`cuatrimestre`);

--
-- Indices de la tabla `profesores`
--
ALTER TABLE `profesores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reservas_aula` (`aula_id`),
  ADD KEY `idx_reservas_fecha` (`fecha_reserva`),
  ADD KEY `idx_reservas_estado` (`estado`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `aulas`
--
ALTER TABLE `aulas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `carreras`
--
ALTER TABLE `carreras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `horarios`
--
ALTER TABLE `horarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `materias`
--
ALTER TABLE `materias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `profesores`
--
ALTER TABLE `profesores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `horarios_ibfk_2` FOREIGN KEY (`profesor_id`) REFERENCES `profesores` (`id`),
  ADD CONSTRAINT `horarios_ibfk_3` FOREIGN KEY (`aula_id`) REFERENCES `aulas` (`id`);

--
-- Filtros para la tabla `materias`
--
ALTER TABLE `materias`
  ADD CONSTRAINT `materias_ibfk_1` FOREIGN KEY (`carrera_id`) REFERENCES `carreras` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`aula_id`) REFERENCES `aulas` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
