-- MySQL dump 10.13  Distrib 8.4.8, for Linux (x86_64)
--
-- Host: database-1.czu02eo2ohpy.ap-south-1.rds.amazonaws.com    Database: mit_media
-- ------------------------------------------------------
-- Server version	8.4.8

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '';

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fullname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `destination` varchar(255) NOT NULL,
  `checkin_date` date NOT NULL,
  `checkout_date` date NOT NULL,
  `guests` varchar(150) NOT NULL,
  `booking_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,'Priyanshu Pandey','priyanshukpandey20@gmail.com','9525219304','New Delhi','2025-03-28','2025-03-31','1','2025-03-28'),(2,'Priyanshu Pandey','pkpandey1020@gmail.com','9525219304','New Delhi','2025-03-29','2025-03-31','5','2025-03-28'),(3,'Priyanshu Pandey','akshaysinghaniyaji@gmail.com','9525219304','New Delhi','2025-04-09','2025-05-14','5','2025-03-28'),(4,'Priyanshu Pandey','pkpandey1020@gmail.com','9525219304','New Delhi','2025-03-28','2025-03-31','5','2025-03-28'),(5,'Priyanshu Pandey','rahulxeel@gmail.com','9525219304','New Delhi','2025-03-28','2025-03-29','1','2025-03-28'),(6,'Priyanshu Pandey','priyanshukpandey20@gmail.com','9525742929','New Delhi','2025-03-12','2025-03-12','1 GÃ¤ste','2025-03-28'),(7,'Priyanshu Pandey','priyanshukpandey20@gmail.com','9525742929','New Delhi','2025-03-28','2025-03-28','5+ guest','2025-03-28');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int NOT NULL,
  `student_id` varchar(110) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `student_id` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (7,21,'priyanshu755','hlo','2025-04-17 13:14:57'),(6,21,'priyanshu755','hi','2025-04-17 13:14:03'),(10,21,'priyanshu755','work noww','2025-04-17 13:28:55'),(8,21,'priyanshu755','hlo','2025-04-17 13:19:43'),(9,21,'priyanshu755','hiiiiiiiiiii','2025-04-17 13:23:47'),(11,21,'priyanshu755','ok','2025-04-17 13:28:59'),(12,21,'priyanshu755','work fast','2025-04-17 13:29:05'),(13,21,'priyanshu755','yes','2025-04-17 13:29:11'),(14,10,'priyanshu755','cong','2025-04-17 13:51:09'),(15,21,'priyanshu755','????','2025-04-18 10:28:54'),(16,16,'priyanshu755','Ok','2025-04-18 10:31:49'),(17,16,'priyanshu755','Ghghendn','2025-04-18 10:31:56'),(18,16,'priyanshu755','Shshsj jsjsjsjsj jsjsjsnsj jsjsjbsj jsjsjsj sjsnsjs jsjsbsj jdhbdh bdhdbsh jsjsnsj jsjsjsj jsjs','2025-04-18 10:32:13'),(19,0,'priyanshu755','Hi','2025-04-18 12:21:27'),(20,0,'priyanshu755','Hlo','2025-04-18 12:23:05'),(21,21,'priyanshu755','Check','2025-04-18 12:27:24'),(22,0,'priyanshu755','Hi','2025-04-18 12:28:23'),(23,17,'priyanshu755','hi','2025-04-18 12:30:42'),(24,17,'priyanshu755','Done ?','2025-04-18 12:31:31'),(25,16,'priyanshu755','Hi','2025-04-18 13:03:57'),(26,10,'saurav641','????','2025-04-18 18:23:12'),(27,12,'priyanshu755','hi','2025-04-19 10:28:46'),(28,11,'priyanshu755','work','2025-04-19 10:28:55'),(29,17,'priyanshu755','😇😇','2025-04-19 10:31:54'),(30,21,'priyanshu755','😇😇😇','2025-04-19 10:33:01'),(31,15,'priyanshu755','😇😇😇','2025-04-19 10:34:11'),(32,15,'priyanshu755','🔱📿🕉🪘𓆗 हर हर महादेव🕉️🔱','2025-04-19 10:34:45'),(33,23,'priyanshu755','Wow 😃😃','2025-04-26 23:46:49'),(34,25,'priyanshu755','😇😇😇','2025-05-25 22:55:57'),(35,27,'prach711','😇😇😇','2025-05-26 02:16:13'),(36,27,'pragya930','🥳🥳🥳','2025-05-26 02:26:10'),(37,28,'pragya930','🥳🥳🥳🥳','2025-05-26 02:26:18'),(38,27,'priyanshu755','🫠🫠🫠','2025-05-26 02:31:54'),(39,28,'priyanshu755','👌👌','2025-05-26 02:32:18'),(40,31,'pragya930','😘😘','2025-05-26 02:51:28'),(41,32,'pragya930','wow','2025-05-26 02:51:36'),(42,35,'priyanshu755','great','2025-05-29 13:19:26'),(43,36,'priyanshu755','great','2025-05-29 14:27:42'),(44,36,'saurav155','😇😇😇','2025-05-29 14:28:00');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaints` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `branch` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `submitted_at` datetime DEFAULT NULL,
  `complaint_status` enum('pending','approved') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
