-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: ssm45ox8355
-- ------------------------------------------------------
-- Server version	5.7.31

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
-- Current Database: `ssm45ox8355`
--

/*!40000 DROP DATABASE IF EXISTS `ssm45ox8355`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `ssm45ox8355` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `ssm45ox8355`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='关于我们';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2025-05-09 09:20:16','关于宿舍安全','ABOUT US','<p>当你设想门外是寒冷可怕的世界时，你还应该开门出去看看，是否真的如此。如果你有信心，你对前途就不犹豫了。如果你有勇气，你就不怕前途是否有困难或危险了每个人心中都应有两盏灯，一盏是希望的灯，一盏是勇气的灯。有了这两盏灯，我们就不怕海上的黑暗和风涛的险恶了。人的一生很像是在雾中行走。远远望去，只是迷蒙一片，辨不出方向和吉凶。可是，当你鼓起勇气，放下恐惧和怀疑，一步一步向前走去的时候，你就会发现，每走一步，你都能把下一步路看得清楚一点。“往前走，别站在远远的地方观望！”你就可以找到你的方向。</p>','upload/aboutus_picture1.jpg','upload/aboutus_picture2.jpg','upload/aboutus_picture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `baoxiuleixing`
--

DROP TABLE IF EXISTS `baoxiuleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `baoxiuleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiuleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '报修类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='报修类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `baoxiuleixing`
--

LOCK TABLES `baoxiuleixing` WRITE;
/*!40000 ALTER TABLE `baoxiuleixing` DISABLE KEYS */;
INSERT INTO `baoxiuleixing` VALUES (1,'2025-05-09 09:20:16','报修类型1'),(2,'2025-05-09 09:20:16','报修类型2'),(3,'2025-05-09 09:20:16','报修类型3'),(4,'2025-05-09 09:20:16','报修类型4'),(5,'2025-05-09 09:20:16','报修类型5'),(6,'2025-05-09 09:20:16','报修类型6'),(7,'2025-05-09 09:20:16','报修类型7'),(8,'2025-05-09 09:20:16','报修类型8'),(9,'2025-05-09 09:26:01','厕所堵塞');
/*!40000 ALTER TABLE `baoxiuleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/1746782890907.jpg',NULL),(2,'picture2','upload/picture2.jpg',NULL),(3,'picture3','upload/picture3.jpg',NULL),(7,'APIKey','ihML0NfEM0jokUAuBD9tbYtW',NULL),(8,'SecretKey','WK2bRUFf2uNe3oEoQXULpi8Y37aCvFdD',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fangkeshenbao`
--

DROP TABLE IF EXISTS `fangkeshenbao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fangkeshenbao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shenbaobianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '申报编号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `guanxi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '关系',
  `laifangyuanyou` longtext COLLATE utf8mb4_unicode_ci COMMENT '来访缘由',
  `shenbaoshijian` date DEFAULT NULL COMMENT '申报时间',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生账号',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shenbaobianhao` (`shenbaobianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='访客申报';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fangkeshenbao`
--

LOCK TABLES `fangkeshenbao` WRITE;
/*!40000 ALTER TABLE `fangkeshenbao` DISABLE KEYS */;
INSERT INTO `fangkeshenbao` VALUES (1,'2025-05-09 09:20:16','1111111111','姓名1','男','upload/fangkeshenbao_tupian1.jpg,upload/fangkeshenbao_tupian2.jpg,upload/fangkeshenbao_tupian3.jpg','关系1','来访缘由1','2025-05-09','学生账号1','宿舍楼栋1','是',''),(2,'2025-05-09 09:20:16','2222222222','姓名2','男','upload/fangkeshenbao_tupian2.jpg,upload/fangkeshenbao_tupian3.jpg,upload/fangkeshenbao_tupian4.jpg','关系2','来访缘由2','2025-05-09','学生账号2','宿舍楼栋2','是',''),(3,'2025-05-09 09:20:16','3333333333','姓名3','男','upload/fangkeshenbao_tupian3.jpg,upload/fangkeshenbao_tupian4.jpg,upload/fangkeshenbao_tupian5.jpg','关系3','来访缘由3','2025-05-09','学生账号3','宿舍楼栋3','是',''),(4,'2025-05-09 09:20:16','4444444444','姓名4','男','upload/fangkeshenbao_tupian4.jpg,upload/fangkeshenbao_tupian5.jpg,upload/fangkeshenbao_tupian6.jpg','关系4','来访缘由4','2025-05-09','学生账号4','宿舍楼栋4','是',''),(5,'2025-05-09 09:20:16','5555555555','姓名5','男','upload/fangkeshenbao_tupian5.jpg,upload/fangkeshenbao_tupian6.jpg,upload/fangkeshenbao_tupian7.jpg','关系5','来访缘由5','2025-05-09','学生账号5','宿舍楼栋5','是',''),(6,'2025-05-09 09:20:16','6666666666','姓名6','男','upload/fangkeshenbao_tupian6.jpg,upload/fangkeshenbao_tupian7.jpg,upload/fangkeshenbao_tupian8.jpg','关系6','来访缘由6','2025-05-09','学生账号6','宿舍楼栋6','是',''),(7,'2025-05-09 09:20:16','7777777777','姓名7','男','upload/fangkeshenbao_tupian7.jpg,upload/fangkeshenbao_tupian8.jpg,upload/fangkeshenbao_tupian1.jpg','关系7','来访缘由7','2025-05-09','学生账号7','宿舍楼栋7','是',''),(8,'2025-05-09 09:20:16','8888888888','姓名8','男','upload/fangkeshenbao_tupian8.jpg,upload/fangkeshenbao_tupian1.jpg,upload/fangkeshenbao_tupian2.jpg','关系8','来访缘由8','2025-05-09','学生账号8','宿舍楼栋8','是',''),(9,'2025-05-09 09:31:26','1746783072441','小小','男','upload/1746783080688.jpg','同学','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>','2025-05-09','111','A栋','是','通过');
/*!40000 ALTER TABLE `fangkeshenbao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huodongbaoming`
--

DROP TABLE IF EXISTS `huodongbaoming`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huodongbaoming` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baomingbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '报名编号',
  `huodongmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `huodongshijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动时间',
  `baomingshijian` date DEFAULT NULL COMMENT '报名时间',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生账号',
  `xueshengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `baomingbianhao` (`baomingbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动报名';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huodongbaoming`
--

LOCK TABLES `huodongbaoming` WRITE;
/*!40000 ALTER TABLE `huodongbaoming` DISABLE KEYS */;
INSERT INTO `huodongbaoming` VALUES (1,'2025-05-09 09:20:16','1111111111','活动名称1','upload/huodongbaoming_tupian1.jpg,upload/huodongbaoming_tupian2.jpg,upload/huodongbaoming_tupian3.jpg','活动时间1','2025-05-09','学生账号1','学生姓名1'),(2,'2025-05-09 09:20:16','2222222222','活动名称2','upload/huodongbaoming_tupian2.jpg,upload/huodongbaoming_tupian3.jpg,upload/huodongbaoming_tupian4.jpg','活动时间2','2025-05-09','学生账号2','学生姓名2'),(3,'2025-05-09 09:20:16','3333333333','活动名称3','upload/huodongbaoming_tupian3.jpg,upload/huodongbaoming_tupian4.jpg,upload/huodongbaoming_tupian5.jpg','活动时间3','2025-05-09','学生账号3','学生姓名3'),(4,'2025-05-09 09:20:16','4444444444','活动名称4','upload/huodongbaoming_tupian4.jpg,upload/huodongbaoming_tupian5.jpg,upload/huodongbaoming_tupian6.jpg','活动时间4','2025-05-09','学生账号4','学生姓名4'),(5,'2025-05-09 09:20:16','5555555555','活动名称5','upload/huodongbaoming_tupian5.jpg,upload/huodongbaoming_tupian6.jpg,upload/huodongbaoming_tupian7.jpg','活动时间5','2025-05-09','学生账号5','学生姓名5'),(6,'2025-05-09 09:20:16','6666666666','活动名称6','upload/huodongbaoming_tupian6.jpg,upload/huodongbaoming_tupian7.jpg,upload/huodongbaoming_tupian8.jpg','活动时间6','2025-05-09','学生账号6','学生姓名6'),(7,'2025-05-09 09:20:16','7777777777','活动名称7','upload/huodongbaoming_tupian7.jpg,upload/huodongbaoming_tupian8.jpg,upload/huodongbaoming_tupian1.jpg','活动时间7','2025-05-09','学生账号7','学生姓名7'),(8,'2025-05-09 09:20:16','8888888888','活动名称8','upload/huodongbaoming_tupian8.jpg,upload/huodongbaoming_tupian1.jpg,upload/huodongbaoming_tupian2.jpg','活动时间8','2025-05-09','学生账号8','学生姓名8'),(9,'2025-05-09 09:30:14','1746783011336','活动','upload/1746782838585.jpg','2025-05-10','2025-05-09','111','111');
/*!40000 ALTER TABLE `huodongbaoming` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `messages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '留言人id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '留言内容',
  `cpicture` longtext COLLATE utf8mb4_unicode_ci COMMENT '留言图片',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `rpicture` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='留言板';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,'2025-05-09 09:20:16',1,'用户名1','upload/messages_avatarurl1.jpg','留言内容1','upload/messages_cpicture1.jpg','回复内容1','upload/messages_rpicture1.jpg'),(2,'2025-05-09 09:20:16',2,'用户名2','upload/messages_avatarurl2.jpg','留言内容2','upload/messages_cpicture2.jpg','回复内容2','upload/messages_rpicture2.jpg'),(3,'2025-05-09 09:20:16',3,'用户名3','upload/messages_avatarurl3.jpg','留言内容3','upload/messages_cpicture3.jpg','回复内容3','upload/messages_rpicture3.jpg'),(4,'2025-05-09 09:20:16',4,'用户名4','upload/messages_avatarurl4.jpg','留言内容4','upload/messages_cpicture4.jpg','回复内容4','upload/messages_rpicture4.jpg'),(5,'2025-05-09 09:20:16',5,'用户名5','upload/messages_avatarurl5.jpg','留言内容5','upload/messages_cpicture5.jpg','回复内容5','upload/messages_rpicture5.jpg'),(6,'2025-05-09 09:20:16',6,'用户名6','upload/messages_avatarurl6.jpg','留言内容6','upload/messages_cpicture6.jpg','回复内容6','upload/messages_rpicture6.jpg'),(7,'2025-05-09 09:20:16',7,'用户名7','upload/messages_avatarurl7.jpg','留言内容7','upload/messages_cpicture7.jpg','回复内容7','upload/messages_rpicture7.jpg'),(8,'2025-05-09 09:20:16',8,'用户名8','upload/messages_avatarurl8.jpg','留言内容8','upload/messages_cpicture8.jpg','回复内容8','upload/messages_rpicture8.jpg'),(9,'2025-05-09 09:30:32',1746782629577,'111','upload/1746782619422.jpg','<p>在此处进行编辑相关数据</p>','upload/1746783031624.jpg','<p>管理员回复</p>',NULL);
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`),
  KEY `typename` (`typename`),
  CONSTRAINT `news_ibfk_1` FOREIGN KEY (`typename`) REFERENCES `newstype` (`typename`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告栏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2025-05-09 09:20:16','趁着年轻，输得起，看得开，去经历','我在大学一年级那一年，毫无悬念地把自己吃成了一个胖子。不是那种巨大的胖子，而是介于正规的肥胖和臃肿之间的尴尬体型，比标准体型重了15斤。于是，我的整个大学生活变成了电影《蝴蝶效应》系列，那只蝴蝶重达15斤','分类名称1','发布人1','upload/news_headportrait1.jpg',2,'2025-05-09 17:30:19',2,1,2,'upload/news_picture1.jpg','<p>我在大学一年级那一年，毫无悬念地把自己吃成了一个胖子。不是那种巨大的胖子，而是介于正规的肥胖和臃肿之间的尴尬体型，比标准体型重了15斤。于是，我的整个大学生活变成了电影《蝴蝶效应》系列，那只蝴蝶重达15斤。</p><p>  首先，我皈依了减肥。我可以整整一天滴水不进，然后第二天中午，一个小时之内连续去三个食堂吃午饭，每次都是两荤一素、一两米饭加一瓶大可乐，像是一个人孢子分裂出了三个暴食症患者。其次，因为要么饿得百爪挠心，要么撑得寝食难安，我变成了一个昼夜颠倒的人，再加上觉得自己邋遢难看，不愿见人，便逃掉了很多课。其三，逃课的空虚让我花了大量时间网购，击败了全国90%以上的电商消费者，和快递员结下了深厚的友谊。我买的大多数是衣服，衣服又穿不进，羞愤难当，继续皈依减肥。总之，那是我非常不快乐的几年。因为难以接受自己，所以蜷缩着，拒绝他人。</p><p>    我很久之后才知道，人用来自憎的大脑边缘系统，在童年时就已经形成。可是，用来开导自己、原谅自己、使自己变得强大的智慧，却往往在我们本该成熟的年纪依然不具备。每一世代的年轻人都是脆弱的、敏感的、容易受他人影响的。而对于正年轻的一代来说，这个挑战异乎寻常的艰难。</p><p> 电影《楚门的世界》中提出了一个假设以及相应的解答:当一个人活在所有人的窥探之下，他应该怎么办?答案是:他逃走，获得自由。然而，如果所有人活在所有人的窥探之下，那又该如何逃避?这不是假设，而是正在悄然发生的现实。我们无时无刻不在朋友圈、微博、贴吧、个人主页上展现自己的生活，同时，也在同样的平台上窥探他人的生活。我们无时无刻不在评估他人，同时，也在接受他人的评估。“个性张扬”只是狐假虎威的外衣，为的是掩饰自卑与自恋此起彼伏、相爱相杀的脆弱。我们羡慕嫉妒他人，也努力把自己的生活修饰得让他人羡慕嫉妒。我们对他人的意见过于敏感，无法忍受不被“点赞”的人生。</p><p>  社交网络的核心在于“社交”，社交的动力，是出于人们无法忍受孤独;人们之所以无法忍受孤独，是因为人们无法拷问自己。可是，总有一天，我们要站在镜子前，发现我们并不是自己创造出来的那个有趣、可爱、有吸引力、有能力的人。那么，你还喜欢镜子里的自己吗?或者，镜子里的你还喜欢自己吗?这个世界是否称赞你、羡慕你、爱你，在某种程度上是个不断膨胀的谎言。关键的问题在于，你是否对自己足够诚实，并且接受诚实之后的不完美。</p><p>   失去的痛苦、被拒绝的痛苦、被伤害的痛苦、分别的痛苦，它们如此显眼地横在前行的路上，让人想逃遁到那个充满着“赞”的虚幻世界里。然而，我们是人，走在一条从摇篮到坟墓的路上，年轻在途中，衰老在途中。必须和真实的世界发生联系，而不是兀自为尚未发生的事情恐惧;必须和真实的人发生各种关系，而不是如一座座只能遥远眺望的孤岛。</p><p>那些杀不死我们的，它们有时并不会让我们更加强大，而只是成为一段诗意或自嘲的记忆。趁着年轻，输得起，看得开，去经历。那些杀不死我们的，它们在混沌而无序的未来里，并不能成为我们手中的武器，却为我们的存活，增加了反抗脆弱与敏感的韧性。</p>'),(2,'2025-05-09 09:20:16','大学就该抓住青春，用汗水实现梦想','大学之青春，人生之春，人生之王，人生之华也，宝贵的时光我们理当去珍惜。然而，当我们在青春布满藤墓的围墙上缓慢的攀行时;依旧游离在青春摇摆不定的尾巴上时;奋力想抓却抓不住，用力一扯，却又是散落一地的音符时;我们是否该回头思考了。零零碎碎的记忆，偶尔会闪过寂寞的长空，飘然在无际的苍穹，仅仅留下几颗闪烁的残星让我们自己深思，青春易逝，好比东逝的水—去不复还','分类名称2','发布人2','upload/news_headportrait2.jpg',3,'2025-05-09 17:30:22',2,2,2,'upload/news_picture2.jpg','<p>  大学之青春，人生之春，人生之王，人生之华也，宝贵的时光我们理当去珍惜。然而，当我们在青春布满藤墓的围墙上缓慢的攀行时;依旧游离在青春摇摆不定的尾巴上时;奋力想抓却抓不住，用力一扯，却又是散落一地的音符时;我们是否该回头思考了。零零碎碎的记忆，偶尔会闪过寂寞的长空，飘然在无际的苍穹，仅仅留下几颗闪烁的残星让我们自己深思，青春易逝，好比东逝的水—去不复还。</p><p>  青春是属于我们的，是人生最最美好的时光。我们应该好好把握住现在象牙塔的点点滴滴。大学对于我们来说很重要，这里充满了好奇、机遇和挑战。当我懵懵懂懂的走过了两年才突然发现原来大学是这样的，每个人有不同的选择，有不同的理想，也有不同的人生。但是无论怎样都是一个博学的过程，学做人，学知识，学生活..…...春是疯狂的，是充满激情的，是奋斗的，最重要的是我们要坚定我们的梦想，为了梦想付出一切，为了梦想坚持到底，这才是真正的青春。青春的梦想就是黑夜里的灯塔在我们迷茫时给予我们方向，就是力量的源泉在我们身陷逆境时给予我们最大的动力，就是爱的港湾在我们屡次失败时给予我们受伤的心灵以安慰。因此无论何时何地，都不能忘却心里坚守的那份沉甸甸的梦想。</p><p>   青春的梦想很简单，可能是梦想成为学习的佼佼者让GPA无限趋于4.0，可能是梦想成为学生工作的杰出者当上主席为自己的从政事业奠定基础，也可能是梦想成为运动场上的超级明星拥有大量的球迷粉丝，也可能是梦想成为职场达人，面试无压力，就业有保障...….或许你觉得这些都算不上梦想，其实梦想并不分大小和轻重，不能说只有中国梦才算是梦想，梦想就是这样每个人有不同的定位，但都是值得去追逐的，去为之奋斗的。()拥有了梦想，就有了坚定的信念，海风再大海浪再大，也无法扼杀我们追逐胜利的信念。信念给我们坚持的勇气，勇气赐我们昂扬的斗志，斗志带我们摆脱厄运;拥有了梦想，就能化压力为动力，梦想会时刻在鞭策我们，鼓励我们，让我们审视自己，发现不足，奋力补救，让自己保持不懈的前进动力;拥有了梦想，我们就不会在迷茫的路上更加迷茫，我们就能在青春之歌复杂的五线谱中听到动人的旋律。</p><p>   我们是大学生，是祖国的未来，是民族复兴的脊梁，面对如此重任，怎么能不胸怀大志，坚定梦想，在青春的道路上奋斗。“恰同学少年，风华正茂，书生意气，挥斥方道。”青春是黄金时段，我们要以梦想为方向，扬帆起航，努力拼搏，给我们即将失去的青春以最好的结局。人因梦想而伟大，让我们一起奏响青春的梦想之歌，为各自的梦想努力进发吧!</p>'),(3,'2025-05-09 09:20:16','留退路就没有出路','公元前一世纪，凯撒大帝率领他的军队抵达了英格兰，他决心要赢得这场战争，不管遇到什么情况都不会退却。为了让士兵们明白自己必胜的决心和信心，也为了断绝士兵们逃跑退缩的念头，凯撒命令士兵将运载他们的所有船只都烧毁。这使得军队的士气受到了莫大的鼓舞。后来他们获胜了','分类名称3','发布人3','upload/news_headportrait3.jpg',4,'2025-05-09 17:29:59',3,3,3,'upload/news_picture3.jpg','<p>  公元前一世纪，凯撒大帝率领他的军队抵达了英格兰，他决心要赢得这场战争，不管遇到什么情况都不会退却。为了让士兵们明白自己必胜的决心和信心，也为了断绝士兵们逃跑退缩的念头，凯撒命令士兵将运载他们的所有船只都烧毁。这使得军队的士气受到了莫大的鼓舞。后来他们获胜了。</p><p>  很多人在处理重要问题的时候，总是喜欢把这些问题暂且搁置在一边，等以后再做。他们没有决定的勇气和魄力，总是在着手做事的时候想给自己留一条后路，以免没有出路。对于他们来说，退路就是出路。但是，事实证明，这样是不会有任何成就的。</p><p>背水一战、破釜沉舟的军队往往能获得胜利。同样，一个做事不留退路、一心向前的人，不管遇到什么困难和障碍，他都不会后退，因为他没有路可以退。而那些人在为自己准备退路的同时就是在后退，他们立志不坚，把精力和时间投入到退缩的准备上，这种人绝不会获得成功。</p><p>  一个人能否成功，关键在于他意志力的强弱。意志坚强的人不管遇到什么困难和障碍，都会百折不挠，想方设法地克服;意志薄弱的人一遇到麻烦，甚至在挫折还没有到来之前，他们就开始庸人自扰，彷徨失措，把精力都放在如何规避问题上，放在为自己铺设后路上。当困难一个接一个来时，他们就一步接一步后退，最后他们终将无路可退。</p><p>现实生活中，到处都充斥着这样的青年，他们富有上进心，希望有一番成就和作为，但是他们意志薄弱，没有必胜的决心，不敢破釜沉舟;他们始终左摇右摆，没有坚定的信念，一遇到挫折和困难，马上就缩回了进取的手和脚。这样的人，这样的心态，最后遭受失败也不足为奇。</p><p>   不给自己留后路，让自己没有回旋的余地，方能竭尽全力，锐意进取，就算遇到千万困难，也不会退缩，因为回头也没有路了，不如不顾一切地前进，还能找到一线希望。有了这样一种“拼命”和“豁出去”了的信念，才能彻彻底底地消除心中的恐惧、犹豫、胆怯。当一个人不给自己任何退路的时候，他就什么都不怕了，勇气、信心、热忱等从心底油然而生，到最后自然能“置之死地而后生”。</p><p>    面对严峻的问题和重要环节，周全而细致地考虑问题的各个方面也是应该的，但是过多地权衡，前怕狼后怕虎，一会儿这样一会儿那样，最终却还是原样，可以肯定地说，你不会有任何进展，甚至还会变得—塌糊涂。</p><p>出路和退路不是同义词，而是反义词，留退路就没有出路，因此，你应该只找出路，不留退路。大学生励志青春文章:培养积极的思维模式。</p>'),(4,'2025-05-09 09:20:16','在大学给自己定个目标','最近和几名大一的学生聊天，几名同学认为身边的人普遍都很迷茫，不知道该干什么，业余时间要么是对着电脑、要么是抱着手机刷微博。我问道:“为什么不找点事情做做，制定一个计划，哪怕是锻炼身体也好?4年也可以把身体锻炼得结实些。”当然，我也清楚，我的这些建议对他们来说，未必能有多大用。许多学生因为意志不坚定，没有老师的监督、逼迫，根本就无法做到','分类名称4','发布人4','upload/news_headportrait4.jpg',4,'2025-05-09 17:20:16',4,4,4,'upload/news_picture4.jpg','<p>  最近和几名大一的学生聊天，几名同学认为身边的人普遍都很迷茫，不知道该干什么，业余时间要么是对着电脑、要么是抱着手机刷微博。我问道:“为什么不找点事情做做，制定一个计划，哪怕是锻炼身体也好?4年也可以把身体锻炼得结实些。”当然，我也清楚，我的这些建议对他们来说，未必能有多大用。许多学生因为意志不坚定，没有老师的监督、逼迫，根本就无法做到。</p><p>   这让我想到前段时间蹿红网络的“悔过励志帖”——《同学，我大四了》，作者回首自己的大学4年，他感叹投入精力“充其量不过40%”︰每天上网时间少则4个小时，多则10个小时;考试永远是画画重点，在高呼“60分万岁”中与奖学金无缘。作者借自己求职受挫，写帖子以警醒后来人，不要等毕业时再后悔，就业难不仅仅是大学、社会的问题，也是自身的问题。</p><p>  也许，这样的大学生不是一个两个，而是一个群体。然而，我总是怀疑这样的励志帖，甚至教师在课堂上苦口婆心地劝说，能对现实中的大学和大学生起到多大的影响和作用，很多时候恐怕只有“三分钟热度”的效应。毕竟，现实的窘境不是一天积累起来的，从小学到高中，学生们的学习都是被动地接受应试，隐藏着功利性的目的，也许从没有为主动学习感到过快乐，而在高中时代，有的教师甚至打出这样的励志宣言:等你考上大学，你就可以想干什么干什么了..…..乎，高中时代的目标是很清晰的，就是为了考上大学，而在一些高中生的眼里，大学甚至就好比是天堂，进了大学的门就可以放轻松了。</p><p> 此前，有很多声音都认为大学越来越像培训机构，功利性学习正在整个大学蔓延，考证热、过早地职业化都是大学功利性学习最好的表现形式。在这种批判的声音中，“培训机构”总有被贬低的意味，难与大学之学术思想殿堂的高雅相媲美。但是，在这种批判的背后，还有一个现实问题被遮蔽，那就是很多大学生对自己的学习、对大学生活没有任何目标。</p><p>暨南大学舆情研究中心曾就“当代广州大学生生活与思想现状”作过详细的问卷调查，其中，接受调查的广州高校在读本科生共有191份有效样本，就“读大学的原因”、“大学第一印象”、“专业选择首要因素”等问题制作问卷调查并进行分析。结果显示，在未来规划方面，73.3%的同学表示只有粗略的想法，并无非常明确的目标。</p><p>  如果说功利化的学习毕竟还有一个前进的目标，至少能体现出一种为了目标而奋斗的精神和奔头，而没有任何目标，漫无目的地混日子则更可怕，它体现的是一种虚无、意义的缺失。说实话，没有引导学生树立明确的奋斗目标、进而指引学生为之努力的大学，学生很难找到努力的方向，也找不到努力的意义，这还不如“培训机构”来得实在、来得有效用，至少，培训机构的目标很清晰，它能够给学生们一个实实在在看得见的效果，而没有任何目标、浑浑噩噩的大学生活，也许只会给很多学生带来悔过。</p><p>无论如何，混日子的大学生活是不可取的。一方面，高校应该在新生入学的时候，作好目标和方向的引导，甚至贯穿大学4年的学习过程;另一方面，还在迷途的大学生，应尽早为自己找个前进的方向，作好自我规划，对自己的未来和前途负责。</p>'),(5,'2025-05-09 09:20:16','做个真正的学生','最坚强的人，是以宽容的态度面对自己缺点的人，而懦弱的人，则不敢面对自己的缺点，最终自暴自弃，葬送自己。只要有进取心，我们都能从失败的领域中，发现到达成功的途径;只要有自信心，我们身上的每一个缺陷，也都可以成为与众不同的优点','分类名称5','发布人5','upload/news_headportrait5.jpg',5,'2025-05-09 17:20:16',5,5,5,'upload/news_picture5.jpg','<p>  最坚强的人，是以宽容的态度面对自己缺点的人，而懦弱的人，则不敢面对自己的缺点，最终自暴自弃，葬送自己。只要有进取心，我们都能从失败的领域中，发现到达成功的途径;只要有自信心，我们身上的每一个缺陷，也都可以成为与众不同的优点。</p><p>曾经有人特地赶赴日本，向三宅一生服装设计大师请教如何设计出独具一格的服装款式。三宅一生大师提出两个很有意思的观点:一是，设计的衣服，其实都是没有全部完成的，其余的创作空间，则是留给穿衣服的人去完成的;二是，选择布料时，会请厂商提供纺织、印染失败的布料，从这些“残次”的作品中寻找泉涌般的创作灵感，设计出最具独创性的作品。</p><p>这样一来，顾客才能穿出自己的风格，并使得同一件衣服，在不同的人身上，能有不同的效果。而且，以这样的概念设计出来的衣服，也不容易失败。正是因为这两个观点，三宅一生所设计的服装总是独一无二地能够引领世界潮流。</p><p>  在艺术家的眼中，任何事物都是创作的最好材料，不管是枯木还是残破的布料，对他们而言，都是最具生命力的事物，在他们手中都能画腐朽为神奇。</p><p>朽木也能精雕，更何况我们自己。那些看起来弯曲、盘旋、似乎毫无用处的木料，往往最终能成为艺术品的原材料，因为这种不同，才特别珍贵。花点心思，身上的缺点也能变成独特的优点，就像艺术家们一般，顺着曲折的木头，创造出与众不同、完美无缺的惊世杰作。</p><p>励志文章3:一生学习，成就一生无知的人并不是没有学问的人，而是不明了自己的人。当一个有学问的人信赖书本、知识和权威，借着它们而了解自己，那么他便是愚蠢的。了解是由自我认识而来，而自我认识乃是一个人明白他自己的整个心理过程。因此，教育的真正意义是自我了解，因为整个生活是汇聚于我们每个人的身心的最高“机密”。</p><p>   目前我们所谓的教育，只是由书本聚集见闻、知识，这是任何懂得阅读的人都办得到的。这种教育提供了一条巧妙的逃避自我之途，如同其他所有的逃避方式一样，它无可避免地制造出有增无减的苦难。冲突和混乱是由于我们和他人、事物、概念之间差错的关系而产生，除非我们了解此项关系而改变它，否则，知识的学习和堆砌，各种技能的获取，都只会将我们导向更深的混乱和毁灭。</p><p> 我们将子女送入学校，学习一些技能，并希望借此来带动整个家庭的长久繁荣，至少在家长们年老的时候有养老保险，有稳定的照顾。我们对孩子最急切的渴望，就是将他塑造成一个能在一个领域中出类拔萃之人，希望给予他一个安全的经济地位。物质的获得有时候并不难，然而，技术的训练能使我们了解自己吗?</p><p>虽然，懂得念书写字、学习土木工程或其他某种职业，是必需的，然而技术能给予我们了解生活的能力吗?技术，无疑是次要的;如果技术是我们惟一奋力以求的东西，那么我们就摒弃了生活中最主要的东西了。</p><p>    生活，是痛苦、喜悦、美、丑、爱等多种感受的综合，一旦我们将它整体地加以了解，那么这项了解在各方面都会创出它应有的技术。不过，相反的说法就不是真的了∶技术永远无法产生创造性的了解。</p><p>如果过分强调技术，我们便毁灭了人。磨练技能和效率，然而对生活却不了解，对思想、欲望的行踪不能领悟，只会使我们变得日益残暴无情，以致于触发战争，危害了我们肉体上的安全。由于我们的教育过重于单单培养技术，已经制造出许多科学家、数学家、造桥工程师、征服太空的人，但这些人了解生活的整体过程吗?一个专家能把生活本身完整地体验感受表达出来吗?或者他真的体验到生活了吗?有时候，当他不是专家时，反而更能直指生活的本质。一颗能够给予人辉煌一生的企图心，首先应当是一颗敏感的善良的热情的心，让我们对周围的一切保持孩童一样旺盛的好奇心。我们应当渴望了解新奇的事物，渴望探索未知的领域。只有在这种理念的支配下，我们才能不断地、孜孜以求地、乐此不疲地提升自己的认知和理解能力，改善自我，从而更接近成功的巅峰。</p>'),(6,'2025-05-09 09:20:16','远大的目标是成功的磁石','上天对每个老实人都是公平的，每个人每一天都是二十四个小时，每个人的所有时间都是一生;同时上天对每个老实人又是不公平的，给每一个人的时间不都是二十四个小时，给每一个人的所有时间不都是一生。这之间的区别就在于有无远大目标','分类名称6','发布人6','upload/news_headportrait6.jpg',6,'2025-05-09 17:20:16',6,6,6,'upload/news_picture6.jpg','<p>  上天对每个老实人都是公平的，每个人每一天都是二十四个小时，每个人的所有时间都是一生;同时上天对每个老实人又是不公平的，给每一个人的时间不都是二十四个小时，给每一个人的所有时间不都是一生。这之间的区别就在于有无远大目标。</p><p>    有大目标的人，生活永远是积极的，他们会朝着自己的目标不断前进;没有大目标的老实人浑浑噩噩，不思进取，最后被生活淘汰。</p><p> 从前有个叫阿巴格的人生活在内蒙古草原上。有一次，年少的阿巴格和爸爸在草原上迷了路，阿巴格又累又怕，到最后快走不动了。爸爸就从兜里掏出五枚硬币，把一枚硬币埋在草地里，把其余四枚放在阿巴格的手上，说:“人生有五枚金币，童年、少年、青年、中年、老年各有一枚，你现在才用了一枚，就是埋在草地里的那一枚，你不能把五枚都扔在草原里，你要一点点地用，每一次都用出不同来，这样才不枉人生一世。今天我们一定要走出草原，你将来也一定要走出草原。世界很大，人活着，就要多走些地方，多看看，不要让你的金币没有用就扔掉。”在父亲的鼓励下，阿巴格走出了草原。长大后，阿巴格离开了家乡，成了一名十分优秀的船长。</p><p>  目标是与一个人的愿望相联系的，是对未来的一种设想，它往往和目前的行动不直接联系。但目标又不能脱离现实的生活，现实生活中的某些现象如果符合了个人的需要，与个人的世界观一致，这些现实的因素就会以个人目标的形式表现出来。目标总是对现实生活的重新加工，舍弃其中某些成分，又对某些因素给予强调的过程，但它必须以对客观规律的认识为基础，符合客观规律。</p><p> 能实现自己目标的老实人，对他个人而言，他是一个成功者，也是个幸福者。目标是成功的必要条件，虽然仅仅拥有目标，你不一定能取得成功;但是如果没有目标，成功对你而言就无从谈起。</p><p>远大的美好目标能吸引人努力为实现它而奋斗不止。</p>'),(7,'2025-05-09 09:20:16','做一个最好的自己','自信是成功的前提，你拥有自信，就拥有成功的一半机会。相信自己是最棒的就一定会成就一定的事业。拥有自信的人之所以会心想事成、走向成功，是因为他们都有着巨大无比的潜能等着去开发;消极失败的心态之所以会使人怯弱无能、走向失败，是因为它使人放弃潜能的开发，让潜能在那里沉睡、白白浪费','分类名称7','发布人7','upload/news_headportrait7.jpg',7,'2025-05-09 17:20:16',7,7,7,'upload/news_picture7.jpg','<p>自信是成功的前提，你拥有自信，就拥有成功的一半机会。相信自己是最棒的就一定会成就一定的事业。拥有自信的人之所以会心想事成、走向成功，是因为他们都有着巨大无比的潜能等着去开发;消极失败的心态之所以会使人怯弱无能、走向失败，是因为它使人放弃潜能的开发，让潜能在那里沉睡、白白浪费。</p><p>我们大家都知道的人大脑拥有140亿个脑细胞，但我们思维意识只利用了脑细胞的很少部分，如能将更多的脑细胞从睡眠中激活出来，人的思维意识将更加强大。如果我们都能充满自信，就能创造人间奇迹，亦能创造一个最好的自己。</p><p> 一个人相信自己是什么，就会是什么。一个人心里怎样想，就会成为怎样的人。这从心里学上讲是有一定的道理的。我们每一个人心里都有一幅心里蓝图，或是一幅自画像，有人称它为运作结果。如果你想象的是做最好的你，那么你就会在你内心的荧光屏上看到一个踌躇满志、不断进取、勇于开拓创新的自我。同时还会经常收到我做的很好，我以后还会做的更好之类的信息，这样你注定会成为一个最好的你。美国哲学家爱默生说:“人的一生正如他一天中所想的那样，你怎么想，怎么期待，就有怎样的人生。”美国有名的钢铁大王安德鲁·卡耐基就是一个充分发挥自己创造机会的楷模。他12岁时由英格兰移居美国，先是在一家纺织厂做工人，当时他的目标是“做全厂最出色的工人。”因为他经常这样想，以这样做，最终他实现了他的目标。后来命运有安排他当邮递员，他想的是怎样成为“全美最杰出的邮递员。”结果他的这一目标也实现了。他的一生总是根据自己所处的环境和地位塑造最佳的自己，他的座右铭就是“相信自己是最棒的。“</p><p>做一个最好的自己，不一定非要当什么“家”，也不一定非要出什么“名”，更不要与别人比高低、比大小。就像人的手指，有大有小，有长有短，他们各有所长，各有所短，你能说拇指比食指好吗?决定最好的你，既不是你拥有的物质财富的多少，也不是你身份的贵贱，关键是看你是否拥有实现自己理想的强烈愿望的程度，看你身上的潜力能否充分发挥。人们熟知的一些英雄模范，就是在平凡的工作岗位上充分发挥人的创新能力，做好自己身边的每一件小事，创造了做好的自己。</p><p>“塑造一个最好的自己”，这个目标人人都可以实现。你只意识到自己是大自然的一分子，坚信自己拥有“无限的能力”与“无限的可能”，这种坚定的信心能帮助你创造和谐的心理、生理韵律，建立起自己理想的自我形象，体现自己人格行为应该具有的魅力。</p>'),(8,'2025-05-09 09:20:16','有了梦想就不会感到疲惫','一段时间以前，一位在港的大陆学生，因为学业的压力、前途的渺茫等诸多原因，选择了自杀。在讨论和反思的潮流中，有一位毕业生在校内网匿名发表了自己的故事。他说，自己当年在学校也曾经面临绝境，一文不名。他选择了做“乞丐学生”，坚持着念完了课程。回忆的一些情节让我印象深刻，比如，平时偷偷住电梯间，蓬头垢面如乞丐;实在很饿，学校举办餐会的时候默默进场埋头大吃','分类名称8','发布人8','upload/news_headportrait8.jpg',8,'2025-05-09 17:20:16',8,8,8,'upload/news_picture8.jpg','<p>  一段时间以前，一位在港的大陆学生，因为学业的压力、前途的渺茫等诸多原因，选择了自杀。在讨论和反思的潮流中，有一位毕业生在校内网匿名发表了自己的故事。他说，自己当年在学校也曾经面临绝境，一文不名。他选择了做“乞丐学生”，坚持着念完了课程。回忆的一些情节让我印象深刻，比如，平时偷偷住电梯间，蓬头垢面如乞丐;实在很饿，学校举办餐会的时候默默进场埋头大吃。</p><p>“峣峣者易折，皎皎者易污。”能够从内地高校到香港读书的学子，都是一些很优秀的年轻人。不知道曾经高居象牙塔的书生，怎样狠下心，咬牙面对那一个天渊般的落差，以及旁人的目光和议论。</p><p>  说到这里，很像一个《读者》式的励志故事。但是这种励志故事从来就不缺乏感动人的力量，因为虽然光明的尾巴不是人人都能够拥有，但是人人都有梦想，面对实现过程中的困难，其奋斗或者说挣扎，却常常和平凡如你我的人们相遇。</p><p>    《当幸福来敲门/The Pursuit of Happyness》就是这样偶然被看到，又感动了我的电影。黑人克里斯是一名普普通通的医疗器械推销员，妻子忍受不了经济上的压力离开了他，留下5岁的儿子克里斯托夫和他相依为命。克里斯银行账户里只剩下21块钱，因为没钱付房租，他和儿子被撵出了公寓。费尽周折，克里斯赢得了在一家着名股票投资公司实习的机会，但是实习期间没有薪水，而且最终只有一人可以成功进入公司。</p><p>    学妹曾经告诉我一个故事，让我每次想到都觉得莫名恐怖。她说，她硕士毕业去广东求职，一个中学要招几个老师，结果南来北往的硕士博士挤了快有一个礼堂。可想而知，竞争有多么残酷。看来，中外求职者都面临着同样的挑战。但是克里斯和许多“80后”的大学毕业生不同，他更加坚韧:为了节省时间，上班时候不喝水，以避免上厕所。以疯狂的速度给客户打电话，打完一个，直接按挂机键就拨下一个电话。白天，克里斯忍受着一次又一次被拒绝的失望，带着微笑在公司和客户之间穿梭。回家，则要带着儿子穿过污秽的街道，忍受房东的咆哮。</p><p>    终于，交不起房租的父子俩流落街头。克里斯和儿子在午夜地铁里相对无言，儿子不能理解为什么不能回家住，爸爸却开始玩游戏:“我们通过时光机，到达古代了!”儿子立刻兴奋地配合起来，环顾左右。父子俩在“恐龙”的追杀下，逃到了一个“山洞”里，“山洞”是什么呢，其实是一间男厕所。克里斯搂着熟睡的儿子，坐靠在厕所的墙面。午夜的灯光很惨白，这个消瘦的、营养不良的父亲，默默地流下了泪水。</p><p>    父子俩依旧为了幸福到来而努力。他们开始住收容所，面对有限的床位，这个奔跑起来像猎豹一样的人，有时候得把草原上的爆发力运用到打架上面来。儿子在简陋的收容所床上睡着了，父亲还在埋头修理推销的医疗器械，或者翻那本厚厚的笔试全书。</p><p>   钱包磨损得厉害，而且，太瘪了，每张钱都很熟悉。老板要借5块钱，犹豫再三，摩挚着纸币，最终还是把钱送了出去。卖血。鲜血在塑料袋里面渗开，那是一个男人所能奉献的最后。拿着卖血的钱，克里斯仍然去买电子元件。一点点的希望，都要去坚持。</p><p>对于父母，最心酸的事儿是什么呢?就是子女的一点可怜的愿望得不到满足。克里斯托夫的惟一的玩偶“美国英雄”，在一次挤车的过程中掉到了地上。5岁的男孩悲伤欲绝，克里斯坚硬的表情下，读出的是面对困难的凶狠和惨痛。但是，无论多么深切的无望，都没有摧毁父子间的亲情与他们的信念，他们相信幸福总会落到自己的身上。“你是个好爸爸”，克里斯托夫跟着爸爸四处流浪，可是孩子的心灵，衡量的砝码和天使是—样的。</p><p>  克里斯最终成为了投资公司的员工，看似冷漠的白人老板们，此时显出他们的些微温情。他忍住了泪水，颤抖着拿起自己的物品，走入了茫茫人海。在熙熙攘攘的人群中间，克里斯举起手，为自己鼓掌，那无声的，一下下重重的掌声，是在为自己喝彩。其实，克里斯托夫的“美国英雄”并没有失落。</p><p>  这是一个非常典型的“美国梦”:一个人通过自己的努力，可以实现自己的梦想，幸福，会来敲门。很多人往往会关注对于梦想的树立，而往往忽略过程的艰辛。特别是，当面对一个看似无望的现实的时候，有多少人会坚持，多少人会放弃呢?生活总是在不断地修正，并且提醒我们，顺应大潮的人总是较有可能抵达成功的彼岸。可是，确实是有些人，愿意逆流而上。我相信，这是导演对于逆行者的一点鼓励。</p><p>那个香港的匿名毕业生后来博士毕业，找到了一份不错的工作，有了漂亮的妻子和可爱的孩子。这个强人在帖子里说，有什么坚持不下来的呢?只要有梦想</p>'),(9,'2025-05-09 09:28:38','安全公告','宿舍”是住宿的房屋，是指学校或用人单位等提供给学生和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。宿舍住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的宿舍，而宿舍所','通知公告','小','',1,'2025-05-09 17:29:57',0,0,0,'upload/1746782915806.jpg','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newstype`
--

DROP TABLE IF EXISTS `newstype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `newstype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  KEY `newstype_62ah` (`typename`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告栏分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newstype`
--

LOCK TABLES `newstype` WRITE;
/*!40000 ALTER TABLE `newstype` DISABLE KEYS */;
INSERT INTO `newstype` VALUES (1,'2025-05-09 09:20:16','分类名称1'),(2,'2025-05-09 09:20:16','分类名称2'),(3,'2025-05-09 09:20:16','分类名称3'),(4,'2025-05-09 09:20:16','分类名称4'),(5,'2025-05-09 09:20:16','分类名称5'),(6,'2025-05-09 09:20:16','分类名称6'),(7,'2025-05-09 09:20:16','分类名称7'),(8,'2025-05-09 09:20:16','分类名称8'),(9,'2025-05-09 09:27:59','通知公告');
/*!40000 ALTER TABLE `newstype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shuidianjiaofei`
--

DROP TABLE IF EXISTS `shuidianjiaofei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shuidianjiaofei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaofeidanhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '缴费单号',
  `jiaofeileixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '缴费类型',
  `danjia` double DEFAULT NULL COMMENT '单价',
  `yongliang` double DEFAULT NULL COMMENT '用量',
  `zongjine` double DEFAULT NULL COMMENT '总金额',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `sushehao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍号',
  `lurushijian` date DEFAULT NULL COMMENT '录入时间',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管账号',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaofeidanhao` (`jiaofeidanhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='水电缴费';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shuidianjiaofei`
--

LOCK TABLES `shuidianjiaofei` WRITE;
/*!40000 ALTER TABLE `shuidianjiaofei` DISABLE KEYS */;
INSERT INTO `shuidianjiaofei` VALUES (1,'2025-05-09 09:20:16','1111111111','水',1,1,1,'upload/shuidianjiaofei_tupian1.jpg,upload/shuidianjiaofei_tupian2.jpg,upload/shuidianjiaofei_tupian3.jpg','宿舍号1','2025-05-09','宿管账号1','宿舍楼栋1','未支付'),(2,'2025-05-09 09:20:16','2222222222','水',2,2,2,'upload/shuidianjiaofei_tupian2.jpg,upload/shuidianjiaofei_tupian3.jpg,upload/shuidianjiaofei_tupian4.jpg','宿舍号2','2025-05-09','宿管账号2','宿舍楼栋2','未支付'),(3,'2025-05-09 09:20:16','3333333333','水',3,3,3,'upload/shuidianjiaofei_tupian3.jpg,upload/shuidianjiaofei_tupian4.jpg,upload/shuidianjiaofei_tupian5.jpg','宿舍号3','2025-05-09','宿管账号3','宿舍楼栋3','未支付'),(4,'2025-05-09 09:20:16','4444444444','水',4,4,4,'upload/shuidianjiaofei_tupian4.jpg,upload/shuidianjiaofei_tupian5.jpg,upload/shuidianjiaofei_tupian6.jpg','宿舍号4','2025-05-09','宿管账号4','宿舍楼栋4','未支付'),(5,'2025-05-09 09:20:16','5555555555','水',5,5,5,'upload/shuidianjiaofei_tupian5.jpg,upload/shuidianjiaofei_tupian6.jpg,upload/shuidianjiaofei_tupian7.jpg','宿舍号5','2025-05-09','宿管账号5','宿舍楼栋5','未支付'),(6,'2025-05-09 09:20:16','6666666666','水',6,6,6,'upload/shuidianjiaofei_tupian6.jpg,upload/shuidianjiaofei_tupian7.jpg,upload/shuidianjiaofei_tupian8.jpg','宿舍号6','2025-05-09','宿管账号6','宿舍楼栋6','未支付'),(7,'2025-05-09 09:20:16','7777777777','电',7,7,49,'upload/shuidianjiaofei_tupian7.jpg,upload/shuidianjiaofei_tupian8.jpg,upload/shuidianjiaofei_tupian1.jpg','宿舍号7','2025-05-09','宿管账号7','宿舍楼栋7','未支付'),(8,'2025-05-09 09:20:16','8888888888','水',8,8,8,'upload/shuidianjiaofei_tupian8.jpg,upload/shuidianjiaofei_tupian1.jpg,upload/shuidianjiaofei_tupian2.jpg','宿舍号8','2025-05-09','宿管账号8','宿舍楼栋8','未支付'),(9,'2025-05-09 09:29:26','1746782942202','水',3,12,36,'upload/1746782952426.jpg','101','2025-05-09','222','A栋','已支付');
/*!40000 ALTER TABLE `shuidianjiaofei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2025-05-09 09:30:20',1746782629577,1,'news','趁着年轻，输得起，看得开，去经历','upload/news_picture1.jpg','21',NULL,NULL),(2,'2025-05-09 09:30:21',1746782629577,1,'news','趁着年轻，输得起，看得开，去经历','upload/news_picture1.jpg','1',NULL,NULL);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suguan`
--

DROP TABLE IF EXISTS `suguan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `suguan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宿管账号',
  `suguanxingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宿管姓名',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `dianhuahaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话号码',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  PRIMARY KEY (`id`),
  UNIQUE KEY `suguanzhanghao` (`suguanzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1746782706421 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宿管';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suguan`
--

LOCK TABLES `suguan` WRITE;
/*!40000 ALTER TABLE `suguan` DISABLE KEYS */;
INSERT INTO `suguan` VALUES (11,'2025-05-09 09:20:16','宿管账号1','宿管姓名1','123456','男','upload/suguan_touxiang1.jpg','13823888881','宿舍楼栋1'),(12,'2025-05-09 09:20:16','宿管账号2','宿管姓名2','123456','男','upload/suguan_touxiang2.jpg','13823888882','宿舍楼栋2'),(13,'2025-05-09 09:20:16','宿管账号3','宿管姓名3','123456','男','upload/suguan_touxiang3.jpg','13823888883','宿舍楼栋3'),(14,'2025-05-09 09:20:16','宿管账号4','宿管姓名4','123456','男','upload/suguan_touxiang4.jpg','13823888884','宿舍楼栋4'),(15,'2025-05-09 09:20:16','宿管账号5','宿管姓名5','123456','男','upload/suguan_touxiang5.jpg','13823888885','宿舍楼栋5'),(16,'2025-05-09 09:20:16','宿管账号6','宿管姓名6','123456','男','upload/suguan_touxiang6.jpg','13823888886','宿舍楼栋6'),(17,'2025-05-09 09:20:16','宿管账号7','宿管姓名7','123456','男','upload/suguan_touxiang7.jpg','13823888887','宿舍楼栋7'),(18,'2025-05-09 09:20:16','宿管账号8','宿管姓名8','123456','男','upload/suguan_touxiang8.jpg','13823888888','宿舍楼栋8'),(1746782706420,'2025-05-09 09:25:06','222','222','222','女','upload/1746782700414.jpg','13513513555','A栋');
/*!40000 ALTER TABLE `suguan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sushebaoxiu`
--

DROP TABLE IF EXISTS `sushebaoxiu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sushebaoxiu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiubianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '报修编号',
  `baoxiuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '报修类型',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `xiangqingmiaoshu` longtext COLLATE utf8mb4_unicode_ci COMMENT '详情描述',
  `baoxiuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '报修状态',
  `baoxiushijian` date DEFAULT NULL COMMENT '报修时间',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生账号',
  `xueshengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生姓名',
  `dianhuahaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话号码',
  `sushehao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍号',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `baoxiubianhao` (`baoxiubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宿舍报修';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sushebaoxiu`
--

LOCK TABLES `sushebaoxiu` WRITE;
/*!40000 ALTER TABLE `sushebaoxiu` DISABLE KEYS */;
INSERT INTO `sushebaoxiu` VALUES (1,'2025-05-09 09:20:16','1111111111','报修类型1','upload/sushebaoxiu_tupian1.jpg,upload/sushebaoxiu_tupian2.jpg,upload/sushebaoxiu_tupian3.jpg','详情描述1','已维修','2025-05-09','学生账号1','学生姓名1','电话号码1','宿舍号1','宿舍楼栋1','是',''),(2,'2025-05-09 09:20:16','2222222222','报修类型2','upload/sushebaoxiu_tupian2.jpg,upload/sushebaoxiu_tupian3.jpg,upload/sushebaoxiu_tupian4.jpg','详情描述2','已维修','2025-05-09','学生账号2','学生姓名2','电话号码2','宿舍号2','宿舍楼栋2','是',''),(3,'2025-05-09 09:20:16','3333333333','报修类型3','upload/sushebaoxiu_tupian3.jpg,upload/sushebaoxiu_tupian4.jpg,upload/sushebaoxiu_tupian5.jpg','详情描述3','已维修','2025-05-09','学生账号3','学生姓名3','电话号码3','宿舍号3','宿舍楼栋3','是',''),(4,'2025-05-09 09:20:16','4444444444','报修类型4','upload/sushebaoxiu_tupian4.jpg,upload/sushebaoxiu_tupian5.jpg,upload/sushebaoxiu_tupian6.jpg','详情描述4','已维修','2025-05-09','学生账号4','学生姓名4','电话号码4','宿舍号4','宿舍楼栋4','是',''),(5,'2025-05-09 09:20:16','5555555555','报修类型5','upload/sushebaoxiu_tupian5.jpg,upload/sushebaoxiu_tupian6.jpg,upload/sushebaoxiu_tupian7.jpg','详情描述5','已维修','2025-05-09','学生账号5','学生姓名5','电话号码5','宿舍号5','宿舍楼栋5','是',''),(6,'2025-05-09 09:20:16','6666666666','报修类型6','upload/sushebaoxiu_tupian6.jpg,upload/sushebaoxiu_tupian7.jpg,upload/sushebaoxiu_tupian8.jpg','详情描述6','已维修','2025-05-09','学生账号6','学生姓名6','电话号码6','宿舍号6','宿舍楼栋6','是',''),(7,'2025-05-09 09:20:16','7777777777','报修类型7','upload/sushebaoxiu_tupian7.jpg,upload/sushebaoxiu_tupian8.jpg,upload/sushebaoxiu_tupian1.jpg','详情描述7','已维修','2025-05-09','学生账号7','学生姓名7','电话号码7','宿舍号7','宿舍楼栋7','是',''),(8,'2025-05-09 09:20:16','8888888888','报修类型8','upload/sushebaoxiu_tupian8.jpg,upload/sushebaoxiu_tupian1.jpg,upload/sushebaoxiu_tupian2.jpg','详情描述8','已维修','2025-05-09','学生账号8','学生姓名8','电话号码8','宿舍号8','宿舍楼栋8','是',''),(9,'2025-05-09 09:30:47','1746783037927','厕所堵塞','upload/1746783044508.jpg','宿舍”是住宿的房屋，是指学校或用人单位等提供给学生和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。宿舍住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的宿舍，而宿舍所','已维修','2025-05-09','111','111','13513513555','101','A栋','是','宿管审核');
/*!40000 ALTER TABLE `sushebaoxiu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sushehuodong`
--

DROP TABLE IF EXISTS `sushehuodong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sushehuodong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动编号',
  `huodongmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `huodongzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动状态',
  `huodongshijian` date DEFAULT NULL COMMENT '活动时间',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  `huodongxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '活动详情',
  PRIMARY KEY (`id`),
  UNIQUE KEY `huodongbianhao` (`huodongbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宿舍活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sushehuodong`
--

LOCK TABLES `sushehuodong` WRITE;
/*!40000 ALTER TABLE `sushehuodong` DISABLE KEYS */;
INSERT INTO `sushehuodong` VALUES (1,'2025-05-09 09:20:16','1111111111','活动名称1','upload/sushehuodong_tupian1.jpg,upload/sushehuodong_tupian2.jpg,upload/sushehuodong_tupian3.jpg','报名中','2025-05-09','2025-05-09','活动详情1'),(2,'2025-05-09 09:20:16','2222222222','活动名称2','upload/sushehuodong_tupian2.jpg,upload/sushehuodong_tupian3.jpg,upload/sushehuodong_tupian4.jpg','报名中','2025-05-09','2025-05-09','活动详情2'),(3,'2025-05-09 09:20:16','3333333333','活动名称3','upload/sushehuodong_tupian3.jpg,upload/sushehuodong_tupian4.jpg,upload/sushehuodong_tupian5.jpg','报名中','2025-05-09','2025-05-09','活动详情3'),(4,'2025-05-09 09:20:16','4444444444','活动名称4','upload/sushehuodong_tupian4.jpg,upload/sushehuodong_tupian5.jpg,upload/sushehuodong_tupian6.jpg','报名中','2025-05-09','2025-05-09','活动详情4'),(5,'2025-05-09 09:20:16','5555555555','活动名称5','upload/sushehuodong_tupian5.jpg,upload/sushehuodong_tupian6.jpg,upload/sushehuodong_tupian7.jpg','报名中','2025-05-09','2025-05-09','活动详情5'),(6,'2025-05-09 09:20:16','6666666666','活动名称6','upload/sushehuodong_tupian6.jpg,upload/sushehuodong_tupian7.jpg,upload/sushehuodong_tupian8.jpg','报名中','2025-05-09','2025-05-09','活动详情6'),(7,'2025-05-09 09:20:16','7777777777','活动名称7','upload/sushehuodong_tupian7.jpg,upload/sushehuodong_tupian8.jpg,upload/sushehuodong_tupian1.jpg','报名中','2025-05-09','2025-05-09','活动详情7'),(8,'2025-05-09 09:20:16','8888888888','活动名称8','upload/sushehuodong_tupian8.jpg,upload/sushehuodong_tupian1.jpg,upload/sushehuodong_tupian2.jpg','报名中','2025-05-09','2025-05-09','活动详情8'),(9,'2025-05-09 09:27:26','1746782763287','活动','upload/1746782838585.jpg','报名中','2025-05-10','2025-05-09','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>');
/*!40000 ALTER TABLE `sushehuodong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `susheweisheng`
--

DROP TABLE IF EXISTS `susheweisheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `susheweisheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管账号',
  `suguanxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管姓名',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `sushehao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍号',
  `weishengpingjia` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '卫生评价',
  `jianchashijian` date DEFAULT NULL COMMENT '检查时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宿舍卫生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `susheweisheng`
--

LOCK TABLES `susheweisheng` WRITE;
/*!40000 ALTER TABLE `susheweisheng` DISABLE KEYS */;
INSERT INTO `susheweisheng` VALUES (1,'2025-05-09 09:20:16','宿管账号1','宿管姓名1','宿舍楼栋1','upload/susheweisheng_tupian1.jpg,upload/susheweisheng_tupian2.jpg,upload/susheweisheng_tupian3.jpg','宿舍号1','优','2025-05-09'),(2,'2025-05-09 09:20:16','宿管账号2','宿管姓名2','宿舍楼栋2','upload/susheweisheng_tupian2.jpg,upload/susheweisheng_tupian3.jpg,upload/susheweisheng_tupian4.jpg','宿舍号2','优','2025-05-09'),(3,'2025-05-09 09:20:16','宿管账号3','宿管姓名3','宿舍楼栋3','upload/susheweisheng_tupian3.jpg,upload/susheweisheng_tupian4.jpg,upload/susheweisheng_tupian5.jpg','宿舍号3','优','2025-05-09'),(4,'2025-05-09 09:20:16','宿管账号4','宿管姓名4','宿舍楼栋4','upload/susheweisheng_tupian4.jpg,upload/susheweisheng_tupian5.jpg,upload/susheweisheng_tupian6.jpg','宿舍号4','优','2025-05-09'),(5,'2025-05-09 09:20:16','宿管账号5','宿管姓名5','宿舍楼栋5','upload/susheweisheng_tupian5.jpg,upload/susheweisheng_tupian6.jpg,upload/susheweisheng_tupian7.jpg','宿舍号5','优','2025-05-09'),(6,'2025-05-09 09:20:16','宿管账号6','宿管姓名6','宿舍楼栋6','upload/susheweisheng_tupian6.jpg,upload/susheweisheng_tupian7.jpg,upload/susheweisheng_tupian8.jpg','宿舍号6','优','2025-05-09'),(7,'2025-05-09 09:20:16','宿管账号7','宿管姓名7','宿舍楼栋7','upload/susheweisheng_tupian7.jpg,upload/susheweisheng_tupian8.jpg,upload/susheweisheng_tupian1.jpg','宿舍号7','较差','2025-05-09'),(8,'2025-05-09 09:20:16','宿管账号8','宿管姓名8','宿舍楼栋8','upload/susheweisheng_tupian8.jpg,upload/susheweisheng_tupian1.jpg,upload/susheweisheng_tupian2.jpg','宿舍号8','优','2025-05-09'),(9,'2025-05-09 09:29:01','222','222','A栋','upload/1746782937888.jpg','101','良好','2025-05-09');
/*!40000 ALTER TABLE `susheweisheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `susheweixiu`
--

DROP TABLE IF EXISTS `susheweixiu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `susheweixiu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiubianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '报修编号',
  `baoxiuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '报修类型',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `sushehao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍号',
  `weixiuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '维修内容',
  `weixiushijian` date DEFAULT NULL COMMENT '维修时间',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生账号',
  `xueshengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生姓名',
  `dianhuahaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话号码',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管账号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宿舍维修';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `susheweixiu`
--

LOCK TABLES `susheweixiu` WRITE;
/*!40000 ALTER TABLE `susheweixiu` DISABLE KEYS */;
INSERT INTO `susheweixiu` VALUES (1,'2025-05-09 09:20:16','报修编号1','报修类型1','upload/susheweixiu_tupian1.jpg,upload/susheweixiu_tupian2.jpg,upload/susheweixiu_tupian3.jpg','宿舍号1','维修内容1','2025-05-09','学生账号1','学生姓名1','电话号码1','宿舍楼栋1','宿管'),(2,'2025-05-09 09:20:16','报修编号2','报修类型2','upload/susheweixiu_tupian2.jpg,upload/susheweixiu_tupian3.jpg,upload/susheweixiu_tupian4.jpg','宿舍号2','维修内容2','2025-05-09','学生账号2','学生姓名2','电话号码2','宿舍楼栋2','宿管'),(3,'2025-05-09 09:20:16','报修编号3','报修类型3','upload/susheweixiu_tupian3.jpg,upload/susheweixiu_tupian4.jpg,upload/susheweixiu_tupian5.jpg','宿舍号3','维修内容3','2025-05-09','学生账号3','学生姓名3','电话号码3','宿舍楼栋3','宿管'),(4,'2025-05-09 09:20:16','报修编号4','报修类型4','upload/susheweixiu_tupian4.jpg,upload/susheweixiu_tupian5.jpg,upload/susheweixiu_tupian6.jpg','宿舍号4','维修内容4','2025-05-09','学生账号4','学生姓名4','电话号码4','宿舍楼栋4','宿管'),(5,'2025-05-09 09:20:16','报修编号5','报修类型5','upload/susheweixiu_tupian5.jpg,upload/susheweixiu_tupian6.jpg,upload/susheweixiu_tupian7.jpg','宿舍号5','维修内容5','2025-05-09','学生账号5','学生姓名5','电话号码5','宿舍楼栋5','宿管'),(6,'2025-05-09 09:20:16','报修编号6','报修类型6','upload/susheweixiu_tupian6.jpg,upload/susheweixiu_tupian7.jpg,upload/susheweixiu_tupian8.jpg','宿舍号6','维修内容6','2025-05-09','学生账号6','学生姓名6','电话号码6','宿舍楼栋6','宿管'),(7,'2025-05-09 09:20:16','报修编号7','报修类型7','upload/susheweixiu_tupian7.jpg,upload/susheweixiu_tupian8.jpg,upload/susheweixiu_tupian1.jpg','宿舍号7','维修内容7','2025-05-09','学生账号7','学生姓名7','电话号码7','宿舍楼栋7','宿管'),(8,'2025-05-09 09:20:16','报修编号8','报修类型8','upload/susheweixiu_tupian8.jpg,upload/susheweixiu_tupian1.jpg,upload/susheweixiu_tupian2.jpg','宿舍号8','维修内容8','2025-05-09','学生账号8','学生姓名8','电话号码8','宿舍楼栋8','宿管'),(9,'2025-05-09 09:32:07','1746783037927','厕所堵塞','upload/1746783044508.jpg','101','	\n报修中\n2025-05-09','2025-05-09','111','111','13513513555','A栋','222');
/*!40000 ALTER TABLE `susheweixiu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sushexinxi`
--

DROP TABLE IF EXISTS `sushexinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sushexinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  `susheshu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍数',
  `loucengshu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼层数',
  `susheleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍类型',
  `sushefenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍分类',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `sushexiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '宿舍详情',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管账号',
  `suguanxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宿舍信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sushexinxi`
--

LOCK TABLES `sushexinxi` WRITE;
/*!40000 ALTER TABLE `sushexinxi` DISABLE KEYS */;
INSERT INTO `sushexinxi` VALUES (1,'2025-05-09 09:20:16','宿舍楼栋1','宿舍数1','楼层数1','2人间','男生','upload/sushexinxi_tupian1.jpg,upload/sushexinxi_tupian2.jpg,upload/sushexinxi_tupian3.jpg','宿舍详情1','宿管账号1','宿管姓名1'),(2,'2025-05-09 09:20:16','宿舍楼栋2','宿舍数2','楼层数2','2人间','男生','upload/sushexinxi_tupian2.jpg,upload/sushexinxi_tupian3.jpg,upload/sushexinxi_tupian4.jpg','宿舍详情2','宿管账号2','宿管姓名2'),(3,'2025-05-09 09:20:16','宿舍楼栋3','宿舍数3','楼层数3','2人间','男生','upload/sushexinxi_tupian3.jpg,upload/sushexinxi_tupian4.jpg,upload/sushexinxi_tupian5.jpg','宿舍详情3','宿管账号3','宿管姓名3'),(4,'2025-05-09 09:20:16','宿舍楼栋4','宿舍数4','楼层数4','2人间','男生','upload/sushexinxi_tupian4.jpg,upload/sushexinxi_tupian5.jpg,upload/sushexinxi_tupian6.jpg','宿舍详情4','宿管账号4','宿管姓名4'),(5,'2025-05-09 09:20:16','宿舍楼栋5','宿舍数5','楼层数5','2人间','男生','upload/sushexinxi_tupian5.jpg,upload/sushexinxi_tupian6.jpg,upload/sushexinxi_tupian7.jpg','宿舍详情5','宿管账号5','宿管姓名5'),(6,'2025-05-09 09:20:16','宿舍楼栋6','宿舍数6','楼层数6','2人间','男生','upload/sushexinxi_tupian6.jpg,upload/sushexinxi_tupian7.jpg,upload/sushexinxi_tupian8.jpg','宿舍详情6','宿管账号6','宿管姓名6'),(7,'2025-05-09 09:20:16','宿舍楼栋7','宿舍数7','楼层数7','2人间','男生','upload/sushexinxi_tupian7.jpg,upload/sushexinxi_tupian8.jpg,upload/sushexinxi_tupian1.jpg','宿舍详情7','宿管账号7','宿管姓名7'),(8,'2025-05-09 09:20:16','宿舍楼栋8','宿舍数8','楼层数8','2人间','男生','upload/sushexinxi_tupian8.jpg,upload/sushexinxi_tupian1.jpg,upload/sushexinxi_tupian2.jpg','宿舍详情8','宿管账号8','宿管姓名8'),(9,'2025-05-09 09:25:34','A栋','56','5','4人间','男生','upload/1746782730793.jpg','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>','222','222');
/*!40000 ALTER TABLE `sushexinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemintro`
--

DROP TABLE IF EXISTS `systemintro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统简介';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemintro`
--

LOCK TABLES `systemintro` WRITE;
/*!40000 ALTER TABLE `systemintro` DISABLE KEYS */;
INSERT INTO `systemintro` VALUES (1,'2025-05-09 09:20:16','系统简介','SYSTEM INTRODUCTION','在平静的海平面上，每个人都可以成为领航员。但如果只有阳光而没有阴影，只有欢乐而没有痛苦，那就不是完整的人生。就拿最幸福的人来说吧——他的幸福是一团纠结的纱线。痛苦和幸福轮番而至，让我们悲喜交集，甚至死亡都让人生更加可爱。人在生命的严肃时刻，在悲伤与丧亲的阴影下，才最接近真实的自我。在生活和事业的各个方面，才智的功能远不如性格，头脑的功能远不如心性，天分远不如自制力、毅力与教养。我始终认为内心开始过严肃生活的人，他外在的生活会开始变得更为俭朴。在一个奢侈浪费的年代，但愿我能让世人了解：人类真正的需求是多么的稀少。不重蹈覆辙才是真正的醒悟。比别人优秀并无任何高贵之处，真正的高贵在于超越从前的自我。','upload/systemintro_picture1.jpg','upload/systemintro_picture2.jpg','upload/systemintro_picture3.jpg');
/*!40000 ALTER TABLE `systemintro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1746782629577,'111','xuesheng','学生','af7m8ilk4g114lo53f6pxmbn23apcyk3','2025-05-09 09:24:00','2025-05-09 10:32:31'),(2,1,'admin','users','管理员','8z97p7ed7t1sjx2mu9it886blyttebh7','2025-05-09 09:24:51','2025-05-09 10:32:48'),(3,1746782706420,'222','suguan','管理员','snd52hjeuebppga8whwc1k8wivojpxam','2025-05-09 09:28:47','2025-05-09 10:31:48');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tongzhixinxi`
--

DROP TABLE IF EXISTS `tongzhixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tongzhixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `tongzhineirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '通知内容',
  `tongzhishijian` date DEFAULT NULL COMMENT '通知时间',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管账号',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生账号',
  `xueshengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生姓名',
  `sushehao` longtext COLLATE utf8mb4_unicode_ci COMMENT '宿舍号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='通知信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tongzhixinxi`
--

LOCK TABLES `tongzhixinxi` WRITE;
/*!40000 ALTER TABLE `tongzhixinxi` DISABLE KEYS */;
INSERT INTO `tongzhixinxi` VALUES (1,'2025-05-09 09:20:16','标题1','upload/tongzhixinxi_tupian1.jpg,upload/tongzhixinxi_tupian2.jpg,upload/tongzhixinxi_tupian3.jpg','通知内容1','2025-05-09','宿管账号1','学生账号1','学生姓名1','宿舍号1'),(2,'2025-05-09 09:20:16','标题2','upload/tongzhixinxi_tupian2.jpg,upload/tongzhixinxi_tupian3.jpg,upload/tongzhixinxi_tupian4.jpg','通知内容2','2025-05-09','宿管账号2','学生账号2','学生姓名2','宿舍号2'),(3,'2025-05-09 09:20:16','标题3','upload/tongzhixinxi_tupian3.jpg,upload/tongzhixinxi_tupian4.jpg,upload/tongzhixinxi_tupian5.jpg','通知内容3','2025-05-09','宿管账号3','学生账号3','学生姓名3','宿舍号3'),(4,'2025-05-09 09:20:16','标题4','upload/tongzhixinxi_tupian4.jpg,upload/tongzhixinxi_tupian5.jpg,upload/tongzhixinxi_tupian6.jpg','通知内容4','2025-05-09','宿管账号4','学生账号4','学生姓名4','宿舍号4'),(5,'2025-05-09 09:20:16','标题5','upload/tongzhixinxi_tupian5.jpg,upload/tongzhixinxi_tupian6.jpg,upload/tongzhixinxi_tupian7.jpg','通知内容5','2025-05-09','宿管账号5','学生账号5','学生姓名5','宿舍号5'),(6,'2025-05-09 09:20:16','标题6','upload/tongzhixinxi_tupian6.jpg,upload/tongzhixinxi_tupian7.jpg,upload/tongzhixinxi_tupian8.jpg','通知内容6','2025-05-09','宿管账号6','学生账号6','学生姓名6','宿舍号6'),(7,'2025-05-09 09:20:16','标题7','upload/tongzhixinxi_tupian7.jpg,upload/tongzhixinxi_tupian8.jpg,upload/tongzhixinxi_tupian1.jpg','通知内容7','2025-05-09','宿管账号7','学生账号7','学生姓名7','宿舍号7'),(8,'2025-05-09 09:20:16','标题8','upload/tongzhixinxi_tupian8.jpg,upload/tongzhixinxi_tupian1.jpg,upload/tongzhixinxi_tupian2.jpg','通知内容8','2025-05-09','宿管账号8','学生账号8','学生姓名8','宿舍号8'),(9,'2025-05-09 09:29:53','通知','upload/1746782987974.jpg','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>','2025-05-09','222','111','111','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>');
/*!40000 ALTER TABLE `tongzhixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','upload/image1.jpg','管理员','2025-05-09 09:20:16');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weiguidengji`
--

DROP TABLE IF EXISTS `weiguidengji`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weiguidengji` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weiguifenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '违规分类',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `weiguineirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '违规内容',
  `dengjishijian` date DEFAULT NULL COMMENT '登记时间',
  `suguanzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿管账号',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生账号',
  `xueshengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学生姓名',
  `sushehao` longtext COLLATE utf8mb4_unicode_ci COMMENT '宿舍号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='违规登记';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weiguidengji`
--

LOCK TABLES `weiguidengji` WRITE;
/*!40000 ALTER TABLE `weiguidengji` DISABLE KEYS */;
INSERT INTO `weiguidengji` VALUES (1,'2025-05-09 09:20:16','违规分类1','upload/weiguidengji_tupian1.jpg,upload/weiguidengji_tupian2.jpg,upload/weiguidengji_tupian3.jpg','违规内容1','2025-05-09','宿管账号1','学生账号1','学生姓名1','宿舍号1'),(2,'2025-05-09 09:20:16','违规分类2','upload/weiguidengji_tupian2.jpg,upload/weiguidengji_tupian3.jpg,upload/weiguidengji_tupian4.jpg','违规内容2','2025-05-09','宿管账号2','学生账号2','学生姓名2','宿舍号2'),(3,'2025-05-09 09:20:16','违规分类3','upload/weiguidengji_tupian3.jpg,upload/weiguidengji_tupian4.jpg,upload/weiguidengji_tupian5.jpg','违规内容3','2025-05-09','宿管账号3','学生账号3','学生姓名3','宿舍号3'),(4,'2025-05-09 09:20:16','违规分类4','upload/weiguidengji_tupian4.jpg,upload/weiguidengji_tupian5.jpg,upload/weiguidengji_tupian6.jpg','违规内容4','2025-05-09','宿管账号4','学生账号4','学生姓名4','宿舍号4'),(5,'2025-05-09 09:20:16','违规分类5','upload/weiguidengji_tupian5.jpg,upload/weiguidengji_tupian6.jpg,upload/weiguidengji_tupian7.jpg','违规内容5','2025-05-09','宿管账号5','学生账号5','学生姓名5','宿舍号5'),(6,'2025-05-09 09:20:16','违规分类6','upload/weiguidengji_tupian6.jpg,upload/weiguidengji_tupian7.jpg,upload/weiguidengji_tupian8.jpg','违规内容6','2025-05-09','宿管账号6','学生账号6','学生姓名6','宿舍号6'),(7,'2025-05-09 09:20:16','违规分类7','upload/weiguidengji_tupian7.jpg,upload/weiguidengji_tupian8.jpg,upload/weiguidengji_tupian1.jpg','违规内容7','2025-05-09','宿管账号7','学生账号7','学生姓名7','宿舍号7'),(8,'2025-05-09 09:20:16','违规分类8','upload/weiguidengji_tupian8.jpg,upload/weiguidengji_tupian1.jpg,upload/weiguidengji_tupian2.jpg','违规内容8','2025-05-09','宿管账号8','学生账号8','学生姓名8','宿舍号8'),(9,'2025-05-09 09:29:40','晚归登记','upload/1746782976354.jpg','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>','2025-05-09','222','111','111','<p><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">”是住宿的房屋，是指学校或用人单位等提供给</span><span style=\"color: rgb(247, 49, 49);\">学生</span><span style=\"color: rgb(51, 51, 51);\">和职工的房屋，包括寝室、卫生间、洗浴间、阳台等。</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">住的人数不同，有单人间、双人间、多人间等。不同学校有不同规格的</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">，而</span><span style=\"color: rgb(247, 49, 49);\">宿舍</span><span style=\"color: rgb(51, 51, 51);\">所</span></p>');
/*!40000 ALTER TABLE `weiguidengji` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weiguifenlei`
--

DROP TABLE IF EXISTS `weiguifenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weiguifenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `weiguifenlei` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '违规分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='违规分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weiguifenlei`
--

LOCK TABLES `weiguifenlei` WRITE;
/*!40000 ALTER TABLE `weiguifenlei` DISABLE KEYS */;
INSERT INTO `weiguifenlei` VALUES (1,'2025-05-09 09:20:16','违规分类1'),(2,'2025-05-09 09:20:16','违规分类2'),(3,'2025-05-09 09:20:16','违规分类3'),(4,'2025-05-09 09:20:16','违规分类4'),(5,'2025-05-09 09:20:16','违规分类5'),(6,'2025-05-09 09:20:16','违规分类6'),(7,'2025-05-09 09:20:16','违规分类7'),(8,'2025-05-09 09:20:16','违规分类8'),(9,'2025-05-09 09:27:48','晚归登记');
/*!40000 ALTER TABLE `weiguifenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuesheng`
--

DROP TABLE IF EXISTS `xuesheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuesheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xueshengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '学生账号',
  `xueshengxingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '学生姓名',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `dianhuahaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话号码',
  `sushehao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍号',
  `susheloudong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宿舍楼栋',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xueshengzhanghao` (`xueshengzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1746782629578 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (31,'2025-05-09 09:20:16','学生账号1','学生姓名1','123456','男','upload/xuesheng_touxiang1.jpg','13823888881','宿舍号1','宿舍楼栋1'),(32,'2025-05-09 09:20:16','学生账号2','学生姓名2','123456','男','upload/xuesheng_touxiang2.jpg','13823888882','宿舍号2','宿舍楼栋2'),(33,'2025-05-09 09:20:16','学生账号3','学生姓名3','123456','男','upload/xuesheng_touxiang3.jpg','13823888883','宿舍号3','宿舍楼栋3'),(34,'2025-05-09 09:20:16','学生账号4','学生姓名4','123456','男','upload/xuesheng_touxiang4.jpg','13823888884','宿舍号4','宿舍楼栋4'),(35,'2025-05-09 09:20:16','学生账号5','学生姓名5','123456','男','upload/xuesheng_touxiang5.jpg','13823888885','宿舍号5','宿舍楼栋5'),(36,'2025-05-09 09:20:16','学生账号6','学生姓名6','123456','男','upload/xuesheng_touxiang6.jpg','13823888886','宿舍号6','宿舍楼栋6'),(37,'2025-05-09 09:20:16','学生账号7','学生姓名7','123456','男','upload/xuesheng_touxiang7.jpg','13823888887','宿舍号7','宿舍楼栋7'),(38,'2025-05-09 09:20:16','学生账号8','学生姓名8','123456','男','upload/xuesheng_touxiang8.jpg','13823888888','宿舍号8','宿舍楼栋8'),(1746782629577,'2025-05-09 09:23:49','111','111','111','男','upload/1746782619422.jpg','13513513555','101','A栋');
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-09 22:29:08
