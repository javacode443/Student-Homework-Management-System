-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl76271246
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl76271246`
--

/*!40000 DROP DATABASE IF EXISTS `cl76271246`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl76271246` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl76271246`;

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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshi`
--

DROP TABLE IF EXISTS `jiaoshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) NOT NULL COMMENT '教师工号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `jiaoshixingming` varchar(200) NOT NULL COMMENT '教师姓名',
  `touxiang` longtext COMMENT '头像',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaoshigonghao` (`jiaoshigonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='教师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshi`
--

LOCK TABLES `jiaoshi` WRITE;
/*!40000 ALTER TABLE `jiaoshi` DISABLE KEYS */;
INSERT INTO `jiaoshi` VALUES (41,'2024-04-07 15:47:51','教师工号1','123456','教师姓名1','file/jiaoshiTouxiang1.jpg','19819881111','男'),(42,'2024-04-07 15:47:51','教师工号2','123456','教师姓名2','file/jiaoshiTouxiang2.jpg','19819881112','男'),(43,'2024-04-07 15:47:51','教师工号3','123456','教师姓名3','file/jiaoshiTouxiang3.jpg','19819881113','男'),(44,'2024-04-07 15:47:51','教师工号4','123456','教师姓名4','file/jiaoshiTouxiang4.jpg','19819881114','男'),(45,'2024-04-07 15:47:51','教师工号5','123456','教师姓名5','file/jiaoshiTouxiang5.jpg','19819881115','男'),(46,'2024-04-07 15:47:51','教师工号6','123456','教师姓名6','file/jiaoshiTouxiang6.jpg','19819881116','男');
/*!40000 ALTER TABLE `jiaoshi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-04-07 15:47:52','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"作业批改\",\"menuJump\":\"列表\",\"tableName\":\"zuoyepigai\"}],\"fontClass\":\"icon-common27\",\"menu\":\"作业批改管理\",\"unicode\":\"&#xee2c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"提交作业\",\"menuJump\":\"列表\",\"tableName\":\"tijiaozuoye\"}],\"fontClass\":\"icon-common42\",\"menu\":\"提交作业管理\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"作业\",\"menuJump\":\"列表\",\"tableName\":\"zuoye\"}],\"fontClass\":\"icon-common38\",\"menu\":\"作业信息管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user2\",\"menu\":\"教师管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"}],\"fontClass\":\"icon-user4\",\"menu\":\"学生管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\",\"修改\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common22\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common16\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xedfd;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"提交作业\",\"新增\"],\"menu\":\"作业\",\"menuJump\":\"列表\",\"tableName\":\"zuoye\"}],\"menu\":\"作业信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common9\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"作业批改\",\"menuJump\":\"列表\",\"tableName\":\"zuoyepigai\"}],\"fontClass\":\"icon-common27\",\"menu\":\"作业批改管理\",\"unicode\":\"&#xee2c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\"],\"menu\":\"提交作业\",\"menuJump\":\"列表\",\"tableName\":\"tijiaozuoye\"}],\"fontClass\":\"icon-common42\",\"menu\":\"提交作业管理\",\"unicode\":\"&#xef24;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"提交作业\",\"新增\"],\"menu\":\"作业\",\"menuJump\":\"列表\",\"tableName\":\"zuoye\"}],\"menu\":\"作业信息管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"学生\",\"tableName\":\"xuesheng\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"作业批改\",\"menuJump\":\"列表\",\"tableName\":\"zuoyepigai\"}],\"fontClass\":\"icon-common27\",\"menu\":\"作业批改管理\",\"unicode\":\"&#xee2c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"作业批改\"],\"menu\":\"提交作业\",\"menuJump\":\"列表\",\"tableName\":\"tijiaozuoye\"}],\"fontClass\":\"icon-common42\",\"menu\":\"提交作业管理\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"作业\",\"menuJump\":\"列表\",\"tableName\":\"zuoye\"}],\"fontClass\":\"icon-common38\",\"menu\":\"作业信息管理\",\"unicode\":\"&#xeeb2;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"提交作业\",\"新增\"],\"menu\":\"作业\",\"menuJump\":\"列表\",\"tableName\":\"zuoye\"}],\"menu\":\"作业信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教师\",\"tableName\":\"jiaoshi\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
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
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tijiaozuoye`
--

DROP TABLE IF EXISTS `tijiaozuoye`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tijiaozuoye` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuoyemingcheng` varchar(200) NOT NULL COMMENT '作业名称',
  `fengmian` longtext COMMENT '封面',
  `zuoyefujian` longtext COMMENT '作业附件',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `tijiaozuoyeneirong` longtext COMMENT '提交作业内容',
  `tijiaoshijian` datetime DEFAULT NULL COMMENT '提交时间',
  `zhuangtai` varchar(200) DEFAULT NULL COMMENT '状态',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='提交作业';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tijiaozuoye`
--

LOCK TABLES `tijiaozuoye` WRITE;
/*!40000 ALTER TABLE `tijiaozuoye` DISABLE KEYS */;
INSERT INTO `tijiaozuoye` VALUES (71,'2024-04-07 15:47:51','作业名称1','file/tijiaozuoyeFengmian1.jpg,file/tijiaozuoyeFengmian2.jpg,file/tijiaozuoyeFengmian3.jpg','','2024-04-07 23:47:51','教师工号1','教师姓名1','学号1','姓名1','提交作业内容1','2024-04-07 23:47:51','已批改',1,1),(72,'2024-04-07 15:47:51','作业名称2','file/tijiaozuoyeFengmian2.jpg,file/tijiaozuoyeFengmian3.jpg,file/tijiaozuoyeFengmian4.jpg','','2024-04-07 23:47:51','教师工号2','教师姓名2','学号2','姓名2','提交作业内容2','2024-04-07 23:47:51','已批改',2,2),(73,'2024-04-07 15:47:51','作业名称3','file/tijiaozuoyeFengmian3.jpg,file/tijiaozuoyeFengmian4.jpg,file/tijiaozuoyeFengmian5.jpg','','2024-04-07 23:47:51','教师工号3','教师姓名3','学号3','姓名3','提交作业内容3','2024-04-07 23:47:51','已批改',3,3),(74,'2024-04-07 15:47:51','作业名称4','file/tijiaozuoyeFengmian4.jpg,file/tijiaozuoyeFengmian5.jpg,file/tijiaozuoyeFengmian6.jpg','','2024-04-07 23:47:51','教师工号4','教师姓名4','学号4','姓名4','提交作业内容4','2024-04-07 23:47:51','已批改',4,4),(75,'2024-04-07 15:47:51','作业名称5','file/tijiaozuoyeFengmian5.jpg,file/tijiaozuoyeFengmian6.jpg,file/tijiaozuoyeFengmian7.jpg','','2024-04-07 23:47:51','教师工号5','教师姓名5','学号5','姓名5','提交作业内容5','2024-04-07 23:47:51','已批改',5,5),(76,'2024-04-07 15:47:51','作业名称6','file/tijiaozuoyeFengmian6.jpg,file/tijiaozuoyeFengmian7.jpg,file/tijiaozuoyeFengmian8.jpg','','2024-04-07 23:47:51','教师工号6','教师姓名6','学号6','姓名6','提交作业内容6','2024-04-07 23:47:51','已批改',6,6);
/*!40000 ALTER TABLE `tijiaozuoye` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-04-07 15:47:52','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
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
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `mima` varchar(200) DEFAULT NULL COMMENT '密码',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `touxiang` longtext COMMENT '头像',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xuehao` (`xuehao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (31,'2024-04-07 15:47:51','学号1','123456','姓名1','男','19819881111','file/xueshengTouxiang1.jpg'),(32,'2024-04-07 15:47:51','学号2','123456','姓名2','男','19819881112','file/xueshengTouxiang2.jpg'),(33,'2024-04-07 15:47:51','学号3','123456','姓名3','男','19819881113','file/xueshengTouxiang3.jpg'),(34,'2024-04-07 15:47:51','学号4','123456','姓名4','男','19819881114','file/xueshengTouxiang4.jpg'),(35,'2024-04-07 15:47:51','学号5','123456','姓名5','男','19819881115','file/xueshengTouxiang5.jpg'),(36,'2024-04-07 15:47:51','学号6','123456','姓名6','男','19819881116','file/xueshengTouxiang6.jpg');
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zuoye`
--

DROP TABLE IF EXISTS `zuoye`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zuoye` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuoyemingcheng` varchar(200) NOT NULL COMMENT '作业名称',
  `fengmian` longtext COMMENT '封面',
  `zuoyefujian` longtext NOT NULL COMMENT '作业附件',
  `zuoyeneirong` longtext NOT NULL COMMENT '作业内容',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `reversetime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='作业';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zuoye`
--

LOCK TABLES `zuoye` WRITE;
/*!40000 ALTER TABLE `zuoye` DISABLE KEYS */;
INSERT INTO `zuoye` VALUES (51,'2024-04-07 15:47:51','作业名称1','file/zuoyeFengmian1.jpg,file/zuoyeFengmian2.jpg,file/zuoyeFengmian3.jpg','','作业内容1','2024-04-07 23:47:51','教师工号1','教师姓名1','2024-04-08 00:00:00',1),(52,'2024-04-07 15:47:51','作业名称2','file/zuoyeFengmian2.jpg,file/zuoyeFengmian3.jpg,file/zuoyeFengmian4.jpg','','作业内容2','2024-04-07 23:47:51','教师工号2','教师姓名2','2024-04-08 00:00:00',2),(53,'2024-04-07 15:47:51','作业名称3','file/zuoyeFengmian3.jpg,file/zuoyeFengmian4.jpg,file/zuoyeFengmian5.jpg','','作业内容3','2024-04-07 23:47:51','教师工号3','教师姓名3','2024-04-08 00:00:00',3),(54,'2024-04-07 15:47:51','作业名称4','file/zuoyeFengmian4.jpg,file/zuoyeFengmian5.jpg,file/zuoyeFengmian6.jpg','','作业内容4','2024-04-07 23:47:51','教师工号4','教师姓名4','2024-04-08 00:00:00',4),(55,'2024-04-07 15:47:51','作业名称5','file/zuoyeFengmian5.jpg,file/zuoyeFengmian6.jpg,file/zuoyeFengmian7.jpg','','作业内容5','2024-04-07 23:47:51','教师工号5','教师姓名5','2024-04-08 00:00:00',5),(56,'2024-04-07 15:47:51','作业名称6','file/zuoyeFengmian6.jpg,file/zuoyeFengmian7.jpg,file/zuoyeFengmian8.jpg','','作业内容6','2024-04-07 23:47:51','教师工号6','教师姓名6','2024-04-08 00:00:00',6);
/*!40000 ALTER TABLE `zuoye` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zuoyepigai`
--

DROP TABLE IF EXISTS `zuoyepigai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zuoyepigai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zuoyemingcheng` varchar(200) DEFAULT NULL COMMENT '作业名称',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `tijiaozuoyeneirong` longtext COMMENT '提交作业内容',
  `pingfen` int(11) NOT NULL COMMENT '评分',
  `jianyi` varchar(200) NOT NULL COMMENT '建议',
  `pigaishijian` datetime DEFAULT NULL COMMENT '批改时间',
  `fengmian` longtext COMMENT '封面',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='作业批改';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zuoyepigai`
--

LOCK TABLES `zuoyepigai` WRITE;
/*!40000 ALTER TABLE `zuoyepigai` DISABLE KEYS */;
INSERT INTO `zuoyepigai` VALUES (81,'2024-04-07 15:47:51','作业名称1','教师工号1','教师姓名1','学号1','姓名1','提交作业内容1',1,'建议1','2024-04-07 23:47:51','file/zuoyepigaiFengmian1.jpg,file/zuoyepigaiFengmian2.jpg,file/zuoyepigaiFengmian3.jpg'),(82,'2024-04-07 15:47:51','作业名称2','教师工号2','教师姓名2','学号2','姓名2','提交作业内容2',2,'建议2','2024-04-07 23:47:51','file/zuoyepigaiFengmian2.jpg,file/zuoyepigaiFengmian3.jpg,file/zuoyepigaiFengmian4.jpg'),(83,'2024-04-07 15:47:51','作业名称3','教师工号3','教师姓名3','学号3','姓名3','提交作业内容3',3,'建议3','2024-04-07 23:47:51','file/zuoyepigaiFengmian3.jpg,file/zuoyepigaiFengmian4.jpg,file/zuoyepigaiFengmian5.jpg'),(84,'2024-04-07 15:47:51','作业名称4','教师工号4','教师姓名4','学号4','姓名4','提交作业内容4',4,'建议4','2024-04-07 23:47:51','file/zuoyepigaiFengmian4.jpg,file/zuoyepigaiFengmian5.jpg,file/zuoyepigaiFengmian6.jpg'),(85,'2024-04-07 15:47:51','作业名称5','教师工号5','教师姓名5','学号5','姓名5','提交作业内容5',5,'建议5','2024-04-07 23:47:51','file/zuoyepigaiFengmian5.jpg,file/zuoyepigaiFengmian6.jpg,file/zuoyepigaiFengmian7.jpg'),(86,'2024-04-07 15:47:51','作业名称6','教师工号6','教师姓名6','学号6','姓名6','提交作业内容6',6,'建议6','2024-04-07 23:47:51','file/zuoyepigaiFengmian6.jpg,file/zuoyepigaiFengmian7.jpg,file/zuoyepigaiFengmian8.jpg');
/*!40000 ALTER TABLE `zuoyepigai` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-09 13:57:35