INSERT INTO `complaints` VALUES (1,'priyanshu755','Priyanshu Pandey  ','pkpandey1020@gmail.com','BCA','3rd Year','N/A','9525219304','Academic','Hello World!','2025-04-15 19:02:31','approved'),(3,'priyanshu755','Priyanshu Pandey  ','priyanshukpandey20@gmail.com','BCA','3rd Year','CSE','9525219304','Academic','Hello','2025-05-25 22:58:34','pending'),(4,'saurav645','Saurav Singh','sauravsuman8316@gmail.com','BCA','3rd Year','N/A','8544621967','Academic','Hello World!','2025-05-29 13:12:48','pending'),(5,'saurav155','Saurav Singh','sauravsuman8316@gmail.com','BCA','3rd Year','N/A','9525219304','Academic','Hello World!','2025-05-29 14:32:56','pending');
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sticker` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_name` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folder_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'📈','BBA','Bachelor of Business Administration','BBA','2025-05-14 12:35:51'),(2,'🛠️','B.Tech','Bachelor of Technology','BTech','2025-05-14 12:37:04'),(3,'🌾','B.Sc Agri','Bachelor of Science in Agriculture','BScAgri','2025-05-14 12:37:55'),(4,'💊','B.Pharma','Bachelor of Pharmacy','BPharma','2025-05-14 12:39:56'),(5,'🧪','D.Pharma','Diploma in Pharmacy','DPharma','2025-05-14 12:42:29'),(12,'💻','BCA','Bachelor of Computer Applications',NULL,'2025-05-29 09:01:45'),(7,'📊','MBA','Master of Business Administration','MBA','2025-05-14 12:48:27'),(8,'🖥️','MCA','Master of Computer Applications',NULL,'2025-05-14 12:50:31');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend_requests`
--

DROP TABLE IF EXISTS `friend_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `friend_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` varchar(50) NOT NULL,
  `receiver_id` varchar(50) NOT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `sender_id` (`sender_id`),
  KEY `receiver_id` (`receiver_id`)
) ENGINE=MyISAM AUTO_INCREMENT=149 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend_requests`
--

LOCK TABLES `friend_requests` WRITE;
/*!40000 ALTER TABLE `friend_requests` DISABLE KEYS */;
INSERT INTO `friend_requests` VALUES (66,'raja989','gulshan564','accepted','2025-04-17 05:06:49'),(65,'jitesh934','saurav641','accepted','2025-04-17 05:05:52'),(64,'jitesh934','raja989','accepted','2025-04-17 05:05:50'),(61,'jitesh934','pawan342','accepted','2025-04-17 05:05:46'),(62,'jitesh934','prach711','accepted','2025-04-17 05:05:47'),(106,'priyanshu755','gulshan564','accepted','2025-04-17 05:32:56'),(60,'jitesh934','pragya930','accepted','2025-04-17 05:05:45'),(129,'priyanshu755','akshay177','accepted','2025-04-26 17:26:06'),(57,'priyanshu755','saurav641','accepted','2025-04-17 05:04:09'),(59,'jitesh934','rahul853','accepted','2025-04-17 05:05:43'),(58,'jitesh934','gulshan564','accepted','2025-04-17 05:05:42'),(54,'priyanshu755','prach711','accepted','2025-04-17 05:04:04'),(53,'priyanshu755','pawan342','accepted','2025-04-17 05:04:02'),(52,'priyanshu755','pragya930','accepted','2025-04-17 05:04:01'),(51,'priyanshu755','rahul853','accepted','2025-04-17 05:03:59'),(108,'jitesh934','priyanshu755','accepted','2025-04-17 05:36:18'),(67,'raja989','rahul853','accepted','2025-04-17 05:06:51'),(125,'raja989','pragya930','accepted','2025-04-20 06:41:28'),(71,'raja989','jitesh934','accepted','2025-04-17 05:07:00'),(128,'akshay177','pragya930','pending','2025-04-26 17:25:57'),(74,'saurav641','gulshan564','accepted','2025-04-17 05:09:33'),(75,'saurav641','rahul853','accepted','2025-04-17 05:09:35'),(76,'saurav641','pragya930','accepted','2025-04-17 05:09:37'),(77,'saurav641','pawan342','accepted','2025-04-17 05:09:39'),(78,'saurav641','prach711','accepted','2025-04-17 05:09:41'),(79,'saurav641','jitesh934','accepted','2025-04-17 05:09:44'),(80,'saurav641','priyanshu755','accepted','2025-04-17 05:09:45'),(126,'akshay177','priyanshu755','accepted','2025-04-26 17:25:46'),(82,'prach711','gulshan564','accepted','2025-04-17 05:10:46'),(83,'prach711','rahul853','accepted','2025-04-17 05:10:48'),(84,'prach711','pragya930','accepted','2025-04-17 05:10:50'),(85,'prach711','pawan342','accepted','2025-04-17 05:10:51'),(86,'prach711','jitesh934','accepted','2025-04-17 05:11:05'),(87,'prach711','priyanshu755','accepted','2025-04-17 05:11:06'),(127,'akshay177','prach711','pending','2025-04-26 17:25:49'),(89,'prach711','saurav641','accepted','2025-04-17 05:11:09'),(90,'pawan342','gulshan564','accepted','2025-04-17 05:12:02'),(91,'pawan342','rahul853','accepted','2025-04-17 05:12:04'),(92,'pawan342','pragya930','accepted','2025-04-17 05:12:06'),(93,'pawan342','prach711','accepted','2025-04-17 05:12:28'),(94,'pawan342','jitesh934','accepted','2025-04-17 05:12:29'),(95,'pawan342','priyanshu755','accepted','2025-04-17 05:12:31'),(124,'raja989','prach711','pending','2025-04-20 06:41:25'),(97,'pawan342','saurav641','accepted','2025-04-17 05:12:34'),(98,'gulshan564','rahul853','accepted','2025-04-17 05:14:19'),(99,'gulshan564','pragya930','accepted','2025-04-17 05:14:20'),(100,'gulshan564','pawan342','accepted','2025-04-17 05:14:21'),(101,'gulshan564','prach711','accepted','2025-04-17 05:14:22'),(102,'gulshan564','jitesh934','accepted','2025-04-17 05:14:24'),(107,'priyanshu755','jitesh934','accepted','2025-04-17 05:33:07'),(104,'gulshan564','raja989','accepted','2025-04-17 05:14:27'),(105,'gulshan564','saurav641','accepted','2025-04-17 05:14:29'),(109,'gulshan564','priyanshu755','accepted','2025-04-17 05:37:07'),(110,'pragya930','rahul853','accepted','2025-04-17 05:38:06'),(111,'pragya930','gulshan564','accepted','2025-04-17 05:38:09'),(112,'rahul772','gulshan564','accepted','2025-04-17 06:19:50'),(113,'rahul772','jitesh934','accepted','2025-04-17 06:19:52'),(114,'rahul772','pawan342','accepted','2025-04-17 06:19:53'),(115,'rahul772','prach711','accepted','2025-04-17 06:19:54'),(116,'rahul772','pragya930','accepted','2025-04-17 06:19:56'),(117,'rahul772','priyanshu755','accepted','2025-04-17 06:19:57'),(119,'rahul772','raja989','accepted','2025-04-17 06:20:02'),(120,'rahul772','saurav641','accepted','2025-04-17 06:20:03'),(121,'rahul772','rahul853','accepted','2025-04-17 06:20:04'),(122,'priyanshu755','rahul772','accepted','2025-04-17 06:28:12'),(123,'saurav641','rahul772','pending','2025-04-18 12:18:05'),(130,'priyanshu755','raja989','pending','2025-04-26 17:50:19'),(131,'satyam400','gulshan564','pending','2025-04-26 18:03:02'),(132,'satyam400','priyanshu755','accepted','2025-04-26 18:03:08'),(133,'satyam400','raja989','pending','2025-04-26 18:08:49'),(134,'priyanshu755','abhishek593','pending','2025-05-03 19:05:35'),(135,'saurav645','abhishek593','pending','2025-05-29 07:39:58'),(136,'saurav645','akshay177','pending','2025-05-29 07:40:00'),(137,'saurav645','gulshan564','pending','2025-05-29 07:40:02'),(138,'saurav645','prach711','accepted','2025-05-29 07:40:04'),(139,'saurav645','pragya930','accepted','2025-05-29 07:40:05'),(140,'saurav645','priyanshu755','accepted','2025-05-29 07:40:06'),(141,'saurav645','rahul772','pending','2025-05-29 07:40:09'),(142,'saurav155','abhishek593','pending','2025-05-29 08:53:43'),(143,'saurav155','akshay177','pending','2025-05-29 08:53:45'),(144,'saurav155','gulshan564','pending','2025-05-29 08:53:46'),(145,'saurav155','jitesh934','pending','2025-05-29 08:53:48'),(146,'saurav155','prach711','accepted','2025-05-29 08:53:49'),(147,'saurav155','pragya930','accepted','2025-05-29 08:53:51'),(148,'saurav155','priyanshu755','accepted','2025-05-29 08:53:52');
/*!40000 ALTER TABLE `friend_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `group_messages`
--

