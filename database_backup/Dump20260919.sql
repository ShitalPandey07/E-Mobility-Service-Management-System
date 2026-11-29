CREATE DATABASE  IF NOT EXISTS `emobility_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `emobility_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: emobility_db
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'Admin','admin@emobility.com','scrypt:32768:8:1$bXkouCnYruZmKG1T$3752934384ce38862c7c2beeebdf8b4e63727242a037e65c3976696b9a57dd1f38564a4489e35f3406e6de11a976a7009fdcfa5ae4f47bedb751bd944c546a50');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `vehicle_id` int NOT NULL,
  `station_id` int NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` varchar(20) NOT NULL,
  `status` varchar(20) DEFAULT 'Confirmed',
  PRIMARY KEY (`booking_id`),
  KEY `user_id` (`user_id`),
  KEY `vehicle_id` (`vehicle_id`),
  KEY `station_id` (`station_id`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`vehicle_id`),
  CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`station_id`) REFERENCES `charging_stations` (`station_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,1,1,2,'2026-08-04','05:00 PM','Cancelled'),(2,1,1,2,'2026-08-04','05:00 PM','Cancelled'),(3,1,1,1,'2026-08-22','03:00 PM','Cancelled'),(4,1,1,1,'2026-08-02','11:00 AM','Confirmed'),(5,1,1,2,'2026-08-09','03:00 PM','Confirmed'),(6,1,1,1,'2026-08-09','05:00 PM','Confirmed'),(7,1,1,1,'2026-08-02','01:00 PM','Confirmed'),(8,1,1,2,'2026-08-04','05:00 PM','Confirmed'),(9,5,3,2,'2026-09-29','05:00 PM','Confirmed'),(10,5,3,1,'2026-09-03','04:00 PM','Confirmed'),(11,5,3,1,'2026-09-03','04:00 PM','Confirmed'),(12,6,4,2,'2026-09-26','01:00 PM','Cancelled'),(13,5,3,1,'2026-10-03','11:00 AM','Confirmed'),(14,5,3,1,'2026-10-03','11:00 AM','Confirmed'),(15,7,6,2,'2026-09-22','01:00 PM','Cancelled'),(16,7,7,2,'2026-09-23','01:00 PM','Confirmed'),(17,14,8,1,'2026-09-23','03:00 PM','Confirmed'),(18,14,8,2,'2026-09-26','11:00 AM','Confirmed');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `charging_stations`
--

DROP TABLE IF EXISTS `charging_stations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `charging_stations` (
  `station_id` int NOT NULL AUTO_INCREMENT,
  `station_name` varchar(100) NOT NULL,
  `location` varchar(150) NOT NULL,
  `connector_type` varchar(50) DEFAULT NULL,
  `availability` varchar(20) DEFAULT 'Available',
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  PRIMARY KEY (`station_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `charging_stations`
--

