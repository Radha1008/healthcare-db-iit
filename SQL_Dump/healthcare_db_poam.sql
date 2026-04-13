-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: healthcare_db
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `poam`
--

DROP TABLE IF EXISTS `poam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `poam` (
  `poam_id` int NOT NULL AUTO_INCREMENT,
  `vulnerability_description` text,
  `mitigation_action` text,
  `responsible_party` varchar(100) DEFAULT NULL,
  `target_milestone` date DEFAULT NULL,
  `current_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`poam_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `poam`
--

LOCK TABLES `poam` WRITE;
/*!40000 ALTER TABLE `poam` DISABLE KEYS */;
INSERT INTO `poam` VALUES (1,'gAAAAABoFwFmNu5W7N0vOOzwD3EGtrGRqQDBFwoT8Mym1NHA49VE2xW_wN0byJs81JBZvEDXzu80Pci2VesZ3nEl-ds6Pz9EOCwWAAvrZisqyRH-c-nb1Q4LPaaqAdWWd60-rka99UAaK2RJfwUXpvVgHWI_7idn7g==','Implement MFA for all staff logins','IT Security','2025-06-01','In Progress'),(2,'gAAAAABoFwFmoYIoOiOMyey8Mh6yVORkND1hliRb5pE09YjdmcUXCMPXYuUz7wGzX66CBmbxf5Gfh4WWRcvyyC8ElCDMwkRJgnjO-qEJU8HTuf4mOFhfg1f4wmpl9iGf7KRRMkkrVqun','Upgrade to AES-256 encryption','Network Team','2025-05-15','Not Started');
/*!40000 ALTER TABLE `poam` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-04  1:40:15
