-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-08-2026 a las 19:07:13
-- Versión del servidor: 8.0.46
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `cafeteria_escolar`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bitacora`
--

CREATE TABLE `bitacora` (
  `id_bitacora` bigint UNSIGNED NOT NULL,
  `id_usuario` int UNSIGNED DEFAULT NULL,
  `accion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion_ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int UNSIGNED NOT NULL,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`, `descripcion`, `activo`, `fecha_registro`, `fecha_actualizacion`) VALUES
(1, 'Comidas', 'Alimentos preparados de la cafetería', 1, '2026-08-01 21:57:58', '2026-08-01 21:57:58'),
(2, 'Bebidas', 'Bebidas frías y calientes', 1, '2026-08-01 21:57:58', '2026-08-01 21:57:58'),
(3, 'Snacks', 'Botanas y productos empaquetados', 1, '2026-08-01 21:57:58', '2026-08-01 21:57:58'),
(4, 'Postres', 'Productos dulces', 1, '2026-08-01 21:57:58', '2026-08-01 21:57:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `configuracion`
--

CREATE TABLE `configuracion` (
  `id_configuracion` tinyint UNSIGNED NOT NULL,
  `nombre_escuela` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_cafeteria` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logotipo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_principal` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_secundario` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_acento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_texto` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_gris` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pedidos_activos` tinyint(1) NOT NULL DEFAULT '1',
  `hora_apertura` time DEFAULT NULL,
  `hora_cierre` time DEFAULT NULL,
  `mensaje_bienvenida` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `configuracion`
--

INSERT INTO `configuracion` (`id_configuracion`, `nombre_escuela`, `nombre_cafeteria`, `logotipo`, `color_principal`, `color_secundario`, `color_acento`, `color_texto`, `color_gris`, `pedidos_activos`, `hora_apertura`, `hora_cierre`, `mensaje_bienvenida`, `fecha_actualizacion`) VALUES
(1, 'Universidad Politécnica de Atlautla', 'Café UPA', NULL, '#006B3F', '#75C043', '#C62828', '#111111', '#D9D9D9', 1, '08:00:00', '18:00:00', '¡Bienvenido a Café UPA! Elige tus alimentos y realiza tu pedido.', '2026-08-01 21:46:37');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id_detalle` bigint UNSIGNED NOT NULL,
  `id_pedido` bigint UNSIGNED NOT NULL,
  `id_producto` int UNSIGNED NOT NULL,
  `nombre_producto` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int UNSIGNED NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `folios_diarios`
--

