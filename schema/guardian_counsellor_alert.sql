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
-- Table structure for table `counsellor_alert`
--

DROP TABLE IF EXISTS `counsellor_alert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counsellor_alert` (
  `alert_id` char(36) NOT NULL,
  `risk_id` char(36) DEFAULT NULL,
  `student_id` char(36) DEFAULT NULL,
  `alert_sent` datetime DEFAULT NULL,
  `counsellor_id` varchar(50) DEFAULT NULL,
  `alert_status` varchar(30) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `counsellor_notes` text,
  PRIMARY KEY (`alert_id`),
  KEY `risk_id` (`risk_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `counsellor_alert_ibfk_1` FOREIGN KEY (`risk_id`) REFERENCES `risk_output` (`risk_id`),
  CONSTRAINT `counsellor_alert_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `counsellor_alert`
--

LOCK TABLES `counsellor_alert` WRITE;
/*!40000 ALTER TABLE `counsellor_alert` DISABLE KEYS */;
INSERT INTO `counsellor_alert` VALUES ('alert-001','risk-001','stu-001','2024-03-11 09:00:00','coun-01','reviewed','2024-03-11 10:30:00','Student appears withdrawn recently. Scheduled check-in for this week.'),('alert-002','risk-003','stu-003','2024-03-11 09:05:00','coun-02','reviewed','2024-03-11 11:00:00','Moderate concern noted. Will monitor closely before escalating.');
/*!40000 ALTER TABLE `counsellor_alert` ENABLE KEYS */;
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
