-- MariaDB dump 10.19  Distrib 10.4.28-MariaDB, for osx10.10 (x86_64)
--
-- Host: localhost    Database: quan_ly_cong_viec_nhom
-- ------------------------------------------------------
-- Server version	10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `action_has_params`
--

DROP TABLE IF EXISTS `action_has_params`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `action_has_params` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_id` int(11) NOT NULL,
  `name` mediumtext NOT NULL,
  `value` mediumtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `action_id` (`action_id`),
  CONSTRAINT `action_has_params_ibfk_1` FOREIGN KEY (`action_id`) REFERENCES `actions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `action_has_params`
--

LOCK TABLES `action_has_params` WRITE;
/*!40000 ALTER TABLE `action_has_params` DISABLE KEYS */;
/*!40000 ALTER TABLE `action_has_params` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `actions`
--

DROP TABLE IF EXISTS `actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `actions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `event_name` mediumtext NOT NULL,
  `action_name` mediumtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `actions_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actions`
--

LOCK TABLES `actions` WRITE;
/*!40000 ALTER TABLE `actions` DISABLE KEYS */;
/*!40000 ALTER TABLE `actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `column_has_move_restrictions`
--

DROP TABLE IF EXISTS `column_has_move_restrictions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `column_has_move_restrictions` (
  `restriction_id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `src_column_id` int(11) NOT NULL,
  `dst_column_id` int(11) NOT NULL,
  `only_assigned` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`restriction_id`),
  UNIQUE KEY `role_id` (`role_id`,`src_column_id`,`dst_column_id`),
  KEY `project_id` (`project_id`),
  KEY `src_column_id` (`src_column_id`),
  KEY `dst_column_id` (`dst_column_id`),
  CONSTRAINT `column_has_move_restrictions_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `column_has_move_restrictions_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `project_has_roles` (`role_id`) ON DELETE CASCADE,
  CONSTRAINT `column_has_move_restrictions_ibfk_3` FOREIGN KEY (`src_column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE,
  CONSTRAINT `column_has_move_restrictions_ibfk_4` FOREIGN KEY (`dst_column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `column_has_move_restrictions`
--

LOCK TABLES `column_has_move_restrictions` WRITE;
/*!40000 ALTER TABLE `column_has_move_restrictions` DISABLE KEYS */;
/*!40000 ALTER TABLE `column_has_move_restrictions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `column_has_restrictions`
--

DROP TABLE IF EXISTS `column_has_restrictions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `column_has_restrictions` (
  `restriction_id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `column_id` int(11) NOT NULL,
  `rule` varchar(191) NOT NULL,
  PRIMARY KEY (`restriction_id`),
  UNIQUE KEY `role_id` (`role_id`,`column_id`,`rule`),
  KEY `project_id` (`project_id`),
  KEY `column_id` (`column_id`),
  CONSTRAINT `column_has_restrictions_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `column_has_restrictions_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `project_has_roles` (`role_id`) ON DELETE CASCADE,
  CONSTRAINT `column_has_restrictions_ibfk_3` FOREIGN KEY (`column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `column_has_restrictions`
--

LOCK TABLES `column_has_restrictions` WRITE;
/*!40000 ALTER TABLE `column_has_restrictions` DISABLE KEYS */;
/*!40000 ALTER TABLE `column_has_restrictions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `columns`
--

DROP TABLE IF EXISTS `columns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `columns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `position` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `task_limit` int(11) DEFAULT 0,
  `description` mediumtext DEFAULT NULL,
  `hide_in_dashboard` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_title_project` (`title`,`project_id`),
  KEY `columns_project_idx` (`project_id`),
  CONSTRAINT `columns_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `columns`
--

LOCK TABLES `columns` WRITE;
/*!40000 ALTER TABLE `columns` DISABLE KEYS */;
INSERT INTO `columns` VALUES (1,'Cần làm',1,1,0,'',0),(2,'Đang thực hiện',2,1,0,'',0),(3,'Chờ duyệt',3,1,0,'',0),(4,'Hoàn thành',4,1,0,'',0),(5,'Cần làm',1,2,0,'',0),(6,'Đang thực hiện',2,2,0,'',0),(7,'Chờ duyệt',3,2,0,'',0),(8,'Hoàn thành',4,2,0,'',0),(9,'Cần làm',1,3,0,'',0),(10,'Đang thực hiện',2,3,0,'',0),(11,'Chờ duyệt',3,3,0,'',0),(12,'Hoàn thành',4,3,0,'',0);
/*!40000 ALTER TABLE `columns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `task_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT 0,
  `date_creation` bigint(20) DEFAULT NULL,
  `comment` mediumtext DEFAULT NULL,
  `reference` varchar(191) DEFAULT '',
  `date_modification` bigint(20) DEFAULT NULL,
  `visibility` varchar(25) NOT NULL DEFAULT 'app-user',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `comments_reference_idx` (`reference`),
  KEY `comments_task_idx` (`task_id`),
  CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (1,3,8,1795784360,'đã làm xong','',1795784360,'app-user'),(2,3,8,1795784374,'đã làm xong','',1795784374,'app-user'),(3,8,8,1795832408,'Tôi đã hoàn thành phần thiết kế cơ sở dữ liệu. Các thành viên vui lòng kiểm tra và góp ý.\r\n','',1795832408,'app-user'),(4,8,8,1795832902,'0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000','',1795832902,'app-user'),(5,8,8,1795832946,'hly xinh gái','',1795832946,'app-user'),(6,13,8,1796031712,'Đã hoàn thành sơ đồ ERD. Các thành viên vui lòng kiểm tra.','',1796031712,'app-user'),(7,13,10,1796031826,'ok\r\n','',1796031826,'app-user');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `currencies` (
  `currency` char(3) NOT NULL,
  `rate` float DEFAULT 0,
  UNIQUE KEY `currency` (`currency`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currencies`
--

LOCK TABLES `currencies` WRITE;
/*!40000 ALTER TABLE `currencies` DISABLE KEYS */;
/*!40000 ALTER TABLE `currencies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_filters`
--

DROP TABLE IF EXISTS `custom_filters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `custom_filters` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `filter` mediumtext NOT NULL,
  `project_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` mediumtext NOT NULL,
  `is_shared` tinyint(1) DEFAULT 0,
  `append` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `project_id` (`project_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `custom_filters_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `custom_filters_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_filters`
--

LOCK TABLES `custom_filters` WRITE;
/*!40000 ALTER TABLE `custom_filters` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_filters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `group_has_users`
--

DROP TABLE IF EXISTS `group_has_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `group_has_users` (
  `group_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  UNIQUE KEY `group_id` (`group_id`,`user_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `group_has_users_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `group_has_users_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_has_users`
--

LOCK TABLES `group_has_users` WRITE;
/*!40000 ALTER TABLE `group_has_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `group_has_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `groups`
--

DROP TABLE IF EXISTS `groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `external_id` varchar(255) DEFAULT '',
  `name` varchar(191) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `groups`
--

LOCK TABLES `groups` WRITE;
/*!40000 ALTER TABLE `groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invites`
--

DROP TABLE IF EXISTS `invites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invites` (
  `email` varchar(191) NOT NULL,
  `project_id` int(11) NOT NULL,
  `token` varchar(191) NOT NULL,
  PRIMARY KEY (`email`,`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invites`
--

LOCK TABLES `invites` WRITE;
/*!40000 ALTER TABLE `invites` DISABLE KEYS */;
/*!40000 ALTER TABLE `invites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `last_logins`
--

DROP TABLE IF EXISTS `last_logins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `last_logins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `auth_type` varchar(25) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `date_creation` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `last_logins_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=350 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `last_logins`
--

LOCK TABLES `last_logins` WRITE;
/*!40000 ALTER TABLE `last_logins` DISABLE KEYS */;
INSERT INTO `last_logins` VALUES (145,'Database',7,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1795760501),(146,'RememberMe',7,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1795767049),(193,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796046246),(194,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796048958),(195,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796051086),(196,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796065029),(197,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796067386),(198,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796070496),(199,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796073408),(200,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796079628),(201,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796081400),(202,'RememberMe',10,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796083456),(340,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796947037),(341,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796960223),(342,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796962452),(343,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796967059),(344,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796971231),(345,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796973411),(346,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796974900),(347,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1796977277),(348,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1797000039),(349,'RememberMe',8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36',1797001873);
/*!40000 ALTER TABLE `last_logins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `links`
--

DROP TABLE IF EXISTS `links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `links` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `label` varchar(191) NOT NULL,
  `opposite_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `label` (`label`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `links`
--

LOCK TABLES `links` WRITE;
/*!40000 ALTER TABLE `links` DISABLE KEYS */;
INSERT INTO `links` VALUES (1,'relates to',0),(2,'blocks',3),(3,'is blocked by',2),(4,'duplicates',5),(5,'is duplicated by',4),(6,'is a parent of',7),(7,'is a child of',6),(8,'is a milestone of',9),(9,'targets milestone',8),(10,'is fixed by',11),(11,'fixes',10);
/*!40000 ALTER TABLE `links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset`
--

DROP TABLE IF EXISTS `password_reset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset` (
  `token` varchar(80) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date_expiration` int(11) NOT NULL,
  `date_creation` int(11) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `user_agent` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`token`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `password_reset_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset`
--

LOCK TABLES `password_reset` WRITE;
/*!40000 ALTER TABLE `password_reset` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plugin_schema_versions`
--

DROP TABLE IF EXISTS `plugin_schema_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `plugin_schema_versions` (
  `plugin` varchar(80) NOT NULL,
  `version` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`plugin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plugin_schema_versions`
--

LOCK TABLES `plugin_schema_versions` WRITE;
/*!40000 ALTER TABLE `plugin_schema_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `plugin_schema_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `predefined_task_descriptions`
--

DROP TABLE IF EXISTS `predefined_task_descriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `predefined_task_descriptions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `title` mediumtext NOT NULL,
  `description` mediumtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `predefined_task_descriptions_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `predefined_task_descriptions`
--

LOCK TABLES `predefined_task_descriptions` WRITE;
/*!40000 ALTER TABLE `predefined_task_descriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `predefined_task_descriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_activities`
--

DROP TABLE IF EXISTS `project_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_activities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date_creation` bigint(20) DEFAULT NULL,
  `event_name` mediumtext NOT NULL,
  `creator_id` int(11) DEFAULT NULL,
  `project_id` int(11) DEFAULT NULL,
  `task_id` int(11) DEFAULT NULL,
  `data` mediumtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `creator_id` (`creator_id`),
  KEY `project_id` (`project_id`),
  KEY `task_id` (`task_id`),
  CONSTRAINT `project_activities_ibfk_1` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `project_activities_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `project_activities_ibfk_3` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_activities`
--

LOCK TABLES `project_activities` WRITE;
/*!40000 ALTER TABLE `project_activities` DISABLE KEYS */;
INSERT INTO `project_activities` VALUES (8,1795782808,'task.move.column',8,1,1,'{\"task_id\":1,\"task\":{\"id\":1,\"title\":\"So\\u1ea1n th\\u1ea3o Ch\\u01b0\\u01a1ng 4 b\\u00e1o c\\u00e1o BTL, Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD, T\\u00f9y bi\\u1ebfn CSS giao di\\u1ec7n Header\",\"description\":\"Nghi\\u00ean c\\u1ee9u ki\\u1ebfn tr\\u00fac MVC trong Kanboard\",\"date_creation\":1794843924,\"date_completed\":null,\"date_due\":1795194000,\"color_id\":\"red\",\"project_id\":1,\"column_id\":2,\"owner_id\":3,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":1,\"date_modification\":1795782808,\"reference\":\"\",\"date_started\":1794762000,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":1,\"date_moved\":1795782808,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"B\\u00e0i t\\u1eadp l\\u1edbn C\\u00f4ng ngh\\u1ec7 ph\\u1ea7n m\\u1ec1m - Nh\\u00f3m 01\",\"column_title\":\"\\u0110ang l\\u00e0m\",\"assignee_username\":\"mhong\",\"assignee_name\":\"L\\u00ea Th\\u1ecb Minh H\\u1ed3ng\",\"creator_username\":null,\"creator_name\":null,\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":3,\"dst_column_id\":\"2\",\"date_moved\":1795696189},\"project_id\":1,\"position\":1,\"column_id\":\"2\",\"swimlane_id\":\"1\",\"src_column_id\":3,\"dst_column_id\":\"2\",\"date_moved\":1795696189,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(9,1795782819,'task.move.column',8,1,1,'{\"task_id\":1,\"task\":{\"id\":1,\"title\":\"So\\u1ea1n th\\u1ea3o Ch\\u01b0\\u01a1ng 4 b\\u00e1o c\\u00e1o BTL, Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD, T\\u00f9y bi\\u1ebfn CSS giao di\\u1ec7n Header\",\"description\":\"Nghi\\u00ean c\\u1ee9u ki\\u1ebfn tr\\u00fac MVC trong Kanboard\",\"date_creation\":1794843924,\"date_completed\":null,\"date_due\":1795194000,\"color_id\":\"red\",\"project_id\":1,\"column_id\":1,\"owner_id\":3,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":1,\"date_modification\":1795782819,\"reference\":\"\",\"date_started\":1794762000,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":1,\"date_moved\":1795782819,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"B\\u00e0i t\\u1eadp l\\u1edbn C\\u00f4ng ngh\\u1ec7 ph\\u1ea7n m\\u1ec1m - Nh\\u00f3m 01\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"mhong\",\"assignee_name\":\"L\\u00ea Th\\u1ecb Minh H\\u1ed3ng\",\"creator_username\":null,\"creator_name\":null,\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":2,\"dst_column_id\":\"1\",\"date_moved\":1795782808},\"project_id\":1,\"position\":1,\"column_id\":\"1\",\"swimlane_id\":\"1\",\"src_column_id\":2,\"dst_column_id\":\"1\",\"date_moved\":1795782808,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(10,1795782825,'task.move.column',8,1,1,'{\"task_id\":1,\"task\":{\"id\":1,\"title\":\"So\\u1ea1n th\\u1ea3o Ch\\u01b0\\u01a1ng 4 b\\u00e1o c\\u00e1o BTL, Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD, T\\u00f9y bi\\u1ebfn CSS giao di\\u1ec7n Header\",\"description\":\"Nghi\\u00ean c\\u1ee9u ki\\u1ebfn tr\\u00fac MVC trong Kanboard\",\"date_creation\":1794843924,\"date_completed\":null,\"date_due\":1795194000,\"color_id\":\"red\",\"project_id\":1,\"column_id\":4,\"owner_id\":3,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":1,\"date_modification\":1795782825,\"reference\":\"\",\"date_started\":1794762000,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":1,\"date_moved\":1795782825,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"B\\u00e0i t\\u1eadp l\\u1edbn C\\u00f4ng ngh\\u1ec7 ph\\u1ea7n m\\u1ec1m - Nh\\u00f3m 01\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"mhong\",\"assignee_name\":\"L\\u00ea Th\\u1ecb Minh H\\u1ed3ng\",\"creator_username\":null,\"creator_name\":null,\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":1,\"dst_column_id\":\"4\",\"date_moved\":1795782819},\"project_id\":1,\"position\":1,\"column_id\":\"4\",\"swimlane_id\":\"1\",\"src_column_id\":1,\"dst_column_id\":\"4\",\"date_moved\":1795782819,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(11,1795782827,'task.move.column',8,1,1,'{\"task_id\":1,\"task\":{\"id\":1,\"title\":\"So\\u1ea1n th\\u1ea3o Ch\\u01b0\\u01a1ng 4 b\\u00e1o c\\u00e1o BTL, Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD, T\\u00f9y bi\\u1ebfn CSS giao di\\u1ec7n Header\",\"description\":\"Nghi\\u00ean c\\u1ee9u ki\\u1ebfn tr\\u00fac MVC trong Kanboard\",\"date_creation\":1794843924,\"date_completed\":null,\"date_due\":1795194000,\"color_id\":\"red\",\"project_id\":1,\"column_id\":3,\"owner_id\":3,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":1,\"date_modification\":1795782827,\"reference\":\"\",\"date_started\":1794762000,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":1,\"date_moved\":1795782827,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"B\\u00e0i t\\u1eadp l\\u1edbn C\\u00f4ng ngh\\u1ec7 ph\\u1ea7n m\\u1ec1m - Nh\\u00f3m 01\",\"column_title\":\"Ch\\u1edd duy\\u1ec7t\",\"assignee_username\":\"mhong\",\"assignee_name\":\"L\\u00ea Th\\u1ecb Minh H\\u1ed3ng\",\"creator_username\":null,\"creator_name\":null,\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":4,\"dst_column_id\":\"3\",\"date_moved\":1795782825},\"project_id\":1,\"position\":1,\"column_id\":\"3\",\"swimlane_id\":\"1\",\"src_column_id\":4,\"dst_column_id\":\"3\",\"date_moved\":1795782825,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(17,1795784331,'task.create',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795784331,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795784331,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(18,1795784336,'task.move.column',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795784336,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795784336,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795784331},\"project_id\":2,\"position\":1,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795784331,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(19,1795784360,'comment.create',8,2,3,'{\"comment\":{\"id\":1,\"task_id\":3,\"user_id\":8,\"date_creation\":1795784360,\"date_modification\":1795784360,\"comment\":\"\\u0111\\u00e3 l\\u00e0m xong\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"admin\",\"name\":\"admin\",\"email\":\"admin@gmail.com\",\"avatar_path\":null},\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795784336,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795784336,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(20,1795784374,'comment.create',8,2,3,'{\"comment\":{\"id\":2,\"task_id\":3,\"user_id\":8,\"date_creation\":1795784374,\"date_modification\":1795784374,\"comment\":\"\\u0111\\u00e3 l\\u00e0m xong\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"admin\",\"name\":\"admin\",\"email\":\"admin@gmail.com\",\"avatar_path\":null},\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795784336,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795784336,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(21,1795785632,'task.move.column',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795785632,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795785632,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1795784336},\"project_id\":2,\"position\":1,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1795784336,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(22,1795785633,'task.move.column',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795785633,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795785633,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795785632},\"project_id\":2,\"position\":1,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795785632,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(23,1795785635,'task.move.column',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":7,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795785635,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795785635,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u00f4ng vi\\u1ec7c \\u0111ang ti\\u1ebfn h\\u00e0nh\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"7\",\"date_moved\":1795785633},\"project_id\":2,\"position\":1,\"column_id\":\"7\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"7\",\"date_moved\":1795785633,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(24,1795785636,'task.move.column',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"red\",\"project_id\":2,\"column_id\":8,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795785636,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795785636,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"L\\u00e0m xong\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":7,\"dst_column_id\":\"8\",\"date_moved\":1795785635},\"project_id\":2,\"position\":1,\"column_id\":\"8\",\"swimlane_id\":\"2\",\"src_column_id\":7,\"dst_column_id\":\"8\",\"date_moved\":1795785635,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(25,1795795630,'task.create',8,2,4,'{\"task_id\":4,\"task\":{\"id\":4,\"title\":\"M\\u1ed9t th\\u00e0nh vi\\u00ean trong nh\\u00f3m\",\"description\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"date_creation\":1795795630,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":0,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795795630,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795795630,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":3,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":null,\"assignee_name\":null,\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(26,1795795696,'task.update',8,2,4,'{\"task_id\":4,\"task\":{\"id\":4,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"description\":\"Ph\\u00e2n t\\u00edch c\\u00e1c b\\u1ea3ng v\\u00e0 x\\u00e2y d\\u1ef1ng ERD\",\"date_creation\":1795795630,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":0,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795795696,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795795630,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":3,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":null,\"assignee_name\":null,\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"description\":\"Ph\\u00e2n t\\u00edch c\\u00e1c b\\u1ea3ng v\\u00e0 x\\u00e2y d\\u1ef1ng ERD\"}}'),(27,1795797884,'task.create',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-03 Deadline hop le\",\"description\":\"\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795797884,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795797884,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(28,1795798371,'task.update',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-03 Deadline hop le\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795798371,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795797884,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\"}}'),(29,1795798458,'task.update',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-08 Cap nhat thanh cong\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795798458,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795797884,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"title\":\"TEST-08 Cap nhat thanh cong\"}}'),(30,1795802487,'task.create',8,2,6,'{\"task_id\":6,\"task\":{\"id\":6,\"title\":\"Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1795802487,\"date_completed\":null,\"date_due\":1796749200,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802487,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802487,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(31,1795802531,'task.create',8,2,7,'{\"task_id\":7,\"task\":{\"id\":7,\"title\":\"Ph\\u00e1t tri\\u1ec3n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1795802531,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802531,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802531,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(32,1795802558,'task.create',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802558,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(33,1795802596,'task.create',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":5,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802596,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802596,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(34,1795802599,'task.move.column',8,2,7,'{\"task_id\":7,\"task\":{\"id\":7,\"title\":\"Ph\\u00e1t tri\\u1ec3n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1795802531,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802599,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802599,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"S\\u1eb3n s\\u00e0ng\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795802531},\"project_id\":2,\"position\":2,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795802531,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(35,1795802600,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":8,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802600,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802600,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"L\\u00e0m xong\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"8\",\"date_moved\":1795802596},\"project_id\":2,\"position\":1,\"column_id\":\"8\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"8\",\"date_moved\":1795802596,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(36,1795802602,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"green\",\"project_id\":2,\"column_id\":7,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802602,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802602,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u00f4ng vi\\u1ec7c \\u0111ang ti\\u1ebfn h\\u00e0nh\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":8,\"dst_column_id\":\"7\",\"date_moved\":1795802600},\"project_id\":2,\"position\":1,\"column_id\":\"7\",\"swimlane_id\":\"2\",\"src_column_id\":8,\"dst_column_id\":\"7\",\"date_moved\":1795802600,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(37,1795802612,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"red\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802612,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802612,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":7,\"dst_column_id\":\"5\",\"date_moved\":1795802602},\"project_id\":2,\"position\":4,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":7,\"dst_column_id\":\"5\",\"date_moved\":1795802602,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(38,1795802616,'task.move.column',8,2,7,'{\"task_id\":7,\"task\":{\"id\":7,\"title\":\"Ph\\u00e1t tri\\u1ec3n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1795802531,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":5,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802616,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802616,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1795802599},\"project_id\":2,\"position\":5,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1795802599,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(39,1795802737,'task.update',8,2,7,'{\"task_id\":7,\"task\":{\"id\":7,\"title\":\"Ph\\u00e1t tri\\u1ec3n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1795802531,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":5,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802737,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802616,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"color_id\":\"blue\"}}'),(40,1795802773,'task.update',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802773,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802612,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"color_id\":\"purple\"}}'),(41,1795832408,'comment.create',8,2,8,'{\"comment\":{\"id\":3,\"task_id\":8,\"user_id\":8,\"date_creation\":1795832408,\"date_modification\":1795832408,\"comment\":\"T\\u00f4i \\u0111\\u00e3 ho\\u00e0n th\\u00e0nh ph\\u1ea7n thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u. C\\u00e1c th\\u00e0nh vi\\u00ean vui l\\u00f2ng ki\\u1ec3m tra v\\u00e0 g\\u00f3p \\u00fd.\\r\\n\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"admin\",\"name\":\"admin\",\"email\":\"admin@gmail.com\",\"avatar_path\":null},\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802558,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(42,1795832902,'comment.create',8,2,8,'{\"comment\":{\"id\":4,\"task_id\":8,\"user_id\":8,\"date_creation\":1795832902,\"date_modification\":1795832902,\"comment\":\"0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"admin\",\"name\":\"admin\",\"email\":\"admin@gmail.com\",\"avatar_path\":null},\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802558,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(43,1795832946,'comment.create',8,2,8,'{\"comment\":{\"id\":5,\"task_id\":8,\"user_id\":8,\"date_creation\":1795832946,\"date_modification\":1795832946,\"comment\":\"hly xinh g\\u00e1i\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"admin\",\"name\":\"admin\",\"email\":\"admin@gmail.com\",\"avatar_path\":null},\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802558,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Backlog\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(44,1796031086,'task.create',8,3,10,'{\"task_id\":10,\"task\":{\"id\":10,\"title\":\"C\\u00f4ng vi\\u1ec7c 01 \\u2014 Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1796031086,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"yellow\",\"project_id\":3,\"column_id\":9,\"owner_id\":10,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031086,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031086,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(45,1796031153,'task.create',8,3,11,'{\"task_id\":11,\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":9,\"owner_id\":9,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031153,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031153,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(46,1796031279,'task.create',8,3,12,'{\"task_id\":12,\"task\":{\"id\":12,\"title\":\"C\\u00f4ng vi\\u1ec7c 03 \\u2014 Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng\",\"description\":\"\",\"date_creation\":1796031279,\"date_completed\":null,\"date_due\":1795798800,\"color_id\":\"green\",\"project_id\":3,\"column_id\":9,\"owner_id\":10,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031279,\"reference\":\"\",\"date_started\":1795539600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031279,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(47,1796031351,'task.create',8,3,13,'{\"task_id\":13,\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":9,\"owner_id\":9,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031351,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031351,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(48,1796031390,'task.move.column',8,3,12,'{\"task_id\":12,\"task\":{\"id\":12,\"title\":\"C\\u00f4ng vi\\u1ec7c 03 \\u2014 Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng\",\"description\":\"\",\"date_creation\":1796031279,\"date_completed\":null,\"date_due\":1795798800,\"color_id\":\"green\",\"project_id\":3,\"column_id\":11,\"owner_id\":10,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031390,\"reference\":\"\",\"date_started\":1795539600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031390,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ch\\u1edd duy\\u1ec7t\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":9,\"dst_column_id\":\"11\",\"date_moved\":1796031279},\"project_id\":3,\"position\":1,\"column_id\":\"11\",\"swimlane_id\":\"3\",\"src_column_id\":9,\"dst_column_id\":\"11\",\"date_moved\":1796031279,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(49,1796031394,'task.move.column',8,3,11,'{\"task_id\":11,\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":9,\"dst_column_id\":\"10\",\"date_moved\":1796031153},\"project_id\":3,\"position\":1,\"column_id\":\"10\",\"swimlane_id\":\"3\",\"src_column_id\":9,\"dst_column_id\":\"10\",\"date_moved\":1796031153,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(50,1796031397,'task.move.column',8,3,13,'{\"task_id\":13,\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031397,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031397,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":9,\"dst_column_id\":\"10\",\"date_moved\":1796031351},\"project_id\":3,\"position\":2,\"column_id\":\"10\",\"swimlane_id\":\"3\",\"src_column_id\":9,\"dst_column_id\":\"10\",\"date_moved\":1796031351,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(51,1796031409,'task.move.column',8,3,13,'{\"task_id\":13,\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":12,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031409,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":10,\"dst_column_id\":\"12\",\"date_moved\":1796031397},\"project_id\":3,\"position\":1,\"column_id\":\"12\",\"swimlane_id\":\"3\",\"src_column_id\":10,\"dst_column_id\":\"12\",\"date_moved\":1796031397,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(52,1796031624,'task.update',8,3,13,'{\"task_id\":13,\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh ERD g\\u1ed3m 9 b\\u1ea3ng nghi\\u1ec7p v\\u1ee5 ch\\u00ednh.\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":12,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031624,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"description\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh ERD g\\u1ed3m 9 b\\u1ea3ng nghi\\u1ec7p v\\u1ee5 ch\\u00ednh.\"}}'),(53,1796031675,'task.file.create',8,3,13,'{\"file\":{\"id\":1,\"name\":\"So\\u031b \\u0111o\\u0302\\u0300 quan he\\u0323\\u0302 thu\\u031b\\u0323c the\\u0302\\u0309 (ERD).png\",\"path\":\"tasks\\/13\\/f789a36062e516b0ace44404d14c809633c74ec2\",\"is_image\":1,\"task_id\":13,\"date\":1796031675,\"user_id\":8,\"size\":127903,\"etag\":\"68d1dd63df6aa7cbc8dfb623d2fec8d5\"},\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh ERD g\\u1ed3m 9 b\\u1ea3ng nghi\\u1ec7p v\\u1ee5 ch\\u00ednh.\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":12,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031624,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4}}'),(54,1796031712,'comment.create',8,3,13,'{\"comment\":{\"id\":6,\"task_id\":13,\"user_id\":8,\"date_creation\":1796031712,\"date_modification\":1796031712,\"comment\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh s\\u01a1 \\u0111\\u1ed3 ERD. C\\u00e1c th\\u00e0nh vi\\u00ean vui l\\u00f2ng ki\\u1ec3m tra.\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"admin\",\"name\":\"admin\",\"email\":\"admin@gmail.com\",\"avatar_path\":null},\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh ERD g\\u1ed3m 9 b\\u1ea3ng nghi\\u1ec7p v\\u1ee5 ch\\u00ednh.\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":12,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031624,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4}}'),(55,1796031826,'comment.create',10,3,13,'{\"comment\":{\"id\":7,\"task_id\":13,\"user_id\":10,\"date_creation\":1796031826,\"date_modification\":1796031826,\"comment\":\"ok\\r\\n\",\"reference\":\"\",\"visibility\":\"app-user\",\"username\":\"test_member\",\"name\":\"test_member\",\"email\":\"\",\"avatar_path\":null},\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh ERD g\\u1ed3m 9 b\\u1ea3ng nghi\\u1ec7p v\\u1ee5 ch\\u00ednh.\",\"date_creation\":1796031351,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":12,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031624,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4}}'),(56,1796031912,'task.move.column',10,3,10,'{\"task_id\":10,\"task\":{\"id\":10,\"title\":\"C\\u00f4ng vi\\u1ec7c 01 \\u2014 Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1796031086,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"yellow\",\"project_id\":3,\"column_id\":10,\"owner_id\":10,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031912,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031912,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":9,\"dst_column_id\":\"10\",\"date_moved\":1796031086},\"project_id\":3,\"position\":2,\"column_id\":\"10\",\"swimlane_id\":\"3\",\"src_column_id\":9,\"dst_column_id\":\"10\",\"date_moved\":1796031086,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(57,1796031913,'task.move.column',10,3,12,'{\"task_id\":12,\"task\":{\"id\":12,\"title\":\"C\\u00f4ng vi\\u1ec7c 03 \\u2014 Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng\",\"description\":\"\",\"date_creation\":1796031279,\"date_completed\":null,\"date_due\":1795798800,\"color_id\":\"green\",\"project_id\":3,\"column_id\":10,\"owner_id\":10,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031913,\"reference\":\"\",\"date_started\":1795539600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031913,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":11,\"dst_column_id\":\"10\",\"date_moved\":1796031390},\"project_id\":3,\"position\":3,\"column_id\":\"10\",\"swimlane_id\":\"3\",\"src_column_id\":11,\"dst_column_id\":\"10\",\"date_moved\":1796031390,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(58,1796031915,'task.move.column',10,3,10,'{\"task_id\":10,\"task\":{\"id\":10,\"title\":\"C\\u00f4ng vi\\u1ec7c 01 \\u2014 Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1796031086,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"yellow\",\"project_id\":3,\"column_id\":12,\"owner_id\":10,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031915,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031915,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":10,\"dst_column_id\":\"12\",\"date_moved\":1796031912},\"project_id\":3,\"position\":1,\"column_id\":\"12\",\"swimlane_id\":\"3\",\"src_column_id\":10,\"dst_column_id\":\"12\",\"date_moved\":1796031912,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(59,1796031917,'task.move.column',10,3,12,'{\"task_id\":12,\"task\":{\"id\":12,\"title\":\"C\\u00f4ng vi\\u1ec7c 03 \\u2014 Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng\",\"description\":\"\",\"date_creation\":1796031279,\"date_completed\":null,\"date_due\":1795798800,\"color_id\":\"green\",\"project_id\":3,\"column_id\":12,\"owner_id\":10,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031917,\"reference\":\"\",\"date_started\":1795539600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031917,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":10,\"dst_column_id\":\"12\",\"date_moved\":1796031913},\"project_id\":3,\"position\":1,\"column_id\":\"12\",\"swimlane_id\":\"3\",\"src_column_id\":10,\"dst_column_id\":\"12\",\"date_moved\":1796031913,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(60,1796031918,'task.move.column',10,3,12,'{\"task_id\":12,\"task\":{\"id\":12,\"title\":\"C\\u00f4ng vi\\u1ec7c 03 \\u2014 Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng\",\"description\":\"\",\"date_creation\":1796031279,\"date_completed\":null,\"date_due\":1795798800,\"color_id\":\"green\",\"project_id\":3,\"column_id\":11,\"owner_id\":10,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031918,\"reference\":\"\",\"date_started\":1795539600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031918,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ch\\u1edd duy\\u1ec7t\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":12,\"dst_column_id\":\"11\",\"date_moved\":1796031917},\"project_id\":3,\"position\":1,\"column_id\":\"11\",\"swimlane_id\":\"3\",\"src_column_id\":12,\"dst_column_id\":\"11\",\"date_moved\":1796031917,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(61,1796031955,'task.close',10,3,13,'{\"task_id\":13,\"task\":{\"id\":13,\"title\":\"C\\u00f4ng vi\\u1ec7c 04 \\u2014 Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\\u0110\\u00e3 ho\\u00e0n th\\u00e0nh ERD g\\u1ed3m 9 b\\u1ea3ng nghi\\u1ec7p v\\u1ee5 ch\\u00ednh.\",\"date_creation\":1796031351,\"date_completed\":1796031955,\"date_due\":1796403600,\"color_id\":\"purple\",\"project_id\":3,\"column_id\":12,\"owner_id\":9,\"position\":2,\"score\":0,\"is_active\":0,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031955,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796031409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4}}'),(62,1796033924,'subtask.create',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":2,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(63,1796033995,'subtask.create',10,3,11,'{\"subtask\":{\"id\":2,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"status\":0,\"time_estimated\":3,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":2,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":5,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(64,1796034011,'subtask.create',10,3,11,'{\"subtask\":{\"id\":3,\"title\":\"L\\u1eadp tr\\u00ecnh ch\\u1ee9c n\\u0103ng\",\"status\":0,\"time_estimated\":5,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":3,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(65,1796034576,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(66,1796034577,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(67,1796034579,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(68,1796034581,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(69,1796034582,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(70,1796034584,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(71,1796034595,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(72,1796034595,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(73,1796034595,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(74,1796034596,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(75,1796034596,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(76,1796034596,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(77,1796034596,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(78,1796034596,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(79,1796034597,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(80,1796034597,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(81,1796035730,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(82,1796035737,'subtask.update',10,3,11,'{\"subtask\":{\"id\":2,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"status\":1,\"time_estimated\":3,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":2,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(83,1796035744,'subtask.update',10,3,11,'{\"subtask\":{\"id\":2,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"status\":2,\"time_estimated\":3,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":2,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(84,1796035750,'subtask.update',10,3,11,'{\"subtask\":{\"id\":3,\"title\":\"L\\u1eadp tr\\u00ecnh ch\\u1ee9c n\\u0103ng\",\"status\":1,\"time_estimated\":5,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":3,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(85,1796035752,'subtask.update',10,3,11,'{\"subtask\":{\"id\":3,\"title\":\"L\\u1eadp tr\\u00ecnh ch\\u1ee9c n\\u0103ng\",\"status\":2,\"time_estimated\":5,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":3,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(86,1796035760,'subtask.update',10,3,11,'{\"subtask\":{\"id\":2,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"status\":0,\"time_estimated\":3,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":2,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(87,1796035763,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":0,\"time_estimated\":2,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(88,1796035767,'subtask.update',10,3,11,'{\"subtask\":{\"id\":3,\"title\":\"L\\u1eadp tr\\u00ecnh ch\\u1ee9c n\\u0103ng\",\"status\":0,\"time_estimated\":5,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":3,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Todo\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(89,1796035827,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":1,\"time_estimated\":2,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(90,1796035831,'subtask.update',10,3,11,'{\"subtask\":{\"id\":1,\"title\":\"Ph\\u00e2n t\\u00edch y\\u00eau c\\u1ea7u\",\"status\":2,\"time_estimated\":2,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"task_id\":11,\"user_id\":8,\"position\":1,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(91,1796035835,'subtask.update',10,3,11,'{\"subtask\":{\"id\":2,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"status\":1,\"time_estimated\":3,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":2,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"In progress\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(92,1796035839,'subtask.update',10,3,11,'{\"subtask\":{\"id\":2,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"status\":2,\"time_estimated\":3,\"time_spent\":0,\"task_id\":11,\"user_id\":8,\"position\":2,\"username\":\"admin\",\"name\":\"admin\",\"timer_start_date\":0,\"status_name\":\"Done\",\"is_timer_started\":false},\"changes\":[],\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(93,1796096116,'task.file.create',8,2,8,'{\"file\":{\"id\":2,\"name\":\"ca\\u0302\\u0301u tru\\u0301c ba\\u0309ng task.jpg\",\"path\":\"tasks\\/8\\/ddb0333b76b17e6f96457a35e13bd46b02496413\",\"is_image\":1,\"task_id\":8,\"date\":1796096116,\"user_id\":8,\"size\":485994,\"etag\":\"f63ce820b7f78c63610f3a20b299204d\"},\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795802558,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(94,1796096150,'task.update',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796096150,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\"}}'),(95,1796096178,'task.move.column',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-08 Cap nhat thanh cong\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":7,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796096178,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796096178,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Ch\\u1edd duy\\u1ec7t\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"7\",\"date_moved\":1795797884},\"project_id\":2,\"position\":1,\"column_id\":\"7\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"7\",\"date_moved\":1795797884,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(96,1796096180,'task.move.column',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-08 Cap nhat thanh cong\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796096180,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796096180,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":7,\"dst_column_id\":\"6\",\"date_moved\":1796096178},\"project_id\":2,\"position\":1,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":7,\"dst_column_id\":\"6\",\"date_moved\":1796096178,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(97,1796179213,'task.create',8,3,14,'{\"task_id\":14,\"task\":{\"id\":14,\"title\":\"Thi\\u1ebft k\\u1ebf CSDL\",\"description\":\"\",\"date_creation\":1796179213,\"date_completed\":null,\"date_due\":1796317200,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":9,\"owner_id\":10,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796179213,\"reference\":\"\",\"date_started\":1796144400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":3,\"date_moved\":1796179213,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"test_member\",\"assignee_name\":\"test_member\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(98,1796181907,'task.file.create',8,3,11,'{\"file\":{\"id\":3,\"name\":\"Ca\\u0302\\u0301u tru\\u0301c thu\\u031b mu\\u0323c.jpg\",\"path\":\"tasks\\/11\\/097d1ace90762866f331fe62772e157866f40a28\",\"is_image\":1,\"task_id\":11,\"date\":1796181907,\"user_id\":8,\"size\":425408,\"etag\":\"aa13aafabf4acc52c718dbdcda4c6471\"},\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(99,1796181907,'task.file.create',8,3,11,'{\"file\":{\"id\":4,\"name\":\"danh sa\\u0301ch ba\\u0309ng.jpg\",\"path\":\"tasks\\/11\\/0633f2fab22461fb14c025fae2f511ab16f4fa0b\",\"is_image\":1,\"task_id\":11,\"date\":1796181907,\"user_id\":8,\"size\":608980,\"etag\":\"4dfb4729429b489584e7a1f8d33a10d0\"},\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(100,1796181907,'task.file.create',8,3,11,'{\"file\":{\"id\":5,\"name\":\"giao die\\u0323\\u0302n ta\\u0323o cv.jpg\",\"path\":\"tasks\\/11\\/9231ca8313be0944c2ea22353f07d026b6f821e1\",\"is_image\":1,\"task_id\":11,\"date\":1796181907,\"user_id\":8,\"size\":266607,\"etag\":\"8d7f247cc3b4d1b9702c0f029c71d8fb\"},\"task\":{\"id\":11,\"title\":\"C\\u00f4ng vi\\u1ec7c 02 \\u2014 Ho\\u00e0n thi\\u1ec7n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1796031153,\"date_completed\":null,\"date_due\":1796144400,\"color_id\":\"blue\",\"project_id\":3,\"column_id\":10,\"owner_id\":9,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796031394,\"reference\":\"\",\"date_started\":1795971600,\"time_spent\":0.309999999999999997779553950749686919152736663818359375,\"time_estimated\":10,\"swimlane_id\":3,\"date_moved\":1796031394,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"KI\\u1ec2M TH\\u1eec T\\u00cdCH H\\u1ee2P BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"test_manager\",\"assignee_name\":\"test_manager\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2}}'),(101,1796796119,'task.file.create',8,2,4,'{\"file\":{\"id\":6,\"name\":\"ba\\u0301o ca\\u0301o gia\\u0309i thi\\u0301ch thua\\u0323\\u0302t toa\\u0301n.docx\",\"path\":\"tasks\\/4\\/70763ae915888408dd0f4f9e683071ff584641a2\",\"is_image\":0,\"task_id\":4,\"date\":1796796119,\"user_id\":8,\"size\":36417,\"etag\":\"40a08ebd1180dab8f9e3b68c899dd083\"},\"task\":{\"id\":4,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"description\":\"Ph\\u00e2n t\\u00edch c\\u00e1c b\\u1ea3ng v\\u00e0 x\\u00e2y d\\u1ef1ng ERD\",\"date_creation\":1795795630,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":0,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1795795696,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1795795630,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":3,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":null,\"assignee_name\":null,\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1}}'),(102,1796987405,'task.move.column',8,2,6,'{\"task_id\":6,\"task\":{\"id\":6,\"title\":\"Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1795802487,\"date_completed\":null,\"date_due\":1796749200,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":7,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987405,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987405,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Ch\\u1edd duy\\u1ec7t\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"7\",\"date_moved\":1795802487},\"project_id\":2,\"position\":1,\"column_id\":\"7\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"7\",\"date_moved\":1795802487,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(103,1796987407,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987407,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987407,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795802612},\"project_id\":2,\"position\":2,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795802612,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(104,1796987409,'task.move.column',8,2,7,'{\"task_id\":7,\"task\":{\"id\":7,\"title\":\"Ph\\u00e1t tri\\u1ec3n ch\\u1ee9c n\\u0103ng CRUD\",\"description\":\"\",\"date_creation\":1795802531,\"date_completed\":null,\"date_due\":1796835600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":8,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987409,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987409,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"8\",\"date_moved\":1795802616},\"project_id\":2,\"position\":2,\"column_id\":\"8\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"8\",\"date_moved\":1795802616,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(105,1796987431,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987431,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987431,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987407},\"project_id\":2,\"position\":3,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987407,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(106,1796987547,'task.move.column',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987547,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987547,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795802558},\"project_id\":2,\"position\":2,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795802558,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(107,1796987550,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987550,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987550,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796987431},\"project_id\":2,\"position\":3,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796987431,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(108,1796987555,'task.move.column',8,2,4,'{\"task_id\":4,\"task\":{\"id\":4,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"description\":\"Ph\\u00e2n t\\u00edch c\\u00e1c b\\u1ea3ng v\\u00e0 x\\u00e2y d\\u1ef1ng ERD\",\"date_creation\":1795795630,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":0,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987555,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987555,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":3,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":null,\"assignee_name\":null,\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795795630},\"project_id\":2,\"position\":4,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1795795630,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(109,1796987557,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987557,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987557,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987550},\"project_id\":2,\"position\":1,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987550,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(110,1796987559,'task.move.column',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796987559,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796987559,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987547},\"project_id\":2,\"position\":2,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987547,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(111,1796988396,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988395,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988395,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796987557},\"project_id\":2,\"position\":3,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796987557,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(112,1796988414,'task.move.column',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988413,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988413,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796987559},\"project_id\":2,\"position\":4,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796987559,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(113,1796988416,'task.move.column',8,2,4,'{\"task_id\":4,\"task\":{\"id\":4,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"description\":\"Ph\\u00e2n t\\u00edch c\\u00e1c b\\u1ea3ng v\\u00e0 x\\u00e2y d\\u1ef1ng ERD\",\"date_creation\":1795795630,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":0,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988416,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988416,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":3,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":null,\"assignee_name\":null,\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987555},\"project_id\":2,\"position\":1,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796987555,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(114,1796988447,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988447,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988447,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796988395},\"project_id\":2,\"position\":2,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796988395,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(115,1796988451,'task.move.column',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988451,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988451,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796988413},\"project_id\":2,\"position\":3,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796988413,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(116,1796988454,'task.move.column',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-08 Cap nhat thanh cong\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":4,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988454,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988454,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796096180},\"project_id\":2,\"position\":4,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":6,\"dst_column_id\":\"5\",\"date_moved\":1796096180,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(117,1796988465,'task.move.column',8,2,9,'{\"task_id\":9,\"task\":{\"id\":9,\"title\":\"Thi\\u1ebft k\\u1ebf s\\u01a1 \\u0111\\u1ed3 ERD\",\"description\":\"\",\"date_creation\":1795802596,\"date_completed\":null,\"date_due\":1796230800,\"color_id\":\"purple\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988465,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988465,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796988447},\"project_id\":2,\"position\":1,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796988447,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(118,1796988467,'task.move.column',8,2,8,'{\"task_id\":8,\"task\":{\"id\":8,\"title\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng deadline\",\"date_creation\":1795802558,\"date_completed\":null,\"date_due\":1796576400,\"color_id\":\"green\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988467,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988467,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796988451},\"project_id\":2,\"position\":1,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796988451,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(119,1796988486,'task.move.column',8,2,6,'{\"task_id\":6,\"task\":{\"id\":6,\"title\":\"Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1795802487,\"date_completed\":null,\"date_due\":1796749200,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":8,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988486,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988486,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Ho\\u00e0n th\\u00e0nh\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":4},\"changes\":{\"src_column_id\":7,\"dst_column_id\":\"8\",\"date_moved\":1796987405},\"project_id\":2,\"position\":3,\"column_id\":\"8\",\"swimlane_id\":\"2\",\"src_column_id\":7,\"dst_column_id\":\"8\",\"date_moved\":1796987405,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(120,1796988494,'task.move.position',8,2,4,'{\"task_id\":4,\"task\":{\"id\":4,\"title\":\"Thi\\u1ebft k\\u1ebf c\\u01a1 s\\u1edf d\\u1eef li\\u1ec7u\",\"description\":\"Ph\\u00e2n t\\u00edch c\\u00e1c b\\u1ea3ng v\\u00e0 x\\u00e2y d\\u1ef1ng ERD\",\"date_creation\":1795795630,\"date_completed\":null,\"date_due\":1796403600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":5,\"owner_id\":0,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1796988416,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1796988416,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":3,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":null,\"assignee_name\":null,\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"5\"},\"project_id\":2,\"position\":2,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"5\",\"date_moved\":1796988416,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(121,1797002714,'task.move.column',8,2,5,'{\"task_id\":5,\"task\":{\"id\":5,\"title\":\"TEST-08 Cap nhat thanh cong\",\"description\":\"Ki\\u1ec3m th\\u1eed ch\\u1ee9c n\\u0103ng ch\\u1ec9nh s\\u1eeda c\\u00f4ng vi\\u1ec7c\",\"date_creation\":1795797884,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"blue\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1797002714,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1797002714,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":2,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796988454},\"project_id\":2,\"position\":3,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":5,\"dst_column_id\":\"6\",\"date_moved\":1796988454,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(122,1797002718,'task.move.column',8,2,6,'{\"task_id\":6,\"task\":{\"id\":6,\"title\":\"Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1795802487,\"date_completed\":null,\"date_due\":1796749200,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":7,\"owner_id\":8,\"position\":1,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1797002718,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1797002718,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"Ch\\u1edd duy\\u1ec7t\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":3},\"changes\":{\"src_column_id\":8,\"dst_column_id\":\"7\",\"date_moved\":1796988486},\"project_id\":2,\"position\":1,\"column_id\":\"7\",\"swimlane_id\":\"2\",\"src_column_id\":8,\"dst_column_id\":\"7\",\"date_moved\":1796988486,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(123,1797002721,'task.move.column',8,2,3,'{\"task_id\":3,\"task\":{\"id\":3,\"title\":\"Thi\\u1ebft k\\u1ebf giao di\\u1ec7n\",\"description\":\"t\\u00f4i \\u0111\\u00e3 thi\\u1ebft k\\u1ebf giao di\\u1ec7n cho web kanboard\",\"date_creation\":1795784331,\"date_completed\":null,\"date_due\":1795971600,\"color_id\":\"green\",\"project_id\":2,\"column_id\":6,\"owner_id\":8,\"position\":3,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1797002721,\"reference\":\"\",\"date_started\":1795712400,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1797002721,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":1,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"\\u0110ang th\\u1ef1c hi\\u1ec7n\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":2},\"changes\":{\"src_column_id\":8,\"dst_column_id\":\"6\",\"date_moved\":1795785636},\"project_id\":2,\"position\":3,\"column_id\":\"6\",\"swimlane_id\":\"2\",\"src_column_id\":8,\"dst_column_id\":\"6\",\"date_moved\":1795785636,\"recurrence_status\":0,\"recurrence_trigger\":0}'),(124,1797002723,'task.move.column',8,2,6,'{\"task_id\":6,\"task\":{\"id\":6,\"title\":\"Vi\\u1ebft b\\u00e1o c\\u00e1o Ch\\u01b0\\u01a1ng 4\",\"description\":\"\",\"date_creation\":1795802487,\"date_completed\":null,\"date_due\":1796749200,\"color_id\":\"yellow\",\"project_id\":2,\"column_id\":5,\"owner_id\":8,\"position\":2,\"score\":0,\"is_active\":1,\"category_id\":0,\"creator_id\":8,\"date_modification\":1797002723,\"reference\":\"\",\"date_started\":1795798800,\"time_spent\":0,\"time_estimated\":0,\"swimlane_id\":2,\"date_moved\":1797002723,\"recurrence_status\":0,\"recurrence_trigger\":0,\"recurrence_factor\":0,\"recurrence_timeframe\":0,\"recurrence_basedate\":0,\"recurrence_parent\":null,\"recurrence_child\":null,\"priority\":0,\"external_provider\":null,\"external_uri\":null,\"category_name\":null,\"swimlane_name\":\"M\\u1eb7c \\u0111\\u1ecbnh swimlane\",\"project_name\":\"Test ch\\u1ee9c n\\u0103ng BTL\",\"column_title\":\"C\\u1ea7n l\\u00e0m\",\"assignee_username\":\"admin\",\"assignee_name\":\"admin\",\"creator_username\":\"admin\",\"creator_name\":\"admin\",\"category_description\":null,\"column_position\":1},\"changes\":{\"src_column_id\":7,\"dst_column_id\":\"5\",\"date_moved\":1797002718},\"project_id\":2,\"position\":2,\"column_id\":\"5\",\"swimlane_id\":\"2\",\"src_column_id\":7,\"dst_column_id\":\"5\",\"date_moved\":1797002718,\"recurrence_status\":0,\"recurrence_trigger\":0}');
/*!40000 ALTER TABLE `project_activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_daily_column_stats`
--

DROP TABLE IF EXISTS `project_daily_column_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_daily_column_stats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `day` char(10) NOT NULL,
  `project_id` int(11) NOT NULL,
  `column_id` int(11) NOT NULL,
  `total` int(11) NOT NULL DEFAULT 0,
  `score` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_daily_column_stats_idx` (`day`,`project_id`,`column_id`),
  KEY `column_id` (`column_id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `project_daily_column_stats_ibfk_1` FOREIGN KEY (`column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE,
  CONSTRAINT `project_daily_column_stats_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_daily_column_stats`
--

LOCK TABLES `project_daily_column_stats` WRITE;
/*!40000 ALTER TABLE `project_daily_column_stats` DISABLE KEYS */;
INSERT INTO `project_daily_column_stats` VALUES (2,'2026-11-16',1,3,1,0),(7,'2026-11-26',1,3,1,0),(11,'2026-11-27',1,3,1,0),(33,'2026-11-27',2,5,1,0),(34,'2026-11-27',2,6,1,0),(35,'2026-11-27',2,8,1,0),(67,'2026-11-28',2,5,5,0),(68,'2026-11-28',2,6,1,0),(69,'2026-11-28',2,8,1,0),(102,'2026-11-30',3,10,1,0),(103,'2026-11-30',3,11,1,0),(104,'2026-11-30',3,12,2,0),(111,'2026-12-01',2,5,5,0),(112,'2026-12-01',2,6,1,0),(113,'2026-12-01',2,8,1,0),(114,'2026-12-02',3,9,1,0),(115,'2026-12-02',3,10,1,0),(116,'2026-12-02',3,11,1,0),(117,'2026-12-02',3,12,2,0),(197,'2026-12-11',2,5,2,0),(198,'2026-12-11',2,6,4,0),(199,'2026-12-11',2,8,1,0);
/*!40000 ALTER TABLE `project_daily_column_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_daily_stats`
--

DROP TABLE IF EXISTS `project_daily_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_daily_stats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `day` char(10) NOT NULL,
  `project_id` int(11) NOT NULL,
  `avg_lead_time` int(11) NOT NULL DEFAULT 0,
  `avg_cycle_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_daily_stats_idx` (`day`,`project_id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `project_daily_stats_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_daily_stats`
--

LOCK TABLES `project_daily_stats` WRITE;
/*!40000 ALTER TABLE `project_daily_stats` DISABLE KEYS */;
INSERT INTO `project_daily_stats` VALUES (2,'2026-11-16',1,16,81940),(7,'2026-11-26',1,852265,934189),(11,'2026-11-27',1,938903,1020827),(27,'2026-11-27',2,5843,86058),(38,'2026-11-28',2,4484,41001),(53,'2026-11-30',3,737,168355),(56,'2026-12-01',2,297891,334408),(57,'2026-12-02',3,88945,230001),(79,'2026-12-11',2,1204434,1240951);
/*!40000 ALTER TABLE `project_daily_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_categories`
--

DROP TABLE IF EXISTS `project_has_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `project_id` int(11) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `color_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_project_category` (`project_id`,`name`),
  KEY `categories_project_idx` (`project_id`),
  CONSTRAINT `project_has_categories_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_categories`
--

LOCK TABLES `project_has_categories` WRITE;
/*!40000 ALTER TABLE `project_has_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_has_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_files`
--

DROP TABLE IF EXISTS `project_has_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `name` mediumtext NOT NULL,
  `path` mediumtext NOT NULL,
  `is_image` tinyint(1) DEFAULT 0,
  `size` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `date` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `project_has_files_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_files`
--

LOCK TABLES `project_has_files` WRITE;
/*!40000 ALTER TABLE `project_has_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_has_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_groups`
--

DROP TABLE IF EXISTS `project_has_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_groups` (
  `group_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `role` varchar(255) NOT NULL,
  UNIQUE KEY `group_id` (`group_id`,`project_id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `project_has_groups_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `project_has_groups_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_groups`
--

LOCK TABLES `project_has_groups` WRITE;
/*!40000 ALTER TABLE `project_has_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_has_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_metadata`
--

DROP TABLE IF EXISTS `project_has_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_metadata` (
  `project_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `value` varchar(255) DEFAULT '',
  `changed_by` int(11) NOT NULL DEFAULT 0,
  `changed_on` int(11) NOT NULL DEFAULT 0,
  UNIQUE KEY `project_id` (`project_id`,`name`),
  CONSTRAINT `project_has_metadata_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_metadata`
--

LOCK TABLES `project_has_metadata` WRITE;
/*!40000 ALTER TABLE `project_has_metadata` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_has_metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_notification_types`
--

DROP TABLE IF EXISTS `project_has_notification_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_notification_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_id` (`project_id`,`notification_type`),
  CONSTRAINT `project_has_notification_types_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_notification_types`
--

LOCK TABLES `project_has_notification_types` WRITE;
/*!40000 ALTER TABLE `project_has_notification_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_has_notification_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_roles`
--

DROP TABLE IF EXISTS `project_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_roles` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT,
  `role` varchar(191) NOT NULL,
  `project_id` int(11) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `project_id` (`project_id`,`role`),
  CONSTRAINT `project_has_roles_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_roles`
--

LOCK TABLES `project_has_roles` WRITE;
/*!40000 ALTER TABLE `project_has_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_has_users`
--

DROP TABLE IF EXISTS `project_has_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_has_users` (
  `project_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role` varchar(255) NOT NULL,
  UNIQUE KEY `idx_project_user` (`project_id`,`user_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `project_has_users_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `project_has_users_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_has_users`
--

LOCK TABLES `project_has_users` WRITE;
/*!40000 ALTER TABLE `project_has_users` DISABLE KEYS */;
INSERT INTO `project_has_users` VALUES (1,2,'project-member'),(1,3,'project-member'),(1,4,'project-member'),(1,5,'project-member'),(1,6,'project-member'),(1,7,'project-member'),(1,8,'project-member'),(2,8,'project-manager'),(3,8,'project-manager'),(3,9,'project-member'),(3,10,'project-member');
/*!40000 ALTER TABLE `project_has_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_role_has_restrictions`
--

DROP TABLE IF EXISTS `project_role_has_restrictions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_role_has_restrictions` (
  `restriction_id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `rule` varchar(191) NOT NULL,
  PRIMARY KEY (`restriction_id`),
  UNIQUE KEY `role_id` (`role_id`,`rule`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `project_role_has_restrictions_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `project_role_has_restrictions_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `project_has_roles` (`role_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_role_has_restrictions`
--

LOCK TABLES `project_role_has_restrictions` WRITE;
/*!40000 ALTER TABLE `project_role_has_restrictions` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_role_has_restrictions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `projects` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` mediumtext NOT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `token` varchar(255) DEFAULT NULL,
  `last_modified` bigint(20) DEFAULT NULL,
  `is_public` tinyint(1) DEFAULT 0,
  `is_private` tinyint(1) DEFAULT 0,
  `description` mediumtext DEFAULT NULL,
  `identifier` varchar(50) DEFAULT '',
  `start_date` varchar(10) DEFAULT '',
  `end_date` varchar(10) DEFAULT '',
  `owner_id` int(11) DEFAULT 0,
  `priority_default` int(11) DEFAULT 0,
  `priority_start` int(11) DEFAULT 0,
  `priority_end` int(11) DEFAULT 3,
  `email` mediumtext DEFAULT NULL,
  `predefined_email_subjects` mediumtext DEFAULT NULL,
  `per_swimlane_task_limits` int(11) NOT NULL DEFAULT 0,
  `task_limit` int(11) DEFAULT 0,
  `enable_global_tags` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,'Bài tập lớn Công nghệ phần mềm - Nhóm 01',1,'',1795782827,0,0,NULL,'BTL-CNPM-NHOM01','','',1,0,0,3,NULL,NULL,0,0,1),(2,'Test chức năng BTL',1,'',1797002723,0,0,NULL,'','','',8,0,0,3,NULL,NULL,0,0,1),(3,'KIỂM THỬ TÍCH HỢP BTL',1,'',1796179213,0,0,'Kiểm thử các chức năng phát triển trong Chương 4','','','',8,0,0,3,'',NULL,0,0,1);
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remember_me`
--

DROP TABLE IF EXISTS `remember_me`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `remember_me` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `sequence` varchar(255) DEFAULT NULL,
  `expiration` int(11) DEFAULT NULL,
  `date_creation` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `remember_me_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remember_me`
--

LOCK TABLES `remember_me` WRITE;
/*!40000 ALTER TABLE `remember_me` DISABLE KEYS */;
INSERT INTO `remember_me` VALUES (2,7,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','943d3f07cd92ed9c3ec5b11c386fa3d09970a2845a0634b8de58886aaa09ce00','0714604dadb953705ea65ef198f4b9c75038ff338b65722102db42da82f8',1800944501,1795760501),(5,8,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','17805ebcdcbd9273183aa0ed24dd60a3156b2c17ba178f46ed74801698bc4607','dc28396e4182afac49fba3f7ae09db209d72b491256ced922bc7a20014a9',1801279992,1796095992);
/*!40000 ALTER TABLE `remember_me` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schema_version`
--

DROP TABLE IF EXISTS `schema_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `schema_version` (
  `version` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schema_version`
--

LOCK TABLES `schema_version` WRITE;
/*!40000 ALTER TABLE `schema_version` DISABLE KEYS */;
INSERT INTO `schema_version` VALUES (139);
/*!40000 ALTER TABLE `schema_version` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `expire_at` int(11) NOT NULL,
  `data` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('0reenrue2ouvv37cenhmnv51bs',1797003313,'a:0:{}'),('803uo479dc92i96fpo4oape3eo',1797007513,'a:6:{s:4:\"user\";a:25:{s:2:\"id\";i:8;s:8:\"username\";s:5:\"admin\";s:12:\"is_ldap_user\";b:0;s:4:\"name\";s:5:\"admin\";s:5:\"email\";s:15:\"admin@gmail.com\";s:9:\"google_id\";N;s:9:\"github_id\";N;s:21:\"notifications_enabled\";i:0;s:8:\"timezone\";s:0:\"\";s:8:\"language\";s:0:\"\";s:18:\"disable_login_form\";i:0;s:19:\"twofactor_activated\";b:0;s:16:\"twofactor_secret\";N;s:5:\"token\";s:0:\"\";s:20:\"notifications_filter\";i:4;s:15:\"nb_failed_login\";i:0;s:20:\"lock_expiration_date\";i:0;s:9:\"gitlab_id\";N;s:4:\"role\";s:9:\"app-admin\";s:9:\"is_active\";i:1;s:11:\"avatar_path\";N;s:16:\"api_access_token\";N;s:6:\"filter\";s:0:\"\";s:5:\"theme\";s:5:\"light\";s:23:\"credentials_fingerprint\";s:64:\"3ff7ea5782288f17701d7de30f3de1fc61da0982514359dbb6da95c0e2bce816\";}s:27:\"postAuthenticationValidated\";b:1;s:20:\"hasSubtaskInProgress\";b:0;s:9:\"filters:2\";s:11:\"status:open\";s:9:\"pcsrf_key\";s:64:\"f3324e855612d702c2bfb6167316fc141d602da88a328d3a1d52ac0a5ef08ea9\";s:8:\"csrf_key\";s:64:\"59eb5b0beb7ffb856ebfd43db533cefbb8b7bc68d0aa21789798f4ded4a5a3e3\";}'),('o9dljeqmbki2tis27rdejuhln5',1797001479,'a:0:{}');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `settings` (
  `option` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `changed_by` int(11) NOT NULL DEFAULT 0,
  `changed_on` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`option`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES ('api_token','ae6cc8e136d7f516ac85ae27be4c013f7443e3a46943ccc3c022d1978bef',0,0),('application_currency','USD',0,0),('application_date_format','m/d/Y',1,1794817622),('application_language','vi_VN',1,1794817622),('application_stylesheet','',1,1794817622),('application_time_format','H:i',1,1794817622),('application_timezone','Asia/Ho_Chi_Minh',1,1794817622),('application_url','http://localhost/kanboard/',1,1794817622),('board_columns','',0,0),('board_highlight_period','172800',0,0),('board_private_refresh_interval','10',0,0),('board_public_refresh_interval','60',0,0),('calendar_project_tasks','date_started',0,0),('calendar_user_subtasks_time_tracking','0',0,0),('calendar_user_tasks','date_started',0,0),('captcha_data','[]',7,1795760501),('cfd_include_closed_tasks','1',0,0),('default_color','yellow',0,0),('integration_gravatar','0',0,0),('notifications_enabled','0',1,1794817622),('password_reset','1',1,1794817622),('project_categories','',0,0),('subtask_restriction','0',0,0),('subtask_time_tracking','1',0,0),('webhook_token','13e360457c5111349a869b6c9bbd9c1d40f0718c8c9ab09993f013efa5e1',0,0),('webhook_url','',0,0);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subtask_time_tracking`
--

DROP TABLE IF EXISTS `subtask_time_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subtask_time_tracking` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `subtask_id` int(11) NOT NULL,
  `start` bigint(20) DEFAULT NULL,
  `end` bigint(20) DEFAULT NULL,
  `time_spent` float DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `subtask_id` (`subtask_id`),
  CONSTRAINT `subtask_time_tracking_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `subtask_time_tracking_ibfk_2` FOREIGN KEY (`subtask_id`) REFERENCES `subtasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subtask_time_tracking`
--

LOCK TABLES `subtask_time_tracking` WRITE;
/*!40000 ALTER TABLE `subtask_time_tracking` DISABLE KEYS */;
INSERT INTO `subtask_time_tracking` VALUES (1,8,1,1796034576,1796034577,0),(2,8,1,1796034581,1796034582,0),(3,8,1,1796034595,1796034595,0),(4,8,1,1796034596,1796034596,0),(5,8,1,1796034596,1796034596,0),(6,8,1,1796034597,1796035730,0.31),(7,8,2,1796035737,1796035744,0),(8,8,3,1796035750,1796035752,0),(9,8,1,1796035827,1796035831,0),(10,8,2,1796035835,1796035839,0);
/*!40000 ALTER TABLE `subtask_time_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subtasks`
--

DROP TABLE IF EXISTS `subtasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subtasks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` mediumtext NOT NULL,
  `status` int(11) DEFAULT 0,
  `time_estimated` float DEFAULT NULL,
  `time_spent` float DEFAULT NULL,
  `task_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `position` int(11) DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `subtasks_task_idx` (`task_id`),
  CONSTRAINT `subtasks_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subtasks`
--

LOCK TABLES `subtasks` WRITE;
/*!40000 ALTER TABLE `subtasks` DISABLE KEYS */;
INSERT INTO `subtasks` VALUES (1,'Phân tích yêu cầu',2,2,0.31,11,8,1),(2,'Thiết kế cơ sở dữ liệu',2,3,0,11,8,2),(3,'Lập trình chức năng',0,5,0,11,8,3);
/*!40000 ALTER TABLE `subtasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `swimlanes`
--

DROP TABLE IF EXISTS `swimlanes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `swimlanes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `position` int(11) DEFAULT 1,
  `is_active` int(11) DEFAULT 1,
  `project_id` int(11) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `task_limit` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`project_id`),
  KEY `swimlanes_project_idx` (`project_id`),
  CONSTRAINT `swimlanes_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `swimlanes`
--

LOCK TABLES `swimlanes` WRITE;
/*!40000 ALTER TABLE `swimlanes` DISABLE KEYS */;
INSERT INTO `swimlanes` VALUES (1,'Mặc định swimlane',1,1,1,'',0),(2,'Mặc định swimlane',1,1,2,'',0),(3,'Mặc định swimlane',1,1,3,'',0);
/*!40000 ALTER TABLE `swimlanes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tags` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `project_id` int(11) NOT NULL,
  `color_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_id` (`project_id`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'Bao cao',3,NULL),(2,'Lap trinh',3,NULL),(3,'Kiem thu',3,NULL),(4,'Thiet ke',3,NULL);
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_has_external_links`
--

DROP TABLE IF EXISTS `task_has_external_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `task_has_external_links` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `link_type` varchar(100) NOT NULL,
  `dependency` varchar(100) NOT NULL,
  `title` mediumtext NOT NULL,
  `url` mediumtext NOT NULL,
  `date_creation` int(11) NOT NULL,
  `date_modification` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `creator_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `task_id` (`task_id`),
  CONSTRAINT `task_has_external_links_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_has_external_links`
--

LOCK TABLES `task_has_external_links` WRITE;
/*!40000 ALTER TABLE `task_has_external_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `task_has_external_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_has_files`
--

DROP TABLE IF EXISTS `task_has_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `task_has_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` mediumtext NOT NULL,
  `path` mediumtext NOT NULL,
  `is_image` tinyint(1) DEFAULT 0,
  `task_id` int(11) NOT NULL,
  `date` bigint(20) DEFAULT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `size` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `files_task_idx` (`task_id`),
  CONSTRAINT `task_has_files_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_has_files`
--

LOCK TABLES `task_has_files` WRITE;
/*!40000 ALTER TABLE `task_has_files` DISABLE KEYS */;
INSERT INTO `task_has_files` VALUES (1,'Sơ đồ quan hệ thực thể (ERD).png','tasks/13/f789a36062e516b0ace44404d14c809633c74ec2',1,13,1796031675,8,127903),(2,'cấu trúc bảng task.jpg','tasks/8/ddb0333b76b17e6f96457a35e13bd46b02496413',1,8,1796096116,8,485994),(3,'Cấu trúc thư mục.jpg','tasks/11/097d1ace90762866f331fe62772e157866f40a28',1,11,1796181907,8,425408),(4,'danh sách bảng.jpg','tasks/11/0633f2fab22461fb14c025fae2f511ab16f4fa0b',1,11,1796181907,8,608980),(5,'giao diện tạo cv.jpg','tasks/11/9231ca8313be0944c2ea22353f07d026b6f821e1',1,11,1796181907,8,266607),(6,'báo cáo giải thích thuật toán.docx','tasks/4/70763ae915888408dd0f4f9e683071ff584641a2',0,4,1796796119,8,36417);
/*!40000 ALTER TABLE `task_has_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_has_links`
--

DROP TABLE IF EXISTS `task_has_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `task_has_links` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `link_id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `opposite_task_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `task_has_links_unique` (`link_id`,`task_id`,`opposite_task_id`),
  KEY `opposite_task_id` (`opposite_task_id`),
  KEY `task_has_links_task_index` (`task_id`),
  CONSTRAINT `task_has_links_ibfk_1` FOREIGN KEY (`link_id`) REFERENCES `links` (`id`) ON DELETE CASCADE,
  CONSTRAINT `task_has_links_ibfk_2` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  CONSTRAINT `task_has_links_ibfk_3` FOREIGN KEY (`opposite_task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_has_links`
--

LOCK TABLES `task_has_links` WRITE;
/*!40000 ALTER TABLE `task_has_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `task_has_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_has_metadata`
--

DROP TABLE IF EXISTS `task_has_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `task_has_metadata` (
  `task_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `value` varchar(255) DEFAULT '',
  `changed_by` int(11) NOT NULL DEFAULT 0,
  `changed_on` int(11) NOT NULL DEFAULT 0,
  UNIQUE KEY `task_id` (`task_id`,`name`),
  CONSTRAINT `task_has_metadata_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_has_metadata`
--

LOCK TABLES `task_has_metadata` WRITE;
/*!40000 ALTER TABLE `task_has_metadata` DISABLE KEYS */;
/*!40000 ALTER TABLE `task_has_metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_has_tags`
--

DROP TABLE IF EXISTS `task_has_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `task_has_tags` (
  `task_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL,
  UNIQUE KEY `tag_id` (`tag_id`,`task_id`),
  KEY `task_id` (`task_id`),
  CONSTRAINT `task_has_tags_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  CONSTRAINT `task_has_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_has_tags`
--

LOCK TABLES `task_has_tags` WRITE;
/*!40000 ALTER TABLE `task_has_tags` DISABLE KEYS */;
INSERT INTO `task_has_tags` VALUES (10,1),(11,2),(14,2),(12,3),(13,4);
/*!40000 ALTER TABLE `task_has_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tasks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` mediumtext NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `date_creation` bigint(20) DEFAULT NULL,
  `date_completed` bigint(20) DEFAULT NULL,
  `date_due` bigint(20) DEFAULT NULL,
  `color_id` varchar(50) DEFAULT NULL,
  `project_id` int(11) NOT NULL,
  `column_id` int(11) NOT NULL,
  `owner_id` int(11) DEFAULT 0,
  `position` int(11) DEFAULT NULL,
  `score` int(11) DEFAULT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `category_id` int(11) DEFAULT 0,
  `creator_id` int(11) DEFAULT 0,
  `date_modification` int(11) DEFAULT 0,
  `reference` varchar(191) DEFAULT '',
  `date_started` bigint(20) DEFAULT NULL,
  `time_spent` float DEFAULT 0,
  `time_estimated` float DEFAULT 0,
  `swimlane_id` int(11) NOT NULL,
  `date_moved` bigint(20) DEFAULT NULL,
  `recurrence_status` int(11) NOT NULL DEFAULT 0,
  `recurrence_trigger` int(11) NOT NULL DEFAULT 0,
  `recurrence_factor` int(11) NOT NULL DEFAULT 0,
  `recurrence_timeframe` int(11) NOT NULL DEFAULT 0,
  `recurrence_basedate` int(11) NOT NULL DEFAULT 0,
  `recurrence_parent` int(11) DEFAULT NULL,
  `recurrence_child` int(11) DEFAULT NULL,
  `priority` int(11) DEFAULT 0,
  `external_provider` varchar(255) DEFAULT NULL,
  `external_uri` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_task_active` (`is_active`),
  KEY `column_id` (`column_id`),
  KEY `tasks_reference_idx` (`reference`),
  KEY `tasks_project_idx` (`project_id`),
  KEY `tasks_swimlane_ibfk_1` (`swimlane_id`),
  CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tasks_ibfk_2` FOREIGN KEY (`column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tasks_swimlane_ibfk_1` FOREIGN KEY (`swimlane_id`) REFERENCES `swimlanes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES (1,'Soạn thảo Chương 4 báo cáo BTL, Thiết kế sơ đồ ERD, Tùy biến CSS giao diện Header','Nghiên cứu kiến trúc MVC trong Kanboard',1794843924,NULL,1795194000,'red',1,3,3,1,0,1,0,1,1795782827,'',1794762000,0,0,1,1795782827,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(3,'Thiết kế giao diện','tôi đã thiết kế giao diện cho web kanboard',1795784331,NULL,1795971600,'green',2,6,8,3,0,1,0,8,1797002721,'',1795712400,0,0,2,1797002721,0,0,0,0,0,NULL,NULL,1,NULL,NULL),(4,'Thiết kế cơ sở dữ liệu','Phân tích các bảng và xây dựng ERD',1795795630,NULL,1796403600,'blue',2,5,0,1,0,1,0,8,1796988416,'',1795712400,0,0,2,1796988416,0,0,0,0,0,NULL,NULL,3,NULL,NULL),(5,'TEST-08 Cap nhat thanh cong','Kiểm thử chức năng chỉnh sửa công việc',1795797884,NULL,1795971600,'blue',2,6,8,4,0,1,0,8,1797002714,'',1795712400,0,0,2,1797002714,0,0,0,0,0,NULL,NULL,2,NULL,NULL),(6,'Viết báo cáo Chương 4','',1795802487,NULL,1796749200,'yellow',2,5,8,2,0,1,0,8,1797002723,'',1795798800,0,0,2,1797002723,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(7,'Phát triển chức năng CRUD','',1795802531,NULL,1796835600,'blue',2,8,8,1,0,1,0,8,1796987409,'',1795798800,0,0,2,1796987409,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(8,'Kiểm thử chức năng deadline','Kiểm thử chức năng deadline',1795802558,NULL,1796576400,'green',2,6,8,1,0,1,0,8,1796988467,'',1795798800,0,0,2,1796988467,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(9,'Thiết kế sơ đồ ERD','',1795802596,NULL,1796230800,'purple',2,6,8,2,0,1,0,8,1796988465,'',1795798800,0,0,2,1796988465,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(10,'Công việc 01 — Viết báo cáo Chương 4','',1796031086,NULL,1796835600,'yellow',3,12,10,1,0,1,0,8,1796031915,'',1795971600,0,0,3,1796031915,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(11,'Công việc 02 — Hoàn thiện chức năng CRUD','',1796031153,NULL,1796144400,'blue',3,10,9,1,0,1,0,8,1796031394,'',1795971600,0.31,10,3,1796031394,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(12,'Công việc 03 — Kiểm thử chức năng','',1796031279,NULL,1795798800,'green',3,11,10,1,0,1,0,8,1796031918,'',1795539600,0,0,3,1796031918,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(13,'Công việc 04 — Thiết kế sơ đồ ERD','Đã hoàn thành ERD gồm 9 bảng nghiệp vụ chính.',1796031351,1796031955,1796403600,'purple',3,12,9,2,0,0,0,8,1796031955,'',1795971600,0,0,3,1796031409,0,0,0,0,0,NULL,NULL,0,NULL,NULL),(14,'Thiết kế CSDL','',1796179213,NULL,1796317200,'blue',3,9,10,1,0,1,0,8,1796179213,'',1796144400,0,0,3,1796179213,0,0,0,0,0,NULL,NULL,0,NULL,NULL);
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transitions`
--

DROP TABLE IF EXISTS `transitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `transitions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `src_column_id` int(11) NOT NULL,
  `dst_column_id` int(11) NOT NULL,
  `date` bigint(20) DEFAULT NULL,
  `time_spent` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `src_column_id` (`src_column_id`),
  KEY `dst_column_id` (`dst_column_id`),
  KEY `transitions_task_index` (`task_id`),
  KEY `transitions_project_index` (`project_id`),
  KEY `transitions_user_index` (`user_id`),
  CONSTRAINT `transitions_ibfk_1` FOREIGN KEY (`src_column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transitions_ibfk_2` FOREIGN KEY (`dst_column_id`) REFERENCES `columns` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transitions_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transitions_ibfk_4` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transitions_ibfk_5` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transitions`
--

LOCK TABLES `transitions` WRITE;
/*!40000 ALTER TABLE `transitions` DISABLE KEYS */;
INSERT INTO `transitions` VALUES (7,8,1,1,3,2,1795782808,86619),(8,8,1,1,2,1,1795782819,11),(9,8,1,1,1,4,1795782825,6),(10,8,1,1,4,3,1795782827,2),(15,8,2,3,5,6,1795784336,5),(16,8,2,3,6,5,1795785632,1296),(17,8,2,3,5,6,1795785633,1),(18,8,2,3,6,7,1795785635,2),(19,8,2,3,7,8,1795785636,1),(20,8,2,7,5,6,1795802599,68),(21,8,2,9,5,8,1795802600,4),(22,8,2,9,8,7,1795802602,2),(23,8,2,9,7,5,1795802612,10),(24,8,2,7,6,5,1795802616,17),(25,8,3,12,9,11,1796031390,111),(26,8,3,11,9,10,1796031394,241),(27,8,3,13,9,10,1796031397,46),(28,8,3,13,10,12,1796031409,12),(29,10,3,10,9,10,1796031912,826),(30,10,3,12,11,10,1796031913,523),(31,10,3,10,10,12,1796031915,3),(32,10,3,12,10,12,1796031917,4),(33,10,3,12,12,11,1796031918,1),(34,8,2,5,6,7,1796096178,298294),(35,8,2,5,7,6,1796096180,2),(36,8,2,6,5,7,1796987405,1184918),(37,8,2,9,5,6,1796987407,1184795),(38,8,2,7,5,8,1796987409,1184793),(39,8,2,9,6,5,1796987431,24),(40,8,2,8,5,6,1796987547,1184989),(41,8,2,9,5,6,1796987550,119),(42,8,2,4,5,6,1796987555,1191925),(43,8,2,9,6,5,1796987557,7),(44,8,2,8,6,5,1796987559,12),(45,8,2,9,5,6,1796988396,839),(46,8,2,8,5,6,1796988414,855),(47,8,2,4,6,5,1796988416,861),(48,8,2,9,6,5,1796988447,52),(49,8,2,8,6,5,1796988451,38),(50,8,2,5,6,5,1796988454,892274),(51,8,2,9,5,6,1796988465,18),(52,8,2,8,5,6,1796988467,16),(53,8,2,6,7,8,1796988486,1081),(54,8,2,5,5,6,1797002714,14260),(55,8,2,6,8,7,1797002718,14232),(56,8,2,3,8,6,1797002721,1217085),(57,8,2,6,7,5,1797002723,5);
/*!40000 ALTER TABLE `transitions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_has_metadata`
--

DROP TABLE IF EXISTS `user_has_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_has_metadata` (
  `user_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `value` varchar(255) DEFAULT '',
  `changed_by` int(11) NOT NULL DEFAULT 0,
  `changed_on` int(11) NOT NULL DEFAULT 0,
  UNIQUE KEY `user_id` (`user_id`,`name`),
  CONSTRAINT `user_has_metadata_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_has_metadata`
--

LOCK TABLES `user_has_metadata` WRITE;
/*!40000 ALTER TABLE `user_has_metadata` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_has_metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_has_notification_types`
--

DROP TABLE IF EXISTS `user_has_notification_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_has_notification_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `notification_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_has_notification_types_user_idx` (`user_id`,`notification_type`),
  CONSTRAINT `user_has_notification_types_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_has_notification_types`
--

LOCK TABLES `user_has_notification_types` WRITE;
/*!40000 ALTER TABLE `user_has_notification_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_has_notification_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_has_notifications`
--

DROP TABLE IF EXISTS `user_has_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_has_notifications` (
  `user_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  UNIQUE KEY `user_has_notifications_unique_idx` (`user_id`,`project_id`),
  KEY `user_has_notifications_ibfk_2` (`project_id`),
  CONSTRAINT `user_has_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_has_notifications_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_has_notifications`
--

LOCK TABLES `user_has_notifications` WRITE;
/*!40000 ALTER TABLE `user_has_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_has_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_has_unread_notifications`
--

DROP TABLE IF EXISTS `user_has_unread_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_has_unread_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `date_creation` bigint(20) NOT NULL,
  `event_name` mediumtext NOT NULL,
  `event_data` mediumtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `user_has_unread_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_has_unread_notifications`
--

LOCK TABLES `user_has_unread_notifications` WRITE;
/*!40000 ALTER TABLE `user_has_unread_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_has_unread_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(191) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `is_ldap_user` tinyint(1) DEFAULT 0,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `google_id` varchar(30) DEFAULT NULL,
  `github_id` varchar(30) DEFAULT NULL,
  `notifications_enabled` tinyint(1) DEFAULT 0,
  `timezone` varchar(50) DEFAULT NULL,
  `language` varchar(11) DEFAULT NULL,
  `disable_login_form` tinyint(1) DEFAULT 0,
  `twofactor_activated` tinyint(1) DEFAULT 0,
  `twofactor_secret` char(16) DEFAULT NULL,
  `token` varchar(255) DEFAULT '',
  `notifications_filter` int(11) DEFAULT 4,
  `nb_failed_login` int(11) DEFAULT 0,
  `lock_expiration_date` bigint(20) DEFAULT NULL,
  `gitlab_id` int(11) DEFAULT NULL,
  `role` varchar(25) NOT NULL DEFAULT 'app-user',
  `is_active` tinyint(1) DEFAULT 1,
  `avatar_path` varchar(255) DEFAULT NULL,
  `api_access_token` varchar(255) DEFAULT NULL,
  `filter` mediumtext DEFAULT NULL,
  `theme` varchar(50) NOT NULL DEFAULT 'light',
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_idx` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (2,'hly','$2y$10$qOBfxE3TT9pmyqiWzQXmsuN8IAXiM2abGSyTSTxHvc1Rqa2YAAgvK',0,'Đỗ Hương Ly','dohuongly030483@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,2,NULL,NULL,'app-manager',1,NULL,NULL,'','light'),(3,'mhong','$2y$10$U7Kru1QgwsOQsx3w5c3UQuVASp8xl6su1HmVYrdUcFI80qdohgnKu',0,'Lê Thị Minh Hồng','minhhong@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,0,NULL,NULL,'app-user',1,NULL,NULL,'','light'),(4,'pngan','$2y$10$eY/0L.iUajohzdtG3QUV0OhCPmAM6nc/gOcXuJlLzShpD3sVGsKYa',0,'Nguyễn Phương Ngân','pngan@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,0,NULL,NULL,'app-user',1,NULL,NULL,'','light'),(5,'ngochieu','$2y$10$STSZknjktobM5FpxE8SWG.VhETR0B3CN5YBNXdxzRgkaoVK/WLyrO',0,'Nguyễn Ngọc Hiếu','ngochieu@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,0,NULL,NULL,'app-user',1,NULL,NULL,'','light'),(6,'quocanh','$2y$10$wKs9lLEX7lz1ia53xZs8lOqhGVfFaXyERRa1j3vh4fiwpD06RKUtK',0,'Nguyễn Quốc Anh','quocanh@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,0,NULL,NULL,'app-user',1,NULL,NULL,'','light'),(7,'ntloc','$2y$10$5Zm4jlad/.NenURBJ.Vvk.VwezHJfxDdspf6cHVrDEthP1mS4Z0QK',0,'Nguyễn Thế Lộc','ntloc@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,0,0,NULL,'app- manager',1,NULL,NULL,'','light'),(8,'admin','$2y$10$d5NHQvCzT1JsS.X2Cl56ceVDd6IO012RNTyMBDiXW.6rSxgNc2rwS',0,'admin','admin@gmail.com',NULL,NULL,0,'','',0,0,NULL,'',4,0,0,NULL,'app-admin',1,NULL,NULL,'','light'),(9,'test_manager','$2y$10$cc6hnySBl5x6.UnkF8t1EOlZumeyyvaJEcTHtpajcQuRcYQU.L7Tu',0,'test_manager','',NULL,NULL,0,'','',0,0,NULL,'',4,0,NULL,NULL,'app-manager',1,NULL,NULL,'','light'),(10,'test_member','$2y$10$oj6P5qNBnErQhXjwEft2i.CMlOHOEzgANoyMqlxavqO9GaJLDtL0a',0,'test_member','',NULL,NULL,0,'','',0,0,NULL,'',4,0,0,NULL,'app-user',1,NULL,NULL,'','light');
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

-- Dump completed on 2026-12-11 23:21:45
