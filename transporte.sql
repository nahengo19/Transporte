-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 19-08-2026 a las 23:26:57
-- Versión del servidor: 8.0.17
-- Versión de PHP: 7.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `transporte`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `camion`
--

CREATE TABLE `camion` (
  `Id_Camion` int(11) NOT NULL,
  `Patente` varchar(6) DEFAULT NULL,
  `Modelo` varchar(10) DEFAULT NULL,
  `Marca` varchar(10) DEFAULT NULL,
  `Potencia` int(11) DEFAULT NULL,
  `Capacidad` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `camionero`
--

CREATE TABLE `camionero` (
  `Id_Camionero` int(11) NOT NULL,
  `Nombre` varchar(15) DEFAULT NULL,
  `Paterno` varchar(10) DEFAULT NULL,
  `Materno` varchar(10) DEFAULT NULL,
  `Fecha_Nacimiento` date DEFAULT NULL,
  `Telefono` varchar(15) DEFAULT NULL,
  `Direccion` varchar(50) DEFAULT NULL,
  `Salario` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `camionero_camion`
--

CREATE TABLE `camionero_camion` (
  `Id_Camionero` int(11) NOT NULL,
  `Id_Camion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciudad`
--

CREATE TABLE `ciudad` (
  `Id_Ciudad` int(11) NOT NULL,
  `Nombre` varchar(15) DEFAULT NULL,
  `Latitud` decimal(9,6) DEFAULT NULL,
  `Longitud` decimal(9,6) DEFAULT NULL,
  `Superficie` decimal(10,2) DEFAULT NULL,
  `Id_Provincia` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciudad_paquete`
--

CREATE TABLE `ciudad_paquete` (
  `Id_Ciudad` int(11) NOT NULL,
  `Id_Paquete` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquete`
--

CREATE TABLE `paquete` (
  `Id_Paquete` int(11) NOT NULL,
  `Codigo_Paquete` varchar(20) DEFAULT NULL,
  `Descripcion` varchar(100) DEFAULT NULL,
  `Fecha_Despacho` date DEFAULT NULL,
  `Destinatario` varchar(50) DEFAULT NULL,
  `Direccion_Destinatario` varchar(50) DEFAULT NULL,
  `Id_Camion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `provincia`
--

CREATE TABLE `provincia` (
  `Id_Provincia` int(11) NOT NULL,
  `Nombre` varchar(15) DEFAULT NULL,
  `Capital` varchar(20) DEFAULT NULL,
  `Region` varchar(20) DEFAULT NULL,
  `Num_Habitantes` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_camioneros_salario`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_camioneros_salario` (
`Direccion` varchar(50)
,`Materno` varchar(10)
,`Nombre` varchar(15)
,`Paterno` varchar(10)
,`Salario` int(11)
,`Telefono` varchar(15)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_camiones_chevrolet`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_camiones_chevrolet` (
`Capacidad` decimal(10,2)
,`Id_Camion` int(11)
,`Marca` varchar(10)
,`Modelo` varchar(10)
,`Patente` varchar(6)
,`Potencia` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_paquetes_chillan`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_paquetes_chillan` (
`Codigo_Paquete` varchar(20)
,`Descripcion` varchar(100)
,`Destinatario` varchar(50)
,`Direccion_Destinatario` varchar(50)
,`Fecha_Despacho` date
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_paquetes_por_camion`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_paquetes_por_camion` (
`Cantidad_Paquetes` bigint(21)
,`Id_Camion` int(11)
,`Patente` varchar(6)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_camioneros_salario`
--
DROP TABLE IF EXISTS `vista_camioneros_salario`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_camioneros_salario`  AS  select `camionero`.`Nombre` AS `Nombre`,`camionero`.`Paterno` AS `Paterno`,`camionero`.`Materno` AS `Materno`,`camionero`.`Telefono` AS `Telefono`,`camionero`.`Direccion` AS `Direccion`,`camionero`.`Salario` AS `Salario` from `camionero` where (`camionero`.`Salario` > 850000) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_camiones_chevrolet`
--
DROP TABLE IF EXISTS `vista_camiones_chevrolet`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_camiones_chevrolet`  AS  select `camion`.`Id_Camion` AS `Id_Camion`,`camion`.`Patente` AS `Patente`,`camion`.`Modelo` AS `Modelo`,`camion`.`Marca` AS `Marca`,`camion`.`Potencia` AS `Potencia`,`camion`.`Capacidad` AS `Capacidad` from `camion` where (`camion`.`Marca` = 'Chevrolet') order by `camion`.`Patente` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_paquetes_chillan`
--
DROP TABLE IF EXISTS `vista_paquetes_chillan`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_paquetes_chillan`  AS  select `p`.`Codigo_Paquete` AS `Codigo_Paquete`,`p`.`Descripcion` AS `Descripcion`,`p`.`Fecha_Despacho` AS `Fecha_Despacho`,`p`.`Destinatario` AS `Destinatario`,`p`.`Direccion_Destinatario` AS `Direccion_Destinatario` from ((`paquete` `p` join `ciudad_paquete` `cp` on((`p`.`Id_Paquete` = `cp`.`Id_Paquete`))) join `ciudad` `c` on((`cp`.`Id_Ciudad` = `c`.`Id_Ciudad`))) where ((`c`.`Nombre` = 'Chillán') and (`p`.`Fecha_Despacho` = '2026-05-20')) order by `p`.`Fecha_Despacho` desc ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_paquetes_por_camion`
--
DROP TABLE IF EXISTS `vista_paquetes_por_camion`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_paquetes_por_camion`  AS  select `c`.`Id_Camion` AS `Id_Camion`,`c`.`Patente` AS `Patente`,count(`p`.`Id_Paquete`) AS `Cantidad_Paquetes` from (`camion` `c` left join `paquete` `p` on((`c`.`Id_Camion` = `p`.`Id_Camion`))) group by `c`.`Id_Camion`,`c`.`Patente` order by `Cantidad_Paquetes` desc ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `camion`
--
ALTER TABLE `camion`
  ADD PRIMARY KEY (`Id_Camion`);

--
-- Indices de la tabla `camionero`
--
ALTER TABLE `camionero`
  ADD PRIMARY KEY (`Id_Camionero`);

--
-- Indices de la tabla `camionero_camion`
--
ALTER TABLE `camionero_camion`
  ADD PRIMARY KEY (`Id_Camionero`,`Id_Camion`),
  ADD KEY `Id_Camion` (`Id_Camion`);

--
-- Indices de la tabla `ciudad`
--
ALTER TABLE `ciudad`
  ADD PRIMARY KEY (`Id_Ciudad`),
  ADD KEY `Id_Provincia` (`Id_Provincia`);

--
-- Indices de la tabla `ciudad_paquete`
--
ALTER TABLE `ciudad_paquete`
  ADD PRIMARY KEY (`Id_Ciudad`,`Id_Paquete`),
  ADD KEY `Id_Paquete` (`Id_Paquete`);

--
-- Indices de la tabla `paquete`
--
ALTER TABLE `paquete`
  ADD PRIMARY KEY (`Id_Paquete`),
  ADD KEY `Id_Camion` (`Id_Camion`);

--
-- Indices de la tabla `provincia`
--
ALTER TABLE `provincia`
  ADD PRIMARY KEY (`Id_Provincia`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `camion`
--
ALTER TABLE `camion`
  MODIFY `Id_Camion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `camionero`
--
ALTER TABLE `camionero`
  MODIFY `Id_Camionero` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ciudad`
--
ALTER TABLE `ciudad`
  MODIFY `Id_Ciudad` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `paquete`
--
ALTER TABLE `paquete`
  MODIFY `Id_Paquete` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `provincia`
--
ALTER TABLE `provincia`
  MODIFY `Id_Provincia` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `camionero_camion`
--
ALTER TABLE `camionero_camion`
  ADD CONSTRAINT `camionero_camion_ibfk_1` FOREIGN KEY (`Id_Camionero`) REFERENCES `camionero` (`Id_Camionero`),
  ADD CONSTRAINT `camionero_camion_ibfk_2` FOREIGN KEY (`Id_Camion`) REFERENCES `camion` (`Id_Camion`);

--
-- Filtros para la tabla `ciudad`
--
ALTER TABLE `ciudad`
  ADD CONSTRAINT `ciudad_ibfk_1` FOREIGN KEY (`Id_Provincia`) REFERENCES `provincia` (`Id_Provincia`);

--
-- Filtros para la tabla `ciudad_paquete`
--
ALTER TABLE `ciudad_paquete`
  ADD CONSTRAINT `ciudad_paquete_ibfk_1` FOREIGN KEY (`Id_Ciudad`) REFERENCES `ciudad` (`Id_Ciudad`),
  ADD CONSTRAINT `ciudad_paquete_ibfk_2` FOREIGN KEY (`Id_Paquete`) REFERENCES `paquete` (`Id_Paquete`);

--
-- Filtros para la tabla `paquete`
--
ALTER TABLE `paquete`
  ADD CONSTRAINT `paquete_ibfk_1` FOREIGN KEY (`Id_Camion`) REFERENCES `camion` (`Id_Camion`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
