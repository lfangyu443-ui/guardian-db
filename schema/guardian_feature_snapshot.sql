-- MySQL dump 10.13  Distrib 8.0.45, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: guardian
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '2e62d336-2273-11f1-a72f-cf12eb6434d8:1-17';

--
-- Table structure for table `feature_snapshot`
--

DROP TABLE IF EXISTS `feature_snapshot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feature_snapshot` (
  `snapshot_id` char(36) NOT NULL,
  `student_id` char(36) DEFAULT NULL,
  `week_start` date DEFAULT NULL,
  `sentiment_polarity` float DEFAULT NULL,
  `hopelessness_index` float DEFAULT NULL,
  `hrv_mean` float DEFAULT NULL,
  `sleep_hours_avg` float DEFAULT NULL,
  `screen_time_hrs` float DEFAULT NULL,
  `app_diversity_score` float DEFAULT NULL,
  `mobility_entropy` float DEFAULT NULL,
  `missing_modalities` int DEFAULT '0',
  PRIMARY KEY (`snapshot_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `feature_snapshot_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feature_snapshot`
--

LOCK TABLES `feature_snapshot` WRITE;
/*!40000 ALTER TABLE `feature_snapshot` DISABLE KEYS */;
INSERT INTO `feature_snapshot` VALUES ('snap-001','stu-001','2024-03-11',-0.72,0.81,42.3,4.5,9.2,0.3,0.2,0),('snap-002','stu-002','2024-03-11',-0.15,0.34,58.1,6.8,5.1,0.7,0.6,0),('snap-003','stu-003','2024-03-11',-0.55,0.63,47.9,5.2,7.8,0.4,0.3,1),('snap-004','stu-005','2024-03-11',0.1,0.12,61.4,7.5,3.9,0.8,0.7,0);
/*!40000 ALTER TABLE `feature_snapshot` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-18 11:27:15
