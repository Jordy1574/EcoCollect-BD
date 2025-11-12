-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: ecocollect
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `materiales`
--

DROP TABLE IF EXISTS `materiales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materiales` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `precio_por_kg` double NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK3025ra5u81akic3bxrgmqpknk` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materiales`
--

LOCK TABLES `materiales` WRITE;
/*!40000 ALTER TABLE `materiales` DISABLE KEYS */;
/*!40000 ALTER TABLE `materiales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recolecciones`
--

DROP TABLE IF EXISTS `recolecciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recolecciones` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `direccion_recojo` varchar(255) DEFAULT NULL,
  `estado` enum('ASIGNADA','CANCELADA','COMPLETADA','EN_RUTA','PENDIENTE') DEFAULT NULL,
  `fecha_asignacion` datetime(6) DEFAULT NULL,
  `fecha_completada` datetime(6) DEFAULT NULL,
  `fecha_solicitud` datetime(6) DEFAULT NULL,
  `cliente_id` bigint NOT NULL,
  `recolector_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKdfg7emx93mch2ldap40hj085x` (`cliente_id`),
  KEY `FKmla8mm6x3nll6t4dl344us5bx` (`recolector_id`),
  CONSTRAINT `FKdfg7emx93mch2ldap40hj085x` FOREIGN KEY (`cliente_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `FKmla8mm6x3nll6t4dl344us5bx` FOREIGN KEY (`recolector_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recolecciones`
--

LOCK TABLES `recolecciones` WRITE;
/*!40000 ALTER TABLE `recolecciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `recolecciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `direccion` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('ADMIN','CLIENTE','RECOLECTOR') NOT NULL,
  `telefono` varchar(255) DEFAULT NULL,
  `nivel` varchar(50) DEFAULT NULL,
  `puntos` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKkfsp0s1tflm1cwlj8idhqsad0` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,NULL,'jordy@example.com','Jordy','$2a$10$tqozyCnByUZf4w5ZbNCUU.B6tdI8g7DXJLC9mlaQat9TZlR1vv9hG','CLIENTE',NULL),(2,'Sede Central Lima','admin@ecocollect.pe','Recolector Admin','$2a$10$W1j8poTme5hehyge0cPzb..pFnwFvJctQcFjUO2KmhCQFjfMQfiLq','CLIENTE','123456789'),(3,'San Juan de Lurigancho','elias@prueba.com','Elias','$2a$10$ZcWtmCZ6pFUKHnWYBi27p.30eCu2gM56bBFtkJdiEXWM1BuGdyN7a','CLIENTE','123455649');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-20  4:57:29