DROP TABLE IF EXISTS `group_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `group_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(100) DEFAULT NULL,
  `message_type` enum('text','image','video','audio','emoji') DEFAULT 'text',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `media_path` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=251 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_messages`
--

LOCK TABLES `group_messages` WRITE;
/*!40000 ALTER TABLE `group_messages` DISABLE KEYS */;
INSERT INTO `group_messages` VALUES (61,'pragya930',NULL,'hi','','2025-04-14 00:04:30',0),(62,'saurav641',NULL,'Ok','','2025-04-14 00:04:53',0),(63,'saurav641',NULL,'Ok','','2025-04-14 00:04:57',0),(64,'pragya930',NULL,'ok','','2025-04-14 00:05:33',0),(65,'saurav641',NULL,'Hi','','2025-04-14 00:05:55',0),(66,'saurav641',NULL,'Ok','','2025-04-14 00:06:20',0),(67,'pragya930',NULL,'hgh','','2025-04-14 00:06:25',0),(68,'priyanshu755',NULL,'hi','','2025-04-14 00:08:03',0),(69,'pragya930',NULL,'ok','','2025-04-14 00:08:22',0),(70,'priyanshu755',NULL,'ok','','2025-04-14 00:08:27',0),(71,'saurav641',NULL,'Ok','','2025-04-14 00:08:35',0),(72,'saurav641',NULL,'Ok','','2025-04-14 00:09:33',0),(73,'priyanshu755','image','pic','Uploads/chat/1744614630_image1.jpg','2025-04-14 00:10:30',0),(74,'pragya930','video','music','Uploads/chat/1744614786_videoplayback.m4a','2025-04-14 00:13:06',0),(84,'priyanshu755',NULL,'ok','','2025-04-14 01:24:48',1),(85,'priyanshu755',NULL,'whatsapp','','2025-04-14 01:24:56',0),(114,'saurav641',NULL,'hlo','','2025-04-14 02:17:22',0),(83,'priyanshu755',NULL,'ko','','2025-04-14 01:24:42',0),(77,'saurav641',NULL,'Wow','','2025-04-14 00:16:26',0),(78,'priyanshu755',NULL,'how##','','2025-04-14 00:20:39',1),(79,'priyanshu755',NULL,'how##','','2025-04-14 00:20:39',1),(80,'saurav641',NULL,'Hlo','','2025-04-14 00:23:27',0),(81,'pragya930',NULL,'hi','','2025-04-14 00:25:55',0),(86,'priyanshu755','image','image','Uploads/chat/1744619118_1743401919_WhatsApp Image 2025-03-30 at 9.49.01 AM.jpeg','2025-04-14 01:25:18',0),(87,'pragya930','image','hi','Uploads/chat/1744619194_1744444664_photo.jpg','2025-04-14 01:26:34',1),(88,'priyanshu755','image','hlo','Uploads/chat/1744619286_1744264504_1ac9ce69-ab81-4a4f-ad6f-81fe801aeac5.jpeg','2025-04-14 01:28:06',0),(89,'prach711',NULL,'hi','','2025-04-14 01:30:35',0),(239,'priyanshu755',NULL,'Ji','','2025-05-04 00:34:07',0),(240,'priyanshu755',NULL,'😀','','2025-05-04 00:34:09',0),(91,'pragya930',NULL,'Lorem ipsum (/ËŒlÉ”Ë.rÉ™m ËˆÉªp.sÉ™m/ LOR-É™m IP-sÉ™m) is a dummy or placeholder text commonly used in graphic design, publishing, and web development. Its purpose is to permit a page layout to be designed, independently of the copy that will subsequently populate it, or to demonstrate various fonts of a typeface without meaningful text that could be distracting.  Lorem ipsum is typically a corrupted version of De finibus bonorum et malorum, a 1st-century BC text by the Roman statesman and philosopher Cicero, with words altered, added, and removed to make it nonsensical and improper Latin. The first two words themselves are a truncation of dolorem ipsum (\"pain itself\").','','2025-04-14 01:32:47',0),(92,'priyanshu755','video','music','Uploads/chat/1744619679_videoplayback.m4a','2025-04-14 01:34:40',0),(104,'pragya930',NULL,'hi','','2025-04-14 02:04:39',0),(94,'pragya930','video','videos','Uploads/chat/1744620300_WhatsApp Video 2025-04-14 at 13.59.20_370e68de.mp4','2025-04-14 01:45:00',0),(113,'priyanshu755',NULL,'hi','','2025-04-14 02:17:15',0),(110,'priyanshu755',NULL,'ok','','2025-04-14 02:08:52',0),(100,'prach711',NULL,'hi','','2025-04-14 01:55:43',0),(107,'priyanshu755',NULL,'oj','','2025-04-14 02:08:42',0),(115,'prach711',NULL,'ok','','2025-04-14 02:17:31',0),(116,'pragya930',NULL,'hi','','2025-04-14 02:17:36',0),(117,'saurav641',NULL,'ko','','2025-04-14 02:17:42',0),(118,'pragya930','image','demo','Uploads/chat/1744622281_5af7a4501524a3c937aa9f5aa4d0be62.jpg','2025-04-14 02:18:01',0),(121,'pragya930',NULL,'hi','','2025-04-14 02:44:52',0),(122,'pragya930',NULL,'hi','','2025-04-14 02:45:00',0),(123,'prach711',NULL,'hi','','2025-04-14 02:45:14',0),(124,'prach711',NULL,'ok','','2025-04-14 02:45:39',0),(125,'pragya930',NULL,'ok','','2025-04-14 02:45:44',0),(126,'priyanshu755',NULL,'yes','','2025-04-14 02:45:49',0),(127,'saurav641',NULL,'hi','','2025-04-14 02:45:55',0),(128,'priyanshu755',NULL,'hi','','2025-04-14 02:48:39',1),(129,'prach711',NULL,'ok','','2025-04-14 02:49:17',1),(130,'priyanshu755',NULL,'hi','','2025-04-14 02:49:39',1),(131,'pragya930',NULL,'hi','','2025-04-14 02:56:28',1),(132,'priyanshu755',NULL,'Hlo','','2025-04-14 02:56:37',1),(133,'priyanshu755','image','Group -Chat Done ðŸ‘ âœ…','Uploads/chat/1744624675_image (1).jpg','2025-04-14 02:57:55',0),(134,'saurav641',NULL,'hi','','2025-04-14 15:32:04',0),(135,'pragya930',NULL,'now time and date show correct','','2025-04-14 15:32:43',0),(136,'prach711',NULL,'ok','','2025-04-14 15:32:56',1),(137,'prach711',NULL,'00','','2025-04-14 15:33:08',1),(138,'pragya930',NULL,'hi','','2025-04-14 15:36:54',1),(139,'saurav641',NULL,'ok','','2025-04-14 15:37:04',0),(140,'pragya930',NULL,'hi','','2025-04-14 15:37:48',1),(141,'pragya930',NULL,'hi','','2025-04-14 15:41:56',0),(142,'pragya930',NULL,'ok','','2025-04-14 15:42:20',1),(143,'prach711',NULL,'hi','','2025-04-14 15:44:32',0),(144,'pragya930',NULL,'ok','','2025-04-14 15:44:40',0),(145,'saurav641',NULL,'ko','','2025-04-14 15:44:52',1),(146,'pragya930',NULL,'ko','','2025-04-14 15:45:03',0),(147,'prach711',NULL,'hi','','2025-04-14 15:45:12',1),(148,'pragya930',NULL,'okokokokok','','2025-04-14 15:46:35',1),(149,'priyanshu755',NULL,'hi','','2025-04-14 15:51:00',1),(150,'prach711',NULL,'hi','','2025-04-14 15:51:14',1),(151,'pragya930',NULL,'hi','','2025-04-14 15:52:17',1),(152,'pragya930',NULL,'ok','','2025-04-14 15:52:49',1),(153,'saurav641',NULL,'ok','','2025-04-14 15:53:31',1),(154,'saurav641',NULL,'ok','','2025-04-14 15:53:36',1),(155,'priyanshu755',NULL,'Okkkk','','2025-04-14 15:54:37',1),(156,'pragya930',NULL,'hi','','2025-04-14 15:54:58',1),(157,'saurav641',NULL,'okokokokokkok','','2025-04-14 15:55:46',1),(158,'pragya930',NULL,'yeeeeeeeeeeees','','2025-04-14 15:55:58',1),(159,'saurav641',NULL,'okokoko','','2025-04-14 15:56:07',1),(160,'priyanshu755',NULL,'Hi','','2025-04-14 15:57:06',1),(161,'saurav641',NULL,'hlo','','2025-04-14 15:57:47',1),(162,'saurav641','image','done','Uploads/chat/1744626528_download.png','2025-04-14 15:58:48',1),(163,'pragya930',NULL,'ok','','2025-04-14 15:59:16',1),(164,'priyanshu755',NULL,'hi','','2025-04-14 18:36:59',1),(165,'pragya930',NULL,'hi','','2025-04-14 18:38:06',1),(166,'priyanshu755',NULL,'hi','','2025-04-14 18:38:30',1),(167,'pragya930',NULL,'ok','','2025-04-14 18:38:50',1),(168,'priyanshu755',NULL,'hlo','','2025-04-14 18:38:57',1),(169,'priyanshu755',NULL,'hi','','2025-04-14 18:39:53',1),(170,'priyanshu755',NULL,'ok','','2025-04-14 18:39:57',1),(171,'priyanshu755',NULL,'Hi?','','2025-04-14 20:46:03',1),(172,'priyanshu755',NULL,'hi','','2025-04-16 11:50:34',1),(173,'priyanshu755',NULL,'hi','','2025-04-16 13:27:14',1),(174,'priyanshu755',NULL,'hi','','2025-04-16 14:39:15',1),(175,'saurav641',NULL,'You are doing very nice project.Do it fast.Best of Luck','','2025-04-16 22:07:27',0),(176,'priyanshu755',NULL,'hi','','2025-04-17 12:06:47',1),(177,'priyanshu755',NULL,'Hi','','2025-04-18 10:59:29',1),(178,'priyanshu755',NULL,'??','','2025-04-18 13:22:17',1),(179,'priyanshu755',NULL,'Hi','','2025-04-18 13:24:10',1),(180,'priyanshu755',NULL,'Hhvb ghjn gggf hhgfg hgf bgff hgf hgf bhf hgf','','2025-04-18 13:24:34',1),(181,'priyanshu755',NULL,'Hi','','2025-04-18 13:27:13',1),(182,'priyanshu755',NULL,'hi','','2025-04-18 13:29:54',1),(183,'priyanshu755',NULL,'Gg gg gv hb gb bhhh hbvbbhh g g g g tvtvt. T t. T t','','2025-04-18 13:37:51',1),(184,'priyanshu755',NULL,'Ok','','2025-04-18 13:39:04',1),(185,'priyanshu755',NULL,'Ho','','2025-04-18 13:39:13',1),(186,'priyanshu755',NULL,'Hi','','2025-04-18 13:44:46',1),(187,'priyanshu755',NULL,'?','','2025-04-18 13:49:23',1),(188,'priyanshu755',NULL,'?','','2025-04-18 13:50:03',0),(189,'priyanshu755',NULL,'😀','','2025-04-18 13:52:04',0),(190,'priyanshu755',NULL,'Hi👋','','2025-04-18 13:52:22',0),(191,'priyanshu755',NULL,'Emoji support now 🤣🤣','','2025-04-18 13:52:40',0),(192,'priyanshu755',NULL,'🌍🏛️🔥🎉😂😭','','2025-04-18 13:54:32',1),(193,'priyanshu755','','pdf','../Uploads/chat/1744965182_Admit Card (2).pdf','2025-04-18 14:03:02',1),(194,'priyanshu755','','pdf','../Uploads/chat/1744965526_Admit_Card__3_.pdf','2025-04-18 14:08:46',1),(195,'priyanshu755',NULL,'hi','','2025-04-18 14:11:42',1),(196,'priyanshu755',NULL,'hi','','2025-04-18 14:11:47',1),(197,'priyanshu755',NULL,'hi','','2025-04-18 14:12:06',1),(198,'priyanshu755','image','image','../Uploads/chat/1744965737_images.jpeg','2025-04-18 14:12:17',1),(199,'priyanshu755','image','','/Uploads/chat/1744965787_1575921059056.jpeg','2025-04-18 14:13:07',0),(200,'priyanshu755','image','img','../Uploads/chat/1744966081_images.jpeg','2025-04-18 14:18:01',1),(201,'priyanshu755',NULL,'hi','','2025-04-18 14:26:14',1),(202,'priyanshu755','image','img','/Uploads/chat/1744966587_images.jpeg','2025-04-18 14:26:27',0),(203,'priyanshu755',NULL,'😀','','2025-04-18 14:26:58',1),(204,'priyanshu755',NULL,'😀','','2025-04-18 14:27:02',1),(205,'priyanshu755',NULL,'😀','','2025-04-18 14:27:03',1),(206,'priyanshu755',NULL,'😀','','2025-04-18 14:27:14',1),(207,'priyanshu755',NULL,'😀','','2025-04-18 14:27:16',1),(208,'priyanshu755',NULL,'😀','','2025-04-18 14:27:17',1),(209,'priyanshu755',NULL,'😀','','2025-04-18 14:27:18',1),(210,'priyanshu755',NULL,'Hi','','2025-04-18 14:27:44',1),(211,'priyanshu755',NULL,'😀','','2025-04-18 14:27:46',1),(212,'priyanshu755',NULL,'😀','','2025-04-18 14:30:54',1),(213,'priyanshu755',NULL,'😀','','2025-04-18 17:30:49',1),(214,'priyanshu755',NULL,'😀','','2025-04-18 17:30:51',1),(215,'priyanshu755',NULL,'😀','','2025-04-18 17:30:57',1),(216,'saurav641',NULL,'😀','','2025-04-18 17:53:40',0),(217,'saurav641',NULL,'😀','','2025-04-18 17:53:46',0),(218,'saurav641',NULL,'Hi','','2025-04-18 18:16:55',1),(219,'priyanshu755',NULL,'How are you?','','2025-04-18 18:16:59',1),(220,'saurav641',NULL,'Fine','','2025-04-18 18:17:03',0),(221,'saurav641',NULL,'😀','','2025-04-18 18:17:19',1),(222,'priyanshu755',NULL,'What are you doing?','','2025-04-18 18:17:33',1),(223,'saurav641','image','Img','/Uploads/chat/1744980471_image (3).jpg','2025-04-18 18:17:51',1),(224,'priyanshu755',NULL,'😀','','2025-04-18 18:18:12',0),(225,'priyanshu755',NULL,'😀','','2025-04-18 18:18:15',1),(226,'priyanshu755',NULL,'Hii','','2025-04-18 18:18:52',1),(227,'saurav641',NULL,'😀','','2025-04-18 18:19:19',1),(228,'priyanshu755',NULL,'hi','','2025-04-19 17:58:04',0),(229,'priyanshu755',NULL,'hello','','2025-04-19 17:58:15',0),(230,'raja989',NULL,'Hello','','2025-04-20 12:05:33',0),(231,'saurav641',NULL,'hi','','2025-04-26 11:53:17',0),(232,'akshay177',NULL,'hello','','2025-04-26 22:52:56',0),(233,'priyanshu755',NULL,'hi','','2025-04-26 22:53:15',0),(234,'priyanshu755','image','chek','/Uploads/chat/1745688210_5af7a4501524a3c937aa9f5aa4d0be62.jpg','2025-04-26 22:53:30',0),(235,'priyanshu755',NULL,'😀','','2025-04-26 22:53:58',0),(236,'satyam400',NULL,'😗','','2025-04-26 23:32:49',0),(237,'priyanshu755',NULL,'😀','','2025-04-26 23:33:01',0),(238,'priyanshu755',NULL,'Hello satyam','','2025-04-26 23:33:17',1),(241,'priyanshu755',NULL,'hi','','2025-05-25 22:56:21',0),(242,'pragya930',NULL,'hi','','2025-05-25 23:02:47',0),(243,'saurav645',NULL,'hlo','','2025-05-29 13:11:52',0),(244,'saurav645',NULL,'😀','','2025-05-29 13:11:58',0),(245,'saurav645',NULL,'😀','','2025-05-29 13:11:59',0),(246,'saurav155',NULL,'Hlo','','2025-05-29 14:29:27',0),(247,'saurav155',NULL,'😀','','2025-05-29 14:33:56',0),(248,'priyanshu755',NULL,'😀','','2025-06-01 20:21:58',0),(249,'pragya930',NULL,'HLO','','2026-01-21 11:25:37',0),(250,'priyanshu755',NULL,'hlo','','2026-05-16 23:05:13',0);
/*!40000 ALTER TABLE `group_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `likes`
--

