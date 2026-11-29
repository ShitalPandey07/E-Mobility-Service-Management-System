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
INSERT INTO `bookings` VALUES (1,1,1,2,'2026-08-04','05:00 PM','Cancelled'),(2,1,1,2,'2026-08-04','05:00 PM','Cancelled'),(3,1,1,1,'2026-08-22','03:00 PM','Cancelled'),(4,1,1,1,'2026-08-02','11:00 AM','Confirmed'),(5,1,1,2,'2026-08-09','03:00 PM','Confirmed'),(6,1,1,1,'2026-08-09','05:00 PM','Confirmed'),(7,1,1,1,'2026-08-02','01:00 PM','Confirmed'),(8,1,1,2,'2026-08-04','05:00 PM','Confirmed'),(9,5,3,2,'2026-09-29','05:00 PM','Confirmed'),(10,5,3,1,'2026-09-03','04:00 PM','Confirmed'),(11,5,3,1,'2026-09-03','04:00 PM','Confirmed'),(12,6,4,2,'2026-09-26','01:00 PM','Cancelled'),(13,5,3,1,'2026-10-03','11:00 AM','Confirmed'),(14,5,3,1,'2026-10-03','11:00 AM','Confirmed'),(15,7,6,5,'2026-10-25','03:00 PM','Confirmed'),(16,7,6,4,'2026-10-25','09:00 AM','Confirmed'),(17,7,6,2,'2026-10-29','05:00 PM','Confirmed'),(18,7,6,6,'2026-10-30','01:00 PM','Confirmed');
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
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `charging_stations`
--

