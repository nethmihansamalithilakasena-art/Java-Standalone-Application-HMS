-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: hospital_management_system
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
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `appointment_id` varchar(20) NOT NULL,
  `patient_id` varchar(20) DEFAULT NULL,
  `doctor_id` varchar(20) DEFAULT NULL,
  `appointment_date` date DEFAULT (curdate()),
  `appointment_time` time DEFAULT (curtime()),
  PRIMARY KEY (`appointment_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE,
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES ('A001','P002','D001','2026-02-05','19:49:02'),('A003','P001','D001','2026-02-05','19:43:48'),('A006','P012','D002','2026-02-06','12:03:46'),('A007','P001','D001','2026-02-06','13:49:29');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `room_number` varchar(10) DEFAULT NULL,
  `availability_time` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES ('D001','Dr. Sunil Perera','Cardiology','MBBS, MD','0771234567','101','08:00 - 12:00'),('D002','Dr. Saman Kumara','Neurology','MBBS, PhD','0712345678','102','09:00 - 13:00'),('D003','Dr. Nilanthi Silva','Pediatrics','MBBS, DCH','0773344556','205','14:00 - 17:00'),('D004','Dr. Aruna Perera','Orthopedics','MBBS, MS','0759988776','301','08:00 - 11:00'),('D005','Dr. Lasanthi de Silva','Dermatology','MBBS, MD','0715566778','105','15:00 - 19:00'),('D006','Dr. Mahesh Perera','Cardiology','MBBS, MD','0771122330','101','08:00 - 12:00'),('D007','Dr. Sanduni Silva','Neurology','MBBS, PhD','0712233441','102','09:00 - 13:00'),('D008','Dr. Rohan Jayasinghe','Pediatrics','MBBS, DCH','0753344552','205','14:00 - 17:00'),('D009','Dr. Priyantha Fonseka','Orthopedics','MBBS, MS','0774455663','301','08:00 - 11:00'),('D010','Dr. Nirosha de Alwis','Dermatology','MBBS, MD','0715566774','105','15:00 - 19:00'),('D011','Dr. Chaminda Bandara','General Medicine','MBBS','0756677885','103','10:00 - 14:00'),('D012','Dr. Anula Wickramasinghe','Gynecology','MBBS, MS','0777788996','402','09:00 - 12:00'),('D013','Dr. Kasun Rajapakshe','ENT','MBBS, DLORL','0718899007','201','13:00 - 16:00'),('D014','Dr. Ishara Gunawardena','Psychiatry','MBBS, MD','0759900118','505','16:00 - 20:00'),('D015','Dr. Sunil Hettiarachchi','Urology','MBBS, MS','0771234569','305','07:00 - 10:00'),('D016','Dr. Aruna Kumara','Cardiology','MBBS, MD','0771234501','101','08:00 - 12:00'),('D017','Dr. Shirani Perera','Neurology','MBBS, PhD','0712233402','102','09:00 - 13:00'),('D018','Dr. Nuwan Silva','Pediatrics','MBBS, DCH','0753344503','205','14:00 - 17:00'),('D019','Dr. Malkanthi Jayasinghe','Orthopedics','MBBS, MS','0774455604','301','08:00 - 11:00'),('D020','Dr. Ruwan Fonseka','Dermatology','MBBS, MD','0715566705','105','15:00 - 19:00'),('D021','Dr. Deepthi de Alwis','General Medicine','MBBS','0756677806','103','10:00 - 14:00'),('D022','Dr. Kamal Bandara','Gynecology','MBBS, MS','0777788907','402','09:00 - 12:00'),('D023','Dr. Sunethra Wickramasinghe','ENT','MBBS, DLORL','0718899008','201','13:00 - 16:00'),('D024','Dr. Thilini Rajapakshe','Psychiatry','MBBS, MD','0759900109','505','16:00 - 20:00'),('D025','Dr. Sanjeewa Gunawardena','Urology','MBBS, MS','0771234510','305','07:00 - 10:00'),('D026','Dr. Anura Hettiarachchi','Oncology','MBBS, MD','0712345611','401','08:00 - 11:00'),('D027','Dr. Kanthi Fernando','Ophthalmology','MBBS, DO','0753344512','202','13:00 - 15:00'),('D028','Dr. Saman Rathnayake','Endocrinology','MBBS, MD','0774455613','303','10:00 - 13:00'),('D029','Dr. Nilu Peiris','Gastroenterology','MBBS, MD','0715566714','108','14:00 - 18:00'),('D030','Dr. Asela Mendis','Radiology','MBBS, MD','0756677815','B1-01','09:00 - 17:00');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `patient_id` varchar(20) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `admission_date` date DEFAULT (curdate()),
  `address` text,
  `doctor_name` varchar(100) DEFAULT NULL,
  `doctor_id` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES ('P001','Anura Kumara',45,'Male','O+','0719876543','2026-02-05','Colombo 07',NULL,'D001'),('P002','Saman Perera',50,'Male','B+','0375478965','2026-02-05','Kurunegala',NULL,'D001'),('P003','Samanali Bandara',35,'Female','A-','0754859456','2026-02-06','',NULL,'D001'),('P006','Dilini Perera',28,'Female','O+','075489623','2026-02-06','',NULL,'D001'),('P012','Amali Karunathilaka',27,'Female','B+','0784569312','2026-02-06','Kandy',NULL,'D002');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `security_question` varchar(255) DEFAULT NULL,
  `answer` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','1234','What is your pet name?','Buddy');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-07 23:33:51
