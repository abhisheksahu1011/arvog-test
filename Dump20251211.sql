CREATE DATABASE  IF NOT EXISTS `webstore` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `webstore`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: webstore
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `admin_details`
--

DROP TABLE IF EXISTS `admin_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mob_number` bigint NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  UNIQUE KEY `mob_number_UNIQUE` (`mob_number`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_details`
--

LOCK TABLES `admin_details` WRITE;
/*!40000 ALTER TABLE `admin_details` DISABLE KEYS */;
INSERT INTO `admin_details` VALUES (1,'abhishek','$2b$10$3B6HBYdmpt3.Dj0V03z4HOFYgY2uTcRR0F2czNl4UhGhxAcQKs1Va',9146577629,'sahuabhishek1011@gmail.com');
/*!40000 ALTER TABLE `admin_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `image1` varchar(255) DEFAULT NULL,
  `image2` varchar(255) DEFAULT NULL,
  `image3` varchar(255) DEFAULT NULL,
  `image4` varchar(255) DEFAULT NULL,
  `image5` varchar(255) DEFAULT NULL,
  `length` decimal(10,2) DEFAULT NULL,
  `width` decimal(10,2) DEFAULT NULL,
  `height` decimal(10,2) DEFAULT NULL,
  `weight` decimal(10,2) DEFAULT NULL,
  `countryOfOrigin` varchar(100) DEFAULT NULL,
  `manufacturer` varchar(100) DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category`),
  KEY `idx_brand` (`brand`),
  KEY `idx_sku` (`sku`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'teddy','asdfghjklasdfghjklasdfghjkl,mnbvcxdertyui iuhgvcxswerfgbn mkiuytredcvb ','Khelhelene','',55.00,55,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727594329/bur5cgsnyqbhi562kniw.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727594330/gcyut041hj4yyfwzb6qk.jpg','null','null','null',22.00,22.00,22.00,122.00,'in','dfghjk','jbguygu','2024-09-29 07:18:49'),(2,'teddy','FLIP OVER: Puppy can walk, sit, run, turns and also do somersaults in the air. There is an adjustment switch near the tail, which helps the puppy lands properly after jumping and Flipping.\r\nMATERIALISTIC FEATURE: Made from soft plush material outside. ABS plastic body inside.\r\nPLEASE NOTE:- IF THE PUPPY DOES NOT STAND ON ITS OWN AFTER TAKING COMPLETE SOMESAULT, PLEASE ADJUST THE TAILS OF THE DOG ACCORDINGLY, THERE ARE ADJUSTMENTS AVAILABLE IN THE PUPPY\'S TAIL\r\nThis toy uses 2 AA batteries which are not included in the package','indian','',555.00,55,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603854/oex6e4s93vrnf5taylgx.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603855/onqmiumpe4tbvbxczxej.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603856/wcjqmkdhoaesfcpnq9tc.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603857/hzsrhyhq4pygwxiqnuwz.jpg',NULL,525.00,55.00,5.00,55.00,'in','test','toy','2024-09-29 09:57:37'),(3,'teddy','FLIP OVER: Puppy can walk, sit, run, turns and also do somersaults in the air. There is an adjustment switch near the tail, which helps the puppy lands properly after jumping and Flipping.\r\nMATERIALISTIC FEATURE: Made from soft plush material outside. ABS plastic body inside.\r\nPLEASE NOTE:- IF THE PUPPY DOES NOT STAND ON ITS OWN AFTER TAKING COMPLETE SOMESAULT, PLEASE ADJUST THE TAILS OF THE DOG ACCORDINGLY, THERE ARE ADJUSTMENTS AVAILABLE IN THE PUPPY\'S TAIL\r\nThis toy uses 2 AA batteries which are not included in the package','indian','',555.00,55,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603877/m4hkvwgcwdzjclckxylz.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603878/rjctsxafcyq61bxcq50k.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603879/snqjug64ajtl8sgoihgc.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603880/jkwr6nqmi7h3yxwpvs5r.jpg',NULL,525.00,55.00,5.00,55.00,'in','test','toy','2024-09-29 09:58:00'),(12,'Babique Plush Soft Toy','Soft cute teddy for kids','Babique','toys',299.00,10,'SKU001',NULL,NULL,NULL,NULL,NULL,20.00,10.00,15.00,200.00,'IN','Babique Brand','kids-toy','2025-12-11 08:15:10'),(13,'Samsung Fresh Phone','Latest Android smartphone','Samsung','electronics',15999.00,20,'SKU002',NULL,NULL,NULL,NULL,NULL,15.00,7.00,1.00,180.00,'KR','Samsung Corp','mobile','2025-12-11 08:15:10'),(14,'Nike Running Shoes','Lightweight running shoes','Nike','fashion',3499.00,15,'SKU003',NULL,NULL,NULL,NULL,NULL,30.00,20.00,12.00,800.00,'US','Nike Sports','running','2025-12-11 08:15:10'),(15,'Apple iPad Mini','Small tablet for everyday use','Apple','electronics',29999.00,5,'SKU004',NULL,NULL,NULL,NULL,NULL,20.00,13.00,7.00,300.00,'US','Apple Inc','tablet','2025-12-11 08:15:10'),(16,'Kids Study Table','Wooden study table for kids','Olive Furniture','furniture',2499.00,8,'SKU005',NULL,NULL,NULL,NULL,NULL,60.00,40.00,60.00,5000.00,'IN','Olive Wood','furniture-kids','2025-12-11 08:15:10');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_cat`
--

DROP TABLE IF EXISTS `product_cat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_cat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uuid` int NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_cat`
--

LOCK TABLES `product_cat` WRITE;
/*!40000 ALTER TABLE `product_cat` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_cat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_details`
--

DROP TABLE IF EXISTS `user_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_details` (
  `user_id` varchar(45) DEFAULT NULL,
  `user_name` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `new_p` varchar(255) DEFAULT NULL,
  `mobile` bigint DEFAULT NULL,
  `email_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_name`),
  UNIQUE KEY `mobile_UNIQUE` (`mobile`),
  UNIQUE KEY `email_id_UNIQUE` (`email_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_details`
--

LOCK TABLES `user_details` WRITE;
/*!40000 ALTER TABLE `user_details` DISABLE KEYS */;
INSERT INTO `user_details` VALUES ('9149_te','test','pass','pass',9146577629,'test@hamil.com');
/*!40000 ALTER TABLE `user_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'webstore'
--

--
-- Dumping routines for database 'webstore'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-11 15:41:14