LOCK TABLES `charging_stations` WRITE;
/*!40000 ALTER TABLE `charging_stations` DISABLE KEYS */;
INSERT INTO `charging_stations` VALUES (1,'City Center Charging Station','MG Road, City Center','Type 2','Available',19.05960000,72.82950000),(2,'Highway Charging Station','National Highway 48','CCS','Available',19.11970000,72.84680000),(3,'Green Park Charging Station','Green Park Avenue','Type 2','Available',19.21830000,72.97810000),(4,'Vasai West EV Hub','Vasai West, Palghar','CCS','Available',19.39190000,72.83970000),(5,'Vasai East Charging Point','Vasai Road East, Palghar','Type 2','Available',19.39800000,72.85900000),(6,'Virar Fast Charge','Virar West, Palghar','CCS','Available',19.45590000,72.81180000),(7,'Nalasopara Charging Station','Nalasopara East, Palghar','Type 2','Available',19.41700000,72.81900000),(8,'Borivali EV Station','Borivali West, Mumbai','CCS','Available',19.23070000,72.85670000),(9,'Kandivali Charging Hub','Kandivali West, Mumbai','Type 2','Available',19.20450000,72.85260000),(10,'Malad Mall Charging','Malad West, Mumbai','CCS','Available',19.18640000,72.84930000),(11,'Goregaon EV Point','Goregaon East, Mumbai','Type 2','Available',19.16630000,72.85260000),(12,'Powai Lake Charging','Powai, Mumbai','CCS','Available',19.11760000,72.90600000),(13,'Ghatkopar Station Charge','Ghatkopar East, Mumbai','Type 2','Available',19.08600000,72.90810000),(14,'Dadar EV Center','Dadar West, Mumbai','CCS','Available',19.01780000,72.84780000),(15,'Vashi Navi Mumbai Charging','Vashi, Navi Mumbai','Type 2','Available',19.07710000,72.99870000);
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (1,'Shital pandey','panju2026@gmail.com','09860600336','sjks','dksl','2026-09-15 00:09:19');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favourite_stations`
--

LOCK TABLES `favourite_stations` WRITE;
/*!40000 ALTER TABLE `favourite_stations` DISABLE KEYS */;
INSERT INTO `favourite_stations` VALUES (1,1,2,'2026-08-29 05:54:51'),(2,1,2,'2026-08-29 05:55:16'),(3,1,2,'2026-08-29 05:55:18'),(4,1,1,'2026-08-29 06:35:46');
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
INSERT INTO `payments` VALUES (1,6,1,200.00,'Success','2026-08-29 06:36:05'),(2,7,1,200.00,'Success','2026-08-29 06:36:51'),(3,8,1,200.00,'Success','2026-08-29 10:30:46'),(4,9,5,200.00,'Success','2026-09-10 12:07:22'),(5,11,5,200.00,'Success','2026-09-15 00:22:31'),(6,12,6,200.00,'Success','2026-09-15 00:29:54'),(7,13,5,200.00,'Success','2026-09-15 00:47:02'),(8,15,7,200.00,'Success','2026-10-25 11:14:00'),(9,17,7,200.00,'Success','2026-10-29 11:02:42'),(10,18,7,200.00,'Success','2026-10-29 11:15:32'),(11,16,7,200.00,'Success','2026-10-29 11:15:42');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Shital pandey','pandeyshital07@gmail.com','09860600336','scrypt:32768:8:1$55MsD3f8xm1s2WqP$6ba3a2642e4239f809adf7c96912668142da028e243a71473baaf6ea4f5dd08ab2d2f1c01ee50b7ececaf33e3740b44a2ea071ca855c274be0aff1e94a55d0c0','2026-08-26 05:39:01'),(2,'rohit','rohi@gmail','9987967071','scrypt:32768:8:1$fAMutD9Hy8IGXXXa$d507edc29900d767d2418305d3e5d1a6cdfe3aabbd2f202fdf06b9b0f8c3d7b1f555f70bd30f14efe86a8cc65477b6d1b6328c4e1ff18bb7b105a767e678bbd1','2026-09-09 11:43:14'),(3,'rohit','rohi@gmail.com','9987967071','scrypt:32768:8:1$IVMo8tgJHSSU9ctR$d1fc428e0deb8ed40de4cdbcd68591a61bf3878aa43fa616a8fae86477dcb870460a9d644694c2a9fc37655422449870b3f071a05543635ab9423b39f1b07f68','2026-09-09 11:45:15'),(5,'rohit','rohit@gmail.com','9987967071','scrypt:32768:8:1$fXXxGLpivnKd8jmp$a91d1c0614001d5a31bdf564537859f6095ba52c7fd326ac4a3cb0e4474130d32bfd0dcb6480f37f3047ecdc9b0eec256a7fd70490cca7207cf78c879de8dd88','2026-09-09 11:50:10'),(6,'radha','ra@gmail.com','4545678900','scrypt:32768:8:1$3W8Ks0D7DiX9bO4l$c92782461322b68c7ec4eee53d610ae50cca84e833429e4b94e25859d8beece34ff055edc20971ca516380344859544d02f77c0f427b5a580d57c1a043403926','2026-09-15 00:26:35'),(7,'Test Student','test123@gmail.com','9876543210','scrypt:32768:8:1$SBTMQmPiGioYDYnM$f521ba9417690e4df981a62f7c57ccb17d241f6a05d476f3daa2d2b18a18aa3053c601a4c65abe9e2e42e6c2535dc9bdf9bff85e1768eac27edcca0a7625e606','2026-10-25 10:22:50');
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicles`
--

LOCK TABLES `vehicles` WRITE;
/*!40000 ALTER TABLE `vehicles` DISABLE KEYS */;
INSERT INTO `vehicles` VALUES (1,1,'inova','2Mh09','50 kWh'),(2,1,'inova','2Mh09','50 kWh'),(3,5,'taa','mh07','50 kwh'),(4,6,'nexon','mhgh','50 kwh'),(5,6,'nexon','mhgh','50 kwh'),(6,7,'Tata Nexon EV','MH12AB1234',NULL);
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

-- Dump completed on 2026-10-29 17:01:04
