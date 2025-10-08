-- phpMyAdmin SQL Dump
-- version 5.2.1deb1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 22-04-2025 a las 13:40:38
-- Versión del servidor: 10.11.6-MariaDB-0+deb12u1
-- Versión de PHP: 8.2.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `CUVM-horarios`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `FCEJS_asignaturas`
--

DROP TABLE IF EXISTS `FCEJS_asignaturas`;
CREATE TABLE `FCEJS_asignaturas` (
  `id_asignatura` int(255) NOT NULL,
  `numasignatura` varchar(255) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `anioacademico` varchar(255) NOT NULL,
  `cuatrimestre` int(255) NOT NULL,
  `plan` varchar(255) NOT NULL,
  `carrera` varchar(255) NOT NULL,
  `unidadacademica` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `FCEJS_asignaturas`
--

INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(1, '1', 'Introducción a los Estudios Universitarios', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(2, '2', 'Introducción al Derecho', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(3, '3', 'Historia del Derecho y del Pensamiento Político', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(4, '4', 'Nociones de Sociología', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(5, '5', 'Historia Institucional Argentina', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(6, '6', 'Nociones de Economía', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(7, '7', 'Derecho Privado - Parte General', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(8, '8', 'Ciencia Política y Teoría del Estado', '1', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(9, '9', 'Derecho Constitucional', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(10, '10', 'Derecho de las Obligaciones', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(11, '11', 'Derechos Humanos y Ciudadanía', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(12, '12', 'Introducción al Conocimiento Científico', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(13, '13', 'Derecho de los Contratos', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(14, '14', 'Derecho Comercial y de la Empresa', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(15, '15', 'Derecho Penal - Parte General', '2', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(16, '16', 'Derecho Penal - Parte Especial', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(17, '17', 'Derecho Procesal Civil y Comercial', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(18, '18', 'Derecho del Consumidor y de la Defensa de la Competencia', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(19, '19', 'Derecho Ambiental y de los Recursos Naturales', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(20, '20', 'Derechos Reales', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(21, '21', 'Filosofía del Derecho', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(22, '22', 'Derecho Internacional Público', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(23, '23', 'Finanzas Públicas y Derecho Tributario', '3', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(24, '24', 'Derecho de las Familias', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(25, '25', 'Derecho Procesal Penal', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(26, '26', 'Derecho de las Personas Jurídicas', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(27, '27', 'Derecho del Trabajo y de la Seguridad Social', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(28, '28', 'Derecho Administrativo', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(29, '29', 'Derecho de las Sucesiones', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(30, '30', 'Derecho Procesal Constitucional y Protección de los Derechos Humanos', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(31, '31', 'Ética Profesional', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(32, '32', 'Práctica de los Procesos Civiles y Comerciales', '4', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(33, '33', 'Derecho Internacional Privado', '5', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(34, '34', 'Procedimiento Administrativo', '5', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(35, '35', 'Derecho Concursal', '5', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(36, '36', 'Práctica de los Procesos Penales', '5', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(37, '37', 'Práctica Profesional', '5', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(38, '39', 'Idioma', '5', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(39, 'TFE', 'Derechos Humanos Y Ciudadanía', '', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(40, 'TFE', 'Derecho De La Administración Pública', '', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(41, 'TFE', 'Derecho Empresarial', '', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(42, 'TFE', 'Derecho Penal', '', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(43, 'TFE', 'Investigación Jurídica Y Enseñanza Del Derecho', '', 0, '01-19', 'ABG', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(44, '1', 'Análisis Matemático I', '1', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(45, '2', 'Derecho Público', '1', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(46, '3', 'Historia Económica y Social', '1', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(47, '4', 'Sociología', '1', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(48, '5', 'Algebra', '1', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(49, '6', 'Derecho Privado I', '1', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(50, '7', 'Lengua extranjera (opcional inglés o portugués)', '1', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(51, '8', 'Economía I', '1', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(52, '9', 'Análisis Matemático II', '2', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(53, '10', 'Contabilidad I', '2', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(54, '11', 'Tecnología de la Información', '2', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(55, '12', 'Estadística y Muestreo', '2', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(56, '13', 'Introducción a la Administración', '2', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(57, '14', 'Economía II Macroeconomía', '2', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(58, '15', 'Metodología de la Investigación', '2', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(59, '16', 'Contabilidad II', '3', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(60, '17', 'Economía del Sector Público', '3', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(61, '18', 'Derecho Privado II', '3', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(62, '19', 'Sistemas de Costos', '3', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(63, '20', 'Administración Financiera del Sector Público', '3', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(64, '21', 'Matemática Financiera', '3', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(65, '22', 'Costos para la Gestión', '4', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(66, '23', 'Derecho Privado III', '4', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(67, '24', 'Estadística para Contadores', '4', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(68, '25', 'Legislación y Técnica Fiscal I', '4', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(69, '26', 'Legislación y Práctica Laboral', '4', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(70, '27', 'Contabilidad III', '4', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(71, '28', 'Legislación y Técnica Fiscal II', '4', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(72, '29', 'Análisis e Interpretación de Estados Contables', '4', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(73, '30', 'Legislación y Técnica Fiscal III', '5', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(74, '31', 'Sindicatura Concursal', '5', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(75, '32', 'Administración Financiera', '5', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(76, '33', 'Tecnología de la Información para Contadores', '5', 1, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(77, '34', 'Auditoría', '5', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(78, '35', 'Práctica Profesional Supervisada', '5', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(79, '36', 'Optativa I', '5', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(80, '37', 'Optativa II', '5', 2, '11-18', 'CPN', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(81, '1', 'Fundamentos teórico-prácticos del T.S.', '1', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(82, '2', 'Sociología', '1', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(83, '3', 'Producción y comunicación del Conoc.', '1', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(84, '4', 'Historia Económica y Social Argentina', '1', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(85, '5', 'Comunicación Social', '1', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(86, '6', 'Psicología General y Evolutiva', '1', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(87, '7', 'Filosofía', '1', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(88, '8', 'Intervención de T. S. con grupos', '2', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(89, '9', 'Estructura Social Argentina', '2', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(90, '10', 'Psicología Social y Vida Cotidiana', '2', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(91, '11', 'Epistemología de las Cs. Sociales', '2', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(92, '12', 'Economía', '2', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(93, '13', 'Demografía y Estadística', '2', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(94, '14', 'Gestión Social y Trabajo Social', '2', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(95, '15', 'Intervención de T. S. con Comunidades', '3', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(96, '16', 'Política Social', '3', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(97, '17', 'Metodología de Inv. Social Cuantitativa', '3', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(98, '18', 'Ciencia Política', '3', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(99, '19', 'Antropología Social  y Cultural', '3', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(100, '20', 'Regulaciones Jurídicas Generales', '3', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(101, '21', 'Salud y Trabajo Social', '3', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(102, '22', 'Intervención de T. S. con Familias', '4', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(103, '23', 'Planificación Social', '4', 0, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(104, '24', 'Regulaciones Jurídicas y Ciudadanía', '4', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(105, '25', 'Educación y Trabajo Social', '4', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(106, '26', 'Metodología de Inv. Social Cualitativa', '4', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(107, '27', 'Electivo', '4', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(108, '28', 'Optativo', '4', 2, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(109, '29', 'Trabajo Social en Instituciones', '5', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(110, '30', 'Taller Elaboración de Trabajo Final', '5', 1, '24-11', 'LTS', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(111, 'CI 1', 'Historia Argentina', '', 0, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(112, 'CI 2', 'Comunicación del conocimiento', '', 0, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(113, 'CI 3', 'Nociones de sociología', '', 0, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(114, '1', 'Principios generales del Derecho', '1', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(115, '2', 'Historia del pensamiento político y jurídico ', '1', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(116, '3', 'Ciencia Política y Teoría del Estado ', '1', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(117, '4', 'Introducción al  Análisis Económico', '1', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(118, '5', 'Derecho Civil   I', '1', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(119, '6', 'Derecho Civil II', '2', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(120, '7', 'Derecho Penal  I', '2', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(121, '8', 'Derechos Humanos y Ciudadanía', '2', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(122, '9', 'Derecho Civil III ', '2', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(123, '10', 'Derechos Penal II ', '2', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(124, '11', 'Derecho Constitucional', '2', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(125, '12', 'Derecho Civil  IV', '3', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(126, '13', 'Derecho Procesal I', '3', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(127, '14', 'Derecho Comercial I', '3', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(128, '15', 'Medio ambiente y Legislación  de los Recursos Naturales ', '3', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(129, '16', 'Derecho Comercial II', '3', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(130, '17', 'Finanzas Públicas y Derecho Tributario', '3', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(131, '18', 'Derecho Internacional Público', '3', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(132, '19', 'Ética  profesional', '3', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(133, '20', 'Práctica   I', '3', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(134, '21', 'Derecho Civil V', '4', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(135, '22', 'Derecho Laboral y de la seguridad social', '4', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(136, '23', 'Derecho Internacional Privado.', '4', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(137, '24', 'Derecho Procesal II', '4', 1, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(138, '25', 'Derecho administrativo', '4', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(139, '26', 'Derecho Comercial III', '4', 2, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(140, '27', 'Practica II', '4', 0, '10-09', 'PRO', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(141, '1', 'Análisis Matemático I', '1', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(142, '2', 'Derecho Público', '1', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(143, '3', 'Historia Económica y Social', '1', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(144, '4', 'Sociología', '1', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(145, '5', 'Algebra', '1', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(146, '6', 'Derecho Privado I', '1', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(147, '7', 'Lengua extranjera (opcional inglés o portugués)', '1', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(148, '8', 'Economía I', '1', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(149, '9', 'Análisis Matemático II', '2', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(150, '10', 'Contabilidad I', '2', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(151, '11', 'Tecnología de la Información', '2', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(152, '12', 'Estadística y Muestreo', '2', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(153, '13', 'Introducción a la Administración', '2', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(154, '14', 'Economía II', '2', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(155, '15', 'Metodología de la Investigación', '2', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(156, '16', 'Contabilidad II', '3', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(157, '17', 'Economía del Sector Público', '3', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(158, '18', 'Derecho Privado', '3', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(159, '19', 'Seminario Optativo 1', '3', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(160, '20', 'Sistema Tributario Argentino', '3', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(161, '21', 'Administración General', '3', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(162, '22', 'Derecho Laboral y Previsional', '3', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(163, '23', 'Cálculo Financiero', '3', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(164, '24', 'Investigación Operativa', '4', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(165, '25', 'Gestión de Costos', '4', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(166, '26', 'Psicología de las Organizaciones', '4', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(167, '27', 'Sistemas Administrativos', '4', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(168, '28', 'Estadística para Administración', '4', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(169, '29', 'Administración Estratégica', '4', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(170, '30', 'Administración del Personal', '4', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(171, '31', 'Análisis e Interpretación de Estados Contables', '4', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(172, '32', 'Administración Pública', '5', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(173, '33', 'Administración Financiera', '5', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(174, '34', 'Administración de la Comercialización', '5', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(175, '35', 'Administración de Operaciones', '5', 1, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(176, '36', 'Dirección General', '5', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(177, '37', 'Comercio Internacional', '5', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(178, '38', 'Seminario optativo 2', '5', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(179, '39', 'Seminario de integración y aplicación', '5', 2, '07-19', 'LA', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(180, '1', 'Ciencia, Tecnología y Sociedad ', '1', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(181, '2', 'Introducción al Álgebra', '1', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(182, '3', 'Cálculo I ', '1', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(183, '4', 'Álgebra Matricial ', '1', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(184, '5', 'Elementos de Programación', '1', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(185, '6', 'Introducción al Análisis y Gestión de Datos ', '1', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(186, '7', 'Laboratorio de Datos ', '2', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(187, '8', 'Probabilidad Aplicada ', '2', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(188, '9', 'Modelos Paramétricos', '2', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(189, '10', 'Inglés ', '2', 0, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(190, '11', 'Técnicas de Muestreo ', '2', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(191, '12', 'Modelos No Paramétricos', '2', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(192, '13', 'Cálculo II ', '2', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(193, '14', 'Taller Integrador I', '2', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(194, '15', 'Análisis de Datos I ', '3', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(195, '16', 'Estimación Bayesiana', '3', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(196, '17', 'Datos Categóricos', '3', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(197, '18', 'Análisis de Datos II ', '3', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(198, '19', 'Modelos y Simulación ', '3', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(199, '20', 'Taller Integrador II', '3', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(200, '21', 'Descripción y Modelización de Datos ', '4', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(201, '22', 'Optativa I ', '4', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(202, '23', 'Análisis Multivariado', '4', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(203, '24', 'Series de Tiempo ', '4', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(204, '25', 'Optativa II', '4', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(205, '26', 'Diseño de Experimentos', '4', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(206, '27', 'Construcción TeóricaMetodológica del Trabajo Final ', '4', 2, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(207, '28', 'Optativa III ', '5', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(208, '29', 'Optativa IV ', '5', 1, '27-22', 'LAyGD', 'FECJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(209, '1', 'Derecho Privado I', '1', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(210, '2', 'Introducción a la Economía', '1', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(211, '3', 'Comunicación del Conocimiento', '1', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(212, '4', 'Seminario de Computación', '1', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(213, '5', 'Derecho Privado II', '1', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(214, '6', 'Derecho Procesal', '1', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(215, '7', 'Elementos de Matemática', '1', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(216, '8', 'Elementos de Derecho Tributario', '1', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(217, '9', 'Derecho Privado III - Contratos', '2', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(218, '10', 'Derecho Constitucional y Administrativo', '2', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(219, '11', 'Subasta y Remate', '2', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(220, '12', 'Cálculo Financiero', '2', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(221, '13', 'Derecho Privado IV - Derechos Reales', '2', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(222, '14', 'Topografía y geodesia', '2', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(223, '15', 'Tasaciones', '2', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(224, '16', 'Práctica I', '2', 2, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(225, '17', 'Derecho Privado V  Derecho Registral', '3', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(226, '18', 'Sociología', '3', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(227, '19', 'Técnicas de Comercialización', '3', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(228, '20', 'Organización y Ética', '3', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(229, '21', 'Práctica II', '3', 1, '11-15', 'MyCP', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(230, '1', 'Acompañamiento Terapéutico I', '1', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(231, '2', 'Psicología General y del Desarrollo', '1', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(232, '3', 'El Arte como Herramienta Terapéutica', '1', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(233, '4', 'Comprensión y Producción de Textos', '1', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(234, '5', 'Sociología de la Salud', '1', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(235, '6', 'Introducción al Pensamiento Científico', '1', 2, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(236, '7', 'Trabajo Corporal I', '1', 2, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(237, '8', 'Acompañamiento Terapéutico II', '2', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(238, '9', 'Niveles de Acompañamiento Terapéutico (grupal, familiar y comunitario)', '2', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(239, '10', 'Psicopatologia', '2', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(240, '11', 'Desarrollo del Sujeto y ía familia', '2', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(241, '12', 'Trabajo Corporal ll', '2', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(242, '13', 'Biología General', '2', 2, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(243, '14', 'Conocimientos y Asistencia I', '2', 2, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(244, '15', 'Taller de Proyecto de Práctica', '2', 2, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(245, '16', 'Acompañamiento Terapéutico III. Práctica de Intervención', '3', 0, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(246, '17', 'Neuroanatomia y Neurofisiopatología', '3', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(247, '18', 'Ética y Deontología Profesional', '3', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(248, '19', 'Conocimientos y Asistencia II', '3', 1, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(249, '20', 'Nociones Básicas de Farmacología. Herramientas para el AT', '3', 2, '8-20', 'TUAT', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(250, '1', 'Análisis Matemático', '1', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(251, '2', 'Introducción a la Administración', '1', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(252, '3', 'Instituciones del Derecho Privado', '1', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(253, '4', 'Economía', '1', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(254, '5', 'Teoría Contable', '1', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(255, '6', 'Gestión de Recursos Humanos', '1', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(256, '7', 'Elementos del Mercado Financiero', '1', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(257, '8', 'Computación I', '1', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(258, '9', 'Estadística y Muestreo', '2', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(259, '10', 'Sistema Financiero Argentino', '2', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(260, '11', 'Administración Financiera I', '2', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(261, '12', 'Legislación y Técnica Fiscal', '2', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(262, '13', 'Cálculo Financiero', '2', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(263, '14', 'Análisis e Interpretación de Estados Contables', '2', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(264, '15', 'Sociología', '2', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(265, '16', 'Inglés', '2', 2, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(266, '17', 'Administración Estratégica', '3', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(267, '18', 'Administración Financiera II', '3', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(268, '19', 'Computación II', '3', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(269, '20', 'Seminario de Práctica de Gestión', '3', 1, '15-12', 'TUGF', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(270, 'CI 1', 'Historia Argentina', '', 0, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(271, 'CI 2', 'Comunicación del conocimiento', '', 0, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(272, 'CI 3', 'Nociones de sociología', '', 0, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(273, '1', 'Principios generales del Derecho', '1', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(274, '2', 'Historia del pensamiento político y jurídico ', '1', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(275, '3', 'Ciencia Política y Teoría del Estado ', '1', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(276, '4', 'Introducción al  Análisis Económico', '1', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(277, '5', 'Derecho Civil   I', '1', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(278, '6', 'Derecho Civil II', '2', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(279, '7', 'Derecho Penal  I', '2', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(280, '8', 'Derechos Humanos y Garantías', '2', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(281, '9', 'Derechos Comercial I ', '2', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(282, '10', 'Derecho Civil III ', '2', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(283, '11', 'Derecho Constitucional', '2', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(284, '12', 'Derecho Civil  IV', '3', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(285, '13', 'Derecho Procesal I', '3', 1, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(286, '14', 'Finanzas Públicas y Derecho Tributario', '3', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(287, '15', 'Derecho Comercial II', '3', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(288, '16', 'Seminario de Computación', '3', 2, '9-09', 'TUAJ', 'FCEJS');
INSERT INTO `FCEJS_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(289, '17', 'Ética  profesional', '3', 2, '9-09', 'TUAJ', 'FCEJS');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `FCEJS_asignaturas`
--
ALTER TABLE `FCEJS_asignaturas`
  ADD PRIMARY KEY (`id_asignatura`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
