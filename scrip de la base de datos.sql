-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: marketplace_delivery
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `comprobante`
--

DROP TABLE IF EXISTS `comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comprobante` (
  `id_comprobante` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `subtotal_comprobante` decimal(10,2) NOT NULL,
  `igv_comprobante` decimal(10,2) NOT NULL,
  `total_comprobante` decimal(10,2) NOT NULL,
  `metodo_pago` enum('EFECTIVO','TARJETA','YAPE','PLIN') DEFAULT 'EFECTIVO',
  `fecha_emision` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_comprobante`),
  UNIQUE KEY `uk_pedido_comprobante` (`id_pedido`),
  CONSTRAINT `fk_pedido_comprobante` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comprobante`
--

LOCK TABLES `comprobante` WRITE;
/*!40000 ALTER TABLE `comprobante` DISABLE KEYS */;
INSERT INTO `comprobante` VALUES (9,5,35.00,6.30,41.30,'TARJETA','2025-12-19 19:44:18'),(11,6,45.00,8.10,53.10,'YAPE','2025-12-19 19:54:47');
/*!40000 ALTER TABLE `comprobante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `fk_pedido_idx` (`id_pedido`),
  KEY `fk_prod_idx` (`id_producto`),
  CONSTRAINT `fk_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `fk_prod` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (21,5,11,1,35.00,35.00),(22,5,11,2,35.00,70.00),(23,6,23,3,15.00,45.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrega`
--

DROP TABLE IF EXISTS `entrega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrega` (
  `id_entrega` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `direccion_destino` varchar(200) NOT NULL,
  `referencia_destino` varchar(100) DEFAULT NULL,
  `telefono_receptor` varchar(15) NOT NULL,
  `fecha_entrega` datetime DEFAULT NULL,
  `estado_entrega` enum('PENDIENTE','EN_CAMINO','ENTREGADO') DEFAULT 'PENDIENTE',
  PRIMARY KEY (`id_entrega`),
  UNIQUE KEY `uk_pedido` (`id_pedido`),
  CONSTRAINT `fk_pedido_entrega` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrega`
--

LOCK TABLES `entrega` WRITE;
/*!40000 ALTER TABLE `entrega` DISABLE KEYS */;
/*!40000 ALTER TABLE `entrega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `fecha_pedido` datetime DEFAULT CURRENT_TIMESTAMP,
  `total_pedido` decimal(10,2) NOT NULL,
  `estado_pedido` enum('PENDIENTE','EN_PREPARACION','DESPACHADO','ENTREGADO','CANCELADO') DEFAULT 'PENDIENTE',
  PRIMARY KEY (`id_pedido`),
  KEY `fk_cliente_idx` (`id_cliente`),
  CONSTRAINT `fk_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `usuario` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (4,1,'2025-12-19 18:55:13',0.00,'PENDIENTE'),(5,1,'2025-12-19 19:36:01',0.00,'PENDIENTE'),(6,1,'2025-12-19 19:54:29',0.00,'PENDIENTE');
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `precio` double NOT NULL,
  `id_restaurante` int DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `stock` int NOT NULL DEFAULT '100',
  PRIMARY KEY (`id`),
  KEY `producto_ibfk_1_idx` (`id_restaurante`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_restaurante`) REFERENCES `restaurante` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (11,'Parrillada Mixta',35,14,1,80),(12,'Pollo a la Brasa',28,14,1,40),(13,'Pizza Margherita',25,15,1,59),(14,'Pizza Pepperoni',30,15,1,49),(15,'Lomo Saltado',22.5,16,1,29),(16,'Arroz con Pollo',20,16,1,37),(17,'Alitas de Pollo',18,17,1,50),(18,'Pechuga Grill',19.5,17,1,40),(19,'Ceviche Clásico',25,18,1,25),(20,'Arroz Marinero',27,18,1,35),(21,'Pastel de Chocolate',12,19,1,50),(22,'Tarta de Frutas',10.5,19,1,40),(23,'Ensalada Bowl',15,20,1,37),(24,'Smoothie Verde',8.5,20,1,100);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurante`
--

DROP TABLE IF EXISTS `restaurante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurante` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(150) NOT NULL,
  `cadena` varchar(80) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurante`
--

LOCK TABLES `restaurante` WRITE;
/*!40000 ALTER TABLE `restaurante` DISABLE KEYS */;
INSERT INTO `restaurante` VALUES (14,'La Parrilla del Barrio','Jr. San Martín 456 - Lima','Parrilla Barrio',1),(15,'Pizza Nova','Av. Grau 789 - Lima','Pizza Nova',1),(16,'Sabor Criollo','Av. Perú 321 - Callao','Sabor Criollo',1),(17,'Chicken House','Jr. Ayacucho 654 - Lima','Chicken House',1),(18,'El Rincón Marino','Av. Costanera 987 - Callao','Rincón Marino',1),(19,'Dulce Tentación','Av. Las Flores 222 - Lima','Dulce Tentación',1),(20,'Green Bowl','Av. Primavera 555 - Surco','Green Bowl',1);
/*!40000 ALTER TABLE `restaurante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `password` varchar(100) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `rol` varchar(20) NOT NULL DEFAULT 'CLIENTE',
  PRIMARY KEY (`id`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'auronplay','auronplay@gmail.com','8888','963969912','andorra , balalona',1,'ADMIN'),(8,'juanperez','juanperez@gmail.com','1234','987654321','Av. Lima 123 - Lima',1,'CLIENTE'),(9,'mariagarcia','mariagarcia@gmail.com','abcd','987654322','Jr. Callao 456 - Lima',1,'CLIENTE'),(10,'pedrosanchez','pedrosanchez@gmail.com','qwerty','987654323','Calle Real 789 - Lima',1,'CLIENTE'),(11,'lauralopez','lauralopez@gmail.com','pass123','987654324','Av. Perú 321 - Callao',1,'CLIENTE'),(12,'admin2','admin2@gmail.com','adminpass','987654325','Av. Central 111 - Lima',1,'ADMIN');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-21 10:44:40

CREATE TABLE pago (
  id_pago INT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  metodo ENUM('EFECTIVO','TARJETA','YAPE','PLIN') NOT NULL,
  monto DECIMAL(10,2) NOT NULL,
  estado ENUM('PENDIENTE','CONFIRMADO') DEFAULT 'CONFIRMADO',
  fecha_pago DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_pago),
  UNIQUE KEY uk_pago_pedido (id_pedido),
  CONSTRAINT fk_pago_pedido
    FOREIGN KEY (id_pedido)
    REFERENCES pedido(id_pedido)
    ON DELETE CASCADE
);

SELECT * FROM pedido;

-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: marketplace_delivery
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `comprobante`
--

DROP TABLE IF EXISTS `comprobante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comprobante` (
  `id_comprobante` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `subtotal_comprobante` decimal(10,2) NOT NULL,
  `igv_comprobante` decimal(10,2) NOT NULL,
  `total_comprobante` decimal(10,2) NOT NULL,
  `metodo_pago` enum('EFECTIVO','TARJETA','YAPE','PLIN') DEFAULT 'EFECTIVO',
  `fecha_emision` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_comprobante`),
  UNIQUE KEY `uk_pedido_comprobante` (`id_pedido`),
  CONSTRAINT `fk_pedido_comprobante` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comprobante`
--

LOCK TABLES `comprobante` WRITE;
/*!40000 ALTER TABLE `comprobante` DISABLE KEYS */;
INSERT INTO `comprobante` VALUES (9,5,35.00,6.30,41.30,'TARJETA','2025-12-19 19:44:18'),(11,6,45.00,8.10,53.10,'YAPE','2025-12-19 19:54:47');
/*!40000 ALTER TABLE `comprobante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `fk_pedido_idx` (`id_pedido`),
  KEY `fk_prod_idx` (`id_producto`),
  CONSTRAINT `fk_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `fk_prod` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (21,5,11,1,35.00,35.00),(22,5,11,2,35.00,70.00),(23,6,23,3,15.00,45.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrega`
--

DROP TABLE IF EXISTS `entrega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrega` (
  `id_entrega` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `direccion_destino` varchar(200) NOT NULL,
  `referencia_destino` varchar(100) DEFAULT NULL,
  `telefono_receptor` varchar(15) NOT NULL,
  `fecha_entrega` datetime DEFAULT NULL,
  `estado_entrega` enum('PENDIENTE','EN_CAMINO','ENTREGADO') DEFAULT 'PENDIENTE',
  PRIMARY KEY (`id_entrega`),
  UNIQUE KEY `uk_pedido` (`id_pedido`),
  CONSTRAINT `fk_pedido_entrega` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrega`
--

LOCK TABLES `entrega` WRITE;
/*!40000 ALTER TABLE `entrega` DISABLE KEYS */;
/*!40000 ALTER TABLE `entrega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `fecha_pedido` datetime DEFAULT CURRENT_TIMESTAMP,
  `total_pedido` decimal(10,2) NOT NULL,
  `estado_pedido` enum('PENDIENTE','EN_PREPARACION','DESPACHADO','ENTREGADO','CANCELADO') DEFAULT 'PENDIENTE',
  PRIMARY KEY (`id_pedido`),
  KEY `fk_cliente_idx` (`id_cliente`),
  CONSTRAINT `fk_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `usuario` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (4,1,'2025-12-19 18:55:13',0.00,'PENDIENTE'),(5,1,'2025-12-19 19:36:01',0.00,'PENDIENTE'),(6,1,'2025-12-19 19:54:29',0.00,'PENDIENTE');
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `precio` double NOT NULL,
  `id_restaurante` int DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `stock` int NOT NULL DEFAULT '100',
  PRIMARY KEY (`id`),
  KEY `producto_ibfk_1_idx` (`id_restaurante`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_restaurante`) REFERENCES `restaurante` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (11,'Parrillada Mixta',35,14,1,80),(12,'Pollo a la Brasa',28,14,1,40),(13,'Pizza Margherita',25,15,1,59),(14,'Pizza Pepperoni',30,15,1,49),(15,'Lomo Saltado',22.5,16,1,29),(16,'Arroz con Pollo',20,16,1,37),(17,'Alitas de Pollo',18,17,1,50),(18,'Pechuga Grill',19.5,17,1,40),(19,'Ceviche Clásico',25,18,1,25),(20,'Arroz Marinero',27,18,1,35),(21,'Pastel de Chocolate',12,19,1,50),(22,'Tarta de Frutas',10.5,19,1,40),(23,'Ensalada Bowl',15,20,1,37),(24,'Smoothie Verde',8.5,20,1,100);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurante`
--

DROP TABLE IF EXISTS `restaurante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurante` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(150) NOT NULL,
  `cadena` varchar(80) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurante`
--

LOCK TABLES `restaurante` WRITE;
/*!40000 ALTER TABLE `restaurante` DISABLE KEYS */;
INSERT INTO `restaurante` VALUES (14,'La Parrilla del Barrio','Jr. San Martín 456 - Lima','Parrilla Barrio',1),(15,'Pizza Nova','Av. Grau 789 - Lima','Pizza Nova',1),(16,'Sabor Criollo','Av. Perú 321 - Callao','Sabor Criollo',1),(17,'Chicken House','Jr. Ayacucho 654 - Lima','Chicken House',1),(18,'El Rincón Marino','Av. Costanera 987 - Callao','Rincón Marino',1),(19,'Dulce Tentación','Av. Las Flores 222 - Lima','Dulce Tentación',1),(20,'Green Bowl','Av. Primavera 555 - Surco','Green Bowl',1);
/*!40000 ALTER TABLE `restaurante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `password` varchar(100) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `rol` varchar(20) NOT NULL DEFAULT 'CLIENTE',
  PRIMARY KEY (`id`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'auronplay','auronplay@gmail.com','8888','963969912','andorra , balalona',1,'ADMIN'),(8,'juanperez','juanperez@gmail.com','1234','987654321','Av. Lima 123 - Lima',1,'CLIENTE'),(9,'mariagarcia','mariagarcia@gmail.com','abcd','987654322','Jr. Callao 456 - Lima',1,'CLIENTE'),(10,'pedrosanchez','pedrosanchez@gmail.com','qwerty','987654323','Calle Real 789 - Lima',1,'CLIENTE'),(11,'lauralopez','lauralopez@gmail.com','pass123','987654324','Av. Perú 321 - Callao',1,'CLIENTE'),(12,'admin2','admin2@gmail.com','adminpass','987654325','Av. Central 111 - Lima',1,'ADMIN');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-21 10:44:40

CREATE TABLE pago (
  id_pago INT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  metodo ENUM('EFECTIVO','TARJETA','YAPE','PLIN') NOT NULL,
  monto DECIMAL(10,2) NOT NULL,
  estado ENUM('PENDIENTE','CONFIRMADO') DEFAULT 'CONFIRMADO',
  fecha_pago DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_pago),
  UNIQUE KEY uk_pago_pedido (id_pedido),
  CONSTRAINT fk_pago_pedido
    FOREIGN KEY (id_pedido)
    REFERENCES pedido(id_pedido)
    ON DELETE CASCADE
);

SELECT * FROM pedido;
ALTER TABLE pedido
ADD direccion_entrega VARCHAR(255);

ALTER TABLE pedido
ADD latitud DOUBLE;

ALTER TABLE pedido
ADD longitud DOUBLE;

SELECT id_pedido,
       direccion_entrega,
       latitud,
       longitud
FROM pedido;

ALTER TABLE producto
ADD COLUMN imagen VARCHAR(255);

SELECT id,nombre,imagen
FROM producto;

UPDATE producto
SET imagen='pizza.jpg'
WHERE id=14;

UPDATE producto
SET imagen='Hambúrguer.jpg'
WHERE id=15;

UPDATE producto
SET imagen='bebidas.jpg'
WHERE id=16;

UPDATE producto
SET imagen='helado.jpg'
WHERE id=17;

UPDATE producto
SET imagen='pizza.jpg'
WHERE id=14;

UPDATE producto
SET imagen='Hamburger.jpg'
WHERE id=15;

UPDATE producto
SET imagen='bebidas.jpg'
WHERE id=16;

UPDATE producto
SET imagen='chicken-nuggets-recipe.jpg'
WHERE id=17;

UPDATE producto
SET imagen='shutterstock.jpg'
WHERE id=18;

UPDATE producto
SET imagen='descarga.jpg'
WHERE id=19;

UPDATE producto
SET imagen='Pollo a la brasa.jpg'
WHERE id=12;

UPDATE producto
SET imagen='Pollo a la brasa.jpg'
WHERE id=12;

UPDATE producto
SET imagen='Pizza Margherita.jpg'
WHERE id=13;

UPDATE producto
SET imagen='pizza.jpg'
WHERE id=14;

UPDATE producto
SET imagen='lomo saltado.jpg'
WHERE id=15;

UPDATE producto
SET imagen='Arroz con pollo.jpg'
WHERE id=16;

UPDATE producto
SET imagen='Alitas de pollo.jpg'
WHERE id=17;

UPDATE producto
SET imagen='Pechuga grill.jpg'
WHERE id=18;

UPDATE producto
SET imagen='Ceviche clasico.jpg'
WHERE id=19;

UPDATE producto
SET imagen='Arroz marinero.jpg'
WHERE id=20;

UPDATE producto
SET imagen='Pastel de chocolate.jpg'
WHERE id=21;

UPDATE producto
SET imagen='Tarta de frutas.jpg'
WHERE id=22;

UPDATE producto
SET imagen='Ensalada bowl.jpg'
WHERE id=23;

UPDATE producto
SET imagen='Smoothie verde.jpg'
WHERE id=24;

UPDATE producto
SET imagen='Aji de gallina.jpg'
WHERE id=26;

UPDATE producto
SET imagen='Pollo brosther.jpg'
WHERE id=27;

UPDATE producto
SET imagen='Pollo brosther.jpg'
WHERE id=28;


SELECT id,nombre,imagen
FROM producto;
UPDATE producto SET imagen='descarga.jpg' WHERE id=29; -- salchipapa

UPDATE producto SET imagen='Anticuchos mixta.jpg' WHERE id=30; -- anticuchos

UPDATE producto SET imagen='Chuleta a la parrilla.jpg' WHERE id=31; -- mollejitas a la parrilla

UPDATE producto SET imagen='Parrilla mixta.jpg' WHERE id=32; -- rachi

UPDATE producto SET imagen='Parrilla mixta.jpg' WHERE id=33; -- Parrilla Mixta

UPDATE producto SET imagen='Costillas bbq.jpg' WHERE id=34; -- Costillitas

UPDATE producto SET imagen='Chuleta a la parrilla.jpg' WHERE id=35; -- Chuleta a la Parrilla

UPDATE producto SET imagen='Bife de chorizo.jpg' WHERE id=36; -- Bife de Chorizo

UPDATE producto SET imagen='Anticuchos mixta.jpg' WHERE id=37; -- Anticuchos Especiales

UPDATE producto SET imagen='pollo a la parrilla.jpg' WHERE id=38; -- Pollo a la Parrilla

UPDATE producto SET imagen='Parrilla familiar.jpg' WHERE id=39; -- Parrillada Familiar

UPDATE producto SET imagen='Picaña al carbon.jpg' WHERE id=40; -- Picaña al Carbón

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=41; -- Burger Clásica

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=42; -- Burger BBQ

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=43; -- Burger Doble Carne

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=44; -- Burger Parrillera

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=45; -- Burger del Barrio

UPDATE producto SET imagen='cheddarbaconcheeseburger.jpg' WHERE id=46; -- Burger Cheddar Bacon

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=47; -- Burger Criolla

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=48; -- Burger Texana

UPDATE producto SET imagen='Alitas de pollo.jpg' WHERE id=49; -- Alitas BBQ

UPDATE producto SET imagen='Alitas de pollo.jpg' WHERE id=50; -- Alitas Picantes

UPDATE producto SET imagen='alitas honey mustard.jpg' WHERE id=51; -- Alitas Honey Mustard

UPDATE producto SET imagen='nuggets-de-pollo-caseros.jpg' WHERE id=52; -- Nuggets de Pollo

UPDATE producto SET imagen='Pollo brosther.jpg' WHERE id=53; -- Pollo Broaster

UPDATE producto SET imagen='Pechuga grill.jpg' WHERE id=54; -- Pechuga Grill

UPDATE producto SET imagen='cheesecake de fresa.jpg' WHERE id=55; -- Cheesecake de Fresa

UPDATE producto SET imagen='brownie de helado.jpg' WHERE id=56; -- Brownie con Helado

UPDATE producto SET imagen='Torta de chocolate.jpg' WHERE id=57; -- Torta de Chocolate

UPDATE producto SET imagen='Pai de limon.jpg' WHERE id=58; -- Pie de Limón

UPDATE producto SET imagen='helado artesanal.jpg' WHERE id=59; -- Helado Artesanal

UPDATE producto SET imagen='combo parrillero.jpg' WHERE id=60; -- Combo Parrillero

UPDATE producto SET imagen='comobo parrillero familiar.jpg' WHERE id=61; -- Mega Parrillada del Barrio

UPDATE producto SET imagen='costillas del chef.jpg' WHERE id=62; -- Costillas del Chef

UPDATE producto SET imagen='hamburguesa extrema.jpg' WHERE id=63; -- Hamburguesa Extrema

UPDATE producto SET imagen='comobo parrillero familiar.jpg' WHERE id=64; -- Combo Familiar Parrillero

SELECT id, nombre, imagen
FROM producto
ORDER BY id;

UPDATE producto SET imagen='Pollo a la brasa.jpg' WHERE id=12;
UPDATE producto SET imagen='Pizza Margherita.jpg' WHERE id=13;
UPDATE producto SET imagen='pizza.jpg' WHERE id=14;
UPDATE producto SET imagen='lomo saltado.jpg' WHERE id=15;
UPDATE producto SET imagen='Arroz con pollo.jpg' WHERE id=16;
UPDATE producto SET imagen='Alitas de pollo.jpg' WHERE id=17;
UPDATE producto SET imagen='Pechuga grill.jpg' WHERE id=18;
UPDATE producto SET imagen='Ceviche clasico.jpg' WHERE id=19;
UPDATE producto SET imagen='Arroz marinero.jpg' WHERE id=20;
UPDATE producto SET imagen='Pastel de chocolate.jpg' WHERE id=21;
UPDATE producto SET imagen='Tarta de frutas.jpg' WHERE id=22;
UPDATE producto SET imagen='Ensalada bowl.jpg' WHERE id=23;
UPDATE producto SET imagen='Smoothie verde.jpg' WHERE id=24;

UPDATE producto SET imagen='Aji de gallina.jpg' WHERE id=26;
UPDATE producto SET imagen='Pollo brosther.jpg' WHERE id=27;
UPDATE producto SET imagen='Pollo brosther.jpg' WHERE id=28;
UPDATE producto SET imagen='descarga.jpg' WHERE id=29;
UPDATE producto SET imagen='Anticuchos mixta.jpg' WHERE id=30;
UPDATE producto SET imagen='imgi_93_grilled-or-pan-fried-pork-chops-on-the-bone-photo.jpg' WHERE id=31;
UPDATE producto SET imagen='Parrilla mixta.jpg' WHERE id=32;
UPDATE producto SET imagen='Parrilla mixta.jpg' WHERE id=33;
UPDATE producto SET imagen='Costillas bbq.jpg' WHERE id=34;
UPDATE producto SET imagen='Chuleta a la parrilla.jpg' WHERE id=35;
UPDATE producto SET imagen='Bife de chorizo.jpg' WHERE id=36;
UPDATE producto SET imagen='Anticuchos mixta.jpg' WHERE id=37;
UPDATE producto SET imagen='pollo a la parrilla.jpg' WHERE id=38;
UPDATE producto SET imagen='Parrilla familiar.jpg' WHERE id=39;
UPDATE producto SET imagen='Picaña al carbon.jpg' WHERE id=40;

UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=41;
UPDATE producto SET imagen='Bacon Cheeseburger.jpg' WHERE id=42;
UPDATE producto SET imagen='imgi_68_hamburguesa-doble-de-la-carne-vaca-con-el-queso-y-tocino-cuenco-fritadas-102619031.jpg' WHERE id=43;
UPDATE producto SET imagen='hamburguesa extrema.jpg' WHERE id=44;
UPDATE producto SET imagen='imgi_71_la-guayaba-del-barrio.jpg' WHERE id=45;
UPDATE producto SET imagen='cheddarbaconcheeseburger.jpg' WHERE id=46;
UPDATE producto SET imagen='Hambúrguer.jpg' WHERE id=47;
UPDATE producto SET imagen='imgi_73_Hamburguesa-Texana-1200x709.jpg' WHERE id=48;

UPDATE producto SET imagen='Alitas de pollo.jpg' WHERE id=49;
UPDATE producto SET imagen='Alitas de pollo.jpg' WHERE id=50;
UPDATE producto SET imagen='alitas honey mustard.jpg' WHERE id=51;
UPDATE producto SET imagen='nuggets-de-pollo-caseros.jpg' WHERE id=52;
UPDATE producto SET imagen='Pollo brosther.jpg' WHERE id=53;
UPDATE producto SET imagen='Pechuga grill.jpg' WHERE id=54;

UPDATE producto SET imagen='cheesecake de fresa.jpg' WHERE id=55;
UPDATE producto SET imagen='brownie de helado.jpg' WHERE id=56;
UPDATE producto SET imagen='Torta de chocolate.jpg' WHERE id=57;
UPDATE producto SET imagen='Pai de limon.jpg' WHERE id=58;
UPDATE producto SET imagen='helado artesanal.jpg' WHERE id=59;

UPDATE producto SET imagen='combo parrillero.jpg' WHERE id=60;
UPDATE producto SET imagen='comobo parrillero familiar.jpg' WHERE id=61;
UPDATE producto SET imagen='costillas del chef.jpg' WHERE id=62;
UPDATE producto SET imagen='hamburguesa extrema.jpg' WHERE id=63;
UPDATE producto SET imagen='comobo parrillero familiar.jpg' WHERE id=64;



UPDATE producto
SET imagen='Limonada Frozen.jpg'
WHERE id=69;

UPDATE producto
SET imagen='Maracuyá Frozen.jpg'
WHERE id=70;

UPDATE producto
SET imagen='Smoothie Tropical.jpg'
WHERE id=71;

UPDATE producto
SET imagen='Chicha Morada Artesanal.jpg'
WHERE id=72;



UPDATE producto
SET imagen='Arroz con mariscos.jpg'
WHERE id=73;

UPDATE producto
SET imagen='Jalea mixta.jpg'
WHERE id=74;

UPDATE producto
SET imagen='Chicharron de calamar.jpg'
WHERE id=75;

UPDATE producto
SET imagen='Parihuela especial.jpg'
WHERE id=76;


UPDATE producto
SET imagen='Pizza Hawaiana.jpg'
WHERE id=77;

UPDATE producto
SET imagen='Pizza Cuatro Quesos.jpg'
WHERE id=78;

UPDATE producto
SET imagen='Pizza Suprema.jpg'
WHERE id=79;

INSERT INTO entrega(
id_pedido,
direccion_destino,
referencia_destino,
telefono_receptor,
fecha_entrega,
estado_entrega
)
VALUES(
56,
'Tomas Valle',
'Frente al parque',
'999888777',
NOW(),
'PENDIENTE'
);