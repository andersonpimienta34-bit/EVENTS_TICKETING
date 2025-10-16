-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: 172.20.51.220    Database: eventss_tick_annd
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Concierto de Rock'),(2,'Concierto de Pop'),(3,'Concierto de Jazz'),(4,'Concierto de Salsa'),(5,'Concierto de Reguetón'),(6,'Concierto de Electrónica'),(7,'Concierto de Vallenato'),(8,'Concierto de Tango'),(9,'Concierto de Música Clásica'),(10,'Concierto de Rap'),(11,'Obra de Teatro Clásica'),(12,'Obra de Teatro Contemporánea'),(13,'Musical'),(14,'Comedia Teatral'),(15,'Drama Teatral'),(16,'Stand Up Comedy'),(17,'Festival de Cine'),(18,'Proyección de Película'),(19,'Documental'),(20,'Estreno de Película'),(21,'Partido de Fútbol'),(22,'Partido de Baloncesto'),(23,'Partido de Vóley'),(24,'Partido de Tenis'),(25,'Partido de Béisbol'),(26,'Competencia de Natación'),(27,'Maratón'),(28,'Ciclismo'),(29,'Atletismo'),(30,'Artes Marciales'),(31,'Exposición de Arte'),(32,'Exposición de Fotografía'),(33,'Exposición de Escultura'),(34,'Feria del Libro'),(35,'Feria Gastronómica'),(36,'Feria de Tecnología'),(37,'Convención de Anime'),(38,'Convención de Cómics'),(39,'Convención de Videojuegos'),(40,'Convención de Ciencia'),(41,'Taller de Pintura'),(42,'Taller de Cocina'),(43,'Taller de Escritura'),(44,'Taller de Fotografía'),(45,'Taller de Música'),(46,'Conferencia de Ciencia'),(47,'Conferencia de Negocios'),(48,'Conferencia de Salud'),(49,'Conferencia de Educación'),(50,'Conferencia de Tecnología'),(51,'Seminario de Liderazgo'),(52,'Seminario de Finanzas'),(53,'Seminario de Marketing'),(54,'Seminario de Innovación'),(55,'Concierto Benéfico'),(56,'Obra Benéfica'),(57,'Gala de Caridad'),(58,'Subasta Benéfica'),(59,'Concierto Infantil'),(60,'Teatro Infantil'),(61,'Festival Infantil'),(62,'Circo'),(63,'Show de Magia'),(64,'Show de Talentos'),(65,'Show de Danza'),(66,'Competencia de Baile'),(67,'Festival de Música'),(68,'Festival de Danza'),(69,'Festival Cultural'),(70,'Festival de Gastronomía'),(71,'Exposición Universitaria'),(72,'Exposición Escolar'),(73,'Graduación'),(74,'Ceremonia Oficial'),(75,'Concurso de Belleza'),(76,'Concurso de Talentos'),(77,'Competencia de Robótica'),(78,'Competencia de Programación'),(79,'Competencia de Matemáticas'),(80,'Competencia de Debate'),(81,'Competencia de Ajedrez'),(82,'Competencia de Poesía'),(83,'Competencia de Oratoria'),(84,'Competencia de Canto'),(85,'Competencia de Pintura'),(86,'Competencia de Fotografía'),(87,'Competencia de Escritura'),(88,'Competencia de Baile Urbano'),(89,'Competencia de Teatro'),(90,'Competencia de Cine'),(91,'Competencia de Gastronomía'),(92,'Evento Corporativo'),(93,'Evento Empresarial'),(94,'Evento Académico'),(95,'Evento Político'),(96,'Evento Religioso'),(97,'Evento Comunitario'),(98,'Evento Deportivo'),(99,'Evento Cultural'),(100,'Evento Musical');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checkins`
--

