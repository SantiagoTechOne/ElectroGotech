-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2026 at 05:29 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `electrogotech`
--

-- --------------------------------------------------------

--
-- Table structure for table `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `categoria` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categorias`
--

INSERT INTO `categorias` (`id`, `categoria`) VALUES
(1, 'Entretenimiento'),
(2, 'Accesorios'),
(3, 'Computadores'),
(4, 'Portatiles'),
(5, 'Monitores'),
(6, 'Teclados'),
(7, 'Mouse'),
(8, 'Diademas'),
(9, 'Impresoras'),
(10, 'Almacenamiento'),
(11, 'Memorias RAM'),
(12, 'Redes'),
(13, 'Webcams'),
(14, 'Gaming'),
(15, 'Componentes'),
(16, 'Oficina'),
(17, 'Audio');

-- --------------------------------------------------------

--
-- Table structure for table `cliente`
--

CREATE TABLE `cliente` (
  `idcliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `cedula` int(10) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `ciucliente` varchar(50) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `modeloequipo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Dumping data for table `cliente`
--

INSERT INTO `cliente` (`idcliente`, `nombre`, `cedula`, `telefono`, `ciucliente`, `direccion`, `modeloequipo`) VALUES
(1, 'Santiago Agudelo', 1026130093, '3114326346', 'Medellin', 'CL 44 SUR CR 82 76-4', 'Acer E1-410'),
(2, 'Rodrigo Gomez', 1012345678, '3001234567', 'Medellin', 'CL 50 #45-12', 'HP Pavilion 15'),
(3, 'Laura Martinez', 1034567890, '3012345678', 'Bogota', 'KR 15 #120-45', 'Lenovo IdeaPad 3'),
(4, 'Andres Restrepo', 987654321, '3023456789', 'Medellin', 'CL 80 #65-23', 'Dell Inspiron 14'),
(5, 'Camila Torres', 1045678901, '3034567890', 'Cali', 'CL 25 #10-45', 'Asus VivoBook 15'),
(6, 'Juan Esteban Perez', 1056789012, '3045678901', 'Barranquilla', 'KR 43 #72-18', 'Acer Aspire 5'),
(7, 'Valentina Ruiz', 1067890123, '3056789012', 'Cartagena', 'CL 30 #20-15', 'HP 240 G8'),
(8, 'Sebastian Lopez', 1078901234, '3067890123', 'Medellin', 'KR 70 #48-22', 'Lenovo ThinkPad E14'),
(9, 'Daniela Castro', 1089012345, '3078901234', 'Bucaramanga', 'CL 35 #18-50', 'Dell Latitude 5420'),
(10, 'Mateo Hernandez', 1090123456, '3089012345', 'Pereira', 'KR 12 #25-14', 'Asus TUF Gaming F15'),
(11, 'Sara Ramirez', 1101234567, '3090123456', 'Manizales', 'CL 60 #23-19', 'MacBook Air M2'),
(12, 'Nicolas Alvarez', 1112345678, '3101234567', 'Medellin', 'KR 55 #30-10', 'Lenovo Legion 5'),
(13, 'Paula Jimenez', 1123456789, '3112345678', 'Bogota', 'CL 90 #15-80', 'HP EliteBook 840'),
(14, 'David Moreno', 1134567890, '3123456789', 'Cali', 'KR 22 #11-35', 'Dell Vostro 3520'),
(15, 'Juliana Giraldo', 1145678901, '3134567890', 'Medellin', 'CL 33 #74-21', 'Acer Nitro 5'),
(16, 'Santiago', 100000, '000', 'Medellin', 'Cl 50 sur', ''),
(17, 'Santiago', 2147483647, '52156456156', 'kjneijjkw', 'kndsjkbnds', '');

-- --------------------------------------------------------

--
-- Table structure for table `detalle_permisos`
--

CREATE TABLE `detalle_permisos` (
  `id` int(11) NOT NULL,
  `id_permiso` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `botones` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detalle_permisos`
--

INSERT INTO `detalle_permisos` (`id`, `id_permiso`, `id_usuario`, `botones`) VALUES
(25, 1, 5, 0),
(26, 2, 5, 0),
(27, 3, 5, 0),
(28, 4, 5, 0),
(29, 5, 5, 0),
(30, 6, 5, 0),
(32, 8, 5, 0),
(83, 1, 2, 0),
(84, 2, 2, 0),
(85, 3, 2, 0),
(86, 4, 2, 0),
(87, 5, 2, 0),
(88, 6, 2, 0),
(89, 8, 2, 0),
(90, 1, 3, 0),
(91, 2, 3, 0),
(92, 3, 3, 0),
(93, 4, 3, 0),
(94, 5, 3, 0),
(95, 6, 3, 0),
(96, 8, 3, 0),
(97, 1, 4, 0),
(98, 2, 4, 0),
(99, 3, 4, 0),
(100, 4, 4, 0),
(101, 5, 4, 0),
(102, 6, 4, 0),
(103, 8, 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `detalle_temp`
--

CREATE TABLE `detalle_temp` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `descuento` decimal(10,2) NOT NULL DEFAULT 0.00,
  `precio_venta` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `id` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `descuento` decimal(10,2) NOT NULL DEFAULT 0.00,
  `precio` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detalle_venta`
--

INSERT INTO `detalle_venta` (`id`, `id_producto`, `id_venta`, `cantidad`, `descuento`, `precio`, `total`) VALUES
(1, 1, 1, 2, 0.00, 20000.00, 40000.00),
(2, 1, 1, 1, 0.00, 2499000.00, 2499000.00),
(3, 47, 1, 1, 0.00, 1299900.00, 1299900.00),
(4, 1, 2, 1, 0.00, 2499000.00, 2499000.00);

-- --------------------------------------------------------

--
-- Table structure for table `permisos`
--

CREATE TABLE `permisos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permisos`
--

INSERT INTO `permisos` (`id`, `nombre`) VALUES
(1, 'usuarios'),
(2, 'clientes'),
(3, 'productos'),
(4, 'ventas'),
(5, 'nueva_venta'),
(6, 'categorias'),
(8, 'proveedores');

-- --------------------------------------------------------

--
-- Table structure for table `producto`
--

CREATE TABLE `producto` (
  `codproducto` int(11) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `nomproducto` varchar(200) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `existencia` int(11) NOT NULL,
  `id_proveedor` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Dumping data for table `producto`
--

INSERT INTO `producto` (`codproducto`, `codigo`, `nomproducto`, `precio`, `existencia`, `id_proveedor`, `id_servicio`, `id_categoria`, `fecha_ingreso`, `imagen`) VALUES
(1, '101', 'Portatil Acer Aspire 5', 2499000.00, 13, 1, 1, 4, '2026-06-13', '1781409539_Portatil Acer Aspire 5.png'),
(2, '102', 'Monitor Acer 24 Pulgadas', 649900.00, 20, 1, 1, 5, '2026-06-13', '1781409815_Monitor Acer 24 Pulgadas.png'),
(3, '103', 'Mouse Gamer Acer Nitro', 89900.00, 35, 1, 1, 7, '2026-06-13', '1781409887_Mouse Gamer Acer Nitro.png'),
(4, '104', 'Teclado Acer USB', 79900.00, 25, 1, 1, 6, '2026-06-13', '1781409906_Teclado Acer USB.png'),
(5, '105', 'Diadema Acer Gaming', 149900.00, 18, 1, 1, 8, '2026-06-13', '1781409922_Diadema Acer Gaming.png'),
(6, '106', 'Portatil Asus VivoBook', 2799000.00, 12, 2, 1, 4, '2026-06-13', '1781410089_Portatil Asus VivoBook.png'),
(7, '107', 'Monitor Asus 27 Pulgadas', 899900.00, 10, 2, 1, 5, '2026-06-13', '1781410105_Monitor Asus 27 Pulgadas.png'),
(8, '108', 'Mouse Asus TUF', 99900.00, 30, 2, 1, 7, '2026-06-13', '1781410126_Mouse Asus TUF.png'),
(9, '109', 'Teclado Asus RGB', 169900.00, 20, 2, 1, 6, '2026-06-13', '1781410179_Teclado Asus RGB.png'),
(10, '110', 'Router Asus Dual Band', 349900.00, 15, 2, 1, 12, '2026-06-13', '1781410193_Router Asus Dual Band.png'),
(11, '111', 'Portatil HP 15', 2599000.00, 14, 3, 1, 4, '2026-06-13', '1781410213_Portatil HP 15.png'),
(12, '112', 'Impresora HP Ink Tank', 799900.00, 12, 3, 1, 9, '2026-06-13', '1781410231_Impresora HP Ink Tank.png'),
(13, '113', 'Mouse HP Inalambrico', 69900.00, 25, 3, 1, 7, '2026-06-13', '1781410250_Mouse HP Inalambrico.png'),
(14, '114', 'Teclado HP Multimedia', 99900.00, 20, 3, 1, 6, '2026-06-13', '1781410266_Teclado HP Multimedia.png'),
(15, '115', 'Monitor HP 22', 549900.00, 18, 3, 1, 5, '2026-06-13', '1781410282_Monitor HP 22.png'),
(16, '116', 'Portatil Lenovo IdeaPad', 2699000.00, 15, 4, 1, 4, '2026-06-13', '1781410295_Portatil Lenovo IdeaPad.png'),
(17, '117', 'Monitor Lenovo 24', 679900.00, 20, 4, 1, 5, '2026-06-13', '1781410309_Monitor Lenovo 24.png'),
(18, '118', 'Mouse Lenovo USB', 49900.00, 40, 4, 1, 7, '2026-06-13', '1781410327_Mouse Lenovo USB.png'),
(19, '119', 'Teclado Lenovo Inalambrico', 119900.00, 22, 4, 1, 6, '2026-06-13', '1781410356_Teclado Lenovo Inalambrico.png'),
(20, '120', 'Diadema Lenovo Gaming', 179900.00, 16, 4, 1, 8, '2026-06-13', '1781410384_Diadema Lenovo Gaming.png'),
(21, '121', 'Portatil Dell Inspiron', 2999000.00, 10, 5, 1, 4, '2026-06-13', '1781410437_Portatil Dell Inspiron.png'),
(22, '122', 'Monitor Dell 27', 999900.00, 12, 5, 1, 5, '2026-06-13', '1781410454_Monitor Dell 27.png'),
(23, '123', 'Mouse Dell Optico', 59900.00, 35, 5, 1, 7, '2026-06-13', '1781410473_Mouse Dell Optico.png'),
(24, '124', 'Teclado Dell KB216', 89900.00, 28, 5, 1, 6, '2026-06-13', '1781410490_Teclado Dell KB216.png'),
(25, '125', 'Docking Station Dell', 399900.00, 10, 5, 1, 2, '2026-06-13', '1781410518_Docking Station Dell.png'),
(26, '126', 'Monitor Samsung Curvo 27', 1099900.00, 15, 6, 1, 5, '2026-06-13', '1781410533_Monitor Samsung Curvo 27.png'),
(27, '127', 'SSD Samsung 500GB', 249900.00, 30, 6, 1, 10, '2026-06-13', '1781410552_SSD Samsung 500GB.png'),
(28, '128', 'SSD Samsung 1TB', 449900.00, 20, 6, 1, 10, '2026-06-13', '1781410575_SSD Samsung 1TB.png'),
(29, '129', 'Memoria Samsung 16GB', 189900.00, 25, 6, 1, 10, '2026-06-13', '1781410604_Memoria Samsung 16GB.png'),
(30, '130', 'Teclado Samsung Bluetooth', 149900.00, 18, 6, 1, 6, '2026-06-13', '1781410619_Teclado Samsung Bluetooth.png'),
(31, '131', 'Mouse Logitech G203', 129900.00, 50, 7, 1, 7, '2026-06-13', '1781410639_Mouse Logitech G203.png'),
(32, '132', 'Mouse Logitech MX Master', 399900.00, 20, 7, 1, 7, '2026-06-13', '1781410665_Mouse Logitech MX Master.png'),
(33, '133', 'Teclado Logitech K380', 199900.00, 25, 7, 1, 6, '2026-06-13', '1781410679_Teclado Logitech K380.png'),
(34, '134', 'Diadema Logitech G435', 299900.00, 18, 7, 1, 8, '2026-06-13', '1781410694_Diadema Logitech G435.png'),
(35, '135', 'Webcam Logitech C920', 349900.00, 12, 7, 1, 13, '2026-06-13', '1781410708_Webcam Logitech C920.png'),
(36, '136', 'Memoria RAM Kingston 8GB', 99900.00, 40, 8, 1, 11, '2026-06-13', '1781410726_Memoria RAM Kingston 8GB.png'),
(37, '137', 'Memoria RAM Kingston 16GB', 189900.00, 35, 8, 1, 11, '2026-06-13', '1781410740_Memoria RAM Kingston 16GB.png'),
(38, '138', 'SSD Kingston 240GB', 119900.00, 30, 8, 1, 10, '2026-06-13', '1781410754_SSD Kingston 240GB.png'),
(39, '139', 'SSD Kingston 480GB', 199900.00, 25, 8, 1, 10, '2026-06-13', '1781410772_SSD Kingston 480GB.png'),
(40, '140', 'USB Kingston 64GB', 39900.00, 60, 8, 1, 10, '2026-06-13', '1781410798_USB Kingston 64GB.png'),
(41, '141', 'Router TP-Link Archer C6', 249900.00, 20, 9, 1, 12, '2026-06-13', '1781410819_Router TP-Link Archer C6.png'),
(42, '142', 'Router TP-Link AX1500', 399900.00, 15, 9, 1, 12, '2026-06-13', '1781410838_Router TP-Link AX1500.png'),
(43, '143', 'Switch TP-Link 8 Puertos', 149900.00, 18, 9, 1, 12, '2026-06-13', '1781410849_Switch TP-Link 8 Puertos.png'),
(44, '144', 'Adaptador WiFi TP-Link', 79900.00, 30, 9, 1, 12, '2026-06-13', '1781411032_Adaptador WiFi TP-Link.png'),
(45, '145', 'Extensor TP-Link RE305', 169900.00, 20, 9, 1, 12, '2026-06-13', '1781411113_Extensor TP-Link RE305.png'),
(46, '146', 'Impresora Epson L3250', 899900.00, 10, 10, 1, 9, '2026-06-13', '1781411103_Impresora Epson L3250.png'),
(47, '147', 'Impresora Epson L4260', 1299900.00, 7, 10, 1, 9, '2026-06-13', '1781411085_Impresora Epson L4260.png'),
(48, '148', 'Scanner Epson WorkForce', 699900.00, 10, 10, 1, 9, '2026-06-13', '1781411071_Scanner Epson WorkForce.png'),
(49, '149', 'Tinta Epson Negra', 49900.00, 50, 10, 1, 2, '2026-06-13', '1781411059_Tinta Epson Negra.png'),
(50, '150', 'Tinta Epson Color', 59900.00, 45, 10, 1, 2, '2026-06-13', '1781411049_Tinta Epson Color.png');

-- --------------------------------------------------------

--
-- Table structure for table `proveedores`
--

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL,
  `proveedor` varchar(100) NOT NULL,
  `celularpro` varchar(10) NOT NULL,
  `ciudad` varchar(50) NOT NULL,
  `direccion` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `proveedores`
--

INSERT INTO `proveedores` (`id`, `proveedor`, `celularpro`, `ciudad`, `direccion`) VALUES
(1, 'Acer', '1234567891', 'Medellin', 'CL 55 SUR CR 22 03-947'),
(2, 'Asus', '098653212', 'Medellin', 'CL 55 SUR 73-64-528'),
(3, 'HP', '3001234567', 'Bogota', 'CL 100 #15-20'),
(4, 'Lenovo', '3012345678', 'Medellin', 'CR 45 #30-15'),
(5, 'Dell', '3023456789', 'Cali', 'CL 20 #10-25'),
(6, 'Samsung', '3034567890', 'Barranquilla', 'CR 50 #70-40'),
(7, 'Logitech', '3045678901', 'Medellin', 'CL 80 #55-12'),
(8, 'Kingston', '3056789012', 'Bogota', 'CR 15 #120-35'),
(9, 'TP-Link', '3067890123', 'Pereira', 'CL 25 #18-50'),
(10, 'Epson', '3077890123', 'Medellin', 'CR 65 #45-22');

-- --------------------------------------------------------

--
-- Table structure for table `usuario`
--

CREATE TABLE `usuario` (
  `idusuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `celular` varchar(10) NOT NULL,
  `usuario` varchar(20) NOT NULL,
  `clave` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Dumping data for table `usuario`
--

INSERT INTO `usuario` (`idusuario`, `nombre`, `celular`, `usuario`, `clave`) VALUES
(1, 'admin', '', 'admin', '21232f297a57a5a743894a0e4a801fc3'),
(2, 'Santiago', '3006044510', 'Santiago', '81dc9bdb52d04dc20036dbd8313ed055'),
(3, 'Katherine', '3136042920', 'Kathe', '81dc9bdb52d04dc20036dbd8313ed055'),
(4, 'Dayana', '3155482420', 'Daya', '81dc9bdb52d04dc20036dbd8313ed055');

-- --------------------------------------------------------

--
-- Table structure for table `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ventas`
--

INSERT INTO `ventas` (`id`, `id_cliente`, `total`, `id_usuario`, `fecha`) VALUES
(1, 1, 1299900.00, 2, '2026-06-14 22:11:57'),
(2, 15, 2499000.00, 2, '2026-06-14 22:14:12');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`idcliente`);

--
-- Indexes for table `detalle_permisos`
--
ALTER TABLE `detalle_permisos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_permiso` (`id_permiso`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indexes for table `detalle_temp`
--
ALTER TABLE `detalle_temp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indexes for table `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_producto` (`id_producto`),
  ADD KEY `id_venta` (`id_venta`);

--
-- Indexes for table `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`codproducto`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `id_proveedor` (`id_proveedor`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indexes for table `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idusuario`);

--
-- Indexes for table `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `cliente`
--
ALTER TABLE `cliente`
  MODIFY `idcliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `detalle_permisos`
--
ALTER TABLE `detalle_permisos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `detalle_temp`
--
ALTER TABLE `detalle_temp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `producto`
--
ALTER TABLE `producto`
  MODIFY `codproducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idusuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detalle_temp`
--
ALTER TABLE `detalle_temp`
  ADD CONSTRAINT `detalle_temp_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`codproducto`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_temp_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`idcliente`),
  ADD CONSTRAINT `ventas_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`idusuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
