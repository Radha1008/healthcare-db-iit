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
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `contact_info` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dennis','Rowland','Educational psychologist','619.750.3207x5575'),(2,'Victoria','Simpson','Fashion designer','675.485.8625x2332'),(3,'Tanya','Mason','Financial risk analyst','579.980.4364x8625'),(4,'Christopher','Perez','Commercial horticulturist','+1-972-589-1466x543'),(5,'Matthew','Padilla','Mudlogger','(518)226-1063x407'),(6,'Calvin','Johnson','Emergency planning/management officer','+1-602-839-2992x272'),(7,'Erin','Steele','Manufacturing engineer','355.246.3320'),(8,'Taylor','Evans','Lawyer','(213)558-9402x878'),(9,'Laura','Williams','Personnel officer','725-835-7505'),(10,'Barry','Montoya','Environmental manager','001-720-902-3461x137'),(11,'Ashley','Welch','Solicitor, Scotland','001-974-964-4152x081'),(12,'Jacob','Smith','Microbiologist','567-507-7306x828'),(13,'Craig','Sutton','Electronics engineer','+1-327-277-0177x05474'),(14,'Benjamin','Harris','Doctor, hospital','253-528-2747x732'),(15,'Matthew','Jefferson','Human resources officer','(576)861-9100'),(16,'Andre','Richard','Sound technician, broadcasting/film/video','+1-808-526-5553x2399'),(17,'Alison','Lane','Fine artist','202-935-8210x66606'),(18,'Brent','Martinez','Lecturer, higher education','213-463-3569x71419'),(19,'Jennifer','Smith','Administrator','685.619.1625'),(20,'Charles','Williams','Surveyor, land/geomatics','001-460-564-4323x5516'),(21,'William','Lynch','Child psychotherapist','001-984-577-2037x183'),(22,'Kelly','Price','Psychotherapist, dance movement','(373)344-3233'),(23,'Courtney','Rogers','Teacher, secondary school','+1-597-351-8450x51238'),(24,'Jacqueline','Sanders','Community arts worker','963-671-5745'),(25,'Christian','Duncan','Administrator, sports','6269686760'),(26,'Melissa','Freeman','Medical sales representative','909-242-7366x29262'),(27,'Angela','Cook','Learning mentor','(979)348-9603x280'),(28,'Breanna','Clarke','Designer, multimedia','8748968549'),(29,'Cameron','Lee','Meteorologist','3584497210'),(30,'Kimberly','Beck','Race relations officer','913.797.6730x9138'),(31,'Frank','Thompson','Sound technician, broadcasting/film/video','+1-937-715-7203'),(32,'David','Schneider','Exercise physiologist','+1-371-258-9711x2417'),(33,'Robert','Murphy','Investment banker, corporate','367.982.0563'),(34,'Kathy','Page','Ceramics designer','951.323.3317x44426'),(35,'Jonathon','Obrien','Probation officer','+1-728-843-0023x494'),(36,'Holly','Baker','Forensic scientist','001-959-210-9398'),(37,'Diane','Hernandez','Publishing copy','(399)834-4530x225'),(38,'Lisa','Williams','Loss adjuster, chartered','001-361-482-7764x245'),(39,'Rebecca','Decker','Merchandiser, retail','391-728-6578x155'),(40,'Wanda','Molina','Learning mentor','527-605-8785x671'),(41,'Brandon','Pena','IT sales professional','+1-595-689-9268x67707'),(42,'Bonnie','Case','Air broker','835.524.1635'),(43,'Natasha','Turner','Personnel officer','662-342-6909x3539'),(44,'Franklin','Hurst','Chiropodist','2234686885'),(45,'Taylor','Hays','Manufacturing engineer','393.987.8505'),(46,'Noah','Wright','Diplomatic Services operational officer','352-516-3384'),(47,'Becky','Gonzalez','Community pharmacist','(941)802-8940'),(48,'Abigail','Benson','Designer, blown glass/stained glass','626-531-3004'),(49,'Christian','Mason','Dancer','575.442.5833'),(50,'Tiffany','Miranda','Equities trader','(419)669-7711');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-04  1:40:13