DROP TABLE IF EXISTS `checkins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checkins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int DEFAULT NULL,
  `checkin_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_id` (`ticket_id`),
  CONSTRAINT `checkins_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checkins`
--

LOCK TABLES `checkins` WRITE;
/*!40000 ALTER TABLE `checkins` DISABLE KEYS */;
INSERT INTO `checkins` VALUES (1,101,'2026-01-05 18:05:00'),(2,102,'2025-10-10 14:34:28'),(3,103,'2026-01-06 09:15:00'),(4,104,'2025-10-10 14:35:49'),(5,105,'2026-01-07 14:30:00'),(6,106,'2026-01-07 14:35:00'),(7,107,'2026-01-08 16:40:00'),(8,108,'2026-01-08 16:45:00'),(9,109,'2026-01-09 19:00:00'),(10,110,'2025-10-10 14:20:26'),(11,111,'2026-01-10 10:15:00'),(12,112,'2026-01-10 10:20:00'),(13,113,'2026-01-11 12:25:00'),(14,114,'2026-01-11 12:30:00'),(15,115,'2026-01-12 17:00:00'),(16,116,'2026-01-12 17:05:00'),(17,117,'2026-01-13 20:10:00'),(18,118,'2026-01-13 20:15:00'),(19,119,'2026-01-14 09:30:00'),(20,120,'2026-01-14 09:35:00'),(21,121,'2026-01-15 15:40:00'),(22,122,'2026-01-15 15:45:00'),(23,123,'2026-01-16 18:50:00'),(24,124,'2026-01-16 18:55:00'),(25,125,'2026-01-17 13:00:00'),(26,126,'2026-01-17 13:05:00'),(27,127,'2026-01-18 19:10:00'),(28,128,'2026-01-18 19:15:00'),(29,129,'2026-01-19 10:20:00'),(30,130,'2026-01-19 10:25:00'),(31,131,'2026-01-20 12:30:00'),(32,132,'2026-01-20 12:35:00'),(33,133,'2026-01-21 14:40:00'),(34,134,'2026-01-21 14:45:00'),(35,135,'2026-01-22 16:50:00'),(36,136,'2026-01-22 16:55:00'),(37,137,'2026-01-23 09:00:00'),(38,138,'2026-01-23 09:05:00'),(39,139,'2026-01-24 18:10:00'),(40,140,'2026-01-24 18:15:00'),(41,141,'2026-01-25 19:20:00'),(42,142,'2026-01-25 19:25:00'),(43,143,'2026-01-26 11:30:00'),(44,144,'2026-01-26 11:35:00'),(45,145,'2026-01-27 13:40:00'),(46,146,'2026-01-27 13:45:00'),(47,147,'2026-01-28 15:50:00'),(48,148,'2026-01-28 15:55:00'),(49,149,'2026-01-29 17:00:00'),(50,150,'2026-01-29 17:05:00'),(51,151,'2026-01-30 18:10:00'),(52,152,'2026-01-30 18:15:00'),(53,153,'2026-01-31 20:20:00'),(54,154,'2026-01-31 20:25:00'),(55,155,'2026-02-01 09:30:00'),(56,156,'2026-02-01 09:35:00'),(57,157,'2026-02-02 11:40:00'),(58,158,'2026-02-02 11:45:00'),(59,159,'2026-02-03 13:50:00'),(60,160,'2026-02-03 13:55:00'),(61,161,'2026-02-04 15:00:00'),(62,162,'2026-02-04 15:05:00'),(63,163,'2026-02-05 16:10:00'),(64,164,'2026-02-05 16:15:00'),(65,165,'2026-02-06 18:20:00'),(66,166,'2026-02-06 18:25:00'),(67,167,'2026-02-07 20:30:00'),(68,168,'2026-02-07 20:35:00'),(69,169,'2026-02-08 10:40:00'),(70,170,'2026-02-08 10:45:00'),(71,171,'2026-02-09 12:50:00'),(72,172,'2026-02-09 12:55:00'),(73,173,'2026-02-10 15:00:00'),(74,174,'2026-02-10 15:05:00'),(75,175,'2026-02-11 17:10:00'),(76,176,'2026-02-11 17:15:00'),(77,177,'2026-02-12 19:20:00'),(78,178,'2026-02-12 19:25:00'),(79,179,'2026-02-13 09:30:00'),(80,180,'2026-02-13 09:35:00'),(81,181,'2026-02-14 11:40:00'),(82,182,'2026-02-14 11:45:00'),(83,183,'2026-02-15 13:50:00'),(84,184,'2026-02-15 13:55:00'),(85,185,'2026-02-16 16:00:00'),(86,186,'2026-02-16 16:05:00'),(87,187,'2026-02-17 18:10:00'),(88,188,'2026-02-17 18:15:00'),(89,189,'2026-02-18 20:20:00'),(90,190,'2026-02-18 20:25:00'),(91,191,'2026-02-19 09:30:00'),(92,192,'2026-02-19 09:35:00'),(93,193,'2026-02-20 12:40:00'),(94,194,'2026-02-20 12:45:00'),(95,195,'2026-02-21 15:50:00'),(96,196,'2026-02-21 15:55:00'),(97,197,'2026-02-22 18:00:00'),(98,198,'2026-02-22 18:05:00'),(99,199,'2026-02-23 20:10:00'),(100,200,'2026-02-23 20:15:00'),(101,NULL,'2025-10-10 06:57:32');
/*!40000 ALTER TABLE `checkins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Andrés Gómez','andres.gomez1@example.com','+57-3001111111','2025-01-05 09:15:00'),(2,'María Rodríguez','maria.rodriguez2@example.com','+57-3001111112','2025-01-06 14:30:00'),(3,'Carlos Pérez','carlos.perez3@example.com','+57-3001111113','2025-01-07 10:45:00'),(4,'Laura Fernández','laura.fernandez4@example.com','+57-3001111114','2025-01-08 17:20:00'),(5,'Juan Martínez','juan.martinez5@example.com','+57-3001111115','2025-01-09 11:05:00'),(6,'Camila Torres','camila.torres6@example.com','+57-3001111116','2025-01-10 08:50:00'),(7,'Felipe Ramírez','felipe.ramirez7@example.com','+57-3001111117','2025-01-11 15:00:00'),(8,'Valentina Castro','valentina.castro8@example.com','+57-3001111118','2025-01-12 09:25:00'),(9,'David Morales','david.morales9@example.com','+57-3001111119','2025-01-13 19:40:00'),(10,'Sofía Rojas','sofia.rojas10@example.com','+57-3001111120','2025-01-14 12:10:00'),(11,'Julián Herrera','julian.herrera11@example.com','+57-3001111121','2025-01-15 10:00:00'),(12,'Isabella Mendoza','isabella.mendoza12@example.com','+57-3001111122','2025-01-16 18:15:00'),(13,'Mateo Ruiz','mateo.ruiz13@example.com','+57-3001111123','2025-01-17 16:45:00'),(14,'Daniela Jiménez','daniela.jimenez14@example.com','+57-3001111124','2025-01-18 11:35:00'),(15,'Samuel Cárdenas','samuel.cardenas15@example.com','+57-3001111125','2025-01-19 14:25:00'),(16,'Gabriela Vargas','gabriela.vargas16@example.com','+57-3001111126','2025-01-20 08:55:00'),(17,'José Álvarez','jose.alvarez17@example.com','+57-3001111127','2025-01-21 20:00:00'),(18,'Natalia Castillo','natalia.castillo18@example.com','+57-3001111128','2025-01-22 09:10:00'),(19,'Sebastián López','sebastian.lopez19@example.com','+57-3001111129','2025-01-23 13:30:00'),(20,'Paula Silva','paula.silva20@example.com','+57-3001111130','2025-01-24 15:45:00'),(21,'Diego Ortega','diego.ortega21@example.com','+57-3001111131','2025-01-25 17:10:00'),(22,'Manuela León','manuela.leon22@example.com','+57-3001111132','2025-01-26 12:25:00'),(23,'Tomás Arias','tomas.arias23@example.com','+57-3001111133','2025-01-27 19:15:00'),(24,'Lucía Peña','lucia.pena24@example.com','+57-3001111134','2025-01-28 08:50:00'),(25,'Santiago Cabrera','santiago.cabrera25@example.com','+57-3001111135','2025-01-29 11:40:00'),(26,'Ana Moreno','ana.moreno26@example.com','+57-3001111136','2025-01-30 16:20:00'),(27,'Martín Gil','martin.gil27@example.com','+57-3001111137','2025-02-01 10:10:00'),(28,'Juliana Duarte','juliana.duarte28@example.com','+57-3001111138','2025-02-02 09:05:00'),(29,'Esteban Molina','esteban.molina29@example.com','+57-3001111139','2025-02-03 20:30:00'),(30,'Daniel Torres','daniel.torres30@example.com','+57-3001111140','2025-02-04 12:15:00'),(31,'Mariana Pineda','mariana.pineda31@example.com','+57-3001111141','2025-02-05 13:25:00'),(32,'Andrés Salazar','andres.salazar32@example.com','+57-3001111142','2025-02-06 15:35:00'),(33,'Claudia Figueroa','claudia.figueroa33@example.com','+57-3001111143','2025-02-07 18:20:00'),(34,'Ricardo Rincón','ricardo.rincon34@example.com','+57-3001111144','2025-02-08 09:00:00'),(35,'Diana Beltrán','diana.beltran35@example.com','+57-3001111145','2025-02-09 17:40:00'),(36,'Fernando Acosta','fernando.acosta36@example.com','+57-3001111146','2025-02-10 10:50:00'),(37,'Alejandra Bonilla','alejandra.bonilla37@example.com','+57-3001111147','2025-02-11 12:45:00'),(38,'Cristian Lozano','cristian.lozano38@example.com','+57-3001111148','2025-02-12 14:35:00'),(39,'Vanessa Gutiérrez','vanessa.gutierrez39@example.com','+57-3001111149','2025-02-13 09:15:00'),(40,'Hernán Méndez','hernan.mendez40@example.com','+57-3001111150','2025-02-14 20:00:00'),(41,'Melissa Pardo','melissa.pardo41@example.com','+57-3001111151','2025-02-15 10:00:00'),(42,'Rodrigo Mejía','rodrigo.mejia42@example.com','+57-3001111152','2025-02-16 11:50:00'),(43,'Adriana Castaño','adriana.castano43@example.com','+57-3001111153','2025-02-17 13:40:00'),(44,'Mauricio Velasco','mauricio.velasco44@example.com','+57-3001111154','2025-02-18 15:30:00'),(45,'Valeria Niño','valeria.nino45@example.com','+57-3001111155','2025-02-19 17:20:00'),(46,'Camilo Cifuentes','camilo.cifuentes46@example.com','+57-3001111156','2025-02-20 09:45:00'),(47,'Liliana Rueda','liliana.rueda47@example.com','+57-3001111157','2025-02-21 19:10:00'),(48,'Oscar Bernal','oscar.bernal48@example.com','+57-3001111158','2025-02-22 08:30:00'),(49,'Patricia Londoño','patricia.londono49@example.com','+57-3001111159','2025-02-23 18:40:00'),(50,'Nicolás Fuentes','nicolas.fuentes50@example.com','+57-3001111160','2025-02-24 10:20:00'),(51,'Angela Rivas','angela.rivas51@example.com','+57-3001111161','2025-02-25 09:15:00'),(52,'Wilson Torres','wilson.torres52@example.com','+57-3001111162','2025-02-26 11:40:00'),(53,'Catalina Páez','catalina.paez53@example.com','+57-3001111163','2025-02-27 13:00:00'),(54,'Jorge Marín','jorge.marin54@example.com','+57-3001111164','2025-02-28 14:15:00'),(55,'Carolina Ríos','carolina.rios55@example.com','+57-3001111165','2025-03-01 17:25:00'),(56,'Sergio Parra','sergio.parra56@example.com','+57-3001111166','2025-03-02 18:50:00'),(57,'Andrea Vera','andrea.vera57@example.com','+57-3001111167','2025-03-03 09:05:00'),(58,'Pablo Andrade','pablo.andrade58@example.com','+57-3001111168','2025-03-04 19:20:00'),(59,'Mónica Caro','monica.caro59@example.com','+57-3001111169','2025-03-05 11:10:00'),(60,'Álvaro Rueda','alvaro.rueda60@example.com','+57-3001111170','2025-03-06 15:25:00'),(61,'Karen Becerra','karen.becerra61@example.com','+57-3001111171','2025-03-07 12:40:00'),(62,'Iván Duarte','ivan.duarte62@example.com','+57-3001111172','2025-03-08 14:30:00'),(63,'Tatiana Serna','tatiana.serna63@example.com','+57-3001111173','2025-03-09 10:20:00'),(64,'Hugo Jaramillo','hugo.jaramillo64@example.com','+57-3001111174','2025-03-10 16:00:00'),(65,'Marisol Lozano','marisol.lozano65@example.com','+57-3001111175','2025-03-11 17:40:00'),(66,'Orlando Quintero','orlando.quintero66@example.com','+57-3001111176','2025-03-12 19:15:00'),(67,'Elena Cifuentes','elena.cifuentes67@example.com','+57-3001111177','2025-03-13 11:30:00'),(68,'Jhon Castillo','jhon.castillo68@example.com','+57-3001111178','2025-03-14 12:25:00'),(69,'Rosa Torres','rosa.torres69@example.com','+57-3001111179','2025-03-15 14:20:00'),(70,'Camilo Ávila','camilo.avila70@example.com','+57-3001111180','2025-03-16 09:45:00'),(71,'María Eugenia Díaz','mariae.diaz71@example.com','+57-3001111181','2025-03-17 18:00:00'),(72,'Andrés Nieto','andres.nieto72@example.com','+57-3001111182','2025-03-18 15:20:00'),(73,'Estefanía Ríos','estefania.rios73@example.com','+57-3001111183','2025-03-19 09:30:00'),(74,'Gustavo Correa','gustavo.correa74@example.com','+57-3001111184','2025-03-20 11:15:00'),(75,'Ximena Duarte','ximena.duarte75@example.com','+57-3001111185','2025-03-21 12:40:00'),(76,'Julián Medina','julian.medina76@example.com','+57-3001111186','2025-03-22 14:50:00'),(77,'Lorena Pardo','lorena.pardo77@example.com','+57-3001111187','2025-03-23 16:10:00'),(78,'Néstor Acuña','nestor.acuna78@example.com','+57-3001111188','2025-03-24 09:00:00'),(79,'Daira Restrepo','daira.restrepo79@example.com','+57-3001111189','2025-03-25 17:35:00'),(80,'Jairo Lozano','jairo.lozano80@example.com','+57-3001111190','2025-03-26 13:20:00'),(81,'Verónica Peña','veronica.pena81@example.com','+57-3001111191','2025-03-27 18:45:00'),(82,'Cristóbal Cárdenas','cristobal.cardenas82@example.com','+57-3001111192','2025-03-28 09:10:00'),(83,'Luisa Vargas','luisa.vargas83@example.com','+57-3001111193','2025-03-29 20:30:00'),(84,'Rafael Herrera','rafael.herrera84@example.com','+57-3001111194','2025-03-30 10:40:00'),(85,'Silvia Cordero','silvia.cordero85@example.com','+57-3001111195','2025-04-01 14:20:00'),(86,'Pedro Villalba','pedro.villalba86@example.com','+57-3001111196','2025-04-02 12:00:00'),(87,'Gloria Lozano','gloria.lozano87@example.com','+57-3001111197','2025-04-03 19:10:00'),(88,'Oscar Pinto','oscar.pinto88@example.com','+57-3001111198','2025-04-04 09:35:00'),(89,'Marcela Molina','marcela.molina89@example.com','+57-3001111199','2025-04-05 11:50:00'),(90,'Jorge Sierra','jorge.sierra90@example.com','+57-3001111200','2025-04-06 17:20:00'),(91,'Diana Reyes','diana.reyes91@example.com','+57-3001111201','2025-04-07 13:15:00'),(92,'Santiago Gaitán','santiago.gaitan92@example.com','+57-3001111202','2025-04-08 15:40:00'),(93,'Paola Méndez','paola.mendez93@example.com','+57-3001111203','2025-04-09 18:50:00'),(94,'Alfonso Navarro','alfonso.navarro94@example.com','+57-3001111204','2025-04-10 09:25:00'),(95,'Daniel Suárez','daniel.suarez95@example.com','+57-3001111205','2025-04-11 19:15:00'),(96,'Maritza Ortiz','maritza.ortiz96@example.com','+57-3001111206','2025-04-12 11:20:00'),(97,'Camilo Rincón','camilo.rincon97@example.com','+57-3001111207','2025-04-13 14:35:00'),(98,'Florencia Roldán','florencia.roldan98@example.com','+57-3001111208','2025-04-14 16:10:00'),(99,'Antonio Mejía','antonio.mejia99@example.com','+57-3001111209','2025-04-15 12:50:00'),(100,'Lorena','lorena100@example.com','3501243699','2025-04-17 13:30:00');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_customers_audit` AFTER INSERT ON `customers` FOR EACH ROW BEGIN
  SET @from_customers_trigger = 1;

  INSERT INTO customers_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'customers',
    'INSERT',
    NEW.id,
    NULL,
    JSON_OBJECT(
      'id', NEW.id,
      'full_name', NEW.full_name,
      'email', NEW.email,
      'phone', NEW.phone,
      'created_at', NEW.created_at
    )
  );

  SET @from_customers_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_customers_audit` AFTER UPDATE ON `customers` FOR EACH ROW BEGIN
  SET @from_customers_trigger = 1;

  INSERT INTO customers_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'customers',
    'UPDATE',
    NEW.id,
    JSON_OBJECT(
      'id', OLD.id,
      'full_name', OLD.full_name,
      'email', OLD.email,
      'phone', OLD.phone,
      'created_at', OLD.created_at
    ),
    JSON_OBJECT(
      'id', NEW.id,
      'full_name', NEW.full_name,
      'email', NEW.email,
      'phone', NEW.phone,
      'created_at', NEW.created_at
    )
  );

  SET @from_customers_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_customers_audit` AFTER DELETE ON `customers` FOR EACH ROW BEGIN
  SET @from_customers_trigger = 1;

  INSERT INTO customers_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'customers',
    'DELETE',
    OLD.id,
    JSON_OBJECT(
      'id', OLD.id,
      'full_name', OLD.full_name,
      'email', OLD.email,
      'phone', OLD.phone,
      'created_at', OLD.created_at
    ),
    NULL
  );

  SET @from_customers_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `customers_audit`
