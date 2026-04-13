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
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `account_locked` tinyint(1) DEFAULT '0',
  `last_login_timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'phillipsmichael','$2b$12$DwgNM3U6Fv6M1Kf/Lii9O.c7uXMPhOHhNjliSry/oCRyYK67vPiZq','Admin',0,NULL),(2,'leemadison','$2b$12$IKA65c6L6ejWq85.WYz2t.mSSQlzAx2r9GBnBaxuJAXrtWxAcyYh.','Nurse',1,NULL),(3,'wtrujillo','$2b$12$PL5GuqHLbVx0SHMt..pbiuKj9Y18T9jZEPIfE865.bd8jKt/q.ZLG','Admin',1,NULL),(4,'sherri01','$2b$12$i.zPf28w3ehBOieIkaKo8uyFqPOnI6l3fz9idOtZSK9jmfJS2CJRC','Doctor',1,NULL),(5,'martharogers','$2b$12$HBoiBoa6dIH9lmQeqOnW6.Uzwv.T8GEUhyQY60mgBMVpLEOFTI5fO','Doctor',0,NULL),(6,'isingh','$2b$12$ZxSk7OBWU4sbVtJXdi.8mea2vfLfbu7hrXvM3Hv5ajUoqqerLjh8e','Nurse',1,NULL),(7,'angelanielsen','$2b$12$ljq8S9LykHouSb8wCOOrmOgP32KrfuGWg2t4Ig8bPloRsFTje0Yni','Doctor',1,NULL),(8,'fosterjessica','$2b$12$2iGmEeKR8q647og8GX/B7OFFezmNXpt3Z/SEJaxc/Vuz7ocvI9yfW','Nurse',1,NULL),(9,'markortiz','$2b$12$vztR5hAz1R4hISWiUw6Oceb8zFU4SLusU/gg1eXvw0L9XwN4pXhXa','Doctor',0,NULL),(10,'jeffersongary','$2b$12$/RBHYsdk9wryGsTQgNVM4.ljJKMr1cDvcUvOaluWz39X12RPfrwBG','Receptionist',0,NULL),(11,'joshua21','$2b$12$m12Btwc.lSJRQpd7ElG86OvWXD6tzj7ZpzAVJ2ZQhpBjpL31D7kSS','Admin',1,NULL),(12,'christophercline','$2b$12$Q1qAkzYsOeajcgegtB3MWeZPMhR1CP9D39AlNrmHNz01DhPBXbEHi','Admin',0,NULL),(13,'mariehardin','$2b$12$Q3kkDuZCTZpdMtmorw1ZXeea1Sm2NL2.bgoJ0RBRiE5JlKhLIPM.K','Receptionist',0,NULL),(14,'savagejoseph','$2b$12$FvWKFZzWrMOLzdbxYpqrWuov8RZegBTqBwmvZT2kD6VxO/RfuRkvu','Nurse',1,NULL),(15,'cowanjessica','$2b$12$C9ZEtWc0FBQZkbkzGh6rJe1jRStg73v12BGb2.yDGhrOhKguvOpMy','Receptionist',1,NULL),(16,'robertdavis','$2b$12$dmg8UArK10j0jYBDRvnTy.EUAItnpYlLo5mwXtrkCKiPNg8NGuaDC','Doctor',1,NULL),(17,'anne40','$2b$12$AF2WrzeKhVmEHX5lYAS0yOANsO.bYRy8ZBntpb0Nt8udsrGy2tL6S','Doctor',0,NULL),(18,'bbrown','$2b$12$NAGpKvv68F.UMD5kZhnN0.dSbPGgh7GLQRXJsUYTHzqsNHvWgtC8a','Receptionist',1,NULL),(19,'bianca36','$2b$12$iFlu9mxiach5a.Bh13HDoecricEHjrDob3bBrccz55OW6MYMKUCSi','Nurse',0,NULL),(20,'foleykristen','$2b$12$0zho/IO.MdjKCxN4B6T0xO4S.awRq9bx8e.jOTjq3f4V/07VbVIZK','Admin',1,NULL),(21,'kaitlyn11','$2b$12$S.ETQ9ZnMMnsr/Vf66teQuYkwS0GDw4Ai3ETpMYA5m6pW5IaLjkLG','Doctor',1,NULL),(22,'donaldmiller','$2b$12$E0K8MimjckuiHfi7.Ez8zO4tk0PlXwrTkJ7tubWAswdjK0uUs/dOe','Admin',1,NULL),(23,'joshua13','$2b$12$91A0RgCylXU2IbaT5RFjP.yN341lLTtla1oLoFfph77dCnsXWs2wO','Nurse',0,NULL),(24,'aperez','$2b$12$1LyRYxa8bk//ieVD2WGKJOK/E4reSIKVA6NLkI/4wD.RORnBnKf.6','Doctor',1,NULL),(25,'jasmine07','$2b$12$fyO23e7MjpRSeSd1c37aH.ecxwWAK91/LecRTjbd9U5EVn8IOhvBG','Doctor',1,NULL),(26,'collin02','$2b$12$bp9SM.bH3gRqPzspJHdytOFV1Vksx1kFJBgVg86d.ILzmGfhcTLNy','Doctor',1,NULL),(27,'teresaflowers','$2b$12$WeYBaESQLXVO7jwLP8mc5O0ZR72WABHyvwwYejy1CbvYdCqMlMina','Receptionist',1,NULL),(28,'xcarter','$2b$12$xAR6N4VOvITwczktfs9ChOW45A9N4CfTpnJeFDii9vfc4/oZQiyBW','Nurse',0,NULL),(29,'joseph63','$2b$12$9GYXHnQbydRskPUYaa7vqOMBunfW72MOi789BE.IjO0Uf0V.MQoKi','Nurse',0,NULL),(30,'nmurphy','$2b$12$XoeAxqEIPB3eRl4Z8Xkv9.TUczL7GYoN.5RWD9pPkr2h8iR58EPXS','Nurse',1,NULL),(31,'sean89','$2b$12$MC1wDou20LG6r5j/zV2HrumSs3Ve.7RP9HSxRb9J3uB4yrucqWjwC','Receptionist',0,NULL),(32,'burnssamuel','$2b$12$yUZ43ybQyYRR6gA5ozU.vut4sC006R89mmzXKhQX64aiydi0w491C','Doctor',0,NULL),(33,'kshea','$2b$12$5w85RvO.1XAMNqrXNfnUsuQsYxqzmZ1QS8eIhGPTqfq8c5bOls.si','Admin',0,NULL),(34,'smithkari','$2b$12$vNUXA5c4EGniPJPhpj4yi.bPRSUoELdfMeob6nsKODwvZ4mqp9RrK','Receptionist',1,NULL),(35,'michaelrandolph','$2b$12$Fbo0qfgivVMZIU7jyH5XeeiHE1REytVtZ1K/Ua5pt71YNbelF4LTq','Receptionist',0,NULL),(36,'johnrodriguez','$2b$12$B81pXW4ANvJc6D2gCc6Yhuh8ejxqygp0.Rz3ZIqUcOUhhj1n78C4e','Doctor',1,NULL),(37,'linda94','$2b$12$Wx79FTG5s1z2XRVFVBJ9l.l36FEQdL3jLj6pnOehx0r8lTIj3wJru','Receptionist',1,NULL),(38,'randall60','$2b$12$Ab2YyEY7zvI1I.ufzqRnDuouLhn9unrVX8wIPgn.cF/z.m97wJZjC','Nurse',0,NULL),(39,'storres','$2b$12$rdf1wOoyXVTWyAKxPLESIOKvNPwX7rzkiXwXTYB7rwrWusfIDsRe2','Nurse',0,NULL),(40,'cardenasjessica','$2b$12$rBazPPk2zNDgd/WUmOHCQeuZ4P7lqYptOaakdYT5ECaCjljNm8.fa','Admin',1,NULL),(41,'shepardmark','$2b$12$gUnpMdeUYYnD9OsztAlkTexQnLOfJq80aac67RS4MPFHK5vv/fBvS','Receptionist',1,NULL),(42,'lindadavidson','$2b$12$FYog1fb9KJAuyfFndVQANOGvfYW8CRFh1gEtrAheJtVeEb1mr87b2','Nurse',0,NULL),(43,'thomaswilkerson','$2b$12$XLrOQwlKwjGVpnQwaY7n/uOFWFumRbBdSPrJHwsA6EyW5JwzA5Gy6','Nurse',0,NULL),(44,'jstevens','$2b$12$ch4oaYEJd0ifCX/Kenw0DOPuyISMpuYpa0cNi8iF87aGl1u4cKUYm','Nurse',0,NULL),(45,'olsonandrew','$2b$12$OGlxtJeArk1PBQ8Mj72ODuYfc44PEAnvYDDjm9zzIGvn3GAA20GzS','Doctor',1,NULL),(46,'michaelsutton','$2b$12$rzSY1pxZOoRDxx/psQvmfejcGFtns9FkGbLkn2QKcdS1aODXhu2gm','Receptionist',0,NULL),(47,'brandonbell','$2b$12$GeJs1Q7Z6i4Ezm7gThTCUu/4TEu070Is8bD/XWVqGmN5hoQLVwpCa','Admin',0,NULL),(48,'jenniferwoods','$2b$12$aAq8cIxSmh6GnFsku/zA/uPfK7Hp0N3bMfSt79lDLyYBv7Y/TnAoK','Nurse',0,NULL),(49,'toddevans','$2b$12$wFStN9IwhLj0aOgjjkdijO9gfQ2BbxqaPOjTmPBAyCWcNk669AW9G','Nurse',1,NULL),(50,'tamiwade','$2b$12$01OxGZuXyJjUCrCi5fkEL.zAdeLbWo87DU89E3uYULhOPQMiES61S','Admin',1,NULL);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-04  1:40:14
