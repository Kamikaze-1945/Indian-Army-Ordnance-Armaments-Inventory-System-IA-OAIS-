CREATE DATABASE  IF NOT EXISTS `ia_oais_phase3` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ia_oais_phase3`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ia_oais_phase3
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
-- Table structure for table `ammo_safety_alert_log`
--

DROP TABLE IF EXISTS `ammo_safety_alert_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ammo_safety_alert_log` (
  `Alert_ID` int NOT NULL AUTO_INCREMENT,
  `Lot_Number` varchar(50) NOT NULL,
  `Unit_Name` varchar(100) NOT NULL,
  `Ammo_Type` varchar(50) NOT NULL,
  `Days_Remaining` int NOT NULL,
  `Alert_Status` varchar(50) NOT NULL,
  `Logged_At` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Alert_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ammo_safety_alert_log`
--

LOCK TABLES `ammo_safety_alert_log` WRITE;
/*!40000 ALTER TABLE `ammo_safety_alert_log` DISABLE KEYS */;
INSERT INTO `ammo_safety_alert_log` VALUES (1,'LOT-125-2024-T','14 Armoured Regiment','125mm APFSDS Tank Rounds',1445,'SERVICEABLE - WITHIN SHELF LIFE','2026-12-16 11:02:18'),(2,'LOT-556-2025-A','7 Infantry Battalion','5.56x45mm NATO Ball Cartridges',1993,'SERVICEABLE - WITHIN SHELF LIFE','2026-12-16 11:02:18');
/*!40000 ALTER TABLE `ammo_safety_alert_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ammunition_lot`
--

DROP TABLE IF EXISTS `ammunition_lot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ammunition_lot` (
  `Lot_Number` varchar(50) NOT NULL,
  `Unit_ID` int NOT NULL,
  `Ammo_Type` varchar(50) NOT NULL,
  `Calibre` varchar(30) NOT NULL,
  `Quantity_In_Hand` int NOT NULL,
  `Shelf_Life_Expiry` date NOT NULL,
  `Mag_Location` varchar(50) NOT NULL,
  PRIMARY KEY (`Lot_Number`),
  KEY `fk_ammo_unit` (`Unit_ID`),
  CONSTRAINT `fk_ammo_unit` FOREIGN KEY (`Unit_ID`) REFERENCES `military_unit` (`Unit_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_ammo_qty` CHECK ((`Quantity_In_Hand` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ammunition_lot`
--

LOCK TABLES `ammunition_lot` WRITE;
/*!40000 ALTER TABLE `ammunition_lot` DISABLE KEYS */;
INSERT INTO `ammunition_lot` VALUES ('LOT-125-2024-T',2,'125mm APFSDS Tank Rounds','125mm',320,'2030-11-30','MAG-AMB-01'),('LOT-556-2025-A',3,'5.56x45mm NATO Ball Cartridges','5.56mm',45000,'2032-05-31','MAG-UDH-\n02');
/*!40000 ALTER TABLE `ammunition_lot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `demo`
--

DROP TABLE IF EXISTS `demo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `demo` (
  `x` int DEFAULT NULL,
  `y` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `demo`
--

LOCK TABLES `demo` WRITE;
/*!40000 ALTER TABLE `demo` DISABLE KEYS */;
INSERT INTO `demo` VALUES (1,100),(2,200);
/*!40000 ALTER TABLE `demo` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `checknull` BEFORE INSERT ON `demo` FOR EACH ROW BEGIN
    IF NEW.x IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Value cannot be NULL';

    ELSEIF EXISTS (
        SELECT 1 FROM demo WHERE x = NEW.x
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Value cannot be duplicated';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `dept_id` int NOT NULL,
  `dept_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (10,'HR'),(20,'IT'),(30,'Finance');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department1`
--

DROP TABLE IF EXISTS `department1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department1` (
  `dept_id` int NOT NULL,
  `dept_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department1`
--

LOCK TABLES `department1` WRITE;
/*!40000 ALTER TABLE `department1` DISABLE KEYS */;
/*!40000 ALTER TABLE `department1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `depot_location`
--

DROP TABLE IF EXISTS `depot_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `depot_location` (
  `Location_ID` int NOT NULL AUTO_INCREMENT,
  `Depot_Name` varchar(100) NOT NULL,
  `Sub_Depot_Type` varchar(50) NOT NULL,
  `Address_Building_No` varchar(20) NOT NULL,
  `Address_Street` varchar(60) NOT NULL,
  `Address_Station` varchar(50) NOT NULL,
  `Address_Pincode` varchar(10) NOT NULL,
  PRIMARY KEY (`Location_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `depot_location`
--

LOCK TABLES `depot_location` WRITE;
/*!40000 ALTER TABLE `depot_location` DISABLE KEYS */;
INSERT INTO `depot_location` VALUES (1,'COD Kanpur Main Armory','Small Arms Kote','Bldg-12','Ordnance Marg','Kanpur','208001'),(2,'Ambala Vehicle Sub-Depot','Heavy Armor Bay','Bay-04','Cantonment Sector 2','Ambala','133001');
/*!40000 ALTER TABLE `depot_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eme_maintenance_record`
--

DROP TABLE IF EXISTS `eme_maintenance_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eme_maintenance_record` (
  `Job_Card_ID` int NOT NULL AUTO_INCREMENT,
  `Equipment_ID` int NOT NULL,
  `Technician_Army_No` varchar(20) NOT NULL,
  `Repair_Date` date NOT NULL,
  `Defect_Description` text NOT NULL,
  `Repair_Cost` decimal(10,2) NOT NULL,
  `Next_Inspection_Due` date NOT NULL,
  PRIMARY KEY (`Job_Card_ID`),
  KEY `fk_maint_eq` (`Equipment_ID`),
  KEY `fk_maint_tech` (`Technician_Army_No`),
  CONSTRAINT `fk_maint_eq` FOREIGN KEY (`Equipment_ID`) REFERENCES `equipment` (`Equipment_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_maint_tech` FOREIGN KEY (`Technician_Army_No`) REFERENCES `personnel` (`Army_Number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_repair_cost` CHECK ((`Repair_Cost` >= 0.00))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eme_maintenance_record`
--

LOCK TABLES `eme_maintenance_record` WRITE;
/*!40000 ALTER TABLE `eme_maintenance_record` DISABLE KEYS */;
INSERT INTO `eme_maintenance_record` VALUES (1,3,'OR-33412','2026-09-15','Gas piston spring tension loss and foresight alignment',4250.00,'2027-03-15'),(2,2,'OR-33412','2026-07-20','Thermal imaging sight calibration and track pad replacement',148000.00,'2027-01-20'),(3,3,'OR-33412','2026-12-09','Replaced firing pin spring',1850.00,'2027-05-30'),(4,3,'OR-33412','2026-12-09','Replaced firing pin spring',1850.00,'2027-05-30'),(5,3,'OR-33412','2026-12-09','Replaced firing pin spring',1850.00,'2027-05-30'),(6,3,'OR-33412','2026-12-16','Routine repair and servicing',3500.00,'2027-12-31'),(7,3,'OR-33412','2026-12-16','Routine repair and servicing',3500.00,'2027-12-31');
/*!40000 ALTER TABLE `eme_maintenance_record` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_After_Maintenance_Insert` AFTER INSERT ON `eme_maintenance_record` FOR EACH ROW BEGIN
    DECLARE v_class VARCHAR(20);

    SELECT Serviceability_Class
    INTO v_class
    FROM Equipment
    WHERE Equipment_ID = NEW.Equipment_ID;

    IF v_class = 'Class 4' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Trigger Blocked: Class 4 (Condemned) equipment cannot be serviced via standard EME repair.';

    END IF;

    UPDATE Equipment
    SET Serviceability_Class = 'Class 2'
    WHERE Equipment_ID = NEW.Equipment_ID
      AND Serviceability_Class = 'Class 3';

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `emp_id` int NOT NULL,
  `emp_name` varchar(50) DEFAULT NULL,
  `dept_id` int DEFAULT NULL,
  PRIMARY KEY (`emp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (101,'John',10);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_department` BEFORE INSERT ON `employee` FOR EACH ROW BEGIN
    IF NOT EXISTS (
        SELECT *
        FROM Department
        WHERE dept_id = NEW.dept_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Department ID does not exist';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment` (
  `Equipment_ID` int NOT NULL AUTO_INCREMENT,
  `Equipment_Name` varchar(100) NOT NULL,
  `Cat_No` varchar(50) NOT NULL,
  `Serial_No` varchar(50) NOT NULL,
  `Serviceability_Class` varchar(20) NOT NULL DEFAULT 'Class 1',
  `Induction_Date` date NOT NULL,
  `Unit_ID` int NOT NULL,
  `Vendor_ID` int NOT NULL,
  `Location_ID` int NOT NULL,
  `Date_Allotted` date NOT NULL,
  `Contract_No` varchar(50) NOT NULL,
  `Procurement_Cost` decimal(12,2) NOT NULL,
  `Rack_Number` varchar(20) NOT NULL,
  PRIMARY KEY (`Equipment_ID`),
  UNIQUE KEY `Serial_No` (`Serial_No`),
  KEY `fk_eq_unit` (`Unit_ID`),
  KEY `fk_eq_vendor` (`Vendor_ID`),
  KEY `fk_eq_location` (`Location_ID`),
  CONSTRAINT `fk_eq_location` FOREIGN KEY (`Location_ID`) REFERENCES `depot_location` (`Location_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_eq_unit` FOREIGN KEY (`Unit_ID`) REFERENCES `military_unit` (`Unit_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_eq_vendor` FOREIGN KEY (`Vendor_ID`) REFERENCES `supplier` (`Vendor_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_procurement_cost` CHECK ((`Procurement_Cost` >= 0.00)),
  CONSTRAINT `chk_serviceability` CHECK ((`Serviceability_Class` in (_utf8mb4'Class 1',_utf8mb4'Class 2',_utf8mb4'Class 3',_utf8mb4'Class 4')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment`
--

LOCK TABLES `equipment` WRITE;
/*!40000 ALTER TABLE `equipment` DISABLE KEYS */;
INSERT INTO `equipment` VALUES (1,'INSAS 5.56mm Assault Rifle','SEC-1005-A1','AWEIL-RFL-90412','Class 1','2024-03-15',3,1,1,'2024-04-01','MOD-CNT-2024-19',78500.00,'RACK-A14'),(2,'T-90 Bhishma Main Battle Tank','SEC-2350-T9','AVNL-MBT-44108','Class 2','2022-11-10',2,2,2,'2022-12-05','MOD-CNT-2022-07',285000000.00,'BAY-04-S1'),(3,'AK-203 Assault Rifle','SEC-1005-K2','AWEIL-RFL-90889','Class 2','2025-01-20',3,1,1,'2025-02-02','MOD-CNT-2025-03',92000.00,'RACK-A19');
/*!40000 ALTER TABLE `equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `military_unit`
--

DROP TABLE IF EXISTS `military_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `military_unit` (
  `Unit_ID` int NOT NULL AUTO_INCREMENT,
  `Unit_Name` varchar(100) NOT NULL,
  `Command_Zone` varchar(30) NOT NULL,
  `Station_Location` varchar(100) NOT NULL,
  PRIMARY KEY (`Unit_ID`),
  CONSTRAINT `chk_command_zone` CHECK ((`Command_Zone` in (_utf8mb4'Northern',_utf8mb4'Western',_utf8mb4'Eastern',_utf8mb4'Southern',_utf8mb4'Central',_utf8mb4'South\nWestern')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `military_unit`
--

LOCK TABLES `military_unit` WRITE;
/*!40000 ALTER TABLE `military_unit` DISABLE KEYS */;
INSERT INTO `military_unit` VALUES (1,'Central Ordnance Depot (COD)','Central','Kanpur'),(2,'14 Armoured Regiment','Western','Ambala'),(3,'7 Infantry Battalion','Northern','Udhampur');
/*!40000 ALTER TABLE `military_unit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personnel`
--

DROP TABLE IF EXISTS `personnel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personnel` (
  `Army_Number` varchar(20) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Rank_Title` varchar(30) NOT NULL,
  `Role` varchar(50) NOT NULL,
  PRIMARY KEY (`Army_Number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personnel`
--

LOCK TABLES `personnel` WRITE;
/*!40000 ALTER TABLE `personnel` DISABLE KEYS */;
INSERT INTO `personnel` VALUES ('IC-54321','Vikram','Rathore','Major','Unit Ordnance Officer'),('JC-78910','Harpreet','Singh','Subedar','Quartermaster'),('OR-33412','Rajesh','Verma','Havildar','EME Armament Technician');
/*!40000 ALTER TABLE `personnel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personnel_equipment_operator`
--

DROP TABLE IF EXISTS `personnel_equipment_operator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personnel_equipment_operator` (
  `Army_Number` varchar(20) NOT NULL,
  `Equipment_ID` int NOT NULL,
  `Assignment_Date` date NOT NULL,
  PRIMARY KEY (`Army_Number`,`Equipment_ID`),
  KEY `fk_op_equipment` (`Equipment_ID`),
  CONSTRAINT `fk_op_equipment` FOREIGN KEY (`Equipment_ID`) REFERENCES `equipment` (`Equipment_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_op_personnel` FOREIGN KEY (`Army_Number`) REFERENCES `personnel` (`Army_Number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personnel_equipment_operator`
--

LOCK TABLES `personnel_equipment_operator` WRITE;
/*!40000 ALTER TABLE `personnel_equipment_operator` DISABLE KEYS */;
INSERT INTO `personnel_equipment_operator` VALUES ('IC-54321',2,'2025-04-10'),('JC-78910',1,'2026-08-15');
/*!40000 ALTER TABLE `personnel_equipment_operator` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personnel_mobile`
--

DROP TABLE IF EXISTS `personnel_mobile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personnel_mobile` (
  `Army_Number` varchar(20) NOT NULL,
  `Mobile_No` varchar(15) NOT NULL,
  PRIMARY KEY (`Army_Number`,`Mobile_No`),
  CONSTRAINT `fk_mob_personnel` FOREIGN KEY (`Army_Number`) REFERENCES `personnel` (`Army_Number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personnel_mobile`
--

LOCK TABLES `personnel_mobile` WRITE;
/*!40000 ALTER TABLE `personnel_mobile` DISABLE KEYS */;
INSERT INTO `personnel_mobile` VALUES ('IC-54321','+91-9415001122'),('IC-54321','+91-9811223344'),('JC-78910','+91-9876543210'),('OR-33412','+91-9123456789');
/*!40000 ALTER TABLE `personnel_mobile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `specialization_certificate`
--

DROP TABLE IF EXISTS `specialization_certificate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `specialization_certificate` (
  `Army_Number` varchar(20) NOT NULL,
  `Cert_Code` varchar(20) NOT NULL,
  `Cert_Name` varchar(100) NOT NULL,
  `Valid_Till` date NOT NULL,
  PRIMARY KEY (`Army_Number`,`Cert_Code`),
  CONSTRAINT `fk_cert_personnel` FOREIGN KEY (`Army_Number`) REFERENCES `personnel` (`Army_Number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `specialization_certificate`
--

LOCK TABLES `specialization_certificate` WRITE;
/*!40000 ALTER TABLE `specialization_certificate` DISABLE KEYS */;
INSERT INTO `specialization_certificate` VALUES ('IC-54321','ORD-LOG-02','Explosive & Ammunition Magazine Safety','2029-03-31'),('OR-33412','EME-AR-04','T-90 Fire Control Systems Maintenance','2027-12-31'),('OR-33412','EME-SA-01','Small Arms Ballistic Calibration & Repair','2028-06-30');
/*!40000 ALTER TABLE `specialization_certificate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `student_id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `age` int DEFAULT NULL,
  PRIMARY KEY (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'John',20),(2,'Jane',17);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_student_age` BEFORE INSERT ON `student` FOR EACH ROW BEGIN
    IF NEW.age < 18 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Student age must be 18 or above';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `Vendor_ID` int NOT NULL AUTO_INCREMENT,
  `Company_Name` varchar(100) NOT NULL,
  `DGQA_Clearance_No` varchar(50) NOT NULL,
  `Contact_Email` varchar(100) NOT NULL,
  PRIMARY KEY (`Vendor_ID`),
  UNIQUE KEY `DGQA_Clearance_No` (`DGQA_Clearance_No`),
  UNIQUE KEY `Contact_Email` (`Contact_Email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
INSERT INTO `supplier` VALUES (1,'Advanced Weapons and Equipment India Ltd (AWEIL)','DGQA-IND-2024-081','ordnance.supply@aweil.gov.in'),(2,'Armoured Vehicles Nigam Limited (AVNL)','DGQA-IND-2024-114','defense.dispatch@avnl.gov.in');
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `voucher_equipment_mapping`
--

DROP TABLE IF EXISTS `voucher_equipment_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `voucher_equipment_mapping` (
  `Voucher_No` varchar(30) NOT NULL,
  `Equipment_ID` int NOT NULL,
  `Transfer_Condition` varchar(50) NOT NULL,
  PRIMARY KEY (`Voucher_No`,`Equipment_ID`),
  KEY `fk_ve_equipment` (`Equipment_ID`),
  CONSTRAINT `fk_ve_equipment` FOREIGN KEY (`Equipment_ID`) REFERENCES `equipment` (`Equipment_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ve_voucher` FOREIGN KEY (`Voucher_No`) REFERENCES `voucher_transaction` (`Voucher_No`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voucher_equipment_mapping`
--

LOCK TABLES `voucher_equipment_mapping` WRITE;
/*!40000 ALTER TABLE `voucher_equipment_mapping` DISABLE KEYS */;
INSERT INTO `voucher_equipment_mapping` VALUES ('IV-COD-2026-001',1,'Factory Sealed - Class 1'),('IV-COD-2026-001',3,'Serviceable - Inspected'),('IV-COD-2026-099',1,'Serviceable - Inspected'),('IV-COD-2026-101',1,'Serviceable - Inspected'),('TV-AMB-2026-014',2,'Operational - Scheduled Overhaul'),('VCH-TEST-001',1,'Serviceable');
/*!40000 ALTER TABLE `voucher_equipment_mapping` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_Before_Voucher_Item_Insert` BEFORE INSERT ON `voucher_equipment_mapping` FOR EACH ROW BEGIN
    DECLARE v_class VARCHAR(20);

    SELECT Serviceability_Class
    INTO v_class
    FROM Equipment
    WHERE Equipment_ID = NEW.Equipment_ID;

    IF v_class IS NULL THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Trigger Blocked: Referenced Equipment_ID does not exist.';

    ELSEIF v_class = 'Class 4' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Trigger Blocked: Class 4 (Unserviceable) equipment cannot be added to a transfer/issue voucher.';

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `voucher_transaction`
--

DROP TABLE IF EXISTS `voucher_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `voucher_transaction` (
  `Voucher_No` varchar(30) NOT NULL,
  `Transaction_Type` varchar(20) NOT NULL,
  `Issue_Date` date NOT NULL,
  `Ack_Date` date DEFAULT NULL,
  `Voucher_Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Authorizing_Army_No` varchar(20) NOT NULL,
  `Dispatch_Unit_ID` int NOT NULL,
  `Receive_Unit_ID` int NOT NULL,
  PRIMARY KEY (`Voucher_No`),
  KEY `fk_v_auth` (`Authorizing_Army_No`),
  KEY `fk_v_disp` (`Dispatch_Unit_ID`),
  KEY `fk_v_recv` (`Receive_Unit_ID`),
  CONSTRAINT `fk_v_auth` FOREIGN KEY (`Authorizing_Army_No`) REFERENCES `personnel` (`Army_Number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_v_disp` FOREIGN KEY (`Dispatch_Unit_ID`) REFERENCES `military_unit` (`Unit_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_v_recv` FOREIGN KEY (`Receive_Unit_ID`) REFERENCES `military_unit` (`Unit_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `chk_diff_units` CHECK ((`Dispatch_Unit_ID` <> `Receive_Unit_ID`)),
  CONSTRAINT `chk_trans_type` CHECK ((`Transaction_Type` in (_utf8mb4'Issue',_utf8mb4'Receipt',_utf8mb4'Transfer'))),
  CONSTRAINT `chk_voucher_dates` CHECK (((`Ack_Date` is null) or (`Ack_Date` >= `Issue_Date`))),
  CONSTRAINT `chk_voucher_status` CHECK ((`Voucher_Status` in (_utf8mb4'Pending',_utf8mb4'Completed',_utf8mb4'Cancelled')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voucher_transaction`
--

LOCK TABLES `voucher_transaction` WRITE;
/*!40000 ALTER TABLE `voucher_transaction` DISABLE KEYS */;
INSERT INTO `voucher_transaction` VALUES ('IV-COD-2026-001','Issue','2026-08-10','2026-08-14','Completed','IC-54321',1,3),('IV-COD-2026-099','Transfer','2026-12-09',NULL,'Pending','IC-54321',1,3),('IV-COD-2026-101','Transfer','2026-12-09',NULL,'Pending','IC-54321',1,3),('TV-AMB-2026-014','Transfer','2026-09-02',NULL,'Pending','IC-54321',2,1),('VCH-TEST-001','Transfer','2026-12-16',NULL,'Pending','IC-54321',3,2);
/*!40000 ALTER TABLE `voucher_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'ia_oais_phase3'
--

--
-- Dumping routines for database 'ia_oais_phase3'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_Get_Equipment_Age_Years` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Get_Equipment_Age_Years`(
    p_equipment_id INT
) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_induction_date DATE;
    DECLARE v_age_years INT;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_induction_date = NULL;

    IF p_equipment_id IS NULL OR p_equipment_id <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Invalid Input: Equipment_ID must be a positive integer.';

    END IF;

    SELECT Induction_Date
    INTO v_induction_date
    FROM Equipment
    WHERE Equipment_ID = p_equipment_id;

    IF v_induction_date IS NULL THEN
        RETURN NULL;
    END IF;

    SET v_age_years =
        TIMESTAMPDIFF(YEAR, v_induction_date, CURDATE());

    RETURN v_age_years;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_Is_Technician_Certified` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Is_Technician_Certified`(
    p_army_no VARCHAR(20),
    p_cert_code VARCHAR(20)
) RETURNS varchar(20) CHARSET utf8mb4
    READS SQL DATA
BEGIN
    DECLARE v_valid_till DATE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_valid_till = NULL;

    IF p_army_no IS NULL
        OR TRIM(p_army_no) = ''
        OR p_cert_code IS NULL
        OR TRIM(p_cert_code) = ''
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Invalid Input: Army_Number and Cert_Code cannot be NULL or empty.';

    END IF;

    SELECT Valid_Till
    INTO v_valid_till
    FROM Specialization_Certificate
    WHERE Army_Number = p_army_no
      AND Cert_Code = p_cert_code;

    IF v_valid_till IS NULL THEN

        RETURN 'MISSING';

    ELSEIF v_valid_till < CURDATE() THEN

        RETURN 'EXPIRED';

    ELSE

        RETURN 'VALID';

    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `count_numbers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `count_numbers`(
in i int,
in n int,
out fwd varchar(255),
out rev varchar(255)
)
begin
declare temp int;
-- Initialize the OUT parameters
set fwd = '';
set rev = '';
-- Swap if i > n
if i > n then
set temp = i;
set i = n;
set n = temp;
end if;
-- Build both forward and reverse strings in one loop
while i <= n do
set fwd = concat_ws(' ', fwd, i);
set rev = concat_ws(' ', i, rev);
set i = i + 1;
end while;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `DO_WHILE_loop_example` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `DO_WHILE_loop_example`()
BEGIN
	-- Declare variables
    DECLARE i INT DEFAULT 0;
    DECLARE fwd VARCHAR(100);
    DECLARE rev VARCHAR(100);
    
	SET i=1;       -- count up 1 to 5
	WHILE i<=5 DO
		SET fwd = CONCAT_WS (' ',fwd,i);
		SET i = i + 1;
	END WHILE;

	SET i=5;       -- count down 5 to 1
	WHILE i>=1 DO
		SET rev = CONCAT_WS (' ',rev,i);
		SET i = i - 1;
	END WHILE;

	SELECT TRIM(fwd) AS forward, TRIM(rev) AS reverse_order;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_Audit_Expiring_Ammunition` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_Audit_Expiring_Ammunition`(
    IN p_warning_days INT
)
BEGIN
    DECLARE v_done INT DEFAULT FALSE;
    DECLARE v_cursor_open BOOLEAN DEFAULT FALSE;

    DECLARE v_lot_no VARCHAR(50);
    DECLARE v_unit_name VARCHAR(100);
    DECLARE v_ammo_type VARCHAR(50);
    DECLARE v_expiry DATE;
    DECLARE v_days_left INT;
    DECLARE v_status VARCHAR(50);

    DECLARE v_errno INT;
    DECLARE v_msg TEXT;

    DECLARE cur_ammo_lots CURSOR FOR
        SELECT a.Lot_Number,
               u.Unit_Name,
               a.Ammo_Type,
               a.Shelf_Life_Expiry
        FROM Ammunition_Lot a
        INNER JOIN Military_Unit u
        ON a.Unit_ID = u.Unit_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = TRUE;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_errno = MYSQL_ERRNO,
            v_msg = MESSAGE_TEXT;

        IF v_cursor_open THEN
            CLOSE cur_ammo_lots;
        END IF;

        SELECT 'ERROR' AS Audit_Status,
               v_errno AS Error_Code,
               v_msg AS Error_Message;
    END;

    IF p_warning_days IS NULL OR p_warning_days < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Invalid Parameter: Warning threshold days must be a non-negative integer.';
    END IF;

    TRUNCATE TABLE Ammo_Safety_Alert_Log;

    OPEN cur_ammo_lots;
    SET v_cursor_open = TRUE;

    read_loop: LOOP

        FETCH cur_ammo_lots INTO
            v_lot_no, v_unit_name, v_ammo_type, v_expiry;

        IF v_done THEN
            LEAVE read_loop;
        END IF;

        SET v_days_left = DATEDIFF(v_expiry, CURDATE());

        IF v_days_left < 0 THEN

            SET v_status = 'QUARANTINE - EXPIRED';

        ELSEIF v_days_left <= p_warning_days THEN

            SET v_status = 'WARNING - EXPIRING SOON';

        ELSE

            SET v_status = 'SERVICEABLE - WITHIN SHELF LIFE';

        END IF;

        INSERT INTO Ammo_Safety_Alert_Log (
            Lot_Number, Unit_Name, Ammo_Type,
            Days_Remaining, Alert_Status
        )
        VALUES (
            v_lot_no, v_unit_name, v_ammo_type,
            v_days_left, v_status
        );

    END LOOP;

    CLOSE cur_ammo_lots;
    SET v_cursor_open = FALSE;

    SELECT *
    FROM Ammo_Safety_Alert_Log
    ORDER BY Days_Remaining ASC;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_Create_Transfer_Voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_Create_Transfer_Voucher`(
    IN p_voucher_no VARCHAR(30),
    IN p_trans_type VARCHAR(20),
    IN p_auth_army_no VARCHAR(20),
    IN p_disp_unit_id INT,
    IN p_recv_unit_id INT,
    IN p_equipment_id INT,
    IN p_transfer_cond VARCHAR(50),
    OUT p_status VARCHAR(20)
)
BEGIN
    DECLARE v_role VARCHAR(50);
    DECLARE v_errno INT;
    DECLARE v_msg TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_errno = MYSQL_ERRNO,
            v_msg = MESSAGE_TEXT;

        ROLLBACK;

        SET p_status = 'ERROR';

        SELECT p_status AS Status,
               v_errno AS Error_Code,
               v_msg AS Error_Message;

    END;

    IF p_disp_unit_id = p_recv_unit_id THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Invalid Transfer: Dispatch and receiving units cannot be the same.';

    END IF;

    SELECT Role
    INTO v_role
    FROM Personnel
    WHERE Army_Number = p_auth_army_no;

    IF v_role IS NULL
        OR v_role NOT IN (
            'Unit Ordnance Officer', 'Quartermaster'
        )
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Authorization Denied: Personnel must be an Ordnance Officer or Quartermaster.';

    END IF;

    START TRANSACTION;

    INSERT INTO Voucher_Transaction (
        Voucher_No,
        Transaction_Type,
        Issue_Date,
        Ack_Date,
        Voucher_Status,
        Authorizing_Army_No,
        Dispatch_Unit_ID,
        Receive_Unit_ID
    )
    VALUES (
        p_voucher_no,
        p_trans_type,
        CURDATE(),
        NULL,
        'Pending',
        p_auth_army_no,
        p_disp_unit_id,
        p_recv_unit_id
    );

    INSERT INTO Voucher_Equipment_Mapping (
        Voucher_No,
        Equipment_ID,
        Transfer_Condition
    )
    VALUES (
        p_voucher_no,
        p_equipment_id,
        p_transfer_cond
    );

    COMMIT;

    SET p_status = 'SUCCESS';

    SELECT p_status AS Status,
           CONCAT(
               'Voucher ',
               p_voucher_no,
               ' created and equipment linked.'
           ) AS Message;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_Record_EME_Maintenance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_Record_EME_Maintenance`(
    IN p_equipment_id INT,
    IN p_tech_army_no VARCHAR(20),
    IN p_cert_code VARCHAR(20),
    IN p_defect_desc TEXT,
    IN p_repair_cost DECIMAL(10, 2),
    IN p_next_due DATE,
    OUT p_job_card_id INT
)
BEGIN
    DECLARE v_cert_status VARCHAR(20);
    DECLARE v_errno INT;
    DECLARE v_msg TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_errno = MYSQL_ERRNO,
            v_msg = MESSAGE_TEXT;

        ROLLBACK;

        SET p_job_card_id = NULL;

        SELECT 'ERROR' AS Status,
               v_errno AS Error_Code,
               v_msg AS Error_Message;

    END;

    SET v_cert_status = fn_Is_Technician_Certified(
        p_tech_army_no,
        p_cert_code
    );

    IF v_cert_status <> 'VALID' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Maintenance Rejected: Technician lacks a valid specialization certificate.';

    END IF;

    START TRANSACTION;

    INSERT INTO EME_Maintenance_Record (
        Equipment_ID,
        Technician_Army_No,
        Repair_Date,
        Defect_Description,
        Repair_Cost,
        Next_Inspection_Due
    )
    VALUES (
        p_equipment_id,
        p_tech_army_no,
        CURDATE(),
        p_defect_desc,
        p_repair_cost,
        p_next_due
    );

    SET p_job_card_id = LAST_INSERT_ID();

    COMMIT;

    SELECT 'SUCCESS' AS Status,
           p_job_card_id AS Generated_Job_Card_ID,
           'Maintenance logged and equipment serviceability updated.'
           AS Message;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_Unit_Equipment_Valuation_Report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_Unit_Equipment_Valuation_Report`()
BEGIN
    DECLARE v_done INT DEFAULT FALSE;
    DECLARE v_cursor_open BOOLEAN DEFAULT FALSE;

    DECLARE v_unit_id INT;
    DECLARE v_unit_name VARCHAR(100);
    DECLARE v_cmd_zone VARCHAR(30);
    DECLARE v_item_count INT;
    DECLARE v_total_value DECIMAL(15, 2);
    DECLARE v_repair_needed INT;

    DECLARE v_errno INT;
    DECLARE v_msg TEXT;

    DECLARE cur_units CURSOR FOR
        SELECT Unit_ID, Unit_Name, Command_Zone
        FROM Military_Unit;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = TRUE;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_errno = MYSQL_ERRNO,
            v_msg = MESSAGE_TEXT;

        IF v_cursor_open THEN
            CLOSE cur_units;
        END IF;

        DROP TEMPORARY TABLE IF EXISTS
            tmp_Unit_Inventory_Summary;

        SELECT 'ERROR' AS Report_Status,
               v_errno AS Error_Code,
               v_msg AS Error_Message;
    END;

    DROP TEMPORARY TABLE IF EXISTS
        tmp_Unit_Inventory_Summary;

    CREATE TEMPORARY TABLE tmp_Unit_Inventory_Summary (
        Unit_ID INT,
        Unit_Name VARCHAR(100),
        Command_Zone VARCHAR(30),
        Total_Equipment_Count INT,
        Total_Asset_Value_INR DECIMAL(15, 2),
        Items_Requiring_Repair INT
    );

    OPEN cur_units;
    SET v_cursor_open = TRUE;

    unit_loop: LOOP

        FETCH cur_units INTO
            v_unit_id, v_unit_name, v_cmd_zone;

        IF v_done THEN
            LEAVE unit_loop;
        END IF;

        SELECT
            COUNT(*),
            COALESCE(SUM(Procurement_Cost), 0.00),
            COALESCE(
                SUM(
                    CASE
                        WHEN Serviceability_Class
                            IN ('Class 3', 'Class 4')
                        THEN 1
                        ELSE 0
                    END
                ), 0
            )

        INTO
            v_item_count,
            v_total_value,
            v_repair_needed

        FROM Equipment
        WHERE Unit_ID = v_unit_id;

        INSERT INTO tmp_Unit_Inventory_Summary
        VALUES (
            v_unit_id, v_unit_name, v_cmd_zone,
            v_item_count, v_total_value, v_repair_needed
        );

    END LOOP;

    CLOSE cur_units;
    SET v_cursor_open = FALSE;

    SELECT *
    FROM tmp_Unit_Inventory_Summary
    ORDER BY Total_Asset_Value_INR DESC;

    DROP TEMPORARY TABLE IF EXISTS
        tmp_Unit_Inventory_Summary;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 21:19:09
