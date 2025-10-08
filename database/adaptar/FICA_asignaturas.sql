-- phpMyAdmin SQL Dump
-- version 5.2.1deb1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 22-04-2025 a las 13:36:53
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
-- Estructura de tabla para la tabla `FICA_asignaturas`
--

DROP TABLE IF EXISTS `FICA_asignaturas`;
CREATE TABLE `FICA_asignaturas` (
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
-- Volcado de datos para la tabla `FICA_asignaturas`
--

INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(1, '1', 'Análisis Matemático 1', '1', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(2, '2', 'Química General e Inorgánica A', '1', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(3, '3', 'Introducción a la Ingeniería en Alimentos', '1', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(4, '4', 'Fundamentos de Informática', '1', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(5, '5', 'Álgebra y Geometría Analítica', '1', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(6, '6', 'Física 1', '1', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(7, '7', 'Química General e Inorgánica B', '1', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(8, '8', 'Análisis Matemático 2', '2', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(9, '9', 'Física 2', '2', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(10, '10', 'Sistemas de Representación', '2', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(11, '11', 'Biología General', '2', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(12, '12', 'Matemáticas Especiales', '2', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(13, '13', 'Probabilidad y Estadística', '2', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(14, '14', 'Química Orgánica', '2', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(15, '15', 'Termodinámica', '2', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(16, '16', 'Fisicoquímica Aplicada', '3', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(17, '17', 'Química Analítica 1', '3', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(18, '18', 'Métodos Numéricos', '3', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(19, '19', 'Balances de Materia y Energía', '3', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(20, '20', 'Propiedades y Tecnología de los Materiales', '3', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(21, '21', 'Química Analítica 2', '3', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(22, '22', 'Química Biológica de Alimentos', '3', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(23, '23', 'Microbiología General', '3', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(24, '24', 'Acreditación Formación humanística y social', '', 0, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(25, '25', 'Acreditación de Inglés', '', 0, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(26, '26', 'Operaciones de Transporte de cantidad de movimiento', '4', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(27, '27', 'Higiene, Seguridad y Gestión Ambiental', '4', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(28, '28', 'Bromatología', '4', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(29, '29', 'Economía y Organización Industrial', '4', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(30, '30', 'Preservación de los Alimentos', '4', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(31, '31', 'Microbiología Industrial', '4', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(32, '32', 'Operaciones de Transferencia de energía', '4', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(33, '33', 'Tecnología de los Alimentos', '5', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(34, '34', 'Operaciones de Transferencia de materia', '5', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(35, '35', 'Tecnología de los Servicios Industriales', '5', 1, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(36, '36', 'Proyecto Industrial', '5', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(37, '37', 'Dinámica y Control de Procesos', '5', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(38, '38', 'Gestión de Calidad en la Industria Alimentaria', '5', 2, '22-22', 'IAL', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(39, '1', 'Biología Celular', '1', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(40, '2', 'Introducción a la Agronomía', '1', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(41, '3', 'Matemática', '1', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(42, '4', 'Química General e Inorgánica', '1', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(43, '5', 'Física', '1', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(44, '6', 'Fundamentos de Informática', '1', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(45, '7', 'Morfología Vegetal', '1', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(46, '8', 'Química Orgánica', '1', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(47, '9', 'Agrometeorología', '2', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(48, '10', 'Biometría y Diseño Experimental', '2', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(49, '11', 'Botánica Sistemática', '2', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(50, '12', 'Química Biológica', '2', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(51, '13', 'Fisiología Vegetal', '2', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(52, '14', 'Inglés', '2', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(53, '15', 'Microbiología General y Agrícola', '2', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(54, '16', 'Química Agrícola', '2', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(55, '17', 'Topografía Agrícola', '2', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(56, '18', 'Ecología', '3', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(57, '19', 'Edafología', '3', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(58, '20', 'Genética', '3', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(59, '21', 'Maquinaria Agrícola', '3', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(60, '22', 'Malezas(1)', '3', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(61, '23', 'Manejo y Conservación de Suelos', '3', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(62, '24', 'Mejoramiento Genético Vegetal', '3', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(63, '25', 'Zoología Agrícola(2)', '3', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(64, '26', 'Fitopatología(3)', '3', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(65, '27', 'Zootecnia General', '3', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(66, '28', 'Forrajes', '4', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(67, '29', 'Hidrología Agrícola', '4', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(68, '30', 'Metodología de la Investigación Biológica Aplicada', '4', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(69, '31', 'Nodo de Integración I', '4', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(70, '32', 'Terapéutica Vegetal', '4', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(71, '33', 'Fruticultura', '4', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(72, '34', 'Horticultura(4)', '4', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(73, '35', 'Nutrición Animal', '4', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(74, '36', 'Pastizales Naturales', '4', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(75, '37', 'Protección Vegetal(5)', '4', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(76, '38', 'Cereales y Oleaginosas', '', 0, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(77, '39', 'Economía Agraria', '5', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(78, '40', 'Extensión Rural', '5', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(79, '41', 'Política y Legislación Agraria', '5', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(80, '42', 'Producción Animal I', '5', 1, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(81, '43', 'Administración Rural', '5', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(82, '44', 'Dasonomía', '5', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(83, '45', 'Nodo de Integración II', '5', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(84, '46', 'Producción Animal II', '5', 2, '01-24', 'IAGR', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(85, '1', 'Introducción a la Ingeniería', '1', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(86, '2', 'Análisis Matemático 1', '1', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(87, '3', 'Química General Aplicada', '1', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(88, '4', 'Fundamentos de Informática', '1', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(89, '5', 'Álgebra y Geometría Analítica', '1', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(90, '6', 'Programación informática', '1', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(91, '7', 'Física 1', '1', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(92, '8', 'Análisis Matemático 2', '2', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(93, '9', 'Física 2', '2', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(94, '10', 'Sistemas de Representación', '2', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(95, '11', 'Probabilidad y Estadística', '2', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(96, '12', 'Física de los Semiconductores', '2', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(97, '13', 'Matemáticas Especiales', '2', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(98, '14', 'Señales y Sistemas', '3', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(99, '15', 'Campos Electromagnéticos y medios de transmisión', '3', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(100, '16', 'Cálculo Numérico', '3', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(101, '17', 'Electrotecnia', '3', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(102, '18', 'Tecnología Electrónica', '3', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(103, '19', 'Teoría de los Circuitos', '3', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(104, '20', 'Electrónica Analógica 1', '3', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(105, '21', 'Máquinas Eléctricas', '3', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(106, '22', 'Formación Humanística y Social', '', 0, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(107, '23', 'Acreditación de Inglés', '', 0, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(108, '24', 'Mediciones Electrónicas', '4', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(109, '25', 'Electrónica Digital 1', '4', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(110, '26', 'Sistemas de Control', '4', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(111, '27', 'Electrónica Analógica 2', '4', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(112, '28', 'Electrónica Digital 2', '4', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(113, '29', 'Electrónica de Potencia', '4', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(114, '30', 'Organización de Empresas y Legislación Laboral', '4', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(115, '31', 'Procesamiento Digital de Señales', '5', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(116, '32', 'Instalaciones Eléctricas', '5', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(117, '33', 'Gestión de la Calidad', '5', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(118, '34', 'Higiene, Seguridad Industrial y Gestión Ambiental', '5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(119, '35', 'Sistemas de Comunicaciones', '5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(120, '1', 'Introducción a la Ingeniería', '1', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(121, '2', 'Análisis Matemático 1', '1', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(122, '3', 'Química General Aplicada', '1', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(123, '4', 'Fundamentos de Informática', '1', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(124, '5', 'Álgebra y Geometría Analítica', '1', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(125, '6', 'Física 1', '1', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(126, '7', 'Sistemas de Representación', '1', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(127, '8', 'Análisis Matemático 2', '2', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(128, '9', 'Física 2', '2', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(129, '10', 'Estática', '2', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(130, '11', 'Probabilidad y Estadística', '2', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(131, '12', 'Programación y Cálculo Numérico', '2', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(132, '13', 'Matemáticas Especiales', '2', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(133, '14', 'Sistemas de Representación Avanzado', '2', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(134, '15', 'Electrotecnia', '3', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(135, '16', 'Termodinámica', '3', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(136, '17', 'Resistencia de Materiales', '3', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(137, '18', 'Ciencias de los Materiales', '3', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(138, '19', 'Laboratorio de Mediciones Eléctricas', '3', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(139, '20', 'Mecánica Racional', '3', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(140, '21', 'Máquinas Eléctricas', '3', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(141, '22', 'Higiene y Seguridad Industrial y Gestión Ambiental', '3', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(142, '23', 'Formación Humanística y Social', '3', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(143, '24', 'Acreditación de Inglés', '', 0, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(144, '25', 'Mecánica de los Fluidos', '4', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(145, '26', 'Instalaciones Eléctricas', '4', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(146, '27', 'Electrónica 1', '4', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(147, '28', 'Mecanismos y Elementos de Máquinas', '4', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(148, '29', 'Máquinas Térmicas', '4', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(149, '30', 'Electrónica 2', '4', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(150, '31', 'Sistemas de Control', '4', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(151, '32', 'Gestión de la Calidad', '5', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(152, '33', 'Máquinas Hidráulicas', '5', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(153, '34', 'Generación, Transmisión y Distribución de la Energía Eléctrica', '5', 1, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(154, '35', 'Organización Industrial, Economía y Legislación', '5', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(155, '36', 'Tecnología Mecánica', '5', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(156, '37', 'Gestión del Mantenimiento', '5', 2, '25-22', 'IEM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(157, '1', 'Introducción a la Ingeniería', '1', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(158, '2', 'Análisis Matemático 1', '1', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(159, '3', 'Química General Aplicada', '1', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(160, '4', 'Fundamentos de Informática', '1', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(161, '5', 'Álgebra y Geometría Analítica', '1', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(162, '6', 'Física 1', '1', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(163, '7', 'Economía', '1', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(164, '8', 'Organización y Administración', '2', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(165, '9', 'Análisis Matemático 2', '2', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(166, '10', 'Física 2', '2', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(167, '11', 'Sistemas de Representación', '2', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(168, '12', 'Electrotecnia', '2', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(169, '13', 'Sistemas Informáticos', '2', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(170, '14', 'Probabilidad y Estadística', '2', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(171, '15', 'Estática y Resistencia de Materiales', '2', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(172, '16', 'Mecánica de los Fluidos', '3', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(173, '17', 'Termodinámica', '3', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(174, '18', 'Ciencia de los Materiales', '3', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(175, '19', 'Análisis Ambiental', '3', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(176, '20', 'Comercialización', '3', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(177, '21', 'Costos Industriales', '3', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(178, '22', 'Comportamiento Organizacional', '3', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(179, '23', 'Higiene y Seguridad Industrial', '3', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(180, '24', 'Formación Humanística y Social', '3', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(181, '25', 'Acreditación de Inglés', '', 0, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(182, '26', 'Gestión de la Calidad', '4', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(183, '27', 'Investigación Operativa', '4', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(184, '28', 'Electrónica Básica', '4', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(185, '29', 'Mecanismos y Elementos de Máquinas', '4', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(186, '30', 'Organización Industrial', '4', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(187, '31', 'Tecnología de Fabricación', '4', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(188, '32', 'Legislación', '4', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(189, '33', 'Logística', '4', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(190, '34', 'Obtención y procesamiento de datos', '5', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(191, '35', 'Gestión del Capital Humano', '5', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(192, '36', 'Instalaciones Termomecánicas e Industriales', '5', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(193, '37', 'Lean Manufacturing - Manufactura esbelta', '5', 1, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(194, '38', 'Evaluación de Proyectos de Inversión', '5', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(195, '39', 'Mercadotecnia', '5', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(196, '40', 'Administración de Operaciones', '5', 2, '20-22', 'II', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(197, '1', 'Introducción a la Ingeniería', '1', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(198, '2', 'Análisis Matemático 1', '1', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(199, '3', 'Química General Aplicada', '1', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(200, '4', 'Fundamentos de Informática', '1', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(201, '5', 'Álgebra y Geometría Analítica', '1', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(202, '6', 'Física 1', '1', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(203, '7', 'Sistemas de Representación', '1', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(204, '8', 'Sistemas de Representación Avanzado', '2', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(205, '9', 'Análisis Matemático 2', '2', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(206, '10', 'Física 2', '2', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(207, '11', 'Matemáticas Especiales', '2', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(208, '12', 'Probabilidad y Estadística', '2', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(209, '13', 'Programación Informática', '2', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(210, '14', 'Electrotecnia', '2', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(211, '15', 'Cálculo Numérico', '3', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(212, '16', 'Ciencia de los Materiales', '3', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(213, '17', 'Laboratorio de Mediciones Mecánicas Eléctricas y Electrónicas', '3', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(214, '18', 'Gestión de la Calidad', '3', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(215, '19', 'Mecánica Racional', '3', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(216, '20', 'Electrónica', '3', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(217, '21', 'Organización Industrial, Economía y Legislación', '3', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(218, '22', 'Higiene, Seguridad Industrial y Gestión Ambiental', '3', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(219, '23', 'Acreditación Formación humanística y social', '', 0, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(220, '24', 'Acreditación de Inglés', '', 0, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(221, '25', 'Mecanismos y Elementos de Máquinas', '4', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(222, '26', 'Control de Accionamientos Mecatrónicos', '4', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(223, '27', 'Robótica Industrial 1', '4', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(224, '28', 'Sistemas de Control', '4', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(225, '29', 'Automatización Industrial', '4', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(226, '30', 'Control Digital de Sistemas Mecatrónicos', '4', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(227, '31', 'Tecnología de Fabricación', '4', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(228, '32', 'Robótica Industrial 2', '4', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(229, '33', 'Supervisión, Control y Adquisición de Datos', '5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(230, '34', 'Diseño de Sistemas Mecatrónicos', '5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(231, '35', 'Redes de Datos', '5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(232, '36', 'Sistemas Inteligentes', '5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(233, '38', 'Proyecto de Ingeniería Mecatrónica', '5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(234, '1', 'Matemática', '1', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(235, '2', 'Química General e Inorgánica', '1', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(236, '3', 'Biología', '1', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(237, '4', 'Introducción a la ciencia de los alimentos', '1', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(238, '5', 'Física', '1', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(239, '6', 'Química Orgánica', '1', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(240, '7', 'Elementos de Computación', '1', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(241, '8', 'Botánica Alimentaria', '1', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(242, '9', 'Química Analítica General', '2', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(243, '10', 'Estadística', '2', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(244, '11', 'Química Biológica Elemental', '2', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(245, '12', 'Inglés', '2', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(246, '13', 'Microbiología de Alimentos', '2', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(247, '14', 'Química Analítica Instrumental', '2', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(248, '15', 'Materias Primas', '2', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(249, '16', 'Matemática Aplicada', '2', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(250, '17', 'Legislación', '3', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(251, '18', 'Manufactura de los Alimentos', '3', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(252, '19', 'Química y Bioquímica de Alimentos', '3', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(253, '20', 'Física Aplicada', '3', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(254, '21', 'Análisis de Alimentos', '3', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(255, '22', 'Saneamiento, Seguridad y Gestión Ambiental', '3', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(256, '23', 'Análisis Sensorial de Alimentos', '3', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(257, '24', 'Anatomía y Fisiología Animal', '3', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(258, '25', 'Microbiología Aplicada', '4', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(259, '26', 'Toxicología de Alimentos', '4', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(260, '27', 'Bromatología I', '4', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(261, '28', 'Bromatología II', '4', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(262, '29', 'Nutrición', '4', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(263, '30', 'Control de Envases', '4', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(264, '31', 'Optativa I', '4', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(265, '32', 'Microbiología Aplicada', '4', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(266, '33', 'Economía. y Organización de Empresas', '5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(267, '34', 'Metodología .de la Investigación Biológica Aplicada', '5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(268, '35', 'Gestión de la Calidad e Inocuidad de los Alimentos.', '5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(269, '36', 'Optativa II', '5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(270, '37', 'Biotecnología de los Alimentos', '5', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(271, '38', 'Aditivos', '5', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(272, '39', 'Optativa III', '5', 2, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(273, '1', 'Análisis Matemático 1', '1', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(274, '2', 'Química General e Inorgánica 1', '1', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(275, '3', 'Introducción a la Ingeniería Química', '1', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(276, '4', 'Fundamentos de Informática', '1', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(277, '5', 'Algebra y Geometría Analítica', '1', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(278, '6', 'Física 1', '1', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(279, '7', 'Química General e Inorgánica 2', '1', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(280, '8', 'Análisis Matemático 2', '2', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(281, '9', 'Física 2', '2', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(282, '10', 'Química Orgánica 1', '2', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(283, '11', 'Sistemas de Representación', '2', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(284, '12', 'Matemáticas Especiales', '2', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(285, '13', 'Probabilidad y Estadística', '2', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(286, '14', 'Química Orgánica 2', '2', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(287, '15', 'Termodinámica', '2', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(288, '16', 'Fisicoquímica', '3', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(289, '17', 'Química Analítica 1', '3', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(290, '18', 'Métodos Numéricos Aplicados a Procesos', '3', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(291, '19', 'Balance de Materia y Energía', '3', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(292, '20', 'Fenómenos de Transporte', '3', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(293, '21', 'Química Analítica 2', '3', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(294, '22', 'Mecánica y Tecnología de los Materiales', '3', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(295, '23', 'Formación humanística y social', '', 0, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(296, '24', 'Acreditación de Inglés', '', 0, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(297, '25', 'Operaciones Unitarias 1', '4', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(298, '26', 'Ingeniería de las Reacciones Químicas 1', '4', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(299, '27', 'Procesos Biotecnológicos', '4', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(300, '28', 'Servicios Industriales', '4', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(301, '29', 'Operaciones Unitarias 2', '4', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(302, '30', 'Ingeniería de las Reacciones Químicas 2', '4', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(303, '31', 'Higiene y Seguridad Industrial', '4', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(304, '32', 'Operaciones Unitarias 3', '5', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(305, '33', 'Economía y Organización Industrial', '5', 1, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(306, '34', 'Dinámica y Control de Procesos', '5', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(307, '35', 'Ingeniería de Procesos', '5', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(308, '36', 'Proyecto Industrial', '5', 2, '21-22', 'IQ', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(309, '1', 'Matemática', '1', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(310, '2', 'Química General e Inorgánica', '1', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(311, '3', 'Biología', '1', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(312, '4', 'Física', '1', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(313, '5', 'Química Orgánica', '1', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(314, '6', 'Elementos de Computación', '1', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(315, '7', 'Química Analítica General', '2', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(316, '8', 'Estadística', '2', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(317, '9', 'Química Biológica Elemental', '2', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(318, '10', 'Microbiología de Alimentos', '2', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(319, '11', 'Química Analítica Instrumental', '2', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(320, '12', 'Materias Primas', '2', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(321, '13', 'Acreditación de Inglés', '', 0, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(322, '14', 'Legislación', '3', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(323, '15', 'Manufactura de los  Alimentos', '3', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(324, '16', 'Química y Bioquímica de Alimentos', '3', 1, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(325, '17', 'Análisis de Alimentos', '3', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(326, '18', 'Saneamiento, Seguridad y Gestión Ambiental', '3', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(327, '19', 'Análisis Sensorial de Alimentos', '3', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(328, '1', 'Inglés', '1', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(329, '2', 'Matemática', '1', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(330, '3', 'Informática', '1', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(331, '4', 'Introducción a la programación', '1', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(332, '5', 'Física General', '1', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(333, '6', 'Electrónica General Aplicada', '1', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(334, '7', 'Electricidad General Aplicada', '1', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(335, '8', 'Automatización Industrial I', '1', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(336, '9', 'Automatización Industrial II', '2', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(337, '10', 'Programación y Desarrollo con  Microcontroladores I', '2', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(338, '11', 'Supervisión, Adquisición y Control de Datos', '2', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(339, '12', 'Equipos y Dispositivos Industriales', '2', 1, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(340, '13', 'Automatización Electroneumática', '2', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(341, '14', 'Programación y Desarrollo con Microcontroladores II', '2', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(342, '15', 'Mantenimiento de PC y Periféricos', '2', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(343, '16', 'Proyectos Integradores', '2', 2, '12-13', 'TUAI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(344, '1', 'Matemáticas', '1', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(345, '2', 'Química General e Industrial', '1', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(346, '3', 'Fundamentos de Informática', '1', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(347, '4', 'Inglés Técnico', '1', 0, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(348, '5', 'Organización Industrial y Costos', '1', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(349, '6', 'Física Básica', '1', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(350, '7', 'Sistemas de Representación', '1', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(351, '8', 'Sistemas de Representación Avanzado', '2', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(352, '9', 'Electricidad Básica', '2', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(353, '10', 'Electrónica General', '2', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(354, '11', 'Higiene y Seguridad Industrial', '2', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(355, '12', 'Mecánica Básica', '2', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(356, '13', 'Fundamentos de Ciencia y Resistencia de Materiales', '2', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(357, '14', 'Mantenimiento Eléctrico', '2', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(358, '15', 'Mecanismos y Elementos de Máquinas', '3', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(359, '16', 'Máquinas, Herramientas y Soldadura en Mantenimiento Industrial', '3', 0, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(360, '17', 'Neumática Industrial', '3', 1, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(361, '18', 'Gestión del Mantenimiento Industrial', '3', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(362, '19', 'Mantenimiento Mecánico', '3', 2, '15-24', 'TUMI', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(363, 'OPT', 'Formación Emprendedora', '4-5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(364, 'OPT', 'Instalaciones Eléctricas', '4-5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(365, 'OPT', 'Instalaciones Termomecánicas e Industriales', '5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(366, 'OPT', 'Mecánica de los Fluidos', '4-5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(367, 'OPT', 'Climatización Geotérmica', '5', 1, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(368, 'OPT', 'Administración de Operaciones', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(369, 'OPT', 'Comportamiento Organizacional', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(370, 'OPT', 'Electrónica de Potencia', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(371, 'OPT', 'Evaluación de Proyectos de Inversión', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(372, 'OPT', 'Logística', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(373, 'OPT', 'Teoría de circuitos', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(374, 'OPT', 'Simulación, Análisis y Sistemas Mecánicos Asistidos por Ordenador', '4-5', 2, '19-22', 'IM', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(375, 'OPT', 'Robótica I', '4-5', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(376, 'OPT', 'Redes de Datos', '4-5', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(377, 'OPT', 'Formación Emprendedora', '4-5', 1, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(378, 'OPT', 'Optimización y Control', '4-5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(379, 'OPT', 'Robótica Industrial II ', '4-5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(380, 'OPT', 'Automatización Industrial', '4-5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(381, 'OPT', 'Sistemas Inteligentes', '4-5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(382, 'OPT', 'Control Digital', '4-5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(383, 'OPT', 'Evaluación de Proyectos de Inversión', '4-5', 2, '23-22', 'IE', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(384, 'OPT', 'Tecnología de los Lácteos', '4-5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(385, 'OPT', 'Tecnología de los Alimentos Deshidratados', '4-5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(386, 'OPT', 'Tecnología de los Alimentos', '4-5', 1, '51-21', 'LBRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(387, 'OPT', 'Bebidas y Confituras', '2-3', 2, '25-24', 'BRO', 'FICA');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(388, 'FHyS', 'Comunicación Social ', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(389, 'FHyS', 'Inglés comunicacional', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(390, 'FHyS', 'Metodología de la Investigación Social Cualitativa', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(391, 'FHyS', 'Metodología de la Investigación Social Cuantitativa', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(392, 'FHyS', 'Comprensión y Producción de Textos', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(393, 'FHyS', 'Introducción a la Administración', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(394, 'FHyS', 'Psicología Social y Vida Cotidiana', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(395, 'FHyS', 'Psicología de las Organizaciones', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(396, 'FHyS', 'Economía', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(397, 'FHyS', 'Metodología de la Investigación Biológica Aplicada', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(398, 'FHyS', 'Historia Económica y Social', '', 0, '', '', '');
INSERT INTO `FICA_asignaturas` (`id_asignatura`, `numasignatura`, `nombre`, `anioacademico`, `cuatrimestre`, `plan`, `carrera`, `unidadacademica`) VALUES(399, 'FHyS', 'Epistemología de las Ciencias Sociales', '', 0, '', '', '');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `FICA_asignaturas`
--
ALTER TABLE `FICA_asignaturas`
  ADD PRIMARY KEY (`id_asignatura`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
