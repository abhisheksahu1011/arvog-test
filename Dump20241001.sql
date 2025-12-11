CREATE DATABASE  IF NOT EXISTS `webstore` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `webstore`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: webstore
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
-- Table structure for table `admin_details`
--

DROP TABLE IF EXISTS `admin_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_details` (
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mob_number` bigint NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`username`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  UNIQUE KEY `mob_number_UNIQUE` (`mob_number`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_details`
--

LOCK TABLES `admin_details` WRITE;
/*!40000 ALTER TABLE `admin_details` DISABLE KEYS */;
INSERT INTO `admin_details` VALUES ('kanchan','$2b$10$jKQgG8GlmvE9stoGHQxfM.tXHAoZJn3dPcrj2gvvseoB.ukg2pct6',9142261679,'a.sahua@gma.com'),('test','$2b$10$YAuBA39SilrtFeG8GtP6Ae/OGR8LeGvBxIa4ORvxBiV3rToAj1TTu',9146577629,'sahuabhoshek1011@gmail.com');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'teddy','asdfghjklasdfghjklasdfghjkl,mnbvcxdertyui iuhgvcxswerfgbn mkiuytredcvb ','Khelhelene','fashion',55.00,55,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727594329/bur5cgsnyqbhi562kniw.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727594330/gcyut041hj4yyfwzb6qk.jpg','null','null','null',22.00,22.00,22.00,122.00,'in','dfghjk','jbguygu','2024-09-29 07:18:49'),(2,'teddy','FLIP OVER: Puppy can walk, sit, run, turns and also do somersaults in the air. There is an adjustment switch near the tail, which helps the puppy lands properly after jumping and Flipping.\r\nMATERIALISTIC FEATURE: Made from soft plush material outside. ABS plastic body inside.\r\nPLEASE NOTE:- IF THE PUPPY DOES NOT STAND ON ITS OWN AFTER TAKING COMPLETE SOMESAULT, PLEASE ADJUST THE TAILS OF THE DOG ACCORDINGLY, THERE ARE ADJUSTMENTS AVAILABLE IN THE PUPPY\'S TAIL\r\nThis toy uses 2 AA batteries which are not included in the package','indian','fashion',555.00,55,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603854/oex6e4s93vrnf5taylgx.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603855/onqmiumpe4tbvbxczxej.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603856/wcjqmkdhoaesfcpnq9tc.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603857/hzsrhyhq4pygwxiqnuwz.jpg',NULL,525.00,55.00,5.00,55.00,'in','test','toy','2024-09-29 09:57:37'),(3,'teddy','FLIP OVER: Puppy can walk, sit, run, turns and also do somersaults in the air. There is an adjustment switch near the tail, which helps the puppy lands properly after jumping and Flipping.\r\nMATERIALISTIC FEATURE: Made from soft plush material outside. ABS plastic body inside.\r\nPLEASE NOTE:- IF THE PUPPY DOES NOT STAND ON ITS OWN AFTER TAKING COMPLETE SOMESAULT, PLEASE ADJUST THE TAILS OF THE DOG ACCORDINGLY, THERE ARE ADJUSTMENTS AVAILABLE IN THE PUPPY\'S TAIL\r\nThis toy uses 2 AA batteries which are not included in the package','indian','fashion',555.00,55,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603877/m4hkvwgcwdzjclckxylz.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603878/rjctsxafcyq61bxcq50k.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603879/snqjug64ajtl8sgoihgc.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727603880/jkwr6nqmi7h3yxwpvs5r.jpg',NULL,525.00,55.00,5.00,55.00,'in','test','toy','2024-09-29 09:58:00'),(4,'Babique Plush Soft Toy Cute Kids Animal Home Decor Boys/Girls/Baby (28 Cm, Monkey)','Made out of non-toxic polyester and fur fabrics of good quality\r\nSoft and Cuddly filling, Huggable and loveable for someone special, Teach your loved one the act of hugging with the help of these teddies\r\nExcellent Poly-staple & conjugate filling fiber used has good resiliency making it most appropriate for machine or hand wash','Stuffed Animals','fashion',555.00,555,'555','https://res.cloudinary.com/dgghab9b7/image/upload/v1727604670/vxz7iv2w8cbqaprs8vdp.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727604671/auxu8kwbvquxbiyfmeib.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727604672/bzrfkuapl7vai6k9uwdj.jpg','https://res.cloudinary.com/dgghab9b7/image/upload/v1727604673/xxiqeuw5uj7jebuqheh5.jpg',NULL,2.00,5.00,5.00,8242.00,'in','Stuffed Animals','Stuffed Animals','2024-09-29 10:11:13');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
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

-- Dump completed on 2024-10-01 21:56:41