--

DROP TABLE IF EXISTS `customers_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers_audit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'customers',
  `action_type` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  `changed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers_audit`
--

LOCK TABLES `customers_audit` WRITE;
/*!40000 ALTER TABLE `customers_audit` DISABLE KEYS */;
INSERT INTO `customers_audit` VALUES (1,'customers','UPDATE',100,'{\"id\": 100, \"email\": \"clara.romero100@example.com\", \"phone\": \"+57-3001111210\", \"full_name\": \"Clara Romero\", \"created_at\": \"2025-04-16 13:30:00.000000\"}','{\"id\": 100, \"email\": \"lorena100@example.com\", \"phone\": \"3501243699\", \"full_name\": \"Lorena\", \"created_at\": \"2025-04-17 13:30:00.000000\"}','2025-10-11 03:12:46');
/*!40000 ALTER TABLE `customers_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_customers_audit_guard_insert` BEFORE INSERT ON `customers_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_customers_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en customers_audit solo permitido desde triggers de customers.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_customers_audit_block_update` BEFORE UPDATE ON `customers_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'customers_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_customers_audit_block_delete` BEFORE DELETE ON `customers_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'customers_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `venue_id` int DEFAULT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `event_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  KEY `venue_id` (`venue_id`),
  CONSTRAINT `events_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `events_ibfk_2` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=316 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (216,1,1,'Rock Festival','Gran festival de rock con bandas nacionales.','2025-02-15'),(217,2,2,'Obra de Teatro Clásica','Presentación de una obra clásica en el teatro.','2025-03-10'),(218,3,3,'Conferencia de Tecnología','Evento de innovación y startups.','2025-04-05'),(219,4,4,'Ballet Nacional','Espectáculo de danza clásica.','2025-04-22'),(220,5,5,'Concierto de Jazz','Músicos internacionales de jazz.','2025-05-03'),(221,6,6,'Feria del Libro','Exposición literaria con autores invitados.','2025-05-12'),(222,7,7,'Partido de Baloncesto','Encuentro entre equipos regionales.','2025-06-01'),(223,8,8,'Cine al Aire Libre','Proyección de películas clásicas.','2025-06-18'),(224,9,9,'Festival Gastronómico','Degustaciones y shows en vivo.','2025-07-07'),(225,10,10,'Conferencia de Medicina','Avances en la salud y la ciencia.','2025-07-20'),(226,11,11,'Exposición Fotográfica','Galería con artistas emergentes.','2025-08-02'),(227,12,12,'Concierto Sinfónico','Orquesta interpretando clásicos.','2025-08-15'),(228,13,13,'Evento de Stand Up Comedy','Noche de risas con comediantes.','2025-08-28'),(229,14,14,'Competencia de Baile','Parejas de diferentes regiones.','2025-09-05'),(230,15,15,'Festival de Salsa','Orquestas internacionales invitadas.','2025-09-18'),(231,16,16,'Conferencia de Historia','Expertos en historia mundial.','2025-10-01'),(232,17,17,'Exposición de Arte Moderno','Colecciones de arte contemporáneo.','2025-10-14'),(233,18,18,'Partido de Fútbol','Clásico regional en estadio local.','2025-10-25'),(234,19,19,'Festival de Cine','Cineastas presentan cortometrajes.','2025-11-03'),(235,20,20,'Concierto de Reguetón','Artistas urbanos en vivo.','2025-11-15'),(236,21,21,'Ópera Internacional','Presentación de ópera en vivo.','2025-11-28'),(237,22,22,'Festival de Folclor','Danzas típicas y música tradicional.','2025-12-10'),(238,23,23,'Conferencia de Negocios','Foro empresarial y networking.','2025-12-18'),(239,24,24,'Noche de Poesía','Lectura de poesía contemporánea.','2026-01-08'),(240,25,25,'Competencia de Esports','Torneo de videojuegos.','2026-01-21'),(241,26,26,'Evento de Magia','Show de ilusionismo.','2026-02-05'),(242,27,27,'Festival de Tango','Parejas de baile internacionales.','2026-02-20'),(243,28,28,'Concierto de Pop','Cantantes juveniles en vivo.','2026-03-03'),(244,29,29,'Evento de Ciencia','Talleres y charlas científicas.','2026-03-15'),(245,30,30,'Festival de Rock','Bandas de rock alternativo.','2026-03-29'),(246,31,31,'Conferencia de Inteligencia Artificial','Últimos avances en IA.','2026-04-10'),(247,32,32,'Competencia de Natación','Jóvenes talentos del deporte.','2026-04-22'),(248,33,33,'Feria de Artesanías','Exposición de productos artesanales.','2026-05-04'),(249,34,34,'Concierto de Música Clásica','Piezas de Mozart y Beethoven.','2026-05-18'),(250,35,35,'Noche de Salsa','Ritmos latinos en vivo.','2026-06-01'),(251,36,36,'Festival de Innovación','Emprendimientos tecnológicos.','2026-06-14'),(252,37,37,'Partido de Voleibol','Competencia nacional femenina.','2026-06-28'),(253,38,38,'Maratón Anual','Competencia de atletismo.','2026-07-05'),(254,39,39,'Exposición de Ciencia Espacial','Exploración y descubrimientos.','2026-07-19'),(255,40,40,'Concierto de Metal','Bandas locales e internacionales.','2026-08-01'),(256,41,41,'Festival de Comida Callejera','Platos típicos y música.','2026-08-14'),(257,42,42,'Obra de Teatro Contemporáneo','Nuevas propuestas escénicas.','2026-08-28'),(258,43,43,'Competencia de Ajedrez','Jugadores profesionales.','2026-09-11'),(259,44,44,'Festival de Danzas Urbanas','Breakdance, hip hop y más.','2026-09-25'),(260,45,45,'Conferencia de Astronomía','Nuevos hallazgos del universo.','2026-10-09'),(261,46,46,'Exposición de Pintura','Artistas plásticos reconocidos.','2026-10-23'),(262,47,47,'Festival de Música Indie','Bandas emergentes.','2026-11-06'),(263,48,48,'Noche de Jazz','Improvisaciones en vivo.','2026-11-20'),(264,49,49,'Evento de Robótica','Competencias de robots autónomos.','2026-12-04'),(265,50,50,'Partido de Tenis','Exhibición de jugadores internacionales.','2026-12-18'),(266,51,51,'Festival Navideño','Conciertos y feria de Navidad.','2025-12-24'),(267,52,52,'Conferencia de Psicología','Charlas sobre salud mental.','2026-01-12'),(268,53,53,'Feria Universitaria','Opciones académicas internacionales.','2026-01-26'),(269,54,54,'Concierto de Música Urbana','Artistas invitados de rap y trap.','2026-02-09'),(270,55,55,'Competencia de Skateboarding','Exhibición de deportes extremos.','2026-02-23'),(271,56,56,'Obra de Teatro Infantil','Presentación para niños.','2026-03-08'),(272,57,57,'Conferencia de Educación','Nuevos métodos pedagógicos.','2026-03-22'),(273,58,58,'Festival del Café','Exposición de productores de café.','2026-04-05'),(274,59,59,'Evento de Fotografía Digital','Talleres y concursos.','2026-04-19'),(275,60,60,'Concierto de Música Electrónica','DJ internacionales.','2026-05-03'),(276,61,61,'Exposición de Autos Clásicos','Colección de autos antiguos.','2026-05-17'),(277,62,62,'Competencia de Ciclismo','Ruta nacional de ciclismo.','2026-05-31'),(278,63,63,'Feria de Tecnología','Empresas presentan innovaciones.','2026-06-14'),(279,64,64,'Conferencia de Finanzas','Tendencias en economía global.','2026-06-28'),(280,65,65,'Festival de Música Country','Bandas country en vivo.','2026-07-12'),(281,66,66,'Evento de Pintura en Vivo','Artistas crean frente al público.','2026-07-26'),(282,67,67,'Partido de Rugby','Competencia internacional.','2026-08-09'),(283,68,68,'Conferencia de Derecho','Foro de juristas internacionales.','2026-08-23'),(284,69,69,'Festival de Música Electrónica','Edición especial de verano.','2026-09-06'),(285,70,70,'Concurso de Gastronomía','Chefs presentan creaciones.','2026-09-20'),(286,71,71,'Festival Internacional de Danza','Compilado de coreografías.','2026-10-04'),(287,72,72,'Concierto de Baladas','Cantantes románticos en vivo.','2026-10-18'),(288,73,73,'Competencia de Surf','Evento en playa reconocida.','2026-11-01'),(289,74,74,'Conferencia de Energía','Avances en energías renovables.','2026-11-15'),(290,75,75,'Festival de Rock Progresivo','Bandas de trayectoria internacional.','2026-11-29'),(291,76,76,'Evento de Literatura Infantil','Cuentacuentos y talleres.','2026-12-13'),(292,77,77,'Partido de Hockey','Competencia nacional.','2026-12-27'),(293,78,78,'Concierto de Góspel','Coro internacional en vivo.','2026-01-09'),(294,79,79,'Competencia de Karate','Torneo internacional de artes marciales.','2026-01-23'),(295,80,80,'Exposición de Realidad Virtual','Demostraciones de VR.','2026-02-06'),(296,81,81,'Festival de Música Tropical','Ritmos del Caribe.','2026-02-20'),(297,82,82,'Evento de Innovación Educativa','Charlas sobre futuro educativo.','2026-03-06'),(298,83,83,'Conferencia de Marketing','Estrategias digitales actuales.','2026-03-20'),(299,84,84,'Competencia de Patinaje','Niños y jóvenes participan.','2026-04-03'),(300,85,85,'Festival de Jazz Fusión','Estilos modernos y clásicos.','2026-04-17'),(301,86,86,'Concierto de Indie Rock','Bandas alternativas.','2026-05-01'),(302,87,87,'Feria de Innovación Agrícola','Tecnología en el campo.','2026-05-15'),(303,88,88,'Partido de Boxeo','Título nacional en disputa.','2026-05-29'),(304,89,89,'Conferencia de Medio Ambiente','Foro sobre sostenibilidad.','2026-06-12'),(305,90,90,'Noche de Flamenco','Danza y música española.','2026-06-26'),(306,91,91,'Festival de Música Clásica','Orquestas invitadas.','2026-07-10'),(307,92,92,'Conferencia de Salud Pública','Prevención y cuidado comunitario.','2026-07-24'),(308,93,93,'Competencia de Atletismo','Categorías juveniles e infantiles.','2026-08-07'),(309,94,94,'Obra de Teatro Musical','Presentación con música en vivo.','2026-08-21'),(310,95,95,'Festival de Música Alternativa','Bandas de indie y pop alternativo.','2026-09-04'),(311,96,96,'Evento de Arquitectura','Tendencias de diseño moderno.','2026-09-18'),(312,97,97,'Concierto de Rap','Artistas emergentes de hip hop.','2026-10-02'),(313,98,98,'Competencia de Gimnasia','Atletas internacionales.','2026-10-16'),(314,99,99,'Festival de Música Latina','Sonidos de Latinoamérica.','2026-10-30'),(315,100,1,'Conferencia de Ingeniería','Proyectos de infraestructura.','2026-11-13');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `functions`