DROP TABLE IF EXISTS `likes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `likes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int NOT NULL,
  `student_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `liked_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `student_id` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=190 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `likes`
--

LOCK TABLES `likes` WRITE;
/*!40000 ALTER TABLE `likes` DISABLE KEYS */;
INSERT INTO `likes` VALUES (35,18,'pragya930','2025-04-09 05:43:37','2025-04-10 05:51:12'),(5,16,'pragya930','2025-04-09 05:14:31','2025-04-10 05:51:12'),(6,17,'pragya930','2025-04-09 05:14:35','2025-04-10 05:51:12'),(12,18,'saurav641','2025-04-09 05:15:25','2025-04-10 05:51:12'),(40,16,'saurav641','2025-04-09 06:02:40','2025-04-10 05:51:12'),(14,11,'saurav641','2025-04-09 05:15:40','2025-04-10 05:51:12'),(15,17,'saurav641','2025-04-09 05:15:50','2025-04-10 05:51:12'),(16,12,'saurav641','2025-04-09 05:15:55','2025-04-10 05:51:12'),(17,15,'saurav641','2025-04-09 05:15:58','2025-04-10 05:51:12'),(124,19,'priyanshu755','2025-04-15 13:59:27','2025-04-15 13:59:27'),(19,0,'saurav641','2025-04-09 05:16:14','2025-04-10 05:51:12'),(116,18,'priyanshu755','2025-04-15 13:55:38','2025-04-15 13:55:38'),(132,16,'priyanshu755','2025-04-18 07:38:18','2025-04-18 07:38:18'),(131,17,'priyanshu755','2025-04-18 07:37:13','2025-04-18 07:37:13'),(129,12,'priyanshu755','2025-04-18 05:08:25','2025-04-18 05:08:25'),(135,11,'priyanshu755','2025-04-18 11:58:45','2025-04-18 11:58:45'),(134,15,'priyanshu755','2025-04-18 11:58:39','2025-04-18 11:58:39'),(136,10,'priyanshu755','2025-04-18 13:24:35','2025-04-18 13:24:35'),(36,12,'pragya930','2025-04-09 05:47:18','2025-04-10 05:51:12'),(37,11,'pragya930','2025-04-09 05:47:21','2025-04-10 05:51:12'),(38,15,'pragya930','2025-04-09 05:47:25','2025-04-10 05:51:12'),(39,10,'pragya930','2025-04-09 05:47:28','2025-04-10 05:51:12'),(115,20,'priyanshu755','2025-04-15 13:55:25','2025-04-15 13:55:25'),(53,20,'gulshan564','2025-04-10 05:35:17','2025-04-10 05:51:12'),(54,18,'gulshan564','2025-04-10 05:35:21','2025-04-10 05:51:12'),(55,19,'gulshan564','2025-04-10 05:35:32','2025-04-10 05:51:12'),(56,16,'gulshan564','2025-04-10 05:35:35','2025-04-10 05:51:12'),(57,17,'gulshan564','2025-04-10 05:35:36','2025-04-10 05:51:12'),(58,12,'gulshan564','2025-04-10 05:35:38','2025-04-10 05:51:12'),(59,11,'gulshan564','2025-04-10 05:35:40','2025-04-10 05:51:12'),(60,15,'gulshan564','2025-04-10 05:35:42','2025-04-10 05:51:12'),(61,10,'gulshan564','2025-04-10 05:35:45','2025-04-10 05:51:12'),(62,20,'rahul853','2025-04-10 05:38:14','2025-04-10 05:51:12'),(63,18,'rahul853','2025-04-10 05:38:30','2025-04-10 05:51:12'),(64,19,'rahul853','2025-04-10 05:38:32','2025-04-10 05:51:12'),(65,16,'rahul853','2025-04-10 05:38:35','2025-04-10 05:51:12'),(66,17,'rahul853','2025-04-10 05:38:46','2025-04-10 05:51:12'),(67,12,'rahul853','2025-04-10 05:38:50','2025-04-10 05:51:12'),(68,11,'rahul853','2025-04-10 05:38:52','2025-04-10 05:51:12'),(69,15,'rahul853','2025-04-10 05:38:55','2025-04-10 05:51:12'),(70,10,'rahul853','2025-04-10 05:38:57','2025-04-10 05:51:12'),(71,20,'jitesh934','2025-04-10 05:52:26','2025-04-10 05:52:26'),(72,18,'jitesh934','2025-04-10 05:52:28','2025-04-10 05:52:28'),(73,19,'jitesh934','2025-04-10 05:52:30','2025-04-10 05:52:30'),(74,16,'jitesh934','2025-04-10 05:52:40','2025-04-10 05:52:40'),(75,17,'jitesh934','2025-04-10 05:52:43','2025-04-10 05:52:43'),(76,12,'jitesh934','2025-04-10 05:52:45','2025-04-10 05:52:45'),(77,11,'jitesh934','2025-04-10 05:52:47','2025-04-10 05:52:47'),(78,15,'jitesh934','2025-04-10 05:52:49','2025-04-10 05:52:49'),(79,10,'jitesh934','2025-04-10 05:52:51','2025-04-10 05:52:51'),(80,20,'prach711','2025-04-10 09:14:47','2025-04-10 09:14:47'),(81,18,'prach711','2025-04-10 09:15:14','2025-04-10 09:15:14'),(82,19,'prach711','2025-04-10 09:15:29','2025-04-10 09:15:29'),(83,16,'prach711','2025-04-10 09:15:31','2025-04-10 09:15:31'),(84,17,'prach711','2025-04-10 09:15:33','2025-04-10 09:15:33'),(85,12,'prach711','2025-04-10 09:15:36','2025-04-10 09:15:36'),(86,11,'prach711','2025-04-10 09:15:38','2025-04-10 09:15:38'),(87,15,'prach711','2025-04-10 09:15:41','2025-04-10 09:15:41'),(88,10,'prach711','2025-04-10 09:15:43','2025-04-10 09:15:43'),(89,20,'pawan342','2025-04-10 09:17:14','2025-04-10 09:17:14'),(90,18,'pawan342','2025-04-10 09:17:20','2025-04-10 09:17:20'),(91,19,'pawan342','2025-04-10 09:17:22','2025-04-10 09:17:22'),(92,16,'pawan342','2025-04-10 09:17:24','2025-04-10 09:17:24'),(93,17,'pawan342','2025-04-10 09:17:30','2025-04-10 09:17:30'),(94,12,'pawan342','2025-04-10 09:17:35','2025-04-10 09:17:35'),(95,11,'pawan342','2025-04-10 09:17:38','2025-04-10 09:17:38'),(96,15,'pawan342','2025-04-10 09:17:40','2025-04-10 09:17:40'),(97,10,'pawan342','2025-04-10 09:17:44','2025-04-10 09:17:44'),(99,20,'saurav641','2025-04-10 15:17:08','2025-04-10 15:17:08'),(100,10,'saurav641','2025-04-10 15:17:18','2025-04-10 15:17:18'),(101,19,'saurav641','2025-04-10 15:35:00','2025-04-10 15:35:00'),(138,21,'priyanshu755','2025-04-20 09:17:14','2025-04-20 09:17:14'),(108,21,'pragya930','2025-04-15 09:27:21','2025-04-15 09:27:21'),(125,22,'priyanshu755','2025-04-16 05:17:29','2025-04-16 05:17:29'),(137,21,'saurav641','2025-04-18 15:42:42','2025-04-18 15:42:42'),(139,23,'priyanshu755','2025-04-26 18:16:20','2025-04-26 18:16:20'),(140,23,'satyam400','2025-04-27 06:53:50','2025-04-27 06:53:50'),(141,12,'satyam400','2025-04-27 06:54:17','2025-04-27 06:54:17'),(142,24,'priyanshu755','2025-04-27 07:07:37','2025-04-27 07:07:37'),(172,25,'pragya930','2025-05-25 21:21:04','2025-05-25 21:21:04'),(144,25,'priyanshu755','2025-05-25 16:19:44','2025-05-25 16:19:44'),(147,27,'prach711','2025-05-25 20:25:49','2025-05-25 20:25:49'),(148,25,'prach711','2025-05-25 20:34:09','2025-05-25 20:34:09'),(149,24,'prach711','2025-05-25 20:34:11','2025-05-25 20:34:11'),(150,23,'prach711','2025-05-25 20:34:13','2025-05-25 20:34:13'),(151,21,'prach711','2025-05-25 20:34:15','2025-05-25 20:34:15'),(152,28,'prach711','2025-05-25 20:45:54','2025-05-25 20:45:54'),(155,27,'pragya930','2025-05-25 20:55:31','2025-05-25 20:55:31'),(156,28,'pragya930','2025-05-25 20:55:34','2025-05-25 20:55:34'),(157,24,'pragya930','2025-05-25 20:55:37','2025-05-25 20:55:37'),(158,23,'pragya930','2025-05-25 20:55:39','2025-05-25 20:55:39'),(159,27,'priyanshu755','2025-05-25 21:01:39','2025-05-25 21:01:39'),(160,28,'priyanshu755','2025-05-25 21:02:03','2025-05-25 21:02:03'),(161,31,'priyanshu755','2025-05-25 21:17:40','2025-05-25 21:17:40'),(162,32,'priyanshu755','2025-05-25 21:17:42','2025-05-25 21:17:42'),(176,33,'pragya930','2025-05-25 21:24:40','2025-05-25 21:24:40'),(173,31,'pragya930','2025-05-25 21:21:12','2025-05-25 21:21:12'),(177,34,'priyanshu755','2025-05-25 21:32:50','2025-05-25 21:32:50'),(178,33,'priyanshu755','2025-05-25 21:48:38','2025-05-25 21:48:38'),(184,27,'saurav155','2025-05-29 08:53:10','2025-05-29 08:53:10'),(185,28,'saurav155','2025-05-29 08:53:23','2025-05-29 08:53:23'),(186,36,'saurav155','2025-05-29 08:57:16','2025-05-29 08:57:16'),(183,35,'priyanshu755','2025-05-29 07:49:17','2025-05-29 07:49:17'),(189,36,'pragya930','2026-01-21 05:57:27','2026-01-21 05:57:27'),(188,36,'priyanshu755','2025-05-29 08:57:36','2025-05-29 08:57:36');
/*!40000 ALTER TABLE `likes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message_contacts`
--

DROP TABLE IF EXISTS `message_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message_contacts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message_contacts`
--

LOCK TABLES `message_contacts` WRITE;
/*!40000 ALTER TABLE `message_contacts` DISABLE KEYS */;
/*!40000 ALTER TABLE `message_contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `receiver_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `media_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `media_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_read` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,'0','0','hi','',NULL,'2025-04-19 08:27:54',0),(2,'0','0','hi','',NULL,'2025-04-19 08:32:16',0),(3,'0','0','ok','',NULL,'2025-04-19 08:32:32',0),(4,'0','0','img','images.jpeg',NULL,'2025-04-19 08:34:59',0),(5,'0','0','hi','',NULL,'2025-04-19 08:37:46',0),(6,'0','0','hi','',NULL,'2025-04-19 08:41:22',0),(7,'0','0','hi','',NULL,'2025-04-19 08:41:24',0),(8,'0','0','hlo','',NULL,'2025-04-19 08:41:37',0),(9,'priyanshu755','gulshan564','hi',NULL,NULL,'2025-04-19 08:45:02',0),(10,'priyanshu755','pragya930','hi',NULL,NULL,'2025-04-19 08:45:24',1),(11,'priyanshu755','gulshan564','hi',NULL,NULL,'2025-04-19 08:50:58',0),(12,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-19 08:51:38',1),(13,'saurav641','priyanshu755','Hlo',NULL,NULL,'2025-04-19 08:51:53',1),(14,'saurav641','priyanshu755','Ok',NULL,NULL,'2025-04-19 08:52:06',1),(15,'priyanshu755','saurav641','ok',NULL,NULL,'2025-04-19 08:52:11',1),(16,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-19 08:53:08',1),(17,'saurav641','priyanshu755','🤗',NULL,NULL,'2025-04-19 08:53:16',1),(18,'priyanshu755','saurav641','🤩',NULL,NULL,'2025-04-19 08:53:32',1),(19,'saurav641','priyanshu755','T',NULL,NULL,'2025-04-19 08:53:50',1),(20,'priyanshu755','saurav641','ok',NULL,NULL,'2025-04-19 08:53:59',1),(21,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-19 08:57:40',1),(22,'priyanshu755','saurav641','ok',NULL,NULL,'2025-04-19 08:57:43',1),(23,'saurav641','priyanshu755','Gor it',NULL,NULL,'2025-04-19 08:57:56',1),(24,'priyanshu755','saurav641','A paragraph is a distinct section of writing that focuses on a single idea or topic, typically consisting of several related sentences. It is usually indicated by an indent at the beginning of the first sentence. Paragraphs help to organize and structure writing, making it easier for readers to follow the author\'s ideas.',NULL,NULL,'2025-04-19 09:00:59',1),(26,'saurav641','priyanshu755','Hi',NULL,NULL,'2025-04-19 09:09:17',1),(27,'saurav641','priyanshu755','😁😁😁',NULL,NULL,'2025-04-19 09:15:49',1),(28,'saurav641','priyanshu755','Gor it',NULL,NULL,'2025-04-19 09:16:51',1),(29,'saurav641','priyanshu755','🤗',NULL,NULL,'2025-04-19 09:19:35',1),(30,'saurav641','priyanshu755','Work now',NULL,NULL,'2025-04-19 09:24:56',1),(31,'priyanshu755','saurav641','ok',NULL,NULL,'2025-04-19 09:25:03',1),(39,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-19 09:39:52',1),(40,'priyanshu755','saurav641','img','68036f84b8527_images.jpeg','image/jpeg','2025-04-19 09:40:20',1),(41,'priyanshu755','saurav641','',NULL,NULL,'2025-04-19 09:40:21',1),(42,'priyanshu755','saurav641','img','68037018d8309_5af7a4501524a3c937aa9f5aa4d0be62.jpg','image/jpeg','2025-04-19 09:42:48',1),(43,'priyanshu755','saurav641','pdf','6803702f9743f_BICCO_2025_6328112.pdf','application/pdf','2025-04-19 09:43:11',1),(44,'priyanshu755','saurav641','vides','68037049c2779_WhatsApp_Video_2025-04-14_at_13.59.20_370e68de.mp4','video/mp4','2025-04-19 09:43:37',1),(45,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-19 09:53:06',1),(46,'saurav641','priyanshu755','Hlo',NULL,NULL,'2025-04-19 09:57:25',1),(47,'saurav641','priyanshu755','Hi',NULL,NULL,'2025-04-19 10:12:22',1),(48,'priyanshu755','saurav641','jknk',NULL,NULL,'2025-04-19 10:12:54',1),(49,'priyanshu755','gulshan564','hi',NULL,NULL,'2025-04-19 10:19:19',0),(50,'priyanshu755','gulshan564','hldfm',NULL,NULL,'2025-04-19 10:19:22',0),(51,'priyanshu755','gulshan564','img','680378b504499_1744264504_1ac9ce69-ab81-4a4f-ad6f-81fe801aeac5.jpeg','image/jpeg','2025-04-19 10:19:33',0),(52,'saurav641','pragya930','Hi',NULL,NULL,'2025-04-19 10:30:50',1),(53,'saurav641','priyanshu755','🤨🤨',NULL,NULL,'2025-04-19 10:50:26',1),(54,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-20 06:14:10',1),(55,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-20 06:25:11',1),(56,'priyanshu755','saurav641','😇😇😇',NULL,NULL,'2025-04-20 06:25:22',1),(57,'saurav641','priyanshu755','🤭🤭',NULL,NULL,'2025-04-20 06:26:17',1),(58,'saurav641','priyanshu755','🤭🤭',NULL,NULL,'2025-04-20 06:26:25',1),(59,'saurav641','priyanshu755','❤️❤️❤️',NULL,NULL,'2025-04-20 06:27:24',1),(60,'priyanshu755','saurav641','hi',NULL,NULL,'2025-04-20 06:27:54',1),(61,'priyanshu755','pragya930','hi',NULL,NULL,'2025-04-20 06:28:14',1),(62,'priyanshu755','pragya930','hlo',NULL,NULL,'2025-04-20 06:28:16',1),(63,'saurav641','pragya930','🥰😍😋😐️🤐🤐🤗😔❤️😒🤨😴😴🤑🥰',NULL,NULL,'2025-04-20 06:28:45',1),(64,'priyanshu755','raja989','hi',NULL,NULL,'2025-04-20 06:30:52',0),(65,'priyanshu755','raja989','hlo',NULL,NULL,'2025-04-20 06:30:54',0),(66,'priyanshu755','akshay177','hi',NULL,NULL,'2025-04-26 17:26:49',1),(67,'priyanshu755','akshay177','🤩🤩🤩',NULL,NULL,'2025-04-26 17:26:58',1),(68,'akshay177','priyanshu755','😉',NULL,NULL,'2025-04-26 17:27:22',1),(74,'satyam400','priyanshu755','😀😀',NULL,NULL,'2025-04-27 06:55:49',1),(75,'priyanshu755','pragya930','😀😀',NULL,NULL,'2025-05-14 12:17:16',1),(72,'priyanshu755','satyam400','Hi',NULL,NULL,'2025-04-26 18:03:49',1),(73,'satyam400','priyanshu755','Ka priyanshu?',NULL,NULL,'2025-04-26 18:04:08',1),(76,'priyanshu755','pragya930','hi',NULL,NULL,'2025-05-25 17:32:19',1),(77,'pragya930','priyanshu755','hi',NULL,NULL,'2025-05-25 17:36:30',1),(78,'saurav645','priyanshu755','hi',NULL,NULL,'2025-05-29 07:47:39',1),(79,'priyanshu755','saurav645','hlo',NULL,NULL,'2025-05-29 07:47:50',0),(80,'priyanshu755','saurav645','',NULL,NULL,'2025-05-29 07:47:52',0),(81,'priyanshu755','saurav645','😄😄',NULL,NULL,'2025-05-29 07:47:58',0),(82,'saurav155','priyanshu755','hi',NULL,NULL,'2025-05-29 08:58:48',1),(83,'priyanshu755','saurav155','Hello',NULL,NULL,'2025-05-29 08:59:00',1),(84,'priyanshu755','saurav155','😀😀',NULL,NULL,'2025-05-29 08:59:07',1),(85,'pragya930','prach711','hello',NULL,NULL,'2026-05-16 18:50:13',0),(86,'pragya930','prach711','','6a08bc702264d_1743182059_unnamed.png','image/png','2026-05-16 18:50:24',0),(87,'pragya930','prach711','😀😀','6a08bc7953c5d_1743182059_unnamed.png','image/png','2026-05-16 18:50:33',0),(88,'pragya930','prach711','',NULL,NULL,'2026-05-16 18:50:39',0),(89,'pragya930','prach711','',NULL,NULL,'2026-05-16 18:50:40',0),(90,'pragya930','prach711','😀😀',NULL,NULL,'2026-05-16 18:50:43',0),(91,'pragya930','prach711','','6a08bc9151b26_1743399358_1689690831660.jpeg','image/jpeg','2026-05-16 18:50:57',0),(92,'pragya930','prach711','😀😀','6a08bc98a5313_1743399358_1689690831660.jpeg','image/jpeg','2026-05-16 18:51:04',0),(93,'pragya930','priyanshu755','hello',NULL,NULL,'2026-05-16 18:51:39',1),(94,'priyanshu755','pragya930','hi',NULL,NULL,'2026-05-16 19:37:54',0);
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notes`
--

DROP TABLE IF EXISTS `notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `department_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uploaded_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `department_id` (`department_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notes`
--

LOCK TABLES `notes` WRITE;
/*!40000 ALTER TABLE `notes` DISABLE KEYS */;
INSERT INTO `notes` VALUES (1,6,'Meeting Agendas.pdf','uploads/1747578056_Meeting Agendas.pdf','2025-05-18 07:20:56'),(2,1,'farewell.pdf','uploads/1747578458_farewell.pdf','2025-05-18 07:27:38'),(3,2,'UNIT-3.pdf','uploads/1747578906_UNIT-3.pdf','2025-05-18 07:35:06'),(4,2,'RTB DEMAND  (1).xlsx','uploads/1747579359_RTB DEMAND  (1).xlsx','2025-05-18 07:42:39'),(6,7,'mit.jpg','uploads/1747600812_mit.jpg','2025-05-18 13:40:12'),(7,10,'02fa17d8-05f3-45a4-8a17-3aab6b9e562cb.png','uploads/1748194218_02fa17d8-05f3-45a4-8a17-3aab6b9e562cb.png','2025-05-25 10:30:18'),(8,11,'BCA 6 Sem PROJECT REPORT.docx','uploads/1748504825_BCA 6 Sem PROJECT REPORT.docx','2025-05-29 00:47:06'),(9,12,'Priyanshu Pandey.pdf','uploads/1748509330_Priyanshu Pandey.pdf','2025-05-29 02:02:10');
/*!40000 ALTER TABLE `notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `post_content` text COLLATE utf8mb4_unicode_ci,
  `media_type` enum('image','video','text') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `media_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `likes` int DEFAULT '0',
  `comments` int DEFAULT '0',
  `shares` int DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `likes_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `comments_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (10,'saurav641','hi','image','uploads/1743404287_Team-India-Cricketers-With-T20-World-Cup-Trophy-3.jpg',8,2,0,'2025-03-30 00:00:00','2025-04-18 13:24:35','[\"priyanshu755\",\"pragya930\",\"gulshan564\",\"rahul853\",\"jitesh934\",\"prach711\",\"pawan342\",\"saurav641\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"cong\",\"created_at\":\"2025-04-17 13:51:09\"},{\"student_id\":\"saurav641\",\"comment\":\"\\ud83d\\ude03\\ud83d\\ude03\\ud83d\\ude0d\\ud83d\\ude03\",\"created_at\":\"2025-04-18 18:23:12\"}]'),(11,'saurav641','As of March 2025, India is ranked first in the ICC T20I Championship on 269 rating points. India have won the ICC Men\'s T20 World Cup twice in 2007 and 2024.','image','uploads/1743404833_348106.jpg',8,1,0,'2025-03-31 00:00:00','2025-04-19 04:58:55','[\"saurav641\",\"priyanshu755\",\"pragya930\",\"gulshan564\",\"rahul853\",\"jitesh934\",\"prach711\",\"pawan342\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"work\",\"created_at\":\"2025-04-19 10:28:55\"}]'),(12,'saurav641','Nature','image','uploads/1743405134_1743401235_7kv2_2nb5_161231.jpg',9,1,0,'2025-03-31 00:00:00','2025-04-27 06:54:17','[\"saurav641\",\"priyanshu755\",\"pragya930\",\"gulshan564\",\"rahul853\",\"jitesh934\",\"prach711\",\"pawan342\",\"satyam400\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"hi\",\"created_at\":\"2025-04-19 10:28:46\"}]'),(15,'saurav641','Ghibli Studio Art','image','uploads/1743489099_image1.jpg',8,2,0,'2025-03-31 00:00:00','2025-04-19 05:04:45','[\"saurav641\",\"priyanshu755\",\"pragya930\",\"gulshan564\",\"rahul853\",\"jitesh934\",\"prach711\",\"pawan342\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83d\\ude07\\ud83d\\ude07\\ud83d\\ude07\",\"created_at\":\"2025-04-19 10:34:11\"},{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83d\\udd31\\ud83d\\udcff\\ud83d\\udd49\\ud83e\\ude98\\ud80c\\udd97 \\u0939\\u0930 \\u0939\\u0930 \\u092e\\u0939\\u093e\\u0926\\u0947\\u0935\\ud83d\\udd49\\ufe0f\\ud83d\\udd31\",\"created_at\":\"2025-04-19 10:34:45\"}]'),(21,'pragya930','07','image','uploads/1744445668_pngwing.com.png',5,11,0,'2025-04-12 00:00:00','2025-05-29 07:41:39','[\"priyanshu755\",\"pragya930\",\"saurav641\",\"prach711\",\"saurav645\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"hi\",\"created_at\":\"2025-04-17 13:14:03\"},{\"student_id\":\"priyanshu755\",\"comment\":\"hlo\",\"created_at\":\"2025-04-17 13:14:57\"},{\"student_id\":\"priyanshu755\",\"comment\":\"hlo\",\"created_at\":\"2025-04-17 13:19:43\"},{\"student_id\":\"priyanshu755\",\"comment\":\"hiiiiiiiiiii\",\"created_at\":\"2025-04-17 13:23:47\"},{\"student_id\":\"priyanshu755\",\"comment\":\"work noww\",\"created_at\":\"2025-04-17 13:28:55\"},{\"student_id\":\"priyanshu755\",\"comment\":\"ok\",\"created_at\":\"2025-04-17 13:28:59\"},{\"student_id\":\"priyanshu755\",\"comment\":\"work fast\",\"created_at\":\"2025-04-17 13:29:05\"},{\"student_id\":\"priyanshu755\",\"comment\":\"yes\",\"created_at\":\"2025-04-17 13:29:11\"},{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83d\\ude03\\ud83d\\ude03\\ud83d\\ude0d\\ud83d\\ude03\",\"created_at\":\"2025-04-18 10:28:54\"},{\"student_id\":\"priyanshu755\",\"comment\":\"Check\",\"created_at\":\"2025-04-18 12:27:24\"},{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83d\\ude07\\ud83d\\ude07\\ud83d\\ude07\",\"created_at\":\"2025-04-19 10:33:01\"}]'),(23,'satyam400','','image','uploads/1745691021_1000141426.jpg',4,1,0,'2025-04-26 00:00:00','2025-05-25 20:55:39','[\"priyanshu755\",\"satyam400\",\"prach711\",\"pragya930\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"Wow \\ud83d\\ude03\\ud83d\\ude03\",\"created_at\":\"2025-04-26 23:46:49\"}]'),(24,'priyanshu755','Lost in the world of Ghibli ? Where dreams take flight and adventures await! Meerut Institute of Technology is also following the trend #mit #meerut #meerutinstituteoftechnology #trending #ghibli','image','uploads/1745737648_488368260_18076541107762665_1082916878503979610_n.jpg',3,0,0,'2025-04-27 00:00:00','2025-05-25 20:55:37','[\"priyanshu755\",\"prach711\",\"pragya930\"]','[]'),(25,'pragya930','*Steps to become a full-stack developer*\r\n\r\n*To become a full-stack developer, start by learning HTML, CSS, JavaScript, and SQL. Then, master front-end frameworks like React and back-end tools like Node.js or Django, along with databases like MongoDB or MySQL.\r\n\r\n*Learn Git, APIs, deployment tools (like Heroku or AWS), and build real projects to showcase your skills. Keep improving, stay updated with new tech, and practice for interviews to land a job.\r\n\r\n','image','uploads/1748188537_1747921252202.jpg',3,1,0,'2025-05-25 00:00:00','2025-05-25 21:21:04','[\"pragya930\",\"priyanshu755\",\"prach711\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83d\\ude07\\ud83d\\ude07\\ud83d\\ude07\",\"created_at\":\"2025-05-25 22:55:57\"}]'),(27,'prach711','Annual cultural fest held at the Meerut Institute of Technology (MIT)\r\n\r\n','video','uploads/1748203828_mit college meerut _ mridang fest college _ amarsandhu meerutcollege collegelife concert event.mp4',4,3,0,'2025-05-26 00:00:00','2025-05-29 08:53:10','[\"prach711\",\"pragya930\",\"priyanshu755\",\"saurav155\"]','[{\"student_id\":\"prach711\",\"comment\":\"\\ud83d\\ude07\\ud83d\\ude07\\ud83d\\ude07\",\"created_at\":\"2025-05-26 02:16:13\"},{\"student_id\":\"pragya930\",\"comment\":\"\\ud83e\\udd73\\ud83e\\udd73\\ud83e\\udd73\",\"created_at\":\"2025-05-26 02:26:10\"},{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83e\\udee0\\ud83e\\udee0\\ud83e\\udee0\",\"created_at\":\"2025-05-26 02:31:54\"}]'),(28,'prach711','Celebrating annual cultural','image','uploads/1748205949_mit.jpg',4,2,0,'2025-05-26 00:00:00','2025-05-29 08:53:23','[\"prach711\",\"pragya930\",\"priyanshu755\",\"saurav155\"]','[{\"student_id\":\"pragya930\",\"comment\":\"\\ud83e\\udd73\\ud83e\\udd73\\ud83e\\udd73\\ud83e\\udd73\",\"created_at\":\"2025-05-26 02:26:18\"},{\"student_id\":\"priyanshu755\",\"comment\":\"\\ud83d\\udc4c\\ud83d\\udc4c\",\"created_at\":\"2025-05-26 02:32:18\"}]'),(31,'priyanshu755','?? What an unforgettable Dandiya Night!\r\nFrom traditional outfits to energetic dance moves, Dandiya Night was a beautiful blend of tradition and joy!','video','uploads/1748207586_AQO1Uo5pWYHgaKbbtxH-ViIrqwHybeJKmiDU2Abo1OtwqY2HYbXASrLquoLyK0MgUuHXCIO2dTjmZPpoUGIsqV4B2IYZ_Wwla8Brlek.mp4',2,1,0,'2025-05-26 00:00:00','2025-05-25 21:21:28','[\"priyanshu755\",\"pragya930\"]','[{\"student_id\":\"pragya930\",\"comment\":\"\\ud83d\\ude18\\ud83d\\ude18\",\"created_at\":\"2025-05-26 02:51:28\"}]'),(32,'priyanshu755','Meerut Institute of Technology in collaboration with MIT Women Cell celebrated Mother’s Day by honoring the amazing women who shape our lives! To all the mothers, your love and dedication inspire us. ???\r\nHappy Mother’s Day!','image','uploads/1748207826_womens day.jpg',1,1,0,'2025-05-26 00:00:00','2025-05-25 21:21:36','[\"priyanshu755\"]','[{\"student_id\":\"pragya930\",\"comment\":\"wow\",\"created_at\":\"2025-05-26 02:51:36\"}]'),(34,'priyanshu755','\"Strength, strategy, and sovereignty — the pillars of a strong nation. ???\"\r\nA powerful address emphasizing India\'s defense readiness and commitment to national security.','image','uploads/1748208761_s-400.jpg',1,0,0,'2025-05-26 00:00:00','2025-05-25 21:32:50','[\"priyanshu755\"]','[]'),(35,'saurav645','??? CHAMPIONS AGAIN! ???\r\nTeam India lifts the ICC Men’s T20 World Cup 2024 in style!\r\nUnmatched passion, unbeatable performance, and unforgettable moments in the West Indies & USA.\r\nLet the celebrations begin! ??','image','uploads/1748504939_World-Cup-Trophy-3.jpg',2,1,0,'2025-05-29 00:00:00','2025-05-29 07:49:26','[\"saurav645\",\"priyanshu755\"]','[{\"student_id\":\"priyanshu755\",\"comment\":\"great\",\"created_at\":\"2025-05-29 13:19:26\"}]');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shared_posts`
--

DROP TABLE IF EXISTS `shared_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shared_posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int NOT NULL,
  `sender_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `receiver_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_id` int DEFAULT NULL,
  `share_type` enum('friend','group') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shared_posts`
--

LOCK TABLES `shared_posts` WRITE;
/*!40000 ALTER TABLE `shared_posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `shared_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shares`
--

DROP TABLE IF EXISTS `shares`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shares` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `student_id` (`student_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shares`
--

LOCK TABLES `shares` WRITE;
/*!40000 ALTER TABLE `shares` DISABLE KEYS */;
/*!40000 ALTER TABLE `shares` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `media_path` mediumtext COLLATE utf8mb4_unicode_ci,
  `caption` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime DEFAULT ((now() + interval 24 hour)),
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status`
--

LOCK TABLES `status` WRITE;
/*!40000 ALTER TABLE `status` DISABLE KEYS */;
/*!40000 ALTER TABLE `status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_views`
--

DROP TABLE IF EXISTS `status_views`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_views` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status_id` int NOT NULL,
  `viewer_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `status_id` (`status_id`),
  KEY `viewer_id` (`viewer_id`(250))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_views`
--

LOCK TABLES `status_views` WRITE;
/*!40000 ALTER TABLE `status_views` DISABLE KEYS */;
/*!40000 ALTER TABLE `status_views` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL,
  `student_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fathers_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `roll_no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile_no` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `profile_pic` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `college_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `portfolio` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `friends` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (0,'abhishek593','Abhishek raj','jitendra kumar','2202920100006','B.Tech','3rd Year','CSE','7250588249','New, Railway Colony Road','abhishekraj7250588@gmail.com','@abhi9615','java developer','profile/1779018769_1745691734_profile picture.jpg','cover-photo/1779018769_1743399358_1689690831660.jpeg','id-card/1745691734_profile picture.jpg','approved','2025-04-26 00:00:00','','[]'),(0,'akshay177','Akshay Kumar Ram','Birendra Ram','2202920100014','B.Tech','3rd Year','Computer Science Engineering','8271461580','Meerut','akshay.ram.cs.2022@mitmeerut.ac.in','Akshay@1234','','profile/1779018846_1745687886_akshay photo.png','cover-photo/1779018846_1743402211_linkedin cover photo2.png','id-card/1745687886_2nd years markshet.jpg','approved','2025-04-26 00:00:00','','[\"priyanshu755\"]'),(27,'gulshan564','Gulshan Kumar Das','Anil Kumar Das','2202920100045','B.Tech','3rd Year','CSE','9905769395','Kothwan','gulshan.das.cs.2022@mitmeerut.ac.in','Gulshan1234','Frontend Developer','profile/1779018912_1744206120_Gulshan_img.jpg','cover-photo/1744263311_1708623362267.jpeg','id-card/1744206120_gulshan GHIBLI.png','approved','2025-04-09 00:00:00','','[\"raja989\",\"jitesh934\",\"saurav641\",\"prach711\",\"pawan342\",\"rahul853\",\"priyanshu755\",\"pragya930\"]'),(16,'jitesh934','JITESH KUMAR ','Rajesh Prasad ','221110105063','BBA','3rd Year','BBA','8882113510','Siwan bihar ','jitesh.kumar.bba.2022@mitmeerut.ac.in','Jitesh@123','Team Management','profile/1779018957_1744264504_1ac9ce69-ab81-4a4f-ad6f-81fe801aeac5.jpeg','cover-photo/1744264504_1575921059056.jpeg','id-card/1742906866_1000101224.jpg','approved','2025-03-25 00:00:00','','[\"raja989\",\"saurav641\",\"prach711\",\"pawan342\",\"pragya930\",\"gulshan564\",\"rahul853\",\"priyanshu755\"]'),(24,'pawan342','Pawan Kumar Chauhan','Ramesh Chauhan ','049','BCA','3rd Year','BCA','7302386646','Bhopal ','pawankumarchauhan688@gmail.com','pawan123','Good ','profile/1779019015_1743269225_InShot_20241101_080257559.jpg','cover-photo/1744276693_images.jpeg','id-card/1743269373_InShot_20250311_133305927_copy_4096x4096.jpg','approved','2025-03-29 00:00:00','','[\"jitesh934\",\"priyanshu755\",\"saurav641\",\"prach711\",\"pragya930\",\"gulshan564\",\"rahul853\"]'),(23,'prach711','Prachi som ','Suresh chandra ','221110106196','BCA','3rd Year','Computer science ','8445009434','Pushp vihar bagpat road Meerut ','prachisom2005@gmail.com','somprachi1234@@','Customer Support','profile/1779019062_1743260580_IMG_20250329_123514.jpg','cover-photo/1743399358_1689690831660.jpeg','id-card/1743260740_IMG_20250329_123726.jpg','approved','2025-03-29 00:00:00','','[\"jitesh934\",\"priyanshu755\",\"saurav641\",\"pawan342\",\"pragya930\",\"gulshan564\",\"rahul853\",\"saurav645\",\"saurav155\"]'),(26,'pragya930','Pragya Malik','Mr Chandraboss Malik','221110106197','BCA','3rd Year','N/A','7895565337','Meerut','malikpragya0203@gmail.com','Pragya@123','heheheheh!!!','profile/1779019097_1744444664_photo.jpg','cover-photo/1744444860_Blue Gold Elegant Minimalist Digital Marketer LinkedIn Banner.png','id-card/1744015541_WhatsApp Image 2024-12-24 at 14.57.17_03b8c12b.jpg','approved','2025-04-07 00:00:00','','[\"jitesh934\",\"priyanshu755\",\"saurav641\",\"prach711\",\"pawan342\",\"gulshan564\",\"rahul853\",\"raja989\",\"saurav645\",\"saurav155\"]'),(15,'priyanshu755','Priyanshu Pandey','Awadhesh Pandey','22111006205','BCA','3rd Year','N/A','9525219304','MIET COLLEGE, MEERUT','pkpandey1020@gmail.com','123456','Web Developer','profile/1779017578_1744092509_profile.jpeg','cover-photo/1744093001_1708714924724.jpeg','id-card/1742882476_1742808300_WhatsApp Image 2024-12-24 at 14.57.17_03b8c12b.jpg','approved','2025-03-25 00:00:00','https://priyanshupandey.netlify.app/','[\"saurav641\",\"prach711\",\"pawan342\",\"pragya930\",\"rahul853\",\"jitesh934\",\"gulshan564\",\"rahul772\",\"akshay177\",\"satyam400\",\"saurav645\",\"saurav155\"]'),(0,'rahul772','Rahul kumar','Vishwanth Thakur','221110106210','BCA','3rd Year','N/A','6202981606','MIET COLLEGE, MEERUT','rahul4655364@gmail.com','123456789','Data Analytics','profile/1779019163_1744870575_95955e32-130c-4c33-b1d4-a2d5c7a488d9.jpeg','cover-photo/1779019163_1744263311_1708623362267.jpeg','id-card/1744870575_1708623362267.jpeg','approved','2025-04-17 00:00:00','','[\"raja989\",\"saurav641\",\"prach711\",\"pawan342\",\"pragya930\",\"rahul853\",\"jitesh934\",\"gulshan564\",\"priyanshu755\"]'),(28,'rahul853','Rahul Kumar','Balram Prasad','2200681550041','B.Tech','3rd Year','CSE','6209466064','Sasaram, Bihar, India','rahul.kumar.cseiot.2022@miet.ac.in','rahul@123','Java Developer','profile/1779019201_1744263474_status3.png','cover-photo/1744263474_1741346634055.jpeg','id-card/1744217790_icard_rahul.jpg','approved','2025-04-09 00:00:00','','[\"jitesh934\",\"priyanshu755\",\"raja989\",\"saurav641\",\"prach711\",\"pawan342\",\"gulshan564\",\"pragya930\"]'),(19,'raja989','Rohit Mishra','Audhesh pandey','2202920100093','B.Tech','2nd Year','Cse','9708798630','Mirganj','rohit.kumar1.cs.2022@mitmeerut.ac.in','123456','Full Stack Java Developer | Tech Enthusiast','profile/1779019251_1744870682_profile1.jpeg','cover-photo/1779019251_1744264504_1575921059056.jpeg','id-card/1742908196_Screenshot_20250325-183434_Gmail.jpg','approved','2025-03-25 00:00:00','https://priyanshupandey.netlify.app/','[\"jitesh934\",\"gulshan564\",\"rahul853\",\"pragya930\"]'),(0,'satyam400','Satyam Kumar','Ranjit Prasad','2202920100097','B.Tech','3rd Year','Computer Science and Engineering ','9128616011','Patna ','satyam.kumar.cs.2022@mitmeerut.ac.in','123454321','Hare Krishna ','profile/1779019297_1745690241_Snapchat-2751399.jpg','cover-photo/1779019297_1744276693_images.jpeg','id-card/1745690241_1000131723.jpg','approved','2025-04-26 00:00:00','','[\"priyanshu755\"]'),(0,'saurav155','Saurav Kumar ','Mr. Wakil Paswan','221110106250','BCA','3rd Year','N/A','9525219355','MIET COLLEGE','saurav.kumar.bca.2022@mitmeerut.ac.in','Saurav@123','Web Developer','profile/1748508672_1743401919.jpeg','cover-photo/1778957141_1743402211_linkedin cover photo2.png','id-card/1748508672_WhatsApp Image 2025-05-28 at 8.49.09 PM.jpeg','approved','2025-05-29 00:00:00','','[\"prach711\",\"pragya930\",\"priyanshu755\"]'),(0,'shubham295','Shubham Kumar','Sachidanand Prasad','231110000582','BCA','3rd Year','BCA','7004265124','Haridaspur Khagaul Patna','subhamkr154@gmail.com','Shubham@801105','','profile/1779019346_status 2 (1).jpg','cover-photo/1779019346_1743402211_linkedin cover photo2.png','id-card/1745690799_IMG_0073.jpeg','approved','2025-04-26 00:00:00','','[]');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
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

-- Dump completed on 2026-05-17 12:29:57