CREATE TABLE `folios_diarios` (
  `fecha` date NOT NULL,
  `ultimo_folio` int UNSIGNED NOT NULL DEFAULT '0',
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_estados`
--

CREATE TABLE `historial_estados` (
  `id_historial` bigint UNSIGNED NOT NULL,
  `id_pedido` bigint UNSIGNED NOT NULL,
  `id_usuario` int UNSIGNED DEFAULT NULL,
  `estado_anterior` enum('nuevo','preparando','listo','entregado','cancelado') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_nuevo` enum('nuevo','preparando','listo','entregado','cancelado') COLLATE utf8mb4_unicode_ci NOT NULL,
  `comentario` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_cambio` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `id_notificacion` bigint UNSIGNED NOT NULL,
  `id_pedido` bigint UNSIGNED NOT NULL,
  `titulo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensaje` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('pedido_recibido','pedido_preparando','pedido_listo','pedido_cancelado') COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_envio` enum('pendiente','enviada','fallida') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `intentos` tinyint UNSIGNED NOT NULL DEFAULT '0',
  `respuesta_servidor` text COLLATE utf8mb4_unicode_ci,
  `fecha_envio` datetime DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` bigint UNSIGNED NOT NULL,
  `folio_dia` int UNSIGNED NOT NULL,
  `nombre_alumno` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grupo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `estado` enum('nuevo','preparando','listo','entregado','cancelado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'nuevo',
  `metodo_pago` enum('efectivo') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'efectivo',
  `observaciones` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_seguimiento` char(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_pedido` date NOT NULL,
  `hora_pedido` time NOT NULL,
  `fecha_listo` datetime DEFAULT NULL,
  `fecha_entregado` datetime DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int UNSIGNED NOT NULL,
  `id_categoria` int UNSIGNED NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `emoji` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `imagen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `id_categoria`, `nombre`, `emoji`, `descripcion`, `precio`, `imagen`, `disponible`, `fecha_registro`, `fecha_actualizacion`) VALUES
(1, 1, 'Torta de jamón', '🥖', 'Torta con jamón, queso y verduras', 35.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:01'),
(2, 1, 'Sándwich de jamón y queso', '🥪', 'Sándwich preparado con jamón y queso', 30.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:01'),
(3, 1, 'Molletes', '🧀', 'Molletes con frijoles, queso y pico de gallo', 40.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:01'),
(4, 1, 'Sincronizada', '🌮', 'Tortilla de harina con jamón y queso', 35.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:01'),
(5, 1, 'Hamburguesa', '🍔', 'Hamburguesa con carne, queso y verduras', 55.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(6, 2, 'Agua natural', '💧', 'Botella de agua natural', 15.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(7, 2, 'Refresco', '🥤', 'Refresco de diferentes sabores', 20.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(8, 2, 'Jugo', '🧃', 'Jugo de fruta', 20.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(9, 2, 'Café americano', '☕', 'Café caliente americano', 20.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(10, 2, 'Café con leche', '☕', 'Café caliente preparado con leche', 25.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(11, 3, 'Papas', '🍟', 'Bolsa de papas', 18.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(12, 3, 'Galletas', '🍪', 'Paquete de galletas', 15.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(13, 3, 'Chocolate', '🍫', 'Barra de chocolate', 18.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(14, 4, 'Gelatina', '🍮', 'Porción de gelatina', 15.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(15, 4, 'Flan', '🍮', 'Porción de flan', 20.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02'),
(16, 4, 'Brownie', '🧁', 'Brownie de chocolate', 25.00, NULL, 1, '2026-08-01 21:57:59', '2026-08-01 22:04:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `suscripciones_notificaciones`
--

CREATE TABLE `suscripciones_notificaciones` (
  `id_suscripcion` bigint UNSIGNED NOT NULL,
  `id_pedido` bigint UNSIGNED NOT NULL,
  `endpoint` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `clave_publica` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_autenticacion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activa` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int UNSIGNED NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contrasena` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` enum('administrador','cocinero') COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `ultimo_acceso` datetime DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `usuario`, `contrasena`, `rol`, `activo`, `ultimo_acceso`, `fecha_registro`, `fecha_actualizacion`) VALUES
(1, 'Administrador Café UPA', 'admin', '$2y$10$fKw6.6138O2ysba.TymwvO4r9oirWWN1rVgQ2mOUIaxejrQnRHheq', 'administrador', 1, '2026-08-01 18:42:51', '2026-08-01 22:48:36', '2026-08-02 00:42:51');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bitacora`
--
ALTER TABLE `bitacora`
  ADD PRIMARY KEY (`id_bitacora`),
  ADD KEY `idx_bitacora_usuario` (`id_usuario`),
  ADD KEY `idx_bitacora_fecha` (`fecha_registro`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`),
  ADD UNIQUE KEY `uk_categorias_nombre` (`nombre`);

--
-- Indices de la tabla `configuracion`
--
ALTER TABLE `configuracion`
  ADD PRIMARY KEY (`id_configuracion`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `idx_detalle_pedido` (`id_pedido`),
  ADD KEY `idx_detalle_producto` (`id_producto`);

--
-- Indices de la tabla `folios_diarios`
--
ALTER TABLE `folios_diarios`
  ADD PRIMARY KEY (`fecha`);

--
-- Indices de la tabla `historial_estados`
--
ALTER TABLE `historial_estados`
  ADD PRIMARY KEY (`id_historial`),
  ADD KEY `idx_historial_pedido` (`id_pedido`),
  ADD KEY `idx_historial_usuario` (`id_usuario`),
  ADD KEY `idx_historial_fecha` (`fecha_cambio`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`id_notificacion`),
  ADD KEY `idx_notificaciones_pedido` (`id_pedido`),
  ADD KEY `idx_notificaciones_estado` (`estado_envio`),
  ADD KEY `idx_notificaciones_tipo` (`tipo`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD UNIQUE KEY `uk_pedidos_folio_fecha` (`fecha_pedido`,`folio_dia`),
  ADD UNIQUE KEY `uk_pedidos_codigo_seguimiento` (`codigo_seguimiento`),
  ADD KEY `idx_pedidos_fecha` (`fecha_pedido`),
  ADD KEY `idx_pedidos_estado` (`estado`),
  ADD KEY `idx_pedidos_fecha_estado` (`fecha_pedido`,`estado`),
  ADD KEY `idx_pedidos_alumno` (`nombre_alumno`),
  ADD KEY `idx_pedidos_grupo` (`grupo`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `idx_productos_categoria` (`id_categoria`),
  ADD KEY `idx_productos_disponible` (`disponible`),
  ADD KEY `idx_productos_nombre` (`nombre`);

--
-- Indices de la tabla `suscripciones_notificaciones`
--
ALTER TABLE `suscripciones_notificaciones`
  ADD PRIMARY KEY (`id_suscripcion`),
  ADD KEY `idx_suscripciones_pedido` (`id_pedido`),
  ADD KEY `idx_suscripciones_activa` (`activa`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `uk_usuarios_usuario` (`usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bitacora`
--
ALTER TABLE `bitacora`
  MODIFY `id_bitacora` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id_detalle` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `historial_estados`
--
ALTER TABLE `historial_estados`
  MODIFY `id_historial` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  MODIFY `id_notificacion` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `suscripciones_notificaciones`
--
ALTER TABLE `suscripciones_notificaciones`
  MODIFY `id_suscripcion` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bitacora`
--
ALTER TABLE `bitacora`
  ADD CONSTRAINT `fk_bitacora_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `fk_detalle_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Filtros para la tabla `historial_estados`
--
ALTER TABLE `historial_estados`
  ADD CONSTRAINT `fk_historial_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_historial_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD CONSTRAINT `fk_notificaciones_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_productos_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Filtros para la tabla `suscripciones_notificaciones`
--
ALTER TABLE `suscripciones_notificaciones`
  ADD CONSTRAINT `fk_suscripciones_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