--

DROP TABLE IF EXISTS `functions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `functions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `function_date` datetime NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `functions_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `functions`
--

LOCK TABLES `functions` WRITE;
/*!40000 ALTER TABLE `functions` DISABLE KEYS */;
INSERT INTO `functions` VALUES (1,216,'Ceremonia de Apertura','2025-02-15 10:00:00','Inicio oficial del evento con presentaciones.'),(2,217,'Conferencia Magistral','2025-03-10 09:00:00','Charla principal de apertura.'),(3,218,'Competencia de Baile','2025-04-05 14:00:00','Participación de grupos locales.'),(4,219,'Mesa Redonda de Tecnología','2025-04-22 11:00:00','Expertos discuten sobre IA.'),(5,220,'Partido de Exhibición','2025-05-03 17:00:00','Encuentro amistoso entre equipos.'),(6,221,'Presentación Musical','2025-05-12 19:30:00','Banda local invitada.'),(7,222,'Feria Gastronómica','2025-06-01 12:00:00','Exposición de comida regional.'),(8,223,'Competencia de Natación','2025-06-18 09:00:00','Clasificatoria nacional.'),(9,224,'Exposición de Pintura','2025-07-07 10:00:00','Galería de artistas jóvenes.'),(10,225,'Concierto Principal','2025-07-20 20:00:00','Artista internacional invitado.'),(11,226,'Charla Motivacional','2025-08-02 15:00:00','Líder empresarial invitado.'),(12,227,'Proyección de Película','2025-08-15 18:00:00','Cine al aire libre.'),(13,228,'Competencia de Atletismo','2025-08-28 09:00:00','Categoría 100m planos.'),(14,229,'Sesión de Networking','2025-09-05 16:00:00','Conexión entre emprendedores.'),(15,230,'Festival Infantil','2025-09-18 13:00:00','Juegos y actividades para niños.'),(16,231,'Charla de Innovación','2025-10-01 11:00:00','Presentación de startups.'),(17,232,'Competencia de Robótica','2025-10-14 14:00:00','Exhibición de proyectos escolares.'),(18,233,'Torneo de Ajedrez','2025-10-25 09:30:00','Categorías infantil y juvenil.'),(19,234,'Desfile de Moda','2025-11-03 18:00:00','Nuevas colecciones de diseñadores.'),(20,235,'Obra de Teatro','2025-11-15 19:00:00','Presentación de compañía local.'),(21,236,'Charla de Historia','2025-11-28 10:00:00','Conferencia sobre patrimonio cultural.'),(22,237,'Partido de Fútbol','2025-12-10 16:00:00','Encuentro de semifinales.'),(23,238,'Festival de Danza Folclórica','2025-12-18 15:00:00','Presentaciones regionales.'),(24,239,'Presentación de Stand-up','2026-01-08 20:00:00','Comediante invitado.'),(25,240,'Competencia de Canto','2026-01-21 14:00:00','Voces jóvenes en concurso.'),(26,241,'Exposición Fotográfica','2026-02-05 09:00:00','Muestra de fotógrafos emergentes.'),(27,242,'Panel de Expertos','2026-02-20 10:00:00','Discusión sobre energía renovable.'),(28,243,'Clase de Cocina en Vivo','2026-03-03 12:00:00','Chef invitado prepara recetas.'),(29,244,'Maratón de Ciudad','2026-03-15 07:00:00','Carrera 10K.'),(30,245,'Concierto de Rock','2026-03-29 21:00:00','Bandas nacionales.'),(31,246,'Competencia de Breakdance','2026-04-10 16:00:00','Bailarines urbanos.'),(32,247,'Charla de Liderazgo','2026-04-22 11:00:00','Ejecutivo reconocido.'),(33,248,'Presentación de Cortometrajes','2026-05-04 14:00:00','Estudiantes universitarios.'),(34,249,'Exhibición de Arte Digital','2026-05-18 09:00:00','Artistas contemporáneos.'),(35,250,'Competencia de Ciclismo','2026-06-01 08:00:00','Categoría juvenil.'),(36,251,'Charla sobre Salud','2026-06-14 15:00:00','Prevención de enfermedades.'),(37,252,'Festival de Jazz','2026-06-28 19:00:00','Conciertos al aire libre.'),(38,253,'Torneo de Tenis','2026-07-05 17:00:00','Final masculina.'),(39,254,'Competencia de K-pop','2026-07-19 16:00:00','Grupos de baile coreano.'),(40,255,'Obra Infantil','2026-08-01 11:00:00','Teatro para toda la familia.'),(41,256,'Conferencia de Finanzas','2026-08-14 09:00:00','Mercados emergentes.'),(42,257,'Feria de Ciencia','2026-08-28 10:00:00','Proyectos escolares.'),(43,258,'Competencia de Gimnasia','2026-09-11 13:00:00','Ejercicios de piso.'),(44,259,'Exposición de Autos Clásicos','2026-09-25 10:00:00','Vehículos antiguos.'),(45,260,'Competencia de Skate','2026-10-09 15:00:00','Ronda de semifinales.'),(46,261,'Charla de Psicología','2026-10-23 11:00:00','Bienestar emocional.'),(47,262,'Festival de Poesía','2026-11-06 16:00:00','Lecturas de autores.'),(48,263,'Maratón de Series','2026-11-20 19:00:00','Proyección de capítulos.'),(49,264,'Charla de Arquitectura','2026-12-04 10:00:00','Tendencias modernas.'),(50,265,'Competencia de Voleibol','2026-12-18 17:00:00','Final femenina.'),(51,266,'Presentación Coral','2025-12-24 18:00:00','Coro infantil invitado.'),(52,267,'Exposición Tecnológica','2026-01-12 09:00:00','Nuevos dispositivos.'),(53,268,'Competencia de Piano','2026-01-26 14:00:00','Jóvenes talentos.'),(54,269,'Conferencia de Derechos Humanos','2026-02-09 09:00:00','Invitados internacionales.'),(55,270,'Festival de Tango','2026-02-23 20:00:00','Parejas de baile.'),(56,271,'Competencia de Robótica Escolar','2026-03-08 13:00:00','Alumnos de secundaria.'),(57,272,'Charla de Emprendimiento','2026-03-22 10:00:00','Casos de éxito locales.'),(58,273,'Competencia de Natación Infantil','2026-04-05 09:00:00','Categorías menores.'),(59,274,'Exposición de Diseño Gráfico','2026-04-19 09:00:00','Estudiantes universitarios.'),(60,275,'Concierto Sinfónico','2026-05-03 19:00:00','Orquesta regional.'),(61,276,'Torneo de Baloncesto','2026-05-17 18:00:00','Final nacional.'),(62,277,'Charla sobre Inteligencia Artificial','2026-05-31 09:30:00','Futuro de la tecnología.'),(63,278,'Festival de Comida Vegana','2026-06-14 12:00:00','Recetas y degustaciones.'),(64,279,'Competencia de Canto Escolar','2026-06-28 14:00:00','Niños de primaria.'),(65,280,'Obra Clásica','2026-07-12 19:00:00','Teatro tradicional.'),(66,281,'Charla de Astronomía','2026-07-26 10:00:00','Exploración espacial.'),(67,282,'Exposición de Moda Juvenil','2026-08-09 15:00:00','Diseñadores emergentes.'),(68,283,'Competencia de Esgrima','2026-08-23 13:00:00','Torneo regional.'),(69,284,'Festival de Humor','2026-09-06 20:00:00','Monólogos cómicos.'),(70,285,'Concierto de Pop','2026-09-20 21:00:00','Artista nacional.'),(71,286,'Charla sobre Medio Ambiente','2026-10-04 09:00:00','Sostenibilidad y reciclaje.'),(72,287,'Competencia de Baile Juvenil','2026-10-18 14:00:00','Parejas de secundaria.'),(73,288,'Feria Universitaria','2026-11-01 10:00:00','Oferta académica.'),(74,289,'Competencia de Maratón','2026-11-15 06:00:00','42K internacional.'),(75,290,'Conferencia de Economía','2026-11-29 11:00:00','Mercados internacionales.'),(76,291,'Concierto de Salsa','2026-12-13 20:00:00','Bandas locales.'),(77,292,'Competencia de Dibujo','2026-12-27 13:00:00','Niños y jóvenes.'),(78,293,'Charla de Medicina','2026-01-09 09:00:00','Nuevos tratamientos.'),(79,294,'Festival Gastronómico','2026-01-23 12:00:00','Comida internacional.'),(80,295,'Concierto de Reggaetón','2026-02-06 21:00:00','Artista internacional.'),(81,296,'Competencia de Debate','2026-02-20 15:00:00','Estudiantes universitarios.'),(82,297,'Charla de Ciencias Políticas','2026-03-06 10:00:00','Democracia moderna.'),(83,298,'Competencia de Cómics','2026-03-20 14:00:00','Creadores independientes.'),(84,299,'Festival de Ballet','2026-04-03 19:00:00','Compañías nacionales.'),(85,300,'Charla sobre Educación','2026-04-17 09:30:00','Innovación educativa.'),(86,301,'Competencia de Robótica Avanzada','2026-05-01 13:00:00','Nivel universitario.'),(87,302,'Exposición de Fotografía Urbana','2026-05-15 09:00:00','Arte en la ciudad.'),(88,303,'Festival de Rock Alternativo','2026-05-29 20:00:00','Bandas emergentes.'),(89,304,'Charla sobre Derecho','2026-06-12 11:00:00','Leyes contemporáneas.'),(90,305,'Concurso de Pintura','2026-06-26 14:00:00','Artistas jóvenes.'),(91,306,'Feria de Empleo','2026-07-10 10:00:00','Empresas reclutando.'),(92,307,'Competencia de Danza Moderna','2026-07-24 15:00:00','Estilos contemporáneos.'),(93,308,'Festival de Teatro','2026-08-07 19:00:00','Obras clásicas y modernas.'),(94,309,'Charla sobre Robótica','2026-08-21 09:30:00','Avances actuales.'),(95,310,'Exposición de Escultura','2026-09-04 10:00:00','Artistas nacionales.'),(96,311,'Concierto de Música Indie','2026-09-18 20:00:00','Bandas emergentes.'),(97,312,'Charla de Antropología','2026-10-02 11:00:00','Cultura y sociedad.'),(98,313,'Festival de Música Electrónica','2026-10-16 22:00:00','DJ invitados.'),(99,314,'Competencia de Matemáticas','2026-10-30 09:00:00','Estudiantes universitarios.'),(100,315,'Ceremonia de Clausura','2026-11-13 18:00:00','Evento de cierre con premiaciones.');
/*!40000 ALTER TABLE `functions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_id` (`ticket_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,101,50.00,'2025-01-05 00:00:00','completed'),(2,102,65.00,'2025-01-06 00:00:00','completed'),(3,103,25.60,'2025-01-07 00:00:00','completed'),(4,104,56.25,'2025-01-08 00:00:00','pending'),(5,105,55.00,'2025-01-09 00:00:00','completed'),(6,106,90.00,'2025-01-10 00:00:00','completed'),(7,107,35.00,'2025-01-11 00:00:00','completed'),(8,108,60.00,'2025-01-12 00:00:00','refunded'),(9,109,80.00,'2025-01-13 00:00:00','completed'),(10,110,45.00,'2025-01-14 00:00:00','completed'),(11,111,100.00,'2025-01-15 00:00:00','completed'),(12,112,70.00,'2025-01-16 00:00:00','pending'),(13,113,85.00,'2025-01-17 00:00:00','completed'),(14,114,95.00,'2025-01-18 00:00:00','completed'),(15,115,30.00,'2025-01-19 00:00:00','completed'),(16,116,65.00,'2025-01-20 00:00:00','completed'),(17,117,40.00,'2025-01-21 00:00:00','refunded'),(18,118,75.00,'2025-01-22 00:00:00','completed'),(19,119,55.00,'2025-01-23 00:00:00','completed'),(20,120,52.20,'2025-01-24 00:00:00','completed'),(21,121,60.00,'2025-01-25 00:00:00','pending'),(22,122,85.00,'2025-01-26 00:00:00','completed'),(23,123,50.00,'2025-01-27 00:00:00','completed'),(24,124,100.00,'2025-01-28 00:00:00','completed'),(25,125,45.00,'2025-01-29 00:00:00','completed'),(26,126,70.00,'2025-01-30 00:00:00','completed'),(27,127,95.00,'2025-01-31 00:00:00','completed'),(28,128,35.00,'2025-02-01 00:00:00','completed'),(29,129,80.00,'2025-02-02 00:00:00','pending'),(30,130,65.00,'2025-02-03 00:00:00','completed'),(31,131,55.00,'2025-02-04 00:00:00','completed'),(32,132,75.00,'2025-02-05 00:00:00','completed'),(33,133,40.00,'2025-02-06 00:00:00','completed'),(34,134,90.00,'2025-02-07 00:00:00','completed'),(35,135,100.00,'2025-02-08 00:00:00','completed'),(36,136,70.00,'2025-02-09 00:00:00','completed'),(37,137,60.00,'2025-02-10 00:00:00','refunded'),(38,138,85.00,'2025-02-11 00:00:00','completed'),(39,139,95.00,'2025-02-12 00:00:00','completed'),(40,140,50.00,'2025-02-13 00:00:00','completed'),(41,141,65.00,'2025-02-14 00:00:00','completed'),(42,142,75.00,'2025-02-15 00:00:00','completed'),(43,143,30.00,'2025-02-16 00:00:00','completed'),(44,144,55.00,'2025-02-17 00:00:00','pending'),(45,145,45.00,'2025-02-18 00:00:00','completed'),(46,146,100.00,'2025-02-19 00:00:00','completed'),(47,147,60.00,'2025-02-20 00:00:00','completed'),(48,148,80.00,'2025-02-21 00:00:00','completed'),(49,149,90.00,'2025-02-22 00:00:00','completed'),(50,150,85.00,'2025-02-23 00:00:00','completed'),(51,151,40.00,'2025-02-24 00:00:00','completed'),(52,152,95.00,'2025-02-25 00:00:00','completed'),(53,153,50.00,'2025-02-26 00:00:00','completed'),(54,154,65.00,'2025-02-27 00:00:00','completed'),(55,155,70.00,'2025-02-28 00:00:00','completed'),(56,156,100.00,'2025-03-01 00:00:00','completed'),(57,157,35.00,'2025-03-02 00:00:00','refunded'),(58,158,80.00,'2025-03-03 00:00:00','completed'),(59,159,60.00,'2025-03-04 00:00:00','completed'),(60,160,75.00,'2025-03-05 00:00:00','completed'),(61,161,55.00,'2025-03-06 00:00:00','completed'),(62,162,90.00,'2025-03-07 00:00:00','completed'),(63,163,85.00,'2025-03-08 00:00:00','completed'),(64,164,70.00,'2025-03-09 00:00:00','pending'),(65,165,95.00,'2025-03-10 00:00:00','completed'),(66,166,45.00,'2025-03-11 00:00:00','completed'),(67,167,65.00,'2025-03-12 00:00:00','completed'),(68,168,100.00,'2025-03-13 00:00:00','completed'),(69,169,60.00,'2025-03-14 00:00:00','completed'),(70,170,50.00,'2025-03-15 00:00:00','completed'),(71,171,90.00,'2025-03-16 00:00:00','completed'),(72,172,80.00,'2025-03-17 00:00:00','completed'),(73,173,40.00,'2025-03-18 00:00:00','completed'),(74,174,55.00,'2025-03-19 00:00:00','completed'),(75,175,85.00,'2025-03-20 00:00:00','completed'),(76,176,95.00,'2025-03-21 00:00:00','completed'),(77,177,35.00,'2025-03-22 00:00:00','completed'),(78,178,75.00,'2025-03-23 00:00:00','completed'),(79,179,65.00,'2025-03-24 00:00:00','completed'),(80,180,100.00,'2025-03-25 00:00:00','completed'),(81,181,60.00,'2025-03-26 00:00:00','pending'),(82,182,70.00,'2025-03-27 00:00:00','completed'),(83,183,85.00,'2025-03-28 00:00:00','completed'),(84,184,50.00,'2025-03-29 00:00:00','completed'),(85,185,45.00,'2025-03-30 00:00:00','completed'),(86,186,95.00,'2025-03-31 00:00:00','completed'),(87,187,90.00,'2025-04-01 00:00:00','completed'),(88,188,55.00,'2025-04-02 00:00:00','completed'),(89,189,75.00,'2025-04-03 00:00:00','completed'),(90,190,100.00,'2025-04-04 00:00:00','completed'),(91,191,40.00,'2025-04-05 00:00:00','refunded'),(92,192,80.00,'2025-04-06 00:00:00','completed'),(93,193,65.00,'2025-04-07 00:00:00','completed'),(94,194,70.00,'2025-04-08 00:00:00','completed'),(95,195,85.00,'2025-04-09 00:00:00','completed'),(96,196,60.00,'2025-04-10 00:00:00','completed'),(97,197,95.00,'2025-04-11 00:00:00','completed'),(98,198,90.00,'2025-04-12 00:00:00','completed'),(99,199,55.00,'2025-04-13 00:00:00','pending'),(100,200,75.00,'2025-04-14 00:00:00','completed'),(101,201,50.00,'2025-10-10 12:43:25','paid'),(102,202,50.00,'2025-10-10 12:53:47','paid'),(103,203,50.00,'2025-10-10 14:30:27','paid');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_payments_audit` AFTER INSERT ON `payments` FOR EACH ROW BEGIN
  SET @from_payments_trigger = 1;

  INSERT INTO payments_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'payments',
    'INSERT',
    NEW.id,
    NULL,
    JSON_OBJECT(
      'id', NEW.id,
      'ticket_id', NEW.ticket_id,
      'amount', NEW.amount,
      'payment_date', NEW.payment_date,
      'status', NEW.status
    )
  );

  SET @from_payments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_payments_audit` AFTER UPDATE ON `payments` FOR EACH ROW BEGIN
  SET @from_payments_trigger = 1;

  INSERT INTO payments_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'payments',
    'UPDATE',
    NEW.id,
    JSON_OBJECT(
      'id', OLD.id,
      'ticket_id', OLD.ticket_id,
      'amount', OLD.amount,
      'payment_date', OLD.payment_date,
      'status', OLD.status
    ),
    JSON_OBJECT(
      'id', NEW.id,
      'ticket_id', NEW.ticket_id,
      'amount', NEW.amount,
      'payment_date', NEW.payment_date,
      'status', NEW.status
    )
  );

  SET @from_payments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_payments_audit` AFTER DELETE ON `payments` FOR EACH ROW BEGIN
  SET @from_payments_trigger = 1;

  INSERT INTO payments_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'payments',
    'DELETE',
    OLD.id,
    JSON_OBJECT(
      'id', OLD.id,
      'ticket_id', OLD.ticket_id,
      'amount', OLD.amount,
      'payment_date', OLD.payment_date,
      'status', OLD.status
    ),
    NULL
  );

  SET @from_payments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payments_audit`
