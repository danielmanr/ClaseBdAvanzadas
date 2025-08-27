-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: estudiantes
-- ------------------------------------------------------
-- Server version	8.1.0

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
-- Table structure for table `clases`
--

DROP TABLE IF EXISTS `clases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clases` (
  `id` int NOT NULL AUTO_INCREMENT,
  `NombreClase` varchar(255) NOT NULL,
  `CodigoClase` int NOT NULL,
  `Estado` bit(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clases`
--

LOCK TABLES `clases` WRITE;
/*!40000 ALTER TABLE `clases` DISABLE KEYS */;
INSERT INTO `clases` VALUES (1,'Matemáticas',101,_binary ''),(2,'Programación',102,_binary ''),(3,'Física',103,_binary ''),(4,'Bases de Datos',104,_binary '');
/*!40000 ALTER TABLE `clases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestionclasesdocente`
--

DROP TABLE IF EXISTS `gestionclasesdocente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestionclasesdocente` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idDocente` int NOT NULL,
  `idAula` int NOT NULL,
  `idClase` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idDocente` (`idDocente`),
  KEY `idClase` (`idClase`),
  CONSTRAINT `gestionclasesdocente_ibfk_1` FOREIGN KEY (`idDocente`) REFERENCES `persona` (`idPersona`),
  CONSTRAINT `gestionclasesdocente_ibfk_2` FOREIGN KEY (`idClase`) REFERENCES `clases` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestionclasesdocente`
--

LOCK TABLES `gestionclasesdocente` WRITE;
/*!40000 ALTER TABLE `gestionclasesdocente` DISABLE KEYS */;
INSERT INTO `gestionclasesdocente` VALUES (1,2,101,1),(2,2,102,2),(3,3,201,3);
/*!40000 ALTER TABLE `gestionclasesdocente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestionclasesestudiantes`
--

DROP TABLE IF EXISTS `gestionclasesestudiantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestionclasesestudiantes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idEstudiante` int NOT NULL,
  `idAula` int NOT NULL,
  `idClase` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idEstudiante` (`idEstudiante`),
  KEY `idClase` (`idClase`),
  CONSTRAINT `gestionclasesestudiantes_ibfk_1` FOREIGN KEY (`idEstudiante`) REFERENCES `persona` (`idPersona`),
  CONSTRAINT `gestionclasesestudiantes_ibfk_2` FOREIGN KEY (`idClase`) REFERENCES `clases` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestionclasesestudiantes`
--

LOCK TABLES `gestionclasesestudiantes` WRITE;
/*!40000 ALTER TABLE `gestionclasesestudiantes` DISABLE KEYS */;
INSERT INTO `gestionclasesestudiantes` VALUES (1,4,101,1),(2,5,102,2),(3,6,201,3),(4,4,104,4);
/*!40000 ALTER TABLE `gestionclasesestudiantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestiontutorias`
--

DROP TABLE IF EXISTS `gestiontutorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestiontutorias` (
  `idTutoria` int NOT NULL AUTO_INCREMENT,
  `IdDocente` int NOT NULL,
  `IdEstudiante` int NOT NULL,
  `Fecha` date NOT NULL,
  `Hora` time NOT NULL,
  `Tema` varchar(255) NOT NULL,
  PRIMARY KEY (`idTutoria`),
  KEY `IdDocente` (`IdDocente`),
  KEY `IdEstudiante` (`IdEstudiante`),
  CONSTRAINT `gestiontutorias_ibfk_1` FOREIGN KEY (`IdDocente`) REFERENCES `persona` (`idPersona`),
  CONSTRAINT `gestiontutorias_ibfk_2` FOREIGN KEY (`IdEstudiante`) REFERENCES `persona` (`idPersona`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestiontutorias`
--

LOCK TABLES `gestiontutorias` WRITE;
/*!40000 ALTER TABLE `gestiontutorias` DISABLE KEYS */;
INSERT INTO `gestiontutorias` VALUES (1,2,4,'2025-08-21','10:00:00','Repaso de matemáticas'),(2,3,5,'2025-08-22','14:00:00','Introducción a la programación');
/*!40000 ALTER TABLE `gestiontutorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persona`
--

DROP TABLE IF EXISTS `persona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `persona` (
  `idPersona` int NOT NULL AUTO_INCREMENT,
  `idRol` int NOT NULL,
  `IdTipoIdentificacion` int NOT NULL,
  `Correo` varchar(255) NOT NULL,
  `NumeroIdentificacion` varchar(255) NOT NULL,
  `Nombre` varchar(255) NOT NULL,
  `Estado` bit(1) NOT NULL,
  `FechaRegistro` datetime NOT NULL,
  PRIMARY KEY (`idPersona`),
  KEY `idRol` (`idRol`),
  KEY `IdTipoIdentificacion` (`IdTipoIdentificacion`),
  CONSTRAINT `persona_ibfk_1` FOREIGN KEY (`idRol`) REFERENCES `tblroles` (`idRol`),
  CONSTRAINT `persona_ibfk_2` FOREIGN KEY (`IdTipoIdentificacion`) REFERENCES `tipoidentificacion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persona`
--

LOCK TABLES `persona` WRITE;
/*!40000 ALTER TABLE `persona` DISABLE KEYS */;
INSERT INTO `persona` VALUES (1,1,1,'admin@universidad.edu','101000001','Carlos Ramírez',_binary '','2025-08-19 00:00:00'),(2,2,1,'docente1@universidad.edu','101000002','María Gómez',_binary '','2025-08-20 00:00:00'),(3,2,3,'docente2@universidad.edu','200000123','Andrés Torres',_binary '','2025-08-21 00:00:00'),(4,3,2,'estudiante1@universidad.edu','500000111','Daniel Hernandez',_binary '','2025-08-22 00:00:00'),(5,3,2,'estudiante2@universidad.edu','500000112','Laura Rodríguez',_binary '','2025-08-23 00:00:00'),(6,3,4,'estudiante3@universidad.edu','XK12345','John Torres',_binary '','2025-08-26 20:20:51');
/*!40000 ALTER TABLE `persona` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblroles`
--

DROP TABLE IF EXISTS `tblroles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblroles` (
  `idRol` int NOT NULL AUTO_INCREMENT,
  `Estado` bit(1) NOT NULL,
  `NombreCargo` varchar(255) NOT NULL,
  PRIMARY KEY (`idRol`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblroles`
--

LOCK TABLES `tblroles` WRITE;
/*!40000 ALTER TABLE `tblroles` DISABLE KEYS */;
INSERT INTO `tblroles` VALUES (1,_binary '','Administrador'),(2,_binary '','Docente'),(3,_binary '','Estudiante');
/*!40000 ALTER TABLE `tblroles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipoidentificacion`
--

DROP TABLE IF EXISTS `tipoidentificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipoidentificacion` (
  `id` int NOT NULL AUTO_INCREMENT,
  `NombreDocumento` varchar(255) NOT NULL,
  `CodigoDocumento` varchar(255) NOT NULL,
  `Estado` bit(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipoidentificacion`
--

LOCK TABLES `tipoidentificacion` WRITE;
/*!40000 ALTER TABLE `tipoidentificacion` DISABLE KEYS */;
INSERT INTO `tipoidentificacion` VALUES (1,'Cédula de Ciudadanía','CC',_binary ''),(2,'Tarjeta de Identidad','TI',_binary ''),(3,'Cédula de Extranjería','CE',_binary ''),(4,'Pasaporte','PA',_binary '');
/*!40000 ALTER TABLE `tipoidentificacion` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-26 21:28:06