LOCK TABLES `charging_stations` WRITE;
/*!40000 ALTER TABLE `charging_stations` DISABLE KEYS */;
INSERT INTO `charging_stations` VALUES (1,'City Center Charging Station','MG Road, City Center','Type 2','Available',19.05960000,72.82950000),(2,'Highway Charging Station','National Highway 48','CCS','Available',19.11970000,72.84680000),(3,'Green Park Charging Station','Green Park Avenue','Type 2','Available',19.11760000,72.90600000);
/*!40000 ALTER TABLE `charging_stations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_messages` (
  `message_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `subject` varchar(150) DEFAULT NULL,
  `message` text NOT NULL,
  `submitted_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`message_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (1,'Shital pandey','panju2026@gmail.com','09860600336','sjks','dksl','2026-09-15 00:09:19'),(2,'avi pandey','avi@gmail.com','976543210','charging','my car is not properly charging','2026-09-18 08:24:14');
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favourite_stations`
--

DROP TABLE IF EXISTS `favourite_stations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favourite_stations` (
  `favourite_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `station_id` int NOT NULL,
  `added_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`favourite_id`),
  KEY `user_id` (`user_id`),
  KEY `station_id` (`station_id`),
  CONSTRAINT `favourite_stations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `favourite_stations_ibfk_2` FOREIGN KEY (`station_id`) REFERENCES `charging_stations` (`station_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favourite_stations`
--

LOCK TABLES `favourite_stations` WRITE;
/*!40000 ALTER TABLE `favourite_stations` DISABLE KEYS */;
INSERT INTO `favourite_stations` VALUES (1,1,2,'2026-08-29 05:54:51'),(2,1,2,'2026-08-29 05:55:16'),(3,1,2,'2026-08-29 05:55:18'),(4,1,1,'2026-08-29 06:35:46'),(5,7,2,'2026-09-16 09:18:09'),(6,14,2,'2026-09-18 07:17:16');
/*!40000 ALTER TABLE `favourite_stations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `user_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) DEFAULT 'Success',
  `payment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  KEY `booking_id` (`booking_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`),
  CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,6,1,200.00,'Success','2026-08-29 06:36:05'),(2,7,1,200.00,'Success','2026-08-29 06:36:51'),(3,8,1,200.00,'Success','2026-08-29 10:30:46'),(4,9,5,200.00,'Success','2026-09-10 12:07:22'),(5,11,5,200.00,'Success','2026-09-15 00:22:31'),(6,12,6,200.00,'Success','2026-09-15 00:29:54'),(7,13,5,200.00,'Success','2026-09-15 00:47:02'),(8,15,7,200.00,'Success','2026-09-16 09:18:21'),(9,16,7,200.00,'Success','2026-09-16 09:20:48'),(10,17,14,200.00,'Success','2026-09-18 07:16:52'),(11,18,14,200.00,'Success','2026-09-18 07:17:36');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `station_id` int NOT NULL,
  `rating` int NOT NULL,
  `comment` text,
  `review_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `user_id` (`user_id`),
  KEY `station_id` (`station_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`station_id`) REFERENCES `charging_stations` (`station_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,14,2,4,'good','2026-09-18 10:16:55'),(2,8,2,5,'','2026-09-19 09:58:36');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `register_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Shital pandey','pandeyshital07@gmail.com','09860600336','scrypt:32768:8:1$55MsD3f8xm1s2WqP$6ba3a2642e4239f809adf7c96912668142da028e243a71473baaf6ea4f5dd08ab2d2f1c01ee50b7ececaf33e3740b44a2ea071ca855c274be0aff1e94a55d0c0','2026-08-26 05:39:01'),(2,'rohit','rohi@gmail','9987967071','scrypt:32768:8:1$fAMutD9Hy8IGXXXa$d507edc29900d767d2418305d3e5d1a6cdfe3aabbd2f202fdf06b9b0f8c3d7b1f555f70bd30f14efe86a8cc65477b6d1b6328c4e1ff18bb7b105a767e678bbd1','2026-09-09 11:43:14'),(3,'rohit','rohi@gmail.com','9987967071','scrypt:32768:8:1$IVMo8tgJHSSU9ctR$d1fc428e0deb8ed40de4cdbcd68591a61bf3878aa43fa616a8fae86477dcb870460a9d644694c2a9fc37655422449870b3f071a05543635ab9423b39f1b07f68','2026-09-09 11:45:15'),(5,'rohit','rohit@gmail.com','9987967071','scrypt:32768:8:1$fXXxGLpivnKd8jmp$a91d1c0614001d5a31bdf564537859f6095ba52c7fd326ac4a3cb0e4474130d32bfd0dcb6480f37f3047ecdc9b0eec256a7fd70490cca7207cf78c879de8dd88','2026-09-09 11:50:10'),(6,'radha','ra@gmail.com','4545678900','scrypt:32768:8:1$3W8Ks0D7DiX9bO4l$c92782461322b68c7ec4eee53d610ae50cca84e833429e4b94e25859d8beece34ff055edc20971ca516380344859544d02f77c0f427b5a580d57c1a043403926','2026-09-15 00:26:35'),(7,'kajal rai','ka@gmail.com','9860600336','scrypt:32768:8:1$hOxdclbiWj5r9vKr$5b059dbe10a1d11d11b344697284e9cf45b1ea41051897359c071e9b90bba1418ac36fce4fc2c516f90a138829c99d495a7b3768700d0355c8d8ca1c120501f9','2026-09-16 08:56:00'),(8,'prince ','prince3243@gmail.com','8104035817','scrypt:32768:8:1$oWCFiaHGFaf5RnJo$a7ee6016344b6158b1649513aaf527ad5b105e4eb01530d82a5c633cdb4882c2ab3238b4fd87917d715bdab7fa0eb96fea310b186e24ac22a6a0dcbc00a0503a','2026-09-18 03:47:12'),(11,'pratham','pratham3243@gmail.com','8554321047','scrypt:32768:8:1$WFmvBA3FElWNzsWI$4bc3559f74fb2f68b434a7cdaa4a851ab4a9e7620aee67358993b08724b61f01ef61769347b56ee5ac6d8860910ff76d8ea14bd6bbde2652cb84a166dd2faec3','2026-09-18 03:58:24'),(13,'prath','prath3243@gmail.com','8554321047','scrypt:32768:8:1$nzSN82r117InstK1$0e8e2664a99a26fbd1205c3f7fe5b3c13af73af8c0fc2229cb5216220ca41c7e54d096eb97b2be99dacb76b428299b1cf4d199b4c77d04954cf65b5891845690','2026-09-18 04:01:42'),(14,'avi','avi@gmail.com','9987967074','scrypt:32768:8:1$ywQY2rxDT9fqCP5s$325640bc397a5081d502bf4d38dd1ecd83b36367c09d8a07d0e70930524191a692f78b2170874ce9db6e17526668a65ca420b0b6546fd0abc7b7455dee3f1a6d','2026-09-18 04:04:21'),(15,'ayush','ay@gmail.com','9876543210','scrypt:32768:8:1$dHuGC3tvBAkD6uVS$d2f4c455a5a3446f40a498e6161f9660c688956851c8ce4367ddcd05ce6ab6413ee073c4c7948b66d76c60ef50322d7e54c5f9aa88ff60f7db134497c52d4534','2026-09-18 04:16:22'),(17,'reena karan','reena@gmail.com','1234567890','scrypt:32768:8:1$GRJHj0OKGR8IoJOS$dd2c007c260499bfea0cfc80709b52414a67ddd391a9aa55c8f3e98718f2d82df9c6a51454074bd7205b5842bc410390678405a990282b827f58ddcc5b8969c2','2026-09-19 10:32:25'),(19,'reena karan','reenaaa@gmail.com','1234567890','scrypt:32768:8:1$NXxcl6qPTLVfK7Za$a02b3de8cc4bb0aa4a71512f8917b920ea12a9388221c9d6350110628f522bf479588b5136466a0dae6412c7570b109d4a7cd7b0c5aa8d1a771b40fc816390f1','2026-09-19 10:35:34');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicles`
--

DROP TABLE IF EXISTS `vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicles` (
  `vehicle_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `vehicle_name` varchar(50) NOT NULL,
  `vehicle_number` varchar(20) NOT NULL,
  `battery_capacity` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`vehicle_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `vehicles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicles`
--

LOCK TABLES `vehicles` WRITE;
/*!40000 ALTER TABLE `vehicles` DISABLE KEYS */;
INSERT INTO `vehicles` VALUES (1,1,'inova','2Mh09','50 kWh'),(2,1,'inova','2Mh09','50 kWh'),(3,5,'taa','mh07','50 kwh'),(4,6,'nexon','mhgh','50 kwh'),(5,6,'nexon','mhgh','50 kwh'),(6,7,'mercedes','kagh','60 kWH'),(7,7,'mercedes','kagh','60 kWH'),(8,14,'Tata Nexon EV','009','50 kwh');
/*!40000 ALTER TABLE `vehicles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-09-19 16:48:31