--

DROP TABLE IF EXISTS `payments_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_audit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'payments',
  `action_type` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  `changed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments_audit`
--

LOCK TABLES `payments_audit` WRITE;
/*!40000 ALTER TABLE `payments_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_payments_audit_guard_insert` BEFORE INSERT ON `payments_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_payments_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en payments_audit solo permitido desde triggers de payments.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_payments_audit_block_update` BEFORE UPDATE ON `payments_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'payments_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_payments_audit_block_delete` BEFORE DELETE ON `payments_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'payments_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` decimal(5,2) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (1,'Promo 1',10.00,'2025-01-01','2025-01-15'),(2,'Promo 2',15.00,'2025-01-16','2025-01-31'),(3,'Promo 3',20.00,'2025-02-01','2025-02-14'),(4,'Promo 4',25.00,'2025-02-15','2025-02-28'),(5,'Promo 5',30.00,'2025-03-01','2025-03-15'),(6,'Promo 6',12.00,'2025-03-16','2025-03-31'),(7,'Promo 7',18.00,'2025-04-01','2025-04-15'),(8,'Promo 8',22.00,'2025-04-16','2025-04-30'),(9,'Promo 9',28.00,'2025-05-01','2025-05-15'),(10,'Promo 10',35.00,'2025-05-16','2025-05-31'),(11,'Promo 11',40.00,'2025-06-01','2025-06-15'),(12,'Promo 12',15.00,'2025-06-16','2025-06-30'),(13,'Promo 13',27.00,'2025-07-01','2025-07-15'),(14,'Promo 14',33.00,'2025-07-16','2025-07-31'),(15,'Promo 15',45.00,'2025-08-01','2025-08-15'),(16,'Promo 16',50.00,'2025-08-16','2025-08-31'),(17,'Promo 17',19.00,'2025-09-01','2025-09-15'),(18,'Promo 18',23.00,'2025-09-16','2025-09-30'),(19,'Promo 19',37.00,'2025-10-01','2025-10-15'),(20,'Promo 20',42.00,'2025-10-16','2025-10-31'),(21,'Promo 21',14.00,'2025-11-01','2025-11-15'),(22,'Promo 22',29.00,'2025-11-16','2025-11-30'),(23,'Promo 23',31.00,'2025-12-01','2025-12-15'),(24,'Promo 24',47.00,'2025-12-16','2025-12-31'),(25,'Promo 25',11.00,'2025-01-01','2025-01-10'),(26,'Promo 26',16.00,'2025-01-11','2025-01-20'),(27,'Promo 27',21.00,'2025-01-21','2025-01-30'),(28,'Promo 28',26.00,'2025-02-01','2025-02-10'),(29,'Promo 29',32.00,'2025-02-11','2025-02-20'),(30,'Promo 30',38.00,'2025-02-21','2025-02-28'),(31,'Promo 31',43.00,'2025-03-01','2025-03-10'),(32,'Promo 32',48.00,'2025-03-11','2025-03-20'),(33,'Promo 33',13.00,'2025-03-21','2025-03-31'),(34,'Promo 34',17.00,'2025-04-01','2025-04-10'),(35,'Promo 35',24.00,'2025-04-11','2025-04-20'),(36,'Promo 36',36.00,'2025-04-21','2025-04-30'),(37,'Promo 37',41.00,'2025-05-01','2025-05-10'),(38,'Promo 38',46.00,'2025-05-11','2025-05-20'),(39,'Promo 39',20.00,'2025-05-21','2025-05-31'),(40,'Promo 40',30.00,'2025-06-01','2025-06-10'),(41,'Promo 41',34.00,'2025-06-11','2025-06-20'),(42,'Promo 42',39.00,'2025-06-21','2025-06-30'),(43,'Promo 43',44.00,'2025-07-01','2025-07-10'),(44,'Promo 44',49.00,'2025-07-11','2025-07-20'),(45,'Promo 45',15.00,'2025-07-21','2025-07-31'),(46,'Promo 46',25.00,'2025-08-01','2025-08-10'),(47,'Promo 47',28.00,'2025-08-11','2025-08-20'),(48,'Promo 48',33.00,'2025-08-21','2025-08-31'),(49,'Promo 49',37.00,'2025-09-01','2025-09-10'),(50,'Promo 50',50.00,'2025-09-11','2025-09-20'),(51,'Promo 51',10.00,'2025-09-21','2025-09-30'),(52,'Promo 52',18.00,'2025-10-01','2025-10-10'),(53,'Promo 53',22.00,'2025-10-11','2025-10-20'),(54,'Promo 54',27.00,'2025-10-21','2025-10-31'),(55,'Promo 55',35.00,'2025-11-01','2025-11-10'),(56,'Promo 56',40.00,'2025-11-11','2025-11-20'),(57,'Promo 57',12.00,'2025-11-21','2025-11-30'),(58,'Promo 58',19.00,'2025-12-01','2025-12-10'),(59,'Promo 59',26.00,'2025-12-11','2025-12-20'),(60,'Promo 60',45.00,'2025-12-21','2025-12-31'),(61,'Promo 61',14.00,'2025-01-01','2025-01-07'),(62,'Promo 62',23.00,'2025-01-08','2025-01-15'),(63,'Promo 63',29.00,'2025-01-16','2025-01-23'),(64,'Promo 64',38.00,'2025-01-24','2025-01-31'),(65,'Promo 65',42.00,'2025-02-01','2025-02-07'),(66,'Promo 66',47.00,'2025-02-08','2025-02-15'),(67,'Promo 67',11.00,'2025-02-16','2025-02-23'),(68,'Promo 68',17.00,'2025-02-24','2025-02-28'),(69,'Promo 69',21.00,'2025-03-01','2025-03-07'),(70,'Promo 70',28.00,'2025-03-08','2025-03-15'),(71,'Promo 71',32.00,'2025-03-16','2025-03-23'),(72,'Promo 72',39.00,'2025-03-24','2025-03-31'),(73,'Promo 73',44.00,'2025-04-01','2025-04-07'),(74,'Promo 74',49.00,'2025-04-08','2025-04-15'),(75,'Promo 75',13.00,'2025-04-16','2025-04-23'),(76,'Promo 76',20.00,'2025-04-24','2025-04-30'),(77,'Promo 77',25.00,'2025-05-01','2025-05-07'),(78,'Promo 78',30.00,'2025-05-08','2025-05-15'),(79,'Promo 79',36.00,'2025-05-16','2025-05-23'),(80,'Promo 80',41.00,'2025-05-24','2025-05-31'),(81,'Promo 81',48.00,'2025-06-01','2025-06-07'),(82,'Promo 82',15.00,'2025-06-08','2025-06-15'),(83,'Promo 83',27.00,'2025-06-16','2025-06-23'),(84,'Promo 84',34.00,'2025-06-24','2025-06-30'),(85,'Promo 85',40.00,'2025-07-01','2025-07-07'),(86,'Promo 86',46.00,'2025-07-08','2025-07-15'),(87,'Promo 87',19.00,'2025-07-16','2025-07-23'),(88,'Promo 88',24.00,'2025-07-24','2025-07-31'),(89,'Promo 89',31.00,'2025-08-01','2025-08-07'),(90,'Promo 90',37.00,'2025-08-08','2025-08-15'),(91,'Promo 91',43.00,'2025-08-16','2025-08-23'),(92,'Promo 92',50.00,'2025-08-24','2025-08-31'),(93,'Promo 93',16.00,'2025-09-01','2025-09-07'),(94,'Promo 94',22.00,'2025-09-08','2025-09-15'),(95,'Promo 95',28.00,'2025-09-16','2025-09-23'),(96,'Promo 96',35.00,'2025-09-24','2025-09-30'),(97,'Promo 97',41.00,'2025-10-01','2025-10-07'),(98,'Promo 98',47.00,'2025-10-08','2025-10-15'),(99,'Promo 99',12.00,'2025-10-16','2025-10-23'),(100,'Promo 100',26.00,'2025-10-24','2025-10-31');
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seats`
--

