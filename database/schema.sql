-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: smart_room_booking
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `favorite_rooms`
--

DROP TABLE IF EXISTS `favorite_rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorite_rooms` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `room_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_favorite` (`user_id`,`room_id`),
  UNIQUE KEY `UKsvjs7fyxtp92u5vljjnvo1vty` (`user_id`,`room_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `favorite_rooms_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `favorite_rooms_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorite_rooms`
--

LOCK TABLES `favorite_rooms` WRITE;
/*!40000 ALTER TABLE `favorite_rooms` DISABLE KEYS */;
INSERT INTO `favorite_rooms` VALUES (1,9,3,'2025-10-01 23:00:00'),(2,9,2,'2025-11-28 05:15:15'),(3,9,1,'2025-11-28 05:15:36'),(5,9,6,'2025-11-28 05:59:20'),(6,9,4,'2025-11-28 06:12:56'),(8,17,2,'2025-12-03 18:57:15'),(9,9,23,'2025-12-08 07:18:34'),(10,9,18,'2025-12-08 08:19:38'),(11,9,26,'2025-12-08 08:20:17'),(12,18,1,'2025-12-12 14:59:30'),(14,18,4,'2025-12-12 15:35:02');
/*!40000 ALTER TABLE `favorite_rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `reservation_id` bigint DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('INFO','WARNING','SUCCESS','ERROR') COLLATE utf8mb4_unicode_ci DEFAULT 'INFO',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `createdAt` datetime(6) DEFAULT NULL,
  `isRead` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `reservation_id` (`reservation_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_is_read` (`is_read`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (4,9,2,'Votre réservation pour la salle \"Salle Conférence A\" a été confirmée pour le 20/12/2024 à 09:00','SUCCESS',0,'2025-11-27 14:12:43',NULL,_binary '\0'),(5,9,1,'Rappel : Votre réservation pour \"Salle Conférence A\" commence dans 1 heure !','INFO',0,'2025-11-27 13:47:43',NULL,_binary '\0'),(6,9,3,'Nouvelle salle ajoutée : \"Salle Innovation E\" est maintenant disponible à la réservation','INFO',0,'2025-11-27 12:17:43',NULL,_binary '\0'),(7,9,5,'Réservation confirmée pour la salle Salle Réunion B du 2025-12-04 à 13:46','SUCCESS',0,'2025-11-28 11:47:17','2025-11-28 11:47:17.133815',_binary '\0'),(8,9,6,'Réservation confirmée pour la salle Salle Innovation E du 2026-01-10 à 15:55','SUCCESS',0,'2025-11-28 11:56:15','2025-11-28 11:56:15.977083',_binary '\0'),(9,9,7,'Réservation confirmée pour la salle Salle Réunion B du 2025-12-12 à 16:45','SUCCESS',0,'2025-11-28 12:43:22','2025-11-28 12:43:22.759891',_binary '\0'),(10,9,8,'Réservation confirmée pour la salle Salle Formation C du 2025-12-14 à 15:00','SUCCESS',0,'2025-11-28 12:49:20','2025-11-28 12:49:20.644905',_binary '\0'),(11,9,9,'Réservation confirmée pour la salle Salle Conférence A du 2025-12-14 à 19:00','SUCCESS',0,'2025-11-28 12:52:19','2025-11-28 12:52:19.809853',_binary '\0'),(12,12,10,'Réservation confirmée pour la salle Salle Conférence A du 2025-12-14 à 18:00','SUCCESS',0,'2025-11-28 13:50:01','2025-11-28 13:50:01.229900',_binary '\0'),(13,12,11,'Réservation confirmée pour la salle Salle Formation C du 2025-12-14 à 14:00','SUCCESS',0,'2025-11-28 13:53:54','2025-11-28 13:53:54.743591',_binary '\0'),(14,9,5,'Votre réservation pour la salle Salle Réunion B a été annulée par un administrateur','WARNING',0,'2025-11-28 19:49:25','2025-11-28 19:49:25.770839',_binary '\0'),(15,14,7,'La réservation pour la salle Salle Réunion B a été confirmée','SUCCESS',0,'2025-11-28 20:08:56','2025-11-28 20:08:56.645797',_binary '\0'),(16,14,10,'La réservation pour la salle Salle Conférence A a été confirmée','SUCCESS',0,'2025-11-28 21:00:02','2025-11-28 21:00:02.831961',_binary '\0'),(21,9,16,'Réservation confirmée pour la salle Salle Réunion B du 2025-12-12 à 23:00','SUCCESS',0,'2025-12-12 15:57:39','2025-12-12 15:57:39.811968',_binary '\0'),(22,18,17,'Réservation confirmée pour la salle Salle Conférence A du 2025-12-21 à 23:01','SUCCESS',0,'2025-12-12 16:02:26','2025-12-12 16:02:26.290549',_binary '\0'),(23,14,17,'La réservation pour la salle Salle Conférence A a été confirmée','SUCCESS',0,'2025-12-12 16:03:54','2025-12-12 16:03:54.393050',_binary '\0'),(24,18,18,'Réservation confirmée pour la salle Salle Webinar U du 2025-12-13 à 17:08','SUCCESS',0,'2025-12-12 16:08:23','2025-12-12 16:08:23.455050',_binary ''),(25,18,19,'Votre réservation pour la salle Salle Meeting D le 03/01/2026 à 17:35 a été créée avec succès. Elle est en attente de confirmation par un administrateur.','INFO',0,'2025-12-12 16:35:24','2025-12-12 16:35:24.435099',_binary '\0'),(26,18,19,'Réservation confirmée pour la salle Salle Meeting D du 03/01/2026 à 17:35','SUCCESS',0,'2025-12-12 16:36:12','2025-12-12 16:36:12.163430',_binary '\0'),(27,18,20,'Votre réservation pour la salle Salle Workshop N le 04/01/2026 à 21:37 a été créée avec succès. Elle est en attente de confirmation par un administrateur.','INFO',0,'2025-12-12 16:38:22','2025-12-12 16:38:22.437528',_binary '\0'),(28,9,6,'Votre réservation pour la salle Salle Innovation E du 10/01/2026 à 15:55 a été annulée par un administrateur','WARNING',0,'2025-12-12 17:03:26','2025-12-12 17:03:26.851773',_binary '\0'),(29,18,21,'Votre réservation pour la salle Salle Présentation M le 04/03/2026 à 21:06 a été créée avec succès. Elle est en attente de confirmation par un administrateur.','INFO',0,'2025-12-12 17:06:49','2025-12-12 17:06:49.884703',_binary '\0'),(30,9,9,'Votre réservation pour la salle Salle Conférence A du 14/12/2025 à 19:00 a été annulée par un administrateur','WARNING',0,'2025-12-12 17:09:14','2025-12-12 17:09:14.517174',_binary '\0'),(31,18,21,'Votre réservation pour la salle Salle Présentation M du 04/03/2026 à 21:06 a été annulée par un administrateur','WARNING',0,'2025-12-12 17:17:12','2025-12-12 17:17:12.624703',_binary '\0'),(32,18,20,'Votre réservation pour la salle Salle Workshop N du 04/01/2026 à 21:37 a été annulée par un administrateur','WARNING',0,'2025-12-12 18:51:00','2025-12-12 18:51:00.673533',_binary '\0'),(33,12,11,'Réservation confirmée pour la salle Salle Formation C du 14/12/2025 à 14:00','SUCCESS',0,'2025-12-12 18:51:12','2025-12-12 18:51:12.092131',_binary '\0'),(34,9,15,'Réservation confirmée pour la salle Salle Conférence A du 19/02/2026 à 20:17','SUCCESS',0,'2025-12-12 18:51:18','2025-12-12 18:51:18.876257',_binary ''),(35,9,22,'Votre réservation pour la salle Salle Focus O le 14/03/2026 à 12:19 a été créée avec succès. Elle est en attente de confirmation par un administrateur.','INFO',0,'2025-12-16 11:19:57','2025-12-16 11:19:57.962064',_binary ''),(36,9,22,'Réservation confirmée pour la salle Salle Focus O du 14/03/2026 à 12:19','SUCCESS',0,'2025-12-16 11:22:03','2025-12-16 11:22:03.847249',_binary '\0');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `room_id` bigint NOT NULL,
  `start_datetime` datetime NOT NULL,
  `end_datetime` datetime NOT NULL,
  `purpose` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('PENDING','CONFIRMED','CANCELLED','COMPLETED') COLLATE utf8mb4_unicode_ci DEFAULT 'CONFIRMED',
  `qr_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `cancelled_by` bigint DEFAULT NULL,
  `active` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cancelled_by` (`cancelled_by`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_room_id` (`room_id`),
  KEY `idx_start_datetime` (`start_datetime`),
  KEY `idx_end_datetime` (`end_datetime`),
  KEY `idx_status` (`status`),
  KEY `idx_datetime_range` (`start_datetime`,`end_datetime`),
  KEY `idx_reservation_datetime` (`start_datetime`,`end_datetime`,`status`),
  CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reservations_ibfk_3` FOREIGN KEY (`cancelled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES (1,2,1,'2024-12-20 09:00:00','2024-12-20 11:00:00','Présentation projet Q4','CONFIRMED',NULL,'2025-11-24 20:20:32','2025-11-24 20:20:32',NULL,NULL,_binary '\0'),(2,3,2,'2024-12-20 14:00:00','2024-12-20 16:00:00','Réunion équipe marketing','CONFIRMED',NULL,'2025-11-24 20:20:32','2025-11-24 20:20:32',NULL,NULL,_binary '\0'),(3,4,3,'2024-12-21 10:00:00','2024-12-21 12:00:00','Formation nouvelle recrue','CONFIRMED',NULL,'2025-11-24 20:20:32','2025-11-24 20:20:32',NULL,NULL,_binary '\0'),(4,9,4,'2024-12-22 15:00:00','2024-12-22 17:00:00','Entretien candidat','PENDING',NULL,'2025-11-24 20:20:32','2025-11-28 07:25:15',NULL,NULL,_binary '\0'),(5,9,2,'2025-12-04 12:46:00','2025-12-07 17:52:00','reunion ','CANCELLED',NULL,'2025-11-28 10:47:17','2025-11-28 18:49:25','2025-11-28 18:49:25',14,_binary '\0'),(6,9,5,'2026-01-10 14:55:00','2026-01-11 15:55:00','kk','CANCELLED',NULL,'2025-11-28 10:56:15','2025-12-12 16:03:25','2025-12-12 16:03:25',14,_binary '\0'),(7,9,2,'2025-12-12 15:45:00','2025-12-12 16:43:00','mm','CONFIRMED',NULL,'2025-11-28 11:43:22','2025-11-28 19:08:56',NULL,NULL,_binary ''),(8,9,3,'2025-12-14 14:00:00','2025-12-14 15:00:00','ff','PENDING',NULL,'2025-11-28 11:49:21','2025-11-28 11:49:21',NULL,NULL,_binary ''),(9,9,1,'2025-12-14 18:00:00','2025-12-14 19:00:00','bb','CANCELLED',NULL,'2025-11-28 11:52:20','2025-12-12 16:09:14','2025-12-12 16:09:14',14,_binary '\0'),(10,12,1,'2025-12-14 17:00:00','2025-12-14 18:00:00','vgf','CONFIRMED',NULL,'2025-11-28 12:50:01','2025-11-28 20:00:03',NULL,NULL,_binary ''),(11,12,3,'2025-12-14 13:00:00','2025-12-14 14:00:00','fhhfhhf','CONFIRMED',NULL,'2025-11-28 12:53:55','2025-12-12 17:51:12',NULL,NULL,_binary ''),(15,9,1,'2026-02-19 19:17:00','2026-02-27 19:17:00','7g222','CONFIRMED',NULL,'2025-12-03 18:17:50','2025-12-12 17:51:19',NULL,NULL,_binary ''),(16,9,2,'2025-12-12 22:00:00','2025-12-12 22:30:00','eee','PENDING',NULL,'2025-12-12 14:57:40','2025-12-12 14:57:40',NULL,NULL,_binary ''),(17,18,1,'2025-12-21 22:01:00','2025-12-21 23:02:00','tttt','CONFIRMED',NULL,'2025-12-12 15:02:26','2025-12-12 15:03:54',NULL,NULL,_binary ''),(18,18,27,'2025-12-13 16:08:00','2025-12-13 19:08:00','hihi','PENDING',NULL,'2025-12-12 15:08:23','2025-12-12 15:08:23',NULL,NULL,_binary ''),(19,18,4,'2026-01-03 16:35:00','2026-01-03 22:35:00','juhhh','CONFIRMED',NULL,'2025-12-12 15:35:24','2025-12-12 15:36:12',NULL,NULL,_binary ''),(20,18,20,'2026-01-04 20:37:00','2026-01-09 21:38:00','jjjjj','CANCELLED',NULL,'2025-12-12 15:38:22','2025-12-12 17:51:00','2025-12-12 17:51:00',14,_binary '\0'),(21,18,19,'2026-03-04 20:06:00','2026-03-06 17:06:00','jiji','CANCELLED',NULL,'2025-12-12 16:06:50','2025-12-12 16:17:11','2025-12-12 16:17:11',14,_binary '\0'),(22,9,21,'2026-03-14 11:19:00','2026-06-12 11:19:00','ggjh','CONFIRMED',NULL,'2025-12-16 10:19:58','2025-12-16 10:22:04',NULL,NULL,_binary '');
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_ratings`
--

DROP TABLE IF EXISTS `room_ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_ratings` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `reservation_id` bigint DEFAULT NULL,
  `rating` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_room` (`user_id`,`room_id`),
  UNIQUE KEY `UKajo168tod0in0lm95yhl83vqq` (`user_id`,`room_id`),
  KEY `reservation_id` (`reservation_id`),
  KEY `idx_room_id` (`room_id`),
  KEY `idx_rating` (`rating`),
  CONSTRAINT `room_ratings_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `room_ratings_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `room_ratings_ibfk_3` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE SET NULL,
  CONSTRAINT `room_ratings_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_ratings`
--

LOCK TABLES `room_ratings` WRITE;
/*!40000 ALTER TABLE `room_ratings` DISABLE KEYS */;
INSERT INTO `room_ratings` VALUES (1,1,2,NULL,5,'Excellente salle, très bien équipée !','2025-11-24 20:20:32'),(2,2,3,NULL,4,'Bonne salle mais manque un peu de lumière naturelle','2025-11-24 20:20:32'),(3,3,4,NULL,5,'Parfaite pour les formations, ordinateurs très performants','2025-11-24 20:20:32'),(4,3,9,NULL,3,'parfaite','2025-11-26 19:42:26');
/*!40000 ALTER TABLE `room_ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `room_statistics`
--

DROP TABLE IF EXISTS `room_statistics`;
/*!50001 DROP VIEW IF EXISTS `room_statistics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `room_statistics` AS SELECT 
 1 AS `id`,
 1 AS `name`,
 1 AS `capacity`,
 1 AS `total_reservations`,
 1 AS `completed_reservations`,
 1 AS `cancelled_reservations`,
 1 AS `average_rating`,
 1 AS `total_ratings`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `capacity` int NOT NULL,
  `floor` int DEFAULT NULL,
  `building` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `equipment` text COLLATE utf8mb4_unicode_ci,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT '1',
  `average_rating` double DEFAULT NULL,
  `total_ratings` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_capacity` (`capacity`),
  KEY `idx_floor` (`floor`),
  KEY `idx_available` (`is_available`),
  KEY `idx_room_available` (`is_available`,`capacity`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'Salle Conférence A','Grande salle équipée pour conférences et présentations',50,1,'Bâtiment Principal','[\"Projecteur 4K\", \"Système audio\", \"Écran géant\", \"WiFi\", \"Tableau blanc\", \"Visioconférence\"]','https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',1,0,0,'2025-11-24 20:20:32','2025-11-24 20:20:32'),(2,'Salle Réunion B','Salle moyenne idéale pour réunions d\'équipe',15,2,'Bâtiment Principal','[\"Écran TV\", \"WiFi\", \"Tableau blanc\", \"Vidéoprojecteur\"]','https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=800',1,0,0,'2025-11-24 20:20:32','2025-11-24 20:20:32'),(3,'Salle Formation C','Salle de formation avec postes informatiques',20,1,'Bâtiment Annexe','[\"20 Ordinateurs\", \"Projecteur\", \"WiFi\", \"Tableau numérique\", \"Climatisation\"]','https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=800',1,4,2,'2025-11-24 20:20:32','2025-11-26 19:42:26'),(4,'Salle Meeting D','Petite salle pour réunions privées',8,3,'Bâtiment Principal','[\"Écran TV\", \"WiFi\", \"Tableau blanc\", \"Téléphone conférence\"]','https://images.unsplash.com/photo-1556761175-4b46a572b786?w=800',1,0,0,'2025-11-24 20:20:32','2025-11-24 20:20:32'),(5,'Salle Innovation E','Espace collaboratif moderne et flexible',25,2,'Bâtiment Innovation','[','https://images.unsplash.com/photo-1560439513-74b037a25d84?w=800',1,0,0,'2025-11-24 20:20:32','2025-12-12 18:24:34'),(6,'Auditorium F','Grand auditorium pour événements majeurs',200,0,'Bâtiment Principal','[\"Scène\", \"Système son professionnel\", \"Éclairage\", \"Projecteur 4K\", \"Micros\", \"Sièges confort\"]','https://images.unsplash.com/photo-1505236858219-8359eb29e329?w=800',1,0,0,'2025-11-24 20:20:32','2025-11-24 20:20:32'),(13,'Salle Créative G','Espace brainstorming avec murs inscriptibles',12,1,'Bâtiment Innovation','[\"Murs tableau blanc\", \"WiFi\", \"Post-its\", \"Projecteur\", \"Caméras\", \"Mobilier modulable\"]','https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(14,'Salle Exécutive H','Salle premium pour réunions direction',10,4,'Bâtiment Principal','[\"Table en bois noble\", \"Écran 65 pouces\", \"WiFi haut débit\", \"Système visio 4K\", \"Service café\", \"Vue panoramique\"]','https://images.unsplash.com/photo-1431540015161-0bf868a2d407?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(15,'Salle Atelier I','Atelier pratique pour formations techniques',30,0,'Bâtiment Annexe','[\"30 Postes de travail\", \"Outils multimédias\", \"WiFi\", \"Projecteur double\", \"Climatisation\", \"Espace stockage\"]','https://images.unsplash.com/photo-1552664730-d307ca884978?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(16,'Salle Podcast J','Studio équipé pour enregistrements audio/vidéo',6,3,'Bâtiment Innovation','[\"Isolation phonique\", \"Micros professionnels\", \"Caméras HD\", \"Éclairage studio\", \"Fond vert\", \"Table podcast\"]','https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(17,'Salle Coworking K','Espace de travail partagé flexible',40,2,'Bâtiment Annexe','[\"WiFi fibre\", \"Prises multiples\", \"Casiers\", \"Coin détente\", \"Imprimante\", \"Tables modulables\"]','https://images.unsplash.com/photo-1497366412874-3415097a27e7?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(18,'Salle Visio L','Salle dédiée aux réunions à distance',8,2,'Bâtiment Principal','[\"Système visio HD\", \"Caméra 360°\", \"Micros array\", \"Double écran\", \"WiFi\", \"Insonorisation\"]','https://images.unsplash.com/photo-1542744173-8e7e53415bb0?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(19,'Salle Présentation M','Salle pour présentations clients',20,1,'Bâtiment Principal','[\"Projecteur laser\", \"Écran motorisé\", \"Podium\", \"Micros sans fil\", \"WiFi\", \"Éclairage LED\"]','https://images.unsplash.com/photo-1505373877841-8d25f7d46678?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(20,'Salle Workshop N','Espace atelier pour séminaires',35,1,'Bâtiment Innovation','[\"Tables rondes\", \"Paperboard\", \"Projecteur\", \"WiFi\", \"Matériel créatif\", \"Kitchenette\"]','https://images.unsplash.com/photo-1531482615713-2afd69097998?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(21,'Salle Focus O','Petit espace concentration individuelle',1,3,'Bâtiment Annexe','[\"Bureau ergonomique\", \"WiFi\", \"Éclairage réglable\", \"Prise USB\", \"Insonorisation\", \"Climatisation\"]','https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(22,'Salle Hybride P','Salle multi-usage adaptable',18,2,'Bâtiment Innovation','[\"Mobilier modulable\", \"Projecteur\", \"WiFi\", \"Tableau interactif\", \"Système audio\", \"Stores électriques\"]','https://images.unsplash.com/photo-1517502884422-41eaead166d4?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(23,'Salle Gaming Q','Espace détente et team building',16,0,'Bâtiment Annexe','[\"Consoles de jeux\", \"TV 4K\", \"WiFi\", \"Canapés\", \"Baby-foot\", \"Réfrigérateur\"]','https://images.unsplash.com/photo-1511512578047-dfb367046420?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(24,'Salle Conseil R','Salle pour conseils d\'administration',14,4,'Bâtiment Principal','[\"Table ovale premium\", \"Système vote électronique\", \"Écrans individuels\", \"Visio HD\", \"WiFi sécurisé\", \"Service traiteur\"]','https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(25,'Salle Lab S','Laboratoire d\'innovation et prototypage',12,1,'Bâtiment Innovation','[\"Imprimante 3D\", \"Outils électroniques\", \"WiFi\", \"Plans de travail\", \"Stockage\", \"Ventilation\"]','https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(26,'Salle Zen T','Espace méditation et bien-être',10,3,'Bâtiment Annexe','[\"Tapis yoga\", \"Coussins\", \"Éclairage tamisé\", \"Diffuseur arômes\", \"Musique douce\", \"Plantes\"]','https://images.unsplash.com/photo-1545205597-3d9d02c29597?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01'),(27,'Salle Webinar U','Studio pour webinaires et formations en ligne',5,3,'Bâtiment Innovation','[\"Fond professionnel\", \"Éclairage 3 points\", \"Caméras multiples\", \"Prompteur\", \"Green screen\", \"Régie technique\"]','https://images.unsplash.com/photo-1557804506-669a67965ba0?w=800',1,NULL,0,'2025-12-08 07:51:01','2025-12-08 07:51:01');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('ADMIN','USER') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USER',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_email` (`email`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2a$10$XPTBemyhH.VZhZZQXKt1COE3mLNKLnK.CUzJlH8xQXJqz8OhQ3yYK','admin@roombook.com','Administrateur Système','+216 20 123 456','ADMIN','2025-11-24 20:20:32','2025-11-24 20:20:32',1),(2,'john.doe','$2a$2a$10$L3U7HY7h132UWbd5oMQgs.wLxWEinjbmaNqNZvXxkm3nMjCF/Fn.i','john.doe@roombook.com','John Doe','+216 20 234 567','USER','2025-11-24 20:20:32','2025-11-26 10:01:47',1),(3,'jane.smith','$2a$10$XPTBemyhH.VZhZZQXKt1COE3mLNKLnK.CUzJlH8xQXJqz8OhQ3yYK','jane.smith@roombook.com','Jane Smith','+216 20 345 678','USER','2025-11-24 20:20:32','2025-11-24 20:20:32',1),(4,'bob.martin','$2a$10$XPTBemyhH.VZhZZQXKt1COE3mLNKLnK.CUzJlH8xQXJqz8OhQ3yYK','bob.martin@roombook.com','Bob Martin','+216 20 456 789','USER','2025-11-24 20:20:32','2025-11-24 20:20:32',1),(6,'adminn','$2a$2a$10$L3U7HY7h132UWbd5oMQgs.wLxWEinjbmaNqNZvXxkm3nMjCF/Fn.i','admin@.com','Administrateur','+21620000000','ADMIN','2025-11-26 10:14:18','2025-11-26 10:14:18',1),(7,'userk','$2a$10$BZtiSCsq6f1UU/Amd5PO4urLCQq7Z/u8fPsYKSap/tv5BGQH1ULES','adm@ss.com','Administrateur','+21620000000','USER','2025-11-26 10:21:41','2025-11-26 10:21:41',1),(8,'imen','$2a$10$w0yQ0YT7/6A5R/btGVXlk.7ZnMWBdOehwLCgAA4/Mwv4GFmzgkxoK','imengoob@gmail.com','Imen Goob','21605920','USER','2025-11-26 17:45:13','2025-11-26 17:45:13',1),(9,'ahmedgoob','$2a$10$ZomIqNvn6ztDmYACWTTR4eWjzbTuH0I4Dh1C.UD.QOVAhOkab5X2S','ahmed@goob.com','ahmed goob','55555','USER','2025-11-26 17:55:28','2025-11-26 17:55:28',1),(10,'ffff','$2a$10$x4qRmSAqEGpTpMc0iCP9kuiuxmDBnLPoZUMO1qL1gCE6piv.hUwny','ff@fff.vom','Imen Goob','+21621605920','USER','2025-11-26 21:26:29','2025-11-26 21:26:29',1),(12,'imenngoob','$2a$10$5fBrrlGoLm87EeCFs2OWROe3Tg5A4aRsPeIuCPtmXz3d7lSvDBTzy','fff@iid.com','cc','2525555','USER','2025-11-28 11:59:01','2025-11-28 11:59:01',1),(14,'ali','$2a$10$BAbZaRxPq6xtKrKbL8mw.ep1XggLBbW8F4kCDhxpRA6rY6.pbL0Di','sss@Dd.com','dd','5555','ADMIN','2025-11-28 14:26:11','2025-11-28 15:26:38',1),(15,'kamel','$2a$10$fHVZo8AKGsfHW9QMjsAwa.0E/mrr1xSkbFKbrwMUmvyjQdt3iQiZy','dgdg@dd.comm','ccc','ddddd','ADMIN','2025-11-28 14:30:39','2025-11-28 14:30:59',1),(17,'eya','$2a$10$hiSf9FIlyxd8yCZZ.ppDGeAPWgLS5kSvNbYNUe7Gi1tUe9wkwEBVO','eya@ff.com','edee','22255','USER','2025-12-01 10:38:51','2025-12-01 10:38:51',1),(18,'aicha','$2a$10$l/RKApvvULg3oa1rh7lEq.b3IpuSivblbAUECjH./kQxUKJ54xwNO','acha@gmail.com','aicha','5555555','USER','2025-12-12 14:59:22','2025-12-12 14:59:22',1),(20,'ibtissem','$2a$10$J/qcErFRysgntc9ZRfxdQO9mh0XRH00jZIon0Z6ZuOfJ2Q9msWvOi','iiii@hhh.com','ibtiseem','444555','USER','2025-12-12 16:33:55','2025-12-12 16:33:55',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `room_statistics`
--

/*!50001 DROP VIEW IF EXISTS `room_statistics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `room_statistics` AS select `r`.`id` AS `id`,`r`.`name` AS `name`,`r`.`capacity` AS `capacity`,count(distinct `res`.`id`) AS `total_reservations`,count(distinct (case when (`res`.`status` = 'COMPLETED') then `res`.`id` end)) AS `completed_reservations`,count(distinct (case when (`res`.`status` = 'CANCELLED') then `res`.`id` end)) AS `cancelled_reservations`,coalesce(avg(`rat`.`rating`),0) AS `average_rating`,count(distinct `rat`.`id`) AS `total_ratings` from ((`rooms` `r` left join `reservations` `res` on((`r`.`id` = `res`.`room_id`))) left join `room_ratings` `rat` on((`r`.`id` = `rat`.`room_id`))) group by `r`.`id`,`r`.`name`,`r`.`capacity` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-17 10:18:37
