-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: google_ads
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
-- Table structure for table `google_ads`
--

DROP TABLE IF EXISTS `google_ads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `google_ads` (
  `date` date DEFAULT NULL,
  `campaign_id` text,
  `campaign_name` text,
  `ad_group_id` text,
  `ad_group_name` text,
  `impressions` int DEFAULT NULL,
  `clicks` int DEFAULT NULL,
  `cost` double DEFAULT NULL,
  `conversions` int DEFAULT NULL,
  `conversion_value` double DEFAULT NULL,
  `ctr` double DEFAULT NULL,
  `avg_cpc` double DEFAULT NULL,
  `quality_score` int DEFAULT NULL,
  `search_impression_share` double DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `scope_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `scope_id` (`scope_id`),
  CONSTRAINT `google_ads_ibfk_1` FOREIGN KEY (`scope_id`) REFERENCES `scopes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `google_ads`
--

LOCK TABLES `google_ads` WRITE;
/*!40000 ALTER TABLE `google_ads` DISABLE KEYS */;
INSERT INTO `google_ads` VALUES ('2024-01-01','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',23456,1234,234.5,45,2250,0.0526,0.19,9,0.92,1,2),('2024-01-01','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',45678,890,567.8,23,1150,0.0195,0.64,7,0.45,2,3),('2024-01-01','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',67890,2345,423.6,67,3350,0.0345,0.18,8,0.67,3,4),('2024-01-02','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',24567,1289,245.6,48,2400,0.0525,0.19,9,0.91,4,2),('2024-01-02','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',43234,823,534.2,21,1050,0.019,0.65,7,0.44,5,3),('2024-01-02','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',71234,2456,445.8,71,3550,0.0345,0.18,8,0.68,6,4),('2024-01-03','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',22345,1123,213.4,42,2100,0.0503,0.19,9,0.93,7,2),('2024-01-03','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',47890,967,623.5,25,1250,0.0202,0.64,6,0.43,8,3),('2024-01-03','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',123456,456,123.4,12,600,0.0037,0.27,7,0.35,9,1),('2024-01-04','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25678,1345,256.7,50,2500,0.0524,0.19,9,0.92,10,2),('2024-01-04','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',69456,2234,412.3,65,3250,0.0322,0.18,8,0.66,11,4),('2024-01-04','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',134567,489,134.5,14,700,0.0036,0.28,7,0.36,12,1),('2024-01-05','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',23890,1234,234.9,46,2300,0.0517,0.19,9,0.91,13,2),('2024-01-05','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',46234,912,589.3,24,1200,0.0197,0.65,7,0.45,14,3),('2024-01-05','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',128901,467,128.9,13,650,0.0036,0.28,7,0.34,15,1),('2024-01-06','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',24234,1267,241.2,47,2350,0.0523,0.19,9,0.92,16,2),('2024-01-06','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',72345,2378,432.9,69,3450,0.0329,0.18,8,0.67,17,4),('2024-01-06','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',131234,478,132.4,13,650,0.0036,0.28,7,0.35,18,1),('2024-01-07','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',26789,1456,278.9,54,2700,0.0544,0.19,9,0.93,19,2),('2024-01-07','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',44567,878,567.2,22,1100,0.0197,0.65,6,0.44,20,3),('2024-01-07','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',70234,2289,419.5,66,3300,0.0326,0.18,8,0.66,21,4),('2024-01-08','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',22567,1134,216.8,43,2150,0.0503,0.19,9,0.91,22,2),('2024-01-08','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',48234,989,634.7,26,1300,0.0205,0.64,7,0.46,23,3),('2024-01-08','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',125678,445,121.3,11,550,0.0035,0.27,7,0.34,24,1),('2024-01-09','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25234,1312,250.3,49,2450,0.052,0.19,9,0.92,25,2),('2024-01-09','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',73456,2423,441.8,70,3500,0.033,0.18,8,0.68,26,4),('2024-01-09','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',129345,456,125.6,12,600,0.0035,0.28,7,0.35,27,1),('2024-01-10','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',24678,1289,245.9,48,2400,0.0522,0.19,9,0.91,28,2),('2024-01-10','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',45234,901,578.9,23,1150,0.0199,0.64,7,0.45,29,3),('2024-01-10','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',68901,2267,414.2,64,3200,0.0329,0.18,8,0.67,30,4),('2024-01-11','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',26234,1378,263.4,52,2600,0.0525,0.19,9,0.92,31,2),('2024-01-11','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',47890,934,612.5,26,1300,0.0195,0.66,7,0.46,32,3),('2024-01-11','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',71234,2456,445.8,71,3550,0.0345,0.18,8,0.68,33,4),('2024-01-11','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',136789,512,142.3,15,750,0.0037,0.28,7,0.36,34,1),('2024-01-12','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25123,1312,250.4,49,2450,0.0522,0.19,9,0.91,35,2),('2024-01-12','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',46567,912,596.7,24,1200,0.0196,0.65,7,0.45,36,3),('2024-01-12','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',69890,2334,428.9,66,3300,0.0334,0.18,8,0.67,37,4),('2024-01-12','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',133456,489,131.2,14,700,0.0037,0.27,7,0.35,38,1),('2024-01-13','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',22456,1156,220.4,43,2150,0.0515,0.19,9,0.9,39,2),('2024-01-13','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',41234,823,528.9,21,1050,0.02,0.64,6,0.43,40,3),('2024-01-13','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',63456,2089,382.6,60,3000,0.0329,0.18,8,0.65,41,4),('2024-01-13','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',119234,434,116.8,12,600,0.0036,0.27,7,0.33,42,1),('2024-01-14','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',21234,1089,207.8,41,2050,0.0513,0.19,9,0.89,43,2),('2024-01-14','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',39567,789,507.4,19,950,0.0199,0.64,6,0.42,44,3),('2024-01-14','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',61890,2012,369.3,58,2900,0.0325,0.18,8,0.64,45,4),('2024-01-14','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',115678,412,113.4,11,550,0.0036,0.28,7,0.32,46,1),('2024-01-15','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',23890,1234,235.6,46,2300,0.0517,0.19,9,0.91,47,2),('2024-01-15','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',43789,856,560.9,22,1100,0.0195,0.66,7,0.44,48,3),('2024-01-15','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',67234,2234,411.7,65,3250,0.0332,0.18,8,0.66,49,4),('2024-01-15','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',128901,467,126.7,13,650,0.0036,0.27,7,0.34,50,1),('2024-01-16','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25456,1345,257.3,51,2550,0.0528,0.19,9,0.92,51,2),('2024-01-16','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',45678,901,584.5,24,1200,0.0197,0.65,7,0.45,52,3),('2024-01-16','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',70123,2378,435.8,69,3450,0.0339,0.18,8,0.67,53,4),('2024-01-16','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',132567,489,130.5,14,700,0.0037,0.27,7,0.35,54,1),('2024-01-17','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',26789,1456,278.9,54,2700,0.0544,0.19,9,0.93,55,2),('2024-01-17','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',47234,967,605.6,25,1250,0.0205,0.63,7,0.46,56,3),('2024-01-17','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',72456,2489,450.7,72,3600,0.0344,0.18,8,0.68,57,4),('2024-01-17','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',138901,534,136.4,15,750,0.0038,0.26,7,0.36,58,1),('2024-01-18','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25789,1389,265.2,52,2600,0.0538,0.19,9,0.92,59,2),('2024-01-18','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',46123,923,590.3,24,1200,0.02,0.64,7,0.45,60,3),('2024-01-18','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',71567,2412,442.3,70,3500,0.0337,0.18,8,0.68,61,4),('2024-01-18','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',135234,501,133.6,14,700,0.0037,0.27,7,0.35,62,1),('2024-01-19','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',24567,1289,246.8,48,2400,0.0525,0.19,9,0.91,63,2),('2024-01-19','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',44890,890,574.7,23,1150,0.0198,0.65,7,0.44,64,3),('2024-01-19','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',69234,2301,423.5,67,3350,0.0332,0.18,8,0.67,65,4),('2024-01-19','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',131567,478,129.4,13,650,0.0036,0.27,7,0.34,66,1),('2024-01-20','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',22345,1123,214.5,42,2100,0.0503,0.19,9,0.89,67,2),('2024-01-20','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',40567,812,520.4,20,1000,0.02,0.64,6,0.42,68,3),('2024-01-20','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',64890,2067,376.8,59,2950,0.0319,0.18,8,0.65,69,4),('2024-01-20','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',124567,445,122.3,12,600,0.0036,0.27,7,0.33,70,1),('2024-01-21','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',21567,1089,207.8,41,2050,0.0505,0.19,9,0.88,71,2),('2024-01-21','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',38901,778,498.7,19,950,0.02,0.64,6,0.41,72,3),('2024-01-21','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',62345,1989,365.4,57,2850,0.0319,0.18,8,0.63,73,4),('2024-01-21','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',118234,423,116.2,11,550,0.0036,0.27,7,0.32,74,1),('2024-01-22','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',24234,1267,241.2,47,2350,0.0523,0.19,9,0.91,75,2),('2024-01-22','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',42890,845,549.3,22,1100,0.0197,0.65,7,0.44,76,3),('2024-01-22','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',66789,2223,407.9,64,3200,0.0333,0.18,8,0.66,77,4),('2024-01-22','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',127890,456,125.6,13,650,0.0036,0.28,7,0.34,78,1),('2024-01-23','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25678,1356,259.4,51,2550,0.0528,0.19,9,0.92,79,2),('2024-01-23','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',45123,912,577.8,24,1200,0.0202,0.63,7,0.45,80,3),('2024-01-23','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',70234,2389,432.6,69,3450,0.034,0.18,8,0.67,81,4),('2024-01-23','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',133456,489,131.2,14,700,0.0037,0.27,7,0.35,82,1),('2024-01-24','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',27123,1434,274.3,55,2750,0.0529,0.19,9,0.93,83,2),('2024-01-24','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',47890,978,613.5,26,1300,0.0204,0.63,7,0.46,84,3),('2024-01-24','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',73456,2501,456.7,73,3650,0.034,0.18,8,0.69,85,4),('2024-01-24','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',139234,523,136.8,15,750,0.0038,0.26,7,0.36,86,1),('2024-01-25','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',28234,1512,287.6,58,2900,0.0535,0.19,9,0.94,87,2),('2024-01-25','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',49567,1012,634.2,27,1350,0.0204,0.63,7,0.47,88,3),('2024-01-25','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',75234,2567,467.8,75,3750,0.0341,0.18,8,0.7,89,4),('2024-01-25','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',142345,545,139.9,16,800,0.0038,0.26,7,0.37,90,1),('2024-01-26','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',26789,1378,263.4,53,2650,0.0515,0.19,9,0.92,91,2),('2024-01-26','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',47234,945,605.6,25,1250,0.02,0.64,7,0.46,92,3),('2024-01-26','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',72890,2434,450.2,71,3550,0.0334,0.18,8,0.69,93,4),('2024-01-26','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',138567,512,136.2,15,750,0.0037,0.27,7,0.36,94,1),('2024-01-27','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25234,1312,250.3,49,2450,0.052,0.19,9,0.91,95,2),('2024-01-27','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',45678,901,584.5,24,1200,0.0197,0.65,7,0.45,96,3),('2024-01-27','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',70123,2356,431.2,68,3400,0.0336,0.18,8,0.68,97,4),('2024-01-27','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',134890,489,132.7,14,700,0.0036,0.27,7,0.35,98,1),('2024-01-28','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',23567,1189,226.8,44,2200,0.0505,0.19,9,0.9,99,2),('2024-01-28','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',42890,834,549.3,21,1050,0.0195,0.66,7,0.43,100,3),('2024-01-28','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',66234,2167,395.8,61,3050,0.0327,0.18,8,0.66,101,4),('2024-01-28','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',127345,445,125.1,12,600,0.0035,0.28,7,0.33,102,1),('2024-01-29','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',24890,1278,244.2,47,2350,0.0513,0.19,9,0.91,103,2),('2024-01-29','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',44567,878,570.8,23,1150,0.0197,0.65,7,0.44,104,3),('2024-01-29','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',68456,2289,419.5,66,3300,0.0334,0.18,8,0.67,105,4),('2024-01-29','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',131234,467,128.9,13,650,0.0036,0.28,7,0.34,106,1),('2024-01-30','g_5001','Search_Brand_Terms','gad_6001','Brand_Exact',25456,1334,254.6,50,2500,0.0524,0.19,9,0.92,107,2),('2024-01-30','g_5002','Search_Generic_Terms','gad_6002','Product_Broad',45890,912,587.7,24,1200,0.0199,0.64,7,0.45,108,3),('2024-01-30','g_5003','Shopping_All_Products','gad_6003','Best_Sellers',70234,2367,432.1,68,3400,0.0337,0.18,8,0.67,109,4),('2024-01-30','g_5004','Display_Remarketing','gad_6004','Cart_Abandoners',133456,478,131.2,14,700,0.0036,0.27,7,0.35,110,1);
/*!40000 ALTER TABLE `google_ads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `page_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `page_name` (`page_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (4,'Display_Remarketing'),(1,'Search_Brand_Terms'),(2,'Search_Generic_Terms'),(3,'Shopping_All_Products');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin'),(3,'member'),(2,'moderator'),(4,'organizer');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scopes`
--

DROP TABLE IF EXISTS `scopes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scopes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` enum('platform','group','event','page') NOT NULL,
  `reference_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `type` (`type`,`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scopes`
--

LOCK TABLES `scopes` WRITE;
/*!40000 ALTER TABLE `scopes` DISABLE KEYS */;
INSERT INTO `scopes` VALUES (2,'page',1),(3,'page',2),(4,'page',3),(1,'page',4);
/*!40000 ALTER TABLE `scopes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role_assignments`
--

DROP TABLE IF EXISTS `user_role_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role_assignments` (
  `user_id` int NOT NULL,
  `role_id` int NOT NULL,
  `scope_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`,`scope_id`),
  KEY `role_id` (`role_id`),
  KEY `scope_id` (`scope_id`),
  CONSTRAINT `user_role_assignments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `user_role_assignments_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `user_role_assignments_ibfk_3` FOREIGN KEY (`scope_id`) REFERENCES `scopes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role_assignments`
--

LOCK TABLES `user_role_assignments` WRITE;
/*!40000 ALTER TABLE `user_role_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_role_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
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

-- Dump completed on 2026-04-25  8:22:04
