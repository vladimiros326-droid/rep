/*M!999999\- enable the sandbox mode */
-- MariaDB dump 10.19  Distrib 10.11.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: tea_consultant_db
-- ------------------------------------------------------
-- Server version	10.11.14-MariaDB-0ubuntu0.24.04.1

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
-- Table structure for table `articles`
--

DROP TABLE IF EXISTS `articles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `articles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `content` text NOT NULL,
  PRIMARY KEY (`id`),
  FULLTEXT KEY `ft_content` (`content`,`title`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articles`
--

LOCK TABLES `articles` WRITE;
/*!40000 ALTER TABLE `articles` DISABLE KEYS */;
INSERT INTO `articles` VALUES
(1,'Заваривание габа чая','Для заваривания габа чая важно соблюдать правильную температуру \nи время. Рекомендуется использовать воду температурой 90-95°C. Чтобы достичь этой \nтемпературы, доведите воду до кипения, а затем дайте ей остыть 2-3 минуты. Заваривайте габа \nчай в течение 3-5 минут, в зависимости от ваших предпочтений. Не забывайте, что габа улун \nможно заваривать несколько раз, и с каждым новым завариванием вкус будет меняться и \nраскрываться. Наслаждайтесь вашим чаепитием!'),
(2,'Польза улунов','Улуны обладают множеством полезных свойств: улучшают метаболизм, \nспособствуют снижению веса, укрепляют иммунитет и дарят ощущение спокойствия. Регулярное \nупотребление улунов помогает нормализовать давление и улучшить состояние кожи.');
/*!40000 ALTER TABLE `articles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `emoji` varchar(10) DEFAULT NULL,
  `description` text NOT NULL,
  `price` varchar(50) NOT NULL,
  `url` varchar(500) NOT NULL,
  `image` varchar(500) NOT NULL,
  PRIMARY KEY (`id`),
  FULLTEXT KEY `ft_description` (`description`),
  FULLTEXT KEY `ft_name_desc` (`name`,`description`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES
(1,'Тегуаньинь, высший сорт, осень 2024 г.','🍵','Знаменитый улун с юга провинции Фуцзянь, \nобладающий сбалансированным, мягким вкусом и сладковатым ароматом. Этот чай дарит спокойствие \nи расслабление, что делает его идеальным выбором для вечернего чаепития. Наслаждайтесь его \nсдобным ароматом и долгим сладким послевкусием.','450 ₽','/oolong/svetlye/teguanin-1sort','images/teguanin.jpg'),
(2,'Габа улун Али Шань Классическая','🌿','Классический тайваньский Габа улун, обладающий \nмягким, сочным вкусом и расслабляющим эффектом. Этот чай, богатый гамма-аминомасляной \nкислотой, помогает снять напряжение и способствует медитации. Идеален для вечернего \nрасслабления и умиротворения.','650 ₽','/oolong/gaba-ulun-ali-shan','images/gaba.jpg'),
(3,'Зелёный чай с жасмином Моли Хуа Люй Ча','🌸','Этот столовый зелёный чай с лепестками \nжасмина обладает тонким, сладким ароматом и мягким вкусом. Он освежает и мягко тонизирует, \nчто делает его отличным выбором для вечернего чаепития. Наслаждайтесь его долгим, сочным \nпослевкусием.','330 ₽','/greentea/zelenyiy-chay-s-jasminom','images/jasmine.jpg');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prompts`
--

DROP TABLE IF EXISTS `prompts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prompts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `text` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prompts`
--

LOCK TABLES `prompts` WRITE;
/*!40000 ALTER TABLE `prompts` DISABLE KEYS */;
INSERT INTO `prompts` VALUES
(1,'Какой чай для вечера?'),
(2,'Популярные улуны'),
(3,'Чаи для расслабления'),
(4,'Что такое габа?');
/*!40000 ALTER TABLE `prompts` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-26  7:16:58