DROP TABLE IF EXISTS `seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `function_id` int NOT NULL,
  `seat_number` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'available',
  PRIMARY KEY (`id`),
  KEY `function_id` (`function_id`),
  CONSTRAINT `seats_ibfk_1` FOREIGN KEY (`function_id`) REFERENCES `functions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=301 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seats`
--

LOCK TABLES `seats` WRITE;
/*!40000 ALTER TABLE `seats` DISABLE KEYS */;
INSERT INTO `seats` VALUES (201,1,'A1','available'),(202,2,'A2','reserved'),(203,3,'A3','reserved'),(204,4,'A4','available'),(205,5,'A5','booked'),(206,6,'B1','reserved'),(207,7,'B2','reserved'),(208,8,'B3','available'),(209,9,'B4','booked'),(210,10,'B5','available'),(211,11,'C1','available'),(212,12,'C2','reserved'),(213,13,'C3','available'),(214,14,'C4','booked'),(215,15,'C5','available'),(216,16,'D1','available'),(217,17,'D2','reserved'),(218,18,'D3','available'),(219,19,'D4','booked'),(220,20,'D5','available'),(221,21,'E1','available'),(222,22,'E2','reserved'),(223,23,'E3','available'),(224,24,'E4','booked'),(225,25,'E5','available'),(226,26,'F1','available'),(227,27,'F2','reserved'),(228,28,'F3','available'),(229,29,'F4','booked'),(230,30,'F5','available'),(231,31,'G1','available'),(232,32,'G2','reserved'),(233,33,'G3','available'),(234,34,'G4','booked'),(235,35,'G5','available'),(236,36,'H1','available'),(237,37,'H2','reserved'),(238,38,'H3','available'),(239,39,'H4','booked'),(240,40,'H5','available'),(241,41,'I1','available'),(242,42,'I2','reserved'),(243,43,'I3','available'),(244,44,'I4','booked'),(245,45,'I5','available'),(246,46,'J1','available'),(247,47,'J2','reserved'),(248,48,'J3','available'),(249,49,'J4','booked'),(250,50,'J5','available'),(251,51,'K1','available'),(252,52,'K2','reserved'),(253,53,'K3','available'),(254,54,'K4','booked'),(255,55,'K5','available'),(256,56,'L1','available'),(257,57,'L2','reserved'),(258,58,'L3','available'),(259,59,'L4','booked'),(260,60,'L5','available'),(261,61,'M1','available'),(262,62,'M2','reserved'),(263,63,'M3','available'),(264,64,'M4','booked'),(265,65,'M5','available'),(266,66,'N1','available'),(267,67,'N2','reserved'),(268,68,'N3','available'),(269,69,'N4','booked'),(270,70,'N5','available'),(271,71,'O1','available'),(272,72,'O2','reserved'),(273,73,'O3','available'),(274,74,'O4','booked'),(275,75,'O5','available'),(276,76,'P1','available'),(277,77,'P2','reserved'),(278,78,'P3','available'),(279,79,'P4','booked'),(280,80,'P5','available'),(281,81,'Q1','available'),(282,82,'Q2','reserved'),(283,83,'Q3','available'),(284,84,'Q4','booked'),(285,85,'Q5','available'),(286,86,'R1','available'),(287,87,'R2','reserved'),(288,88,'R3','available'),(289,89,'R4','booked'),(290,90,'R5','available'),(291,91,'S1','available'),(292,92,'S2','reserved'),(293,93,'S3','available'),(294,94,'S4','booked'),(295,95,'S5','available'),(296,96,'T1','available'),(297,97,'T2','reserved'),(298,98,'T3','available'),(299,99,'T4','booked'),(300,100,'T5','available');
/*!40000 ALTER TABLE `seats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_promotions`
--

DROP TABLE IF EXISTS `ticket_promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_promotions` (
  `ticket_id` int NOT NULL,
  `promotion_id` int NOT NULL,
  PRIMARY KEY (`ticket_id`,`promotion_id`),
  KEY `promotion_id` (`promotion_id`),
  CONSTRAINT `ticket_promotions_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ticket_promotions_ibfk_2` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_promotions`
