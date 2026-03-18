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
-- Table structure for table `risk_output`
--

DROP TABLE IF EXISTS `risk_output`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `risk_output` (
  `risk_id` char(36) NOT NULL,
  `snapshot_id` char(36) DEFAULT NULL,
  `student_id` char(36) DEFAULT NULL,
  `generated_date` date DEFAULT NULL,
  `tier1_score` float DEFAULT NULL,
  `tier1_label` varchar(20) DEFAULT NULL,
  `tier2_score` float DEFAULT NULL,
  `tier2_label` varchar(20) DEFAULT NULL,
  `tier3_7day_forecast` float DEFAULT NULL,
  `final_risk_level` varchar(20) DEFAULT NULL,
  `shap_explanation` json DEFAULT NULL,
  PRIMARY KEY (`risk_id`),
  KEY `snapshot_id` (`snapshot_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `risk_output_ibfk_1` FOREIGN KEY (`snapshot_id`) REFERENCES `feature_snapshot` (`snapshot_id`),
  CONSTRAINT `risk_output_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `risk_output`
--

LOCK TABLES `risk_output` WRITE;
/*!40000 ALTER TABLE `risk_output` DISABLE KEYS */;
INSERT INTO `risk_output` VALUES ('risk-001','snap-001','stu-001','2024-03-11',0.82,'at-risk',0.78,'high',0.85,'high','{\"hrv\": 0.3, \"sleep\": 0.15, \"sentiment\": 0.45, \"screen_time\": 0.1}'),('risk-002','snap-002','stu-002','2024-03-11',0.41,'not-risk',0.38,'low',0.35,'low','{\"hrv\": 0.2, \"sleep\": 0.4, \"sentiment\": 0.1, \"screen_time\": 0.3}'),('risk-003','snap-003','stu-003','2024-03-11',0.63,'at-risk',0.59,'moderate',0.65,'moderate','{\"hrv\": 0.25, \"sleep\": 0.22, \"sentiment\": 0.35, \"screen_time\": 0.18}'),('risk-004','snap-004','stu-005','2024-03-11',0.22,'not-risk',0.18,'low',0.2,'low','{\"hrv\": 0.15, \"sleep\": 0.5, \"sentiment\": 0.05, \"screen_time\": 0.3}');
/*!40000 ALTER TABLE `risk_output` ENABLE KEYS */;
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
