DROP DATABASE IF EXISTS `tarea1_bd`;
CREATE DATABASE `tarea1_bd` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tarea1_bd`;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-04-2026 a las 19:48:27
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tarea1_bd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `campus`
--


CREATE TABLE `campus` (
    `C_Id` int(11) NOT NULL,
    `C_Nombre` varchar(100) NOT NULL,
    `C_Calle` varchar(100) NOT NULL,
    `C_ID_Region` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresaexterna`
--

CREATE TABLE `empresaexterna` (
    `E_Rut` VARCHAR(12) NOT NULL,
    `E_Nombre` varchar(100) NOT NULL,
    `E_NombreRepresentante` varchar(100) NOT NULL,
    `E_MailRepresentante` varchar(100) NOT NULL,
    `E_NumeroRepresentante` varchar(12) NOT NULL,
    `E_Tamaño` int(11) NOT NULL,
    `E_ConvenioUSM` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipoiniciativa`
--

CREATE TABLE `tipoiniciativa` (
    `TI_Id` int(11) NOT NULL,
    `TI_Tipo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipopersona`
--

CREATE TABLE `tipopersona` (
    `TP_Id` int(11) NOT NULL,
    `TP_Tipo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipotrabajo`
--

CREATE TABLE `equipotrabajo` (
    `EQ_Rut_Integrante` VARCHAR(12) NOT NULL, -- consideramos que el rut puede venir con puntos y guion.
    `EQ_Id_Postulacion` int(11) NOT NULL,
    `EQ_AreaEspecializacion` varchar(50) NOT NULL,
    `EQ_EMAIL` varchar(100) NOT NULL,
    `EQ_Rol` varchar(50) NOT NULL,
    `EQ_Telefono`varchar(15) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estadopostulacion`
--

CREATE TABLE `estadopostulacion` (
    `EP_Id` int(11) NOT NULL,
    `EP_Nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `etapa`
--

CREATE TABLE `etapa` (
    `ET_Id` int(11) NOT NULL,
    `ET_Nombre` varchar(100) NOT NULL,
    `ET_Semanas` int(11) NOT NULL,
    `ET_Entregable` varchar(100) NOT NULL,
    `ET_Postulacion_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `integrantes`
--

CREATE TABLE `integrantes` (
    `I_Rut` VARCHAR(12) NOT NULL,
    `I_Nombre` varchar(100) NOT NULL,
    `I_Tipo_ID` int(11) NOT NULL,
    `I_Campus` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulacion`
--

CREATE TABLE `postulacion` (
    `P_Id` int(11) NOT NULL,
    `P_Codigo_interno` varchar(50) NOT NULL,
    `P_Nombre` varchar(100) NOT NULL,
    `P_Presupuesto` int(11) NOT NULL,
    `P_Fecha` date NOT NULL,
    `P_Descripcion` varchar(255) NOT NULL,
    `P_Otros_Documentos` varchar(255) NULL,
    `P_Iniciativa_ID` int(11) NOT NULL,
    `P_Responsable1_Rut` VARCHAR(12) NOT NULL,
    `P_Responsable2_Rut` VARCHAR(12) NOT NULL,
    `P_Empresa_Rut` VARCHAR(12) NOT NULL,
    `P_Region_Realizar` int(11) NOT NULL,
    `P_Region_Impacto` int(11) NOT NULL,
    `P_Estado_ID` int(11) NOT NULL,
    `P_ID_Campus` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `region`
--

CREATE TABLE `region` (
    `R_ID` int(11) NOT NULL,
    `R_Nombre` varchar(50) NOT NULL,
    `R_Enumeracion` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tamañoempresa`
--

CREATE TABLE `tamañoempresa` (
    `T_Id` int(11) NOT NULL,
    `T_Tamaño` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `campus`
--
ALTER TABLE `campus`
    ADD PRIMARY KEY (`C_Id`),
    ADD KEY `campus_ibfk_1` (`C_ID_Region`);

--
-- Indices de la tabla `empresaexterna`
--
ALTER TABLE `empresaexterna`
    ADD PRIMARY KEY (`E_Rut`),
    ADD KEY `empresaexterna_ibfk_1` (`E_Tamaño`);

--
-- Indices de la tabla `equipotrabajo`
--
ALTER TABLE `equipotrabajo`
    ADD PRIMARY KEY (`EQ_Rut_Integrante`,`EQ_Id_Postulacion`),
    ADD KEY `equipotrabajo_ibfk_2` (`EQ_Id_Postulacion`);

--
-- Indices de la tabla `estadopostulacion`
--
ALTER TABLE `estadopostulacion`
    ADD PRIMARY KEY (`EP_Id`);

--
-- Indices de la tabla `etapa`
--
ALTER TABLE `etapa`
    ADD PRIMARY KEY (`ET_Id`),
    ADD KEY `etapa_ibfk_1` (`ET_Postulacion_ID`);

--
-- Indices de la tabla `integrantes`
--
ALTER TABLE `integrantes`
    ADD PRIMARY KEY (`I_Rut`),
    ADD KEY `integrantes_ibfk_1` (`I_Campus`),
    ADD KEY `integrantes_ibfk_2` (`I_Tipo_ID`);

--
-- Indices de la tabla `postulacion`
--
ALTER TABLE `postulacion`
    ADD PRIMARY KEY (`P_Id`),
    ADD KEY `postulacion_ibfk_1` (`P_Responsable1_Rut`),
    ADD KEY `postulacion_ibfk_2` (`P_Responsable2_Rut`),
    ADD KEY `postulacion_ibfk_3` (`P_Empresa_Rut`),
    ADD KEY `postulacion_ibfk_4` (`P_Region_Realizar`),
    ADD KEY `postulacion_ibfk_5` (`P_Region_Impacto`),
    ADD KEY `postulacion_ibfk_6` (`P_Estado_ID`),
    ADD KEY `postulacion_ibfk_7` (`P_Iniciativa_ID`),
    ADD KEY `postulacion_ibfk_8` (`P_ID_Campus`),
    ADD UNIQUE KEY (`P_Codigo_Interno`);
--
-- Indices de la tabla `region`
--
ALTER TABLE `region`
    ADD PRIMARY KEY (`R_ID`);

--
-- Indices de la tabla `tamañoempresa`
--
ALTER TABLE `tamañoempresa`
    ADD PRIMARY KEY (`T_Id`);

--
-- Indices de la tabla `tipopersona`
--
ALTER TABLE `tipopersona`
    ADD PRIMARY KEY (`TP_Id`);

--
-- Indices de la tabla `tipoiniciativa`
--
ALTER TABLE `tipoiniciativa`
    ADD PRIMARY KEY (`TI_Id`);

--
-- AUTO_INCREMENT de las tablas volcadas

--
-- AUTO_INCREMENT de la tabla `campus`
--

-- NO HAY

--
-- AUTO_INCREMENT de la tabla `estadopostulacion`
--

-- NO HAY

--
-- AUTO_INCREMENT de la tabla `etapa`
--

ALTER TABLE `etapa`
    MODIFY `ET_Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `postulacion`
--
ALTER TABLE `postulacion`
    MODIFY `P_Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `region`
--

-- NO HAY

--
-- AUTO_INCREMENT de la tabla `tamañoempresa`
--

-- NO HAY

--
-- AUTO_INCREMENT de la tabla `tipopersona`
--

-- NO HAY

--
-- AUTO_INCREMENT de la tabla `tipoiniciativa`
--

-- NO HAY

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `campus`
--
ALTER TABLE `campus`
    ADD CONSTRAINT `campus_ibfk_1` FOREIGN KEY (`C_ID_Region`) REFERENCES `region` (`R_ID`);

--
-- Filtros para la tabla `empresaexterna`
--
ALTER TABLE `empresaexterna`
    ADD CONSTRAINT `empresaexterna_ibfk_1` FOREIGN KEY (`E_Tamaño`) REFERENCES `tamañoempresa` (`T_Id`);

--
-- Filtros para la tabla `equipotrabajo`
--
ALTER TABLE `equipotrabajo`
    ADD CONSTRAINT `equipotrabajo_ibfk_1` FOREIGN KEY (`EQ_Rut_Integrante`) REFERENCES `integrantes` (`I_Rut`),
    ADD CONSTRAINT `equipotrabajo_ibfk_2` FOREIGN KEY (`EQ_Id_Postulacion`) REFERENCES `postulacion` (`P_Id`);

--
-- Filtros para la tabla `etapa`
--
ALTER TABLE `etapa`
    ADD CONSTRAINT `etapa_ibfk_1` FOREIGN KEY (`ET_Postulacion_ID`) REFERENCES `postulacion` (`P_Id`);

--
-- Filtros para la tabla `integrantes`
--
ALTER TABLE `integrantes`
    ADD CONSTRAINT `integrantes_ibfk_1` FOREIGN KEY (`I_Campus`) REFERENCES `campus` (`C_Id`),
    ADD CONSTRAINT `integrantes_ibfk_2` FOREIGN KEY (`I_Tipo_ID`) REFERENCES `tipopersona` (`TP_Id`);

--
-- Filtros para la tabla `postulacion`
--
ALTER TABLE `postulacion`
    ADD CONSTRAINT `postulacion_ibfk_1` FOREIGN KEY (`P_Responsable1_Rut`) REFERENCES `integrantes` (`I_Rut`),
    ADD CONSTRAINT `postulacion_ibfk_2` FOREIGN KEY (`P_Responsable2_Rut`) REFERENCES `integrantes` (`I_Rut`),
    ADD CONSTRAINT `postulacion_ibfk_3` FOREIGN KEY (`P_Empresa_Rut`) REFERENCES `empresaexterna` (`E_Rut`),
    ADD CONSTRAINT `postulacion_ibfk_4` FOREIGN KEY (`P_Region_Realizar`) REFERENCES `region` (`R_ID`),
    ADD CONSTRAINT `postulacion_ibfk_5` FOREIGN KEY (`P_Region_Impacto`) REFERENCES `region` (`R_ID`),
    ADD CONSTRAINT `postulacion_ibfk_6` FOREIGN KEY (`P_Estado_ID`) REFERENCES `estadopostulacion` (`EP_Id`),
    ADD CONSTRAINT `postulacion_ibfk_7` FOREIGN KEY (`P_Iniciativa_ID`) REFERENCES `tipoiniciativa` (`TI_Id`),
    ADD CONSTRAINT `postulacion_ibfk_8` FOREIGN KEY (`P_ID_Campus`) REFERENCES `campus` (`C_Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