--

LOCK TABLES `ticket_promotions` WRITE;
/*!40000 ALTER TABLE `ticket_promotions` DISABLE KEYS */;
INSERT INTO `ticket_promotions` VALUES (101,1),(102,2),(103,3),(104,4),(105,5),(106,6),(107,7),(108,8),(109,9),(110,10),(111,11),(112,12),(113,13),(114,14),(115,15),(116,16),(117,17),(118,18),(119,19),(120,20),(121,21),(122,22),(123,23),(124,24),(125,25),(126,26),(127,27),(128,28),(129,29),(130,30),(131,31),(132,32),(133,33),(134,34),(135,35),(136,36),(137,37),(138,38),(139,39),(140,40),(141,41),(142,42),(143,43),(144,44),(145,45),(146,46),(147,47),(148,48),(149,49),(150,50),(151,51),(152,52),(153,53),(154,54),(155,55),(156,56),(157,57),(158,58),(159,59),(160,60),(161,61),(162,62),(163,63),(164,64),(165,65),(166,66),(167,67),(168,68),(169,69),(170,70),(171,71),(172,72),(173,73),(174,74),(175,75),(176,76),(177,77),(178,78),(179,79),(180,80),(181,81),(182,82),(183,83),(184,84),(185,85),(186,86),(187,87),(188,88),(189,89),(190,90),(191,91),(192,92),(193,93),(194,94),(195,95),(196,96),(197,97),(198,98),(199,99),(200,100);
/*!40000 ALTER TABLE `ticket_promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `function_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `seat_number` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `function_id` (`function_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`function_id`) REFERENCES `functions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES (101,1,1,45.00,'A1'),(102,2,2,60.00,'B3'),(103,3,3,55.00,'C5'),(104,4,4,70.00,'D7'),(105,5,5,35.00,'E10'),(106,6,6,80.00,'F12'),(107,7,7,42.00,'G2'),(108,8,8,65.00,'H4'),(109,9,9,75.00,'I6'),(110,10,10,50.00,'J8'),(111,11,11,90.00,'A9'),(112,12,12,38.00,'B11'),(113,13,13,100.00,'C13'),(114,14,14,47.00,'D15'),(115,15,15,62.00,'E17'),(116,16,16,58.00,'F19'),(117,17,17,85.00,'G20'),(118,18,18,33.00,'H2'),(119,19,19,110.00,'I5'),(120,20,20,77.00,'J7'),(121,21,21,49.00,'A10'),(122,22,22,66.00,'B12'),(123,23,23,88.00,'C14'),(124,24,24,72.00,'D16'),(125,25,25,53.00,'E18'),(126,26,26,44.00,'F3'),(127,27,27,59.00,'G6'),(128,28,28,93.00,'H9'),(129,29,29,64.00,'I11'),(130,30,30,78.00,'J13'),(131,31,31,55.00,'A15'),(132,32,32,68.00,'B17'),(133,33,33,84.00,'C19'),(134,34,34,46.00,'D2'),(135,35,35,73.00,'E4'),(136,36,36,95.00,'F6'),(137,37,37,40.00,'G8'),(138,38,38,82.00,'H10'),(139,39,39,60.00,'I12'),(140,40,40,76.00,'J14'),(141,41,41,52.00,'A16'),(142,42,42,89.00,'B18'),(143,43,43,67.00,'C20'),(144,44,44,54.00,'D3'),(145,45,45,92.00,'E5'),(146,46,46,63.00,'F7'),(147,47,47,74.00,'G9'),(148,48,48,48.00,'H11'),(149,49,49,99.00,'I13'),(150,50,50,56.00,'J15'),(151,51,51,83.00,'A17'),(152,52,52,37.00,'B19'),(153,53,53,69.00,'C1'),(154,54,54,79.00,'D4'),(155,55,55,51.00,'E6'),(156,56,56,87.00,'F8'),(157,57,57,61.00,'G10'),(158,58,58,43.00,'H12'),(159,59,59,96.00,'I14'),(160,60,60,71.00,'J16'),(161,61,61,41.00,'A18'),(162,62,62,57.00,'B20'),(163,63,63,81.00,'C2'),(164,64,64,36.00,'D5'),(165,65,65,94.00,'E7'),(166,66,66,62.00,'F9'),(167,67,67,47.00,'G11'),(168,68,68,85.00,'H13'),(169,69,69,39.00,'I15'),(170,70,70,75.00,'J17'),(171,71,71,50.00,'A19'),(172,72,72,86.00,'B1'),(173,73,73,65.00,'C3'),(174,74,74,91.00,'D6'),(175,75,75,42.00,'E8'),(176,76,76,77.00,'F10'),(177,77,77,55.00,'G12'),(178,78,78,98.00,'H14'),(179,79,79,68.00,'I16'),(180,80,80,34.00,'J18'),(181,81,81,82.00,'A20'),(182,82,82,59.00,'B2'),(183,83,83,100.00,'C4'),(184,84,84,66.00,'D7'),(185,85,85,88.00,'E9'),(186,86,86,35.00,'F11'),(187,87,87,73.00,'G13'),(188,88,88,97.00,'H15'),(189,89,89,48.00,'I17'),(190,90,90,70.00,'J19'),(191,91,91,63.00,'A2'),(192,92,92,90.00,'B4'),(193,93,93,41.00,'C6'),(194,94,94,76.00,'D8'),(195,95,95,54.00,'E10'),(196,96,96,83.00,'F12'),(197,97,97,45.00,'G14'),(198,98,98,72.00,'H16'),(199,99,99,38.00,'I18'),(200,100,100,60.00,'J20'),(201,2,1,50.00,'A2'),(202,6,1,50.00,'B1'),(203,3,1,50.00,'A3');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_tickets_audit` AFTER INSERT ON `tickets` FOR EACH ROW BEGIN
  SET @from_tickets_trigger = 1;

  INSERT INTO tickets_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'tickets',
    'INSERT',
    NEW.id,
    NULL,
    JSON_OBJECT(
      'id', NEW.id,
      'function_id', NEW.function_id,
      'customer_id', NEW.customer_id,
      'price', NEW.price,
      'seat_number', NEW.seat_number
    )
  );

  SET @from_tickets_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_tickets_audit` AFTER UPDATE ON `tickets` FOR EACH ROW BEGIN
  SET @from_tickets_trigger = 1;

  INSERT INTO tickets_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'tickets',
    'UPDATE',
    NEW.id,
    JSON_OBJECT(
      'id', OLD.id,
      'function_id', OLD.function_id,
      'customer_id', OLD.customer_id,
      'price', OLD.price,
      'seat_number', OLD.seat_number
    ),
    JSON_OBJECT(
      'id', NEW.id,
      'function_id', NEW.function_id,
      'customer_id', NEW.customer_id,
      'price', NEW.price,
      'seat_number', NEW.seat_number
    )
  );

  SET @from_tickets_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_tickets_audit` AFTER DELETE ON `tickets` FOR EACH ROW BEGIN
  SET @from_tickets_trigger = 1;

  INSERT INTO tickets_audit (table_name, action_type, record_id, before_data, after_data)
  VALUES (
    'tickets',
    'DELETE',
    OLD.id,
    JSON_OBJECT(
      'id', OLD.id,
      'function_id', OLD.function_id,
      'customer_id', OLD.customer_id,
      'price', OLD.price,
      'seat_number', OLD.seat_number
    ),
    NULL
  );

  SET @from_tickets_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tickets_audit`
--

DROP TABLE IF EXISTS `tickets_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets_audit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'tickets',
  `action_type` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  `changed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets_audit`
--

LOCK TABLES `tickets_audit` WRITE;
/*!40000 ALTER TABLE `tickets_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `tickets_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_tickets_audit_block_update` BEFORE UPDATE ON `tickets_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'tickets_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_tickets_audit_block_delete` BEFORE DELETE ON `tickets_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'tickets_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `venues`
--

DROP TABLE IF EXISTS `venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venues` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venues`
--

LOCK TABLES `venues` WRITE;
/*!40000 ALTER TABLE `venues` DISABLE KEYS */;
INSERT INTO `venues` VALUES (1,'Auditorio Central','Bogotá',500),(2,'Coliseo Mayor','Medellín',1200),(3,'Centro Cultural del Caribe','Barranquilla',800),(4,'Teatro Municipal','Cali',600),(5,'Estadio Metropolitano','Barranquilla',40000),(6,'Auditorio del Pacífico','Buenaventura',450),(7,'Coliseo Deportivo Norte','Cartagena',1500),(8,'Teatro Nacional','Bogotá',700),(9,'Estadio Atanasio Girardot','Medellín',42000),(10,'Centro de Convenciones del Valle','Cali',2500),(11,'Teatro Experimental','Manizales',350),(12,'Coliseo San Antonio','Pereira',1800),(13,'Centro Cultural Universitario','Tunja',550),(14,'Auditorio de la Costa','Santa Marta',900),(15,'Teatro Popular','Neiva',400),(16,'Estadio La Independencia','Tunja',20000),(17,'Centro de Eventos del Café','Armenia',1300),(18,'Coliseo Olímpico','Ibagué',2200),(19,'Auditorio Metropolitano','Villavicencio',750),(20,'Teatro Histórico','Popayán',380),(21,'Estadio Olímpico del Sol','Cúcuta',25000),(22,'Coliseo Central','Montería',1600),(23,'Centro Cultural Andino','Pasto',600),(24,'Teatro Moderno','Valledupar',500),(25,'Auditorio de Innovación','Medellín',400),(26,'Estadio El Campín','Bogotá',36000),(27,'Centro de Eventos Caribe','Cartagena',3000),(28,'Teatro Colón','Bogotá',900),(29,'Coliseo Universitario','Palmira',1100),(30,'Centro Cultural del Llano','Villavicencio',700),(31,'Teatro del Río','Barrancabermeja',350),(32,'Estadio Departamental','Popayán',18000),(33,'Coliseo Arena Norte','Sincelejo',1400),(34,'Auditorio de Artes','Medellín',500),(35,'Teatro La Aurora','Santa Marta',450),(36,'Centro de Eventos Nacional','Bogotá',5000),(37,'Coliseo Regional','Tunja',1700),(38,'Auditorio Académico','Cali',300),(39,'Teatro del Sol','Pereira',550),(40,'Estadio del Pueblo','Cali',33000),(41,'Coliseo El Dorado','Armenia',1200),(42,'Centro Cultural Bolivariano','Cartagena',650),(43,'Teatro Estelar','Manizales',420),(44,'Auditorio del Saber','Bogotá',280),(45,'Coliseo Internacional','Medellín',2400),(46,'Estadio de la Cordialidad','Santa Marta',17000),(47,'Centro de Eventos Global','Cali',2700),(48,'Teatro Los Andes','Tunja',320),(49,'Coliseo Popular','Valledupar',1000),(50,'Auditorio Sur','Pasto',450),(51,'Teatro de la Cultura','Neiva',370),(52,'Centro de Convenciones Andino','Bogotá',4800),(53,'Coliseo Capital','Villavicencio',2000),(54,'Auditorio del Lago','Guatapé',260),(55,'Teatro Colonial','Cartagena',410),(56,'Estadio Municipal','Yopal',15000),(57,'Coliseo Primavera','Leticia',800),(58,'Centro Cultural del Sur','Ipiales',430),(59,'Auditorio Los Libertadores','Ocaña',390),(60,'Teatro del Mar','San Andrés',480),(61,'Estadio Insular','San Andrés',12000),(62,'Coliseo Deportivo del Sol','Sincelejo',1300),(63,'Centro de Eventos Universitarios','Montería',900),(64,'Auditorio Norte','Cúcuta',340),(65,'Teatro Principal','Riohacha',460),(66,'Estadio Regional Caribe','Cartagena',28000),(67,'Coliseo Costa Azul','Barranquilla',1500),(68,'Auditorio Estudiantil','Medellín',200),(69,'Teatro Montaña','Manizales',330),(70,'Centro Cultural Histórico','Popayán',570),(71,'Coliseo Dorado','Bogotá',2100),(72,'Auditorio Eco','Cali',260),(73,'Teatro Plaza','Pereira',500),(74,'Estadio Llanero','Villavicencio',14000),(75,'Coliseo del Río','Neiva',900),(76,'Centro de Eventos Cafetero','Armenia',1200),(77,'Auditorio Futuro','Medellín',400),(78,'Teatro Aurora','Tunja',280),(79,'Coliseo Estudiantil','Cali',1000),(80,'Centro Cultural Llanero','Yopal',430),(81,'Auditorio San Pedro','Cartagena',600),(82,'Teatro Real','Bogotá',520),(83,'Estadio Primavera','Ibagué',19000),(84,'Coliseo Arena Caribe','Barranquilla',2000),(85,'Centro de Eventos del Norte','Santa Marta',800),(86,'Auditorio de Ciencias','Cali',300),(87,'Teatro Latino','Medellín',370),(88,'Coliseo Olímpico Junior','Cartagena',1500),(89,'Centro Cultural Universitario','Neiva',450),(90,'Auditorio Juvenil','Manizales',250),(91,'Teatro Horizonte','Tunja',340),(92,'Estadio Panamericano','Cali',42000),(93,'Coliseo Deportivo Oriental','Cúcuta',1800),(94,'Auditorio del Arte','Bogotá',600),(95,'Teatro Musical','Medellín',550),(96,'Centro de Eventos Internacional','Barranquilla',3500),(97,'Coliseo Llanero','Villavicencio',1300),(98,'Auditorio Popular','Sincelejo',300),(99,'Teatro Académico','Cartagena',420);
/*!40000 ALTER TABLE `venues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'eventss_tick_annd'
--
/*!50003 DROP PROCEDURE IF EXISTS `ap_apply_promotion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_apply_promotion`(
    IN p_ticket_id INT,
    IN p_promotion_id INT
)
BEGIN
    DECLARE v_discount DECIMAL(5,2);
    DECLARE v_amount DECIMAL(10,2);
    DECLARE v_exists INT;

    -- Verificar si ya existe
    SELECT COUNT(*)
    INTO v_exists
    FROM ticket_promotions
    WHERE ticket_id = p_ticket_id
      AND promotion_id = p_promotion_id;

    -- Obtener descuento
    SELECT discount INTO v_discount FROM promotions WHERE id = p_promotion_id;

    -- Obtener monto original
    SELECT amount INTO v_amount FROM payments WHERE ticket_id = p_ticket_id;

    -- Aplicar descuento al pago
    UPDATE payments
    SET amount = v_amount - (v_amount * v_discount / 100)
    WHERE ticket_id = p_ticket_id;

    IF v_exists = 0 THEN
        INSERT INTO ticket_promotions (ticket_id, promotion_id)
        VALUES (p_ticket_id, p_promotion_id);
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_consulta_between` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_consulta_between`()
BEGIN
    SELECT 
        c.name AS category_name,
        e.title AS event_title,
        f.name AS function_name,
        cu.full_name AS customer_name,
        ch.checkin_time
    FROM categories c
    INNER JOIN events e
        ON c.id = e.category_id
    INNER JOIN functions f
        ON e.id = f.event_id
    INNER JOIN tickets t
        ON f.id = t.function_id
    INNER JOIN customers cu
        ON t.customer_id = cu.id
    INNER JOIN checkins ch
        ON t.id = ch.ticket_id
    WHERE ch.checkin_time BETWEEN '2026-01-05' AND '2026-02-13';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_consulta_inner_join_like` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_consulta_inner_join_like`()
BEGIN
    SELECT 
        c.name AS category_name,
        e.title AS event_title,
        f.name AS function_name,
        v.location AS venue_location
    FROM categories c
    INNER JOIN events e
        ON c.id = e.category_id
    INNER JOIN functions f
        ON e.id = f.event_id
    INNER JOIN venues v
        ON e.venue_id = v.id
    WHERE v.location LIKE '%Bogota%';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_consulta_inner_join_where` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_consulta_inner_join_where`()
BEGIN
    SELECT 
        c.name AS category_name,
        e.title AS event_title,
        f.name AS function_name
    FROM categories c
    INNER JOIN events e
        ON c.id = e.category_id
    INNER JOIN functions f
        ON e.id = f.event_id
    WHERE c.name = 'Musical';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_consulta_where` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_consulta_where`()
BEGIN
    SELECT *
    FROM venues
    WHERE location = 'Bogota';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_delete_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_delete_customer`(
    IN p_customer_id INT
)
BEGIN
    DELETE FROM customers
    WHERE id = p_customer_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_get_customer_promotions` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_get_customer_promotions`()
BEGIN
    SELECT 
        c.id AS customer_id,
        c.full_name AS customer_name,
        t.id AS ticket_id,
        p.id AS promotion_id,
        p.name AS promotion_name,
        p.discount AS promotion_discount,
        p.start_date,
        p.end_date
    FROM customers c
    INNER JOIN tickets t ON c.id = t.customer_id
    INNER JOIN ticket_promotions tp ON t.id = tp.ticket_id
    INNER JOIN promotions p ON tp.promotion_id = p.id
    ORDER BY c.full_name, t.id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_get_events_and_functions` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_get_events_and_functions`()
BEGIN
    SELECT 
        e.id AS event_id,
        e.title AS event_title,
        e.description AS event_description,
        e.event_date AS event_date,
        f.id AS function_id,
        f.name AS function_name,
        f.function_date AS function_date,
        f.description AS function_description
    FROM events e
    INNER JOIN functions f ON e.id = f.event_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_get_promotion_payments` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_get_promotion_payments`()
BEGIN
    SELECT 
        p.id AS promotion_id,
        p.name AS promotion_name,
        p.discount AS promotion_discount,
        pay.id AS payment_id,
        pay.amount AS payment_amount,
        pay.status AS payment_status,
        pay.payment_date
    FROM promotions p
    INNER JOIN ticket_promotions tp ON p.id = tp.promotion_id
    INNER JOIN tickets t ON tp.ticket_id = t.id
    INNER JOIN payments pay ON t.id = pay.ticket_id
    ORDER BY p.name, pay.payment_date;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_register_checkin_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_register_checkin_ticket`(
    IN p_ticket_id INT
)
BEGIN
    DECLARE v_exists INT;

    -- Verificar si ya existe un check-in
    SELECT COUNT(*) INTO v_exists
    FROM checkins
    WHERE ticket_id = p_ticket_id;

    IF v_exists = 0 THEN
        -- Insertar nuevo check-in
        INSERT INTO checkins (ticket_id, checkin_time)
        VALUES (p_ticket_id, NOW());
    ELSE
        -- Actualizar el check-in existente
        UPDATE checkins
        SET checkin_time = NOW()
        WHERE ticket_id = p_ticket_id;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_register_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_register_customer`(
	IN p_full_name VARCHAR(150),
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(20)
)
BEGIN
	INSERT INTO customers (full_name, email, phone)
    VALUES (p_full_name, p_email, p_phone);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_release_seat` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_release_seat`(
    IN p_function_id INT,
    IN p_seat_number VARCHAR(10)
)
BEGIN
    DECLARE v_seat_status VARCHAR(20);

    -- Verificar si el asiento existe
    SELECT status INTO v_seat_status
    FROM seats
    WHERE function_id = p_function_id AND seat_number = p_seat_number
    LIMIT 1;

    IF v_seat_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El asiento no existe';
    ELSEIF v_seat_status = 'available' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El asiento ya está disponible';
    ELSE
        -- Cambiar el estado del asiento a disponible
        UPDATE seats
        SET status = 'available'
        WHERE function_id = p_function_id AND seat_number = p_seat_number;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ap_sales_report_by_event` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ap_sales_report_by_event`(
	IN p_event_id INT
)
BEGIN
	SELECT e.title AS event_title,
           f.name AS function_name,
           COUNT(t.id) AS total_tickets,
           SUM(p.amount) AS total_revenue
    FROM events e
    JOIN functions f ON e.id = f.event_id
    JOIN tickets t ON t.function_id = f.id
    JOIN payments p ON p.ticket_id = t.id
    WHERE e.id = p_event_id
    GROUP BY e.title, f.name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-16  1:30:42
