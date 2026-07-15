CREATE DATABASE  IF NOT EXISTS `carshop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `carshop`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: carshop
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(255) NOT NULL,
  `lname` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Aaron','Aaronson'),(2,'Bob','Bert'),(3,'Carol','Charles'),(4,'Dolores','Dot');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lineitem`
--

DROP TABLE IF EXISTS `lineitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lineitem` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL,
  `poid` int NOT NULL,
  `cost` double(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `pid` (`pid`),
  KEY `poid` (`poid`),
  CONSTRAINT `lineitem_ibfk_1` FOREIGN KEY (`pid`) REFERENCES `parts` (`id`),
  CONSTRAINT `lineitem_ibfk_2` FOREIGN KEY (`poid`) REFERENCES `purchaseorder` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lineitem`
--

LOCK TABLES `lineitem` WRITE;
/*!40000 ALTER TABLE `lineitem` DISABLE KEYS */;
INSERT INTO `lineitem` VALUES (1,5,1,5.00),(2,5,2,5.00),(3,7,3,1.25),(4,7,3,1.25),(21,19,3,90.00),(22,19,3,90.00),(23,19,3,90.00),(24,19,3,90.00),(25,7,4,1.25),(26,7,4,1.25),(27,19,4,90.00),(28,19,4,90.00),(29,19,4,90.00),(30,19,4,90.00),(31,20,5,25.00),(32,20,5,25.00),(33,1,5,0.50),(34,1,5,0.50),(35,1,5,0.50),(36,1,5,0.50),(37,20,6,22.50),(38,1,6,0.50),(39,1,6,0.50),(40,21,7,39.99),(41,21,8,35.55),(42,4,9,12.99),(43,3,10,24.99),(44,3,10,24.99),(45,3,10,24.99),(46,3,10,24.99),(47,2,10,0.25),(48,2,10,0.25),(49,2,10,0.25),(50,2,10,0.25),(51,12,11,24.99),(52,12,11,24.99),(53,7,11,1.99),(54,7,11,1.99),(55,14,12,11.99),(56,14,12,11.99),(57,1,12,0.25),(58,1,12,0.25),(59,1,12,0.25),(60,1,12,0.25),(61,18,13,300.00),(62,18,14,300.00),(63,6,15,24.99),(64,6,15,21.99),(65,4,15,6.99);
/*!40000 ALTER TABLE `lineitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parts`
--

DROP TABLE IF EXISTS `parts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `prodName` varchar(255) NOT NULL,
  `vid` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `vid` (`vid`),
  CONSTRAINT `parts_ibfk_1` FOREIGN KEY (`vid`) REFERENCES `vendor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parts`
--

LOCK TABLES `parts` WRITE;
/*!40000 ALTER TABLE `parts` DISABLE KEYS */;
INSERT INTO `parts` VALUES (1,'1/4\" screw',1),(2,'1/8\" screw',1),(3,'Brake Pads',2),(4,'Wiper fluid',1),(5,'Suds',2),(6,'Scrapers',2),(7,'Lug Nut',2),(8,'Allen Wrench',1),(9,'1/2\" bolt',1),(10,'Rear support rod',1),(11,'Front support rod',1),(12,'lamp',2),(13,'indoor light',2),(14,'tail light',2),(15,'steering wheel',1),(16,'leather seat',1),(17,'faux leather seat',1),(18,'cheetah print upholstery',1),(19,'tire',2),(20,'hub cap',2),(21,'Synthetic Oi',2);
/*!40000 ALTER TABLE `parts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchaseorder`
--

DROP TABLE IF EXISTS `purchaseorder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchaseorder` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rid` int NOT NULL,
  `total` double(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rid` (`rid`),
  CONSTRAINT `purchaseorder_ibfk_1` FOREIGN KEY (`rid`) REFERENCES `repairs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchaseorder`
--

LOCK TABLES `purchaseorder` WRITE;
/*!40000 ALTER TABLE `purchaseorder` DISABLE KEYS */;
INSERT INTO `purchaseorder` VALUES (1,84,0.00),(2,97,0.00),(3,77,0.00),(4,99,0.00),(5,79,0.00),(6,91,0.00),(7,78,0.00),(8,96,0.00),(9,98,0.00),(10,87,0.00),(11,89,0.00),(12,88,0.00),(13,82,0.00),(14,83,0.00),(15,90,0.00);
/*!40000 ALTER TABLE `purchaseorder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `repairmode`
--

DROP TABLE IF EXISTS `repairmode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `repairmode` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descript` varchar(1000) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `repairmode`
--

LOCK TABLES `repairmode` WRITE;
/*!40000 ALTER TABLE `repairmode` DISABLE KEYS */;
INSERT INTO `repairmode` VALUES (1,'End-to-end Inspection'),(2,'Rotate Tires'),(3,'Change Tires'),(4,'Oil change'),(5,'wiper replacement'),(6,'Car Wash'),(7,'Final Inspection'),(8,'Hub cap replacement'),(9,'reupholster driver seat'),(10,'reupholster passenger seat'),(11,'replace tail lights'),(12,'replace front lamps'),(13,'refill wiper fluid'),(14,'replace brakes');
/*!40000 ALTER TABLE `repairmode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `repairs`
--

DROP TABLE IF EXISTS `repairs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `repairs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vid` int NOT NULL,
  `tid` int NOT NULL,
  `rid` int DEFAULT NULL,
  `dateService` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `rid` (`rid`),
  KEY `tid` (`tid`),
  KEY `vid` (`vid`),
  CONSTRAINT `repairs_ibfk_1` FOREIGN KEY (`tid`) REFERENCES `technician` (`id`),
  CONSTRAINT `repairs_ibfk_2` FOREIGN KEY (`vid`) REFERENCES `vehicle` (`id`),
  CONSTRAINT `repairs_ibfk_3` FOREIGN KEY (`rid`) REFERENCES `repairmode` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `repairs`
--

LOCK TABLES `repairs` WRITE;
/*!40000 ALTER TABLE `repairs` DISABLE KEYS */;
INSERT INTO `repairs` VALUES (76,1,1,1,'2023-10-01'),(77,1,1,3,'2023-10-01'),(78,1,2,4,'2023-10-01'),(79,1,2,8,'2023-10-01'),(80,1,1,7,'2023-10-01'),(81,2,1,1,'2023-09-09'),(82,2,1,9,'2023-09-18'),(83,2,1,10,'2023-09-18'),(84,2,1,6,'2023-09-18'),(85,2,1,7,'2023-09-18'),(86,3,3,1,'2023-08-29'),(87,3,3,14,'2023-08-29'),(88,3,3,11,'2023-08-29'),(89,3,3,12,'2023-09-01'),(90,3,3,5,'2023-09-01'),(91,3,1,8,'2023-09-01'),(92,3,1,7,'2023-09-01'),(93,4,2,1,'2023-10-10'),(94,4,2,7,'2023-10-10'),(95,5,1,1,'2023-08-08'),(96,5,1,4,'2023-08-08'),(97,5,3,6,'2023-08-08'),(98,5,3,13,'2023-08-08'),(99,5,2,3,'2023-08-10'),(100,5,1,7,'2023-08-10');
/*!40000 ALTER TABLE `repairs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician`
--

DROP TABLE IF EXISTS `technician`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(255) NOT NULL,
  `lname` varchar(255) NOT NULL,
  `dateHired` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician`
--

LOCK TABLES `technician` WRITE;
/*!40000 ALTER TABLE `technician` DISABLE KEYS */;
INSERT INTO `technician` VALUES (1,'J.','Doe','2009-01-01'),(2,'Kris','Topher','2010-02-02'),(3,'Per','Son','2022-05-05');
/*!40000 ALTER TABLE `technician` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicle`
--

DROP TABLE IF EXISTS `vehicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicle` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vOwner` int NOT NULL,
  `VIN` varchar(30) NOT NULL,
  `make` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `manuYear` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  UNIQUE KEY `VIN` (`VIN`),
  KEY `vOwner` (`vOwner`),
  CONSTRAINT `vehicle_ibfk_1` FOREIGN KEY (`vOwner`) REFERENCES `customer` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicle`
--

LOCK TABLES `vehicle` WRITE;
/*!40000 ALTER TABLE `vehicle` DISABLE KEYS */;
INSERT INTO `vehicle` VALUES (1,1,'123123','Chevy','Tahoe',2023),(2,1,'321321','Nissan','Altima',2014),(3,2,'ABCABC','Ford','F150',2020),(4,3,'BCABCA','Nissan','Sentra',2015),(5,4,'XYZXYZ','Tesla','Model 3',2022);
/*!40000 ALTER TABLE `vehicle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vName` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor`
--

LOCK TABLES `vendor` WRITE;
/*!40000 ALTER TABLE `vendor` DISABLE KEYS */;
INSERT INTO `vendor` VALUES (1,'O\'Malley Parts','(904)-123-1234'),(2,'Callahan Auto','(123)-321-3210');
/*!40000 ALTER TABLE `vendor` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-10-05 12:57:36
