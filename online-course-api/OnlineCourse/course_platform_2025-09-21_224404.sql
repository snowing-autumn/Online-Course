-- MySQL dump 10.13  Distrib 9.0.0, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: course_platform
-- ------------------------------------------------------
-- Server version	9.0.0
USE course_platform;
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

--
-- Table structure for table `chapters`
--

DROP TABLE IF EXISTS `chapters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chapters` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '章节ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '章节标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '章节描述',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_sort_order` (`sort_order`),
  CONSTRAINT `fk_chapters_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='章节表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chapters`
--

/*!40000 ALTER TABLE `chapters` DISABLE KEYS */;
INSERT INTO `chapters` VALUES (1,1,'Vue.js 基础入门','学习Vue.js的基本概念、安装配置和核心特性',1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,1,'组件化开发','深入理解Vue组件系统，掌握组件间通信和生命周期',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,1,'路由与状态管理','学习Vue Router和Vuex/Pinia状态管理',3,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,1,'实战项目开发','综合运用所学知识开发完整的Vue.js项目',4,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,2,'Python基础回顾','回顾Python基础语法，为数据分析做准备',1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(6,2,'数据处理与分析','学习numpy、pandas等数据处理库',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(7,2,'数据可视化','使用matplotlib、seaborn进行数据可视化',3,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(8,2,'机器学习入门','学习scikit-learn进行机器学习实践',4,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(9,2,'深度学习基础','介绍tensorflow/pytorch深度学习框架',5,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(10,3,'Spring Boot基础','Spring Boot框架介绍和项目搭建',1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(11,3,'Web开发实战','RESTful API开发和数据库集成',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(12,3,'微服务架构','Spring Cloud微服务组件学习',3,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(13,3,'容器化部署','Docker和Kubernetes部署实践',4,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(14,4,'设计基础理论','学习设计原则、色彩搭配、排版布局',1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(15,4,'用户研究方法','掌握用户调研、需求分析方法',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(16,4,'原型设计实战','使用Figma进行原型设计和交互设计',3,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(17,5,'营销理论基础','数字营销概念和策略框架',1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(18,5,'SEO搜索引擎优化','网站SEO优化技巧和实践',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(19,5,'社交媒体营销','各平台营销策略和内容运营',3,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(20,5,'数据分析与优化','营销数据分析和效果优化',4,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(21,6,'商务英语基础','商务英语词汇和表达方式',1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(22,6,'会议与演讲','商务会议和演讲技巧',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(23,6,'商务写作','邮件、报告等商务写作技能',3,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `chapters` ENABLE KEYS */;

--
-- Table structure for table `comment_likes`
--

DROP TABLE IF EXISTS `comment_likes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment_likes` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `comment_id` bigint NOT NULL COMMENT '评论ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_comment_user` (`comment_id`,`user_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_likes_comment` FOREIGN KEY (`comment_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_likes_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评论点赞表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment_likes`
--

/*!40000 ALTER TABLE `comment_likes` DISABLE KEYS */;
INSERT INTO `comment_likes` VALUES (1,1,6,'2025-09-13 03:29:16'),(2,1,7,'2025-09-13 03:29:16'),(3,1,8,'2025-09-13 03:29:16'),(4,1,9,'2025-09-13 03:29:16'),(5,1,2,'2025-09-13 03:29:16'),(6,2,5,'2025-09-13 03:29:16'),(7,2,7,'2025-09-13 03:29:16'),(8,2,8,'2025-09-13 03:29:16'),(9,3,5,'2025-09-13 03:29:16'),(10,3,6,'2025-09-13 03:29:16'),(11,4,5,'2025-09-13 03:29:16'),(12,4,7,'2025-09-13 03:29:16'),(13,4,8,'2025-09-13 03:29:16'),(14,4,9,'2025-09-13 03:29:16'),(15,5,6,'2025-09-13 03:29:16'),(16,6,6,'2025-09-13 03:29:16'),(17,6,7,'2025-09-13 03:29:16'),(18,6,8,'2025-09-13 03:29:16'),(19,6,9,'2025-09-13 03:29:16'),(20,6,2,'2025-09-13 03:29:16'),(21,7,5,'2025-09-13 03:29:16'),(22,7,8,'2025-09-13 03:29:16'),(23,7,9,'2025-09-13 03:29:16'),(24,7,2,'2025-09-13 03:29:16'),(25,8,7,'2025-09-13 03:29:16'),(26,8,9,'2025-09-13 03:29:16'),(27,9,5,'2025-09-13 03:29:16'),(28,9,6,'2025-09-13 03:29:16'),(29,9,8,'2025-09-13 03:29:16'),(30,9,9,'2025-09-13 03:29:16'),(31,9,2,'2025-09-13 03:29:16'),(32,10,5,'2025-09-13 03:29:16'),(33,10,6,'2025-09-13 03:29:16'),(34,10,7,'2025-09-13 03:29:16'),(35,10,9,'2025-09-13 03:29:16');
/*!40000 ALTER TABLE `comment_likes` ENABLE KEYS */;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `lesson_id` bigint NOT NULL COMMENT '课时ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `parent_id` bigint DEFAULT NULL COMMENT '父评论ID',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `is_top` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否置顶',
  `like_count` int NOT NULL DEFAULT '0' COMMENT '点赞数',
  `reply_count` int NOT NULL DEFAULT '0' COMMENT '回复数',
  `status` enum('NORMAL','HIDDEN','DELETED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NORMAL' COMMENT '状态',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_lesson_id` (`lesson_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_is_top` (`is_top`),
  KEY `idx_status` (`status`),
  KEY `idx_comments_lesson_status` (`lesson_id`,`status`,`is_top`,`created_at`),
  CONSTRAINT `fk_comments_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_comments_parent` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`),
  CONSTRAINT `fk_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (1,1,5,NULL,'这节课讲得很清楚，老师的讲解很详细，受益匪浅！',0,8,2,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,1,6,1,'我也觉得讲得不错，特别是关于Vue实例的部分',0,3,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,1,7,1,'同感，这个例子很有帮助',0,2,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,2,6,NULL,'数据绑定的概念终于理解了，谢谢老师！',0,5,1,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,2,8,4,'是的，双向绑定确实是Vue的核心特性之一',0,1,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(6,3,5,NULL,'计算属性和侦听器的区别现在清楚了',1,12,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(7,7,7,NULL,'Python语法回顾很有必要，温故而知新',0,6,1,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(8,7,9,7,'确实，基础很重要',0,2,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(9,10,7,NULL,'NumPy的数组操作太强大了，学到了很多',0,9,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16'),(10,15,8,NULL,'设计原则讲得很实用，马上就能用到工作中',0,4,0,'NORMAL','2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '课程ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '课程标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '课程描述',
  `cover_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面图片URL',
  `category` enum('PROGRAMMING','DESIGN','BUSINESS','LANGUAGE','SCIENCE','HUMANITIES') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '课程分类',
  `school` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '开办学校',
  `teacher_id` bigint NOT NULL COMMENT '授课教师ID',
  `is_free` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否免费',
  `price` decimal(10,2) DEFAULT '0.00' COMMENT '课程价格',
  `original_price` decimal(10,2) DEFAULT NULL COMMENT '原价',
  `discount` decimal(3,2) DEFAULT NULL COMMENT '折扣(0.1-1.0)',
  `start_date` timestamp NULL DEFAULT NULL COMMENT '开课时间',
  `end_date` timestamp NULL DEFAULT NULL COMMENT '结课时间',
  `status` enum('DRAFT','PUBLISHED','ONGOING','FINISHED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT' COMMENT '课程状态',
  `student_count` int NOT NULL DEFAULT '0' COMMENT '学生数量',
  `rating` decimal(3,2) DEFAULT '0.00' COMMENT '评分',
  `rating_count` int NOT NULL DEFAULT '0' COMMENT '评分人数',
  `total_duration` int DEFAULT '0' COMMENT '总时长(分钟)',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_teacher_id` (`teacher_id`),
  KEY `idx_category` (`category`),
  KEY `idx_status` (`status`),
  KEY `idx_is_free` (`is_free`),
  KEY `idx_rating` (`rating`),
  KEY `idx_student_count` (`student_count`),
  KEY `idx_courses_search` (`title`,`description`(100),`category`,`school`),
  CONSTRAINT `fk_courses_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='课程表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'Vue.js 3.0 完整开发教程','从基础到进阶，全面掌握Vue.js 3.0框架的开发技能。课程涵盖组件化开发、状态管理、路由系统、服务端渲染等核心技术，通过实战项目提升编程能力。','/images/1.jpg','PROGRAMMING','清华大学',2,0,299.00,399.00,0.75,'2024-01-15 02:00:00','2024-06-15 15:59:59','PUBLISHED',156,4.80,89,1800,'2025-09-13 03:29:16','2025-09-16 15:12:26'),(2,'Python数据分析与机器学习','系统学习Python数据分析，掌握机器学习核心算法。从numpy、pandas基础开始，深入学习scikit-learn、tensorflow等框架，培养数据科学思维。','/images/2.jpg','PROGRAMMING','北京大学',3,1,0.00,NULL,NULL,'2024-02-01 01:00:00','2024-07-01 15:59:59','PUBLISHED',234,4.90,145,2400,'2025-09-13 03:29:16','2025-09-16 15:12:26'),(3,'Java Spring Boot 微服务架构','Spring Boot企业级开发实战，微服务架构设计与实现。涵盖Spring Cloud、Docker、Kubernetes等技术栈，培养分布式系统开发能力。','/images/3.jpg','PROGRAMMING','浙江大学',4,0,498.00,698.00,0.71,'2024-03-01 06:00:00','2024-08-01 15:59:59','ONGOING',89,4.70,56,3000,'2025-09-13 03:29:16','2025-09-16 15:12:26'),(4,'UI/UX设计基础与实战','从零开始学习UI/UX设计，掌握设计思维和实战技能。学习Figma、Sketch等工具使用，培养用户体验设计能力。','/images/4.jpg','DESIGN','清华大学',2,0,199.00,299.00,0.67,'2024-02-15 02:00:00','2024-07-15 15:59:59','ONGOING',78,4.60,42,1500,'2025-09-13 03:29:16','2025-09-16 15:12:26'),(5,'数字营销策略与实践','全面学习数字营销理论与实践，掌握SEO、SEM、社交媒体营销等技能。通过实际案例分析，提升营销思维和执行能力。','/images/5.jpg','BUSINESS','北京大学',3,0,399.00,599.00,0.67,'2024-01-20 01:00:00','2024-06-20 15:59:59','FINISHED',112,4.50,68,2100,'2025-09-13 03:29:16','2025-09-16 15:12:26'),(6,'商务英语口语提升','专注商务场景的英语口语训练，提升职场英语交流能力。涵盖会议、谈判、演讲等实用场景，培养商务英语思维。','/images/6.jpg','LANGUAGE','浙江大学',4,1,0.00,NULL,NULL,'2024-03-15 11:00:00','2024-08-15 15:59:59','ONGOING',167,4.40,93,1200,'2025-09-13 03:29:16','2025-09-16 15:12:26');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '选课ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `price_paid` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '支付价格',
  `progress` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '学习进度(百分比)',
  `total_study_time` int NOT NULL DEFAULT '0' COMMENT '总学习时间(分钟)',
  `last_study_at` timestamp NULL DEFAULT NULL COMMENT '最后学习时间',
  `status` enum('ACTIVE','COMPLETED','DROPPED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE' COMMENT '选课状态',
  `enrolled_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '选课时间',
  `completed_at` timestamp NULL DEFAULT NULL COMMENT '完成时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student_course` (`student_id`,`course_id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_enrollments_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `fk_enrollments_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学生选课表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (1,5,1,299.00,45.50,280,'2024-03-10 06:30:00','ACTIVE','2025-09-13 03:29:16',NULL),(2,5,2,0.00,23.20,150,'2024-03-08 08:45:00','ACTIVE','2025-09-13 03:29:16',NULL),(3,5,6,0.00,78.90,420,'2024-03-11 12:15:00','ACTIVE','2025-09-13 03:29:16',NULL),(4,6,1,299.00,89.70,650,'2024-03-11 11:20:00','ACTIVE','2025-09-13 03:29:16',NULL),(5,6,4,199.00,56.30,380,'2024-03-09 13:10:00','ACTIVE','2025-09-13 03:29:16',NULL),(6,6,5,399.00,34.80,220,'2024-03-07 07:30:00','ACTIVE','2025-09-13 03:29:16',NULL),(7,7,2,0.00,67.40,780,'2024-03-10 14:45:00','ACTIVE','2025-09-13 03:29:16',NULL),(8,7,3,498.00,25.60,190,'2024-03-06 10:20:00','ACTIVE','2025-09-13 03:29:16',NULL),(9,8,1,299.00,100.00,920,'2024-02-28 08:30:00','COMPLETED','2025-09-13 03:29:16',NULL),(10,8,4,199.00,45.20,280,'2024-03-09 06:15:00','ACTIVE','2025-09-13 03:29:16',NULL),(11,9,2,0.00,89.30,850,'2024-03-11 02:20:00','ACTIVE','2025-09-13 03:29:16',NULL),(12,9,5,399.00,78.50,520,'2024-03-10 09:40:00','ACTIVE','2025-09-13 03:29:16',NULL);
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;

--
-- Table structure for table `exam_questions`
--

DROP TABLE IF EXISTS `exam_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_questions` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '题目ID',
  `exam_id` bigint NOT NULL COMMENT '考试ID',
  `type` enum('CHOICE','ESSAY') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目类型',
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目内容',
  `options` json DEFAULT NULL COMMENT '选择题选项(JSON格式)',
  `correct_answer` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '正确答案',
  `score` int NOT NULL DEFAULT '0' COMMENT '题目分值',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_exam_id` (`exam_id`),
  KEY `idx_sort_order` (`sort_order`),
  CONSTRAINT `fk_exam_questions_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试题目表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_questions`
--

/*!40000 ALTER TABLE `exam_questions` DISABLE KEYS */;
INSERT INTO `exam_questions` VALUES (1,1,'CHOICE','Vue.js的响应式原理基于什么？','[\"A. Object.defineProperty\", \"B. Proxy\", \"C. 以上都对\", \"D. 以上都不对\"]','C',10,1,'2025-09-13 03:29:16'),(2,1,'CHOICE','在Vue 3中，以下哪个是正确的组合式API写法？','[\"A. setup()\", \"B. composition()\", \"C. reactive()\", \"D. 以上都对\"]','A',10,2,'2025-09-13 03:29:16'),(3,1,'ESSAY','请详细说明Vue.js中父子组件通信的几种方式。',NULL,'包括props、emit、provide/inject、vuex等方式',40,3,'2025-09-13 03:29:16'),(4,1,'ESSAY','解释Vue.js的虚拟DOM机制及其优势。',NULL,'虚拟DOM是真实DOM的抽象表示，通过diff算法提高更新效率',40,4,'2025-09-13 03:29:16'),(5,2,'CHOICE','Pandas中用于读取CSV文件的函数是？','[\"A. read_csv()\", \"B. load_csv()\", \"C. import_csv()\", \"D. get_csv()\"]','A',15,1,'2025-09-13 03:29:16'),(6,2,'CHOICE','NumPy数组的维度可以通过哪个属性获取？','[\"A. size\", \"B. shape\", \"C. ndim\", \"D. dimension\"]','C',15,2,'2025-09-13 03:29:16'),(7,2,'ESSAY','请说明机器学习中训练集、验证集和测试集的作用。',NULL,'训练集用于训练模型，验证集用于调参，测试集用于最终评估',45,3,'2025-09-13 03:29:16'),(8,2,'ESSAY','简述数据预处理的主要步骤和方法。',NULL,'包括数据清洗、特征选择、归一化、编码等步骤',45,4,'2025-09-13 03:29:16');
/*!40000 ALTER TABLE `exam_questions` ENABLE KEYS */;

--
-- Table structure for table `exam_submissions`
--

DROP TABLE IF EXISTS `exam_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_submissions` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '提交ID',
  `exam_id` bigint NOT NULL COMMENT '考试ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `answers` json NOT NULL COMMENT '答案(JSON格式)',
  `score` int DEFAULT NULL COMMENT '得分',
  `feedback` text COLLATE utf8mb4_unicode_ci COMMENT '教师反馈',
  `start_time` timestamp NOT NULL COMMENT '开始时间',
  `end_time` timestamp NULL DEFAULT NULL COMMENT '结束时间',
  `remaining_time` int DEFAULT NULL COMMENT '剩余时间(秒)',
  `status` enum('IN_PROGRESS','SUBMITTED','GRADED','TIMEOUT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IN_PROGRESS' COMMENT '状态',
  `submitted_at` timestamp NULL DEFAULT NULL COMMENT '提交时间',
  `graded_at` timestamp NULL DEFAULT NULL COMMENT '批改时间',
  `graded_by` bigint DEFAULT NULL COMMENT '批改教师ID',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_exam_student` (`exam_id`,`student_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_status` (`status`),
  KEY `idx_graded_by` (`graded_by`),
  CONSTRAINT `fk_exam_submissions_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_exam_submissions_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_exam_submissions_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试提交表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_submissions`
--

/*!40000 ALTER TABLE `exam_submissions` DISABLE KEYS */;
INSERT INTO `exam_submissions` VALUES (1,1,5,'{\"1\": \"C\", \"2\": \"A\", \"3\": \"父子组件通信主要通过props向下传递数据，通过emit向上传递事件\", \"4\": \"虚拟DOM通过JavaScript对象模拟真实DOM结构\"}',75,NULL,'2024-04-01 06:00:00','2024-04-01 07:15:00',NULL,'GRADED','2024-04-01 07:15:00','2024-04-02 02:30:00',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,1,6,'{\"1\": \"C\", \"2\": \"A\", \"3\": \"通过props和emit进行通信\", \"4\": \"虚拟DOM可以提高性能\"}',60,NULL,'2024-04-01 06:00:00','2024-04-01 07:30:00',NULL,'GRADED','2024-04-01 07:30:00','2024-04-02 03:00:00',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,2,7,'{\"1\": \"A\", \"2\": \"C\", \"3\": \"训练集训练模型，验证集选择模型，测试集评估模型\", \"4\": \"数据预处理包括清洗、转换、标准化等\"}',95,NULL,'2024-04-15 02:00:00','2024-04-15 03:45:00',NULL,'GRADED','2024-04-15 03:45:00','2024-04-16 01:20:00',3,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `exam_submissions` ENABLE KEYS */;

--
-- Table structure for table `exams`
--

DROP TABLE IF EXISTS `exams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exams` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '考试ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '考试标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '考试描述',
  `start_time` timestamp NULL DEFAULT NULL COMMENT '开始时间',
  `duration` int NOT NULL DEFAULT '60' COMMENT '考试时长(分钟)',
  `total_score` int NOT NULL DEFAULT '100' COMMENT '总分',
  `passing_score` int NOT NULL DEFAULT '60' COMMENT '及格分数',
  `status` enum('DRAFT','PUBLISHED','ONGOING','FINISHED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT' COMMENT '状态',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_exams_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exams`
--

/*!40000 ALTER TABLE `exams` DISABLE KEYS */;
INSERT INTO `exams` VALUES (1,1,'Vue.js基础知识测试','测试学生对Vue.js基础知识的掌握程度','2024-04-01 06:00:00',90,100,60,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,2,'Python数据分析期中考试','测试Python数据分析相关知识点','2024-04-15 02:00:00',120,120,72,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,3,'Spring Boot综合测试','综合测试Spring Boot开发能力','2024-05-01 07:00:00',150,150,90,'DRAFT','2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `exams` ENABLE KEYS */;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `files` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '文件ID',
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原始文件名',
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '存储文件名',
  `file_path` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件路径',
  `file_size` bigint NOT NULL COMMENT '文件大小(字节)',
  `content_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件类型',
  `uploader_id` bigint NOT NULL COMMENT '上传者ID',
  `business_type` enum('AVATAR','COURSE_COVER','VIDEO','DOCUMENT') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '业务类型',
  `status` enum('ACTIVE','DELETED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE' COMMENT '状态',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_uploader_id` (`uploader_id`),
  KEY `idx_business_type` (`business_type`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_files_uploader` FOREIGN KEY (`uploader_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

/*!40000 ALTER TABLE `files` DISABLE KEYS */;
INSERT INTO `files` VALUES (1,'teacher1_avatar.jpg','avatar_teacher1_20240101.jpg','/uploads/avatar/teacher1.jpg',256000,'image/jpeg',2,'AVATAR','ACTIVE','2025-09-13 03:29:16'),(2,'teacher2_avatar.jpg','avatar_teacher2_20240101.jpg','/uploads/avatar/teacher2.jpg',312000,'image/jpeg',3,'AVATAR','ACTIVE','2025-09-13 03:29:16'),(3,'vue3_cover.jpg','cover_vue3_20240115.jpg','/uploads/cover/vue3-course.jpg',1024000,'image/jpeg',2,'COURSE_COVER','ACTIVE','2025-09-13 03:29:16'),(4,'python_ml_cover.jpg','cover_python_ml_20240201.jpg','/uploads/cover/python-ml.jpg',896000,'image/jpeg',3,'COURSE_COVER','ACTIVE','2025-09-13 03:29:16'),(5,'vue_lesson1.mp4','video_vue_lesson1_20240115.mp4','/videos/vue/lesson1.mp4',157286400,'video/mp4',2,'VIDEO','ACTIVE','2025-09-13 03:29:16'),(6,'python_lesson1.mp4','video_python_lesson1_20240201.mp4','/videos/python/lesson1.mp4',209715200,'video/mp4',3,'VIDEO','ACTIVE','2025-09-13 03:29:16'),(7,'course_materials.pdf','doc_course_materials_20240115.pdf','/uploads/documents/vue_materials.pdf',2048000,'application/pdf',2,'DOCUMENT','ACTIVE','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `files` ENABLE KEYS */;

--
-- Table structure for table `homework_questions`
--

DROP TABLE IF EXISTS `homework_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `homework_questions` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '题目ID',
  `homework_id` bigint NOT NULL COMMENT '作业ID',
  `type` enum('CHOICE','ESSAY') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目类型',
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '题目内容',
  `options` json DEFAULT NULL COMMENT '选择题选项(JSON格式)',
  `correct_answer` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '正确答案',
  `score` int NOT NULL DEFAULT '0' COMMENT '题目分值',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_homework_id` (`homework_id`),
  KEY `idx_sort_order` (`sort_order`),
  CONSTRAINT `fk_questions_homework` FOREIGN KEY (`homework_id`) REFERENCES `homeworks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='作业题目表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `homework_questions`
--

/*!40000 ALTER TABLE `homework_questions` DISABLE KEYS */;
INSERT INTO `homework_questions` VALUES (1,1,'CHOICE','Vue.js是什么类型的框架？','[\"A. 后端框架\", \"B. 前端框架\", \"C. 数据库框架\", \"D. 测试框架\"]','B',20,1,'2025-09-13 03:29:16'),(2,1,'CHOICE','Vue.js的核心特性不包括以下哪项？','[\"A. 数据双向绑定\", \"B. 虚拟DOM\", \"C. 组件化\", \"D. 服务端渲染\"]','D',20,2,'2025-09-13 03:29:16'),(3,1,'ESSAY','请解释Vue.js中v-model指令的作用和使用场景。',NULL,'实现表单输入和应用状态之间的双向数据绑定',30,3,'2025-09-13 03:29:16'),(4,1,'ESSAY','简述Vue.js组件的生命周期钩子函数。',NULL,'包括created、mounted、updated、destroyed等钩子函数',30,4,'2025-09-13 03:29:16'),(5,2,'ESSAY','请使用Vue.js开发一个Todo List组件，要求能够添加、删除、标记完成任务。',NULL,'需要包含添加、删除、切换状态等功能的完整组件代码',100,1,'2025-09-13 03:29:16'),(6,3,'CHOICE','Python中哪个关键字用于定义函数？','[\"A. function\", \"B. def\", \"C. func\", \"D. define\"]','B',20,1,'2025-09-13 03:29:16'),(7,3,'CHOICE','Python中列表(list)和元组(tuple)的主要区别是什么？','[\"A. 没有区别\", \"B. 列表可变，元组不可变\", \"C. 元组可变，列表不可变\", \"D. 存储类型不同\"]','B',20,2,'2025-09-13 03:29:16'),(8,3,'ESSAY','请解释Python中的装饰器(decorator)是什么，并给出一个简单的例子。',NULL,'装饰器是一种设计模式，用于扩展函数功能而不修改函数本身',40,3,'2025-09-13 03:29:16');
/*!40000 ALTER TABLE `homework_questions` ENABLE KEYS */;

--
-- Table structure for table `homework_submissions`
--

DROP TABLE IF EXISTS `homework_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `homework_submissions` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '提交ID',
  `homework_id` bigint NOT NULL COMMENT '作业ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `answers` json NOT NULL COMMENT '答案(JSON格式)',
  `score` int DEFAULT NULL COMMENT '得分',
  `feedback` text COLLATE utf8mb4_unicode_ci COMMENT '教师反馈',
  `status` enum('DRAFT','SUBMITTED','GRADED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT' COMMENT '状态',
  `submitted_at` timestamp NULL DEFAULT NULL COMMENT '提交时间',
  `graded_at` timestamp NULL DEFAULT NULL COMMENT '批改时间',
  `graded_by` bigint DEFAULT NULL COMMENT '批改教师ID',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_homework_student` (`homework_id`,`student_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_status` (`status`),
  KEY `idx_graded_by` (`graded_by`),
  CONSTRAINT `fk_submissions_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_submissions_homework` FOREIGN KEY (`homework_id`) REFERENCES `homeworks` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_submissions_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='作业提交表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `homework_submissions`
--

/*!40000 ALTER TABLE `homework_submissions` DISABLE KEYS */;
INSERT INTO `homework_submissions` VALUES (1,1,5,'{\"1\": \"B\", \"2\": \"D\", \"3\": \"v-model指令用于在表单控件和应用状态之间创建双向数据绑定\", \"4\": \"Vue组件的生命周期包括创建、挂载、更新和销毁四个阶段\"}',85,'回答基本正确，对生命周期的理解可以更深入一些','GRADED','2024-03-18 08:30:00','2024-03-19 02:15:00',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,1,6,'{\"1\": \"B\", \"2\": \"A\", \"3\": \"用于双向绑定\", \"4\": \"有很多钩子函数\"}',65,'基础概念掌握不够扎实，建议重新学习相关内容','GRADED','2024-03-19 12:45:00','2024-03-20 06:20:00',2,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,3,7,'{\"1\": \"B\", \"2\": \"B\", \"3\": \"装饰器可以在不修改原函数的情况下增加功能\"}',75,'基础掌握较好，装饰器的解释可以更详细','GRADED','2024-03-23 06:20:00','2024-03-24 01:30:00',3,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `homework_submissions` ENABLE KEYS */;

--
-- Table structure for table `homeworks`
--

DROP TABLE IF EXISTS `homeworks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `homeworks` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '作业ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `chapter_id` bigint DEFAULT NULL COMMENT '章节ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '作业标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '作业描述',
  `deadline` timestamp NULL DEFAULT NULL COMMENT '截止时间',
  `total_score` int NOT NULL DEFAULT '100' COMMENT '总分',
  `status` enum('DRAFT','PUBLISHED','CLOSED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT' COMMENT '状态',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_chapter_id` (`chapter_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_homeworks_chapter` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`),
  CONSTRAINT `fk_homeworks_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='作业表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `homeworks`
--

/*!40000 ALTER TABLE `homeworks` DISABLE KEYS */;
INSERT INTO `homeworks` VALUES (1,1,1,'Vue.js基础练习','完成Vue.js基础语法的练习题，包括模板语法、数据绑定等内容','2024-03-20 15:59:59',100,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,1,2,'组件开发实战','开发一个简单的Todo List组件，体现组件化开发思想','2024-04-10 15:59:59',100,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,2,5,'Python基础测试','测试Python基础语法掌握情况','2024-03-25 15:59:59',80,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,2,6,'数据分析作业','使用Pandas分析提供的数据集，输出分析报告','2024-04-15 15:59:59',120,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,3,9,'Spring Boot项目搭建','搭建一个基础的Spring Boot项目并实现RESTful API','2024-04-20 15:59:59',100,'PUBLISHED','2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `homeworks` ENABLE KEYS */;

--
-- Table structure for table `income_statistics`
--

DROP TABLE IF EXISTS `income_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `income_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `teacher_id` bigint NOT NULL COMMENT '教师ID',
  `date` date NOT NULL COMMENT '日期',
  `income_amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '收入金额',
  `order_count` int NOT NULL DEFAULT '0' COMMENT '订单数量',
  `student_count` int NOT NULL DEFAULT '0' COMMENT '新增学生数',
  `refund_amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '退款金额',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_teacher_date` (`teacher_id`,`date`),
  KEY `idx_date` (`date`),
  CONSTRAINT `fk_income_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收入统计表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `income_statistics`
--

/*!40000 ALTER TABLE `income_statistics` DISABLE KEYS */;
INSERT INTO `income_statistics` VALUES (1,2,'2024-02-14',299.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,2,'2024-02-09',299.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,2,'2024-02-20',299.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,2,'2024-03-01',199.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,3,'2024-02-18',199.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(6,3,'2024-02-25',399.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(7,3,'2024-03-03',399.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(8,4,'2024-02-28',498.00,1,1,0.00,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `income_statistics` ENABLE KEYS */;

--
-- Table structure for table `lessons`
--

DROP TABLE IF EXISTS `lessons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lessons` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '课时ID',
  `chapter_id` bigint NOT NULL COMMENT '章节ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '课时标题',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '课时描述',
  `video_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '视频URL',
  `duration` int DEFAULT '0' COMMENT '时长(秒)',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `is_free` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否免费试看',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_chapter_id` (`chapter_id`),
  KEY `idx_sort_order` (`sort_order`),
  CONSTRAINT `fk_lessons_chapter` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='课时表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lessons`
--

/*!40000 ALTER TABLE `lessons` DISABLE KEYS */;
INSERT INTO `lessons` VALUES (1,1,'Vue.js介绍与安装','了解Vue.js的特点和优势，学习开发环境搭建','/videos/vue/lesson1.mp4',1800,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,1,'模板语法与数据绑定','学习Vue的模板语法和双向数据绑定','/videos/vue/lesson2.mp4',2100,2,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,1,'计算属性与侦听器','掌握computed和watch的使用方法','/videos/vue/lesson3.mp4',1900,3,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,1,'条件渲染与列表渲染','学习v-if、v-for等指令的使用','/videos/vue/lesson4.mp4',2200,4,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,2,'组件基础','学习组件的创建、注册和使用','/videos/vue/lesson5.mp4',2400,1,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(6,2,'组件通信','props、emit、slots等组件通信方式','/videos/vue/lesson6.mp4',2600,2,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(7,2,'组件生命周期','理解组件的生命周期钩子函数','/videos/vue/lesson7.mp4',2000,3,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(8,5,'Python语法回顾','回顾Python基础语法和数据结构','/videos/python/lesson1.mp4',2400,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(9,5,'函数与模块','Python函数定义和模块导入','/videos/python/lesson2.mp4',2100,2,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(10,5,'面向对象编程','Python类和对象的使用','/videos/python/lesson3.mp4',2800,3,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(11,6,'NumPy数组操作','学习NumPy数组的创建和操作','/videos/python/lesson4.mp4',3000,1,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(12,6,'Pandas数据框','Pandas DataFrame的使用技巧','/videos/python/lesson5.mp4',3200,2,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(13,6,'数据清洗与预处理','处理缺失值、异常值等数据清洗技术','/videos/python/lesson6.mp4',2900,3,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(14,9,'Spring Boot入门','Spring Boot项目创建和基本配置','/videos/java/lesson1.mp4',2700,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(15,9,'依赖注入与自动配置','理解Spring的核心特性','/videos/java/lesson2.mp4',2400,2,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(16,13,'设计原则概述','学习设计的基本原则和理论','/videos/design/lesson1.mp4',1800,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(17,13,'色彩理论与应用','色彩搭配的基础知识和实践','/videos/design/lesson2.mp4',2100,2,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(18,17,'数字营销概述','数字营销的概念和发展趋势','/videos/marketing/lesson1.mp4',2000,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(19,17,'营销策略框架','制定营销策略的方法和框架','/videos/marketing/lesson2.mp4',2300,2,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(20,21,'商务英语词汇','常用商务英语词汇和表达','/videos/english/lesson1.mp4',1500,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(21,21,'商务对话技巧','商务场景下的对话技巧','/videos/english/lesson2.mp4',1800,2,0,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `lessons` ENABLE KEYS */;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `user_id` bigint NOT NULL COMMENT '接收用户ID',
  `type` enum('COURSE_UPDATE','HOMEWORK','EXAM','REFUND','QUESTION','APPROVAL','SYSTEM') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '通知类型',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '通知标题',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '通知内容',
  `related_id` bigint DEFAULT NULL COMMENT '关联ID(课时ID/作业ID/考试ID等)',
  `is_read` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否已读',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `read_at` timestamp NULL DEFAULT NULL COMMENT '阅读时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_type` (`type`),
  KEY `idx_is_read` (`is_read`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_notifications_user_unread` (`user_id`,`is_read`,`created_at`),
  CONSTRAINT `fk_notifications_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='通知表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,5,'COURSE_UPDATE','Vue.js课程有新内容更新',1,'《Vue.js 3.0 完整开发教程》新增了路由章节的内容，快来学习吧！',3,0,'2025-09-13 03:29:16',NULL),(2,5,'HOMEWORK','新作业发布',1,'《Vue.js基础练习》作业已发布，请在截止日期前完成提交。',1,1,'2025-09-13 03:29:16',NULL),(3,6,'HOMEWORK','作业批改完成',1,'您提交的《Vue.js基础练习》作业已批改完成，请查看成绩和反馈。',1,0,'2025-09-13 03:29:16',NULL),(4,7,'EXAM','考试提醒',2,'《Python数据分析期中考试》将于明天上午10点开始，请做好准备。',2,1,'2025-09-13 03:29:16',NULL),(5,8,'COURSE_UPDATE','课程即将结束',1,'《Vue.js 3.0 完整开发教程》即将结束，请抓紧时间完成剩余学习内容。',1,0,'2025-09-13 03:29:16',NULL),(6,9,'SYSTEM','学习统计报告',2,'您本周的学习时长为8.5小时，超过了70%的学员，继续保持！',NULL,1,'2025-09-13 03:29:16',NULL);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单号',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `original_price` decimal(10,2) NOT NULL COMMENT '原价',
  `discount_amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '优惠金额',
  `final_price` decimal(10,2) NOT NULL COMMENT '实付金额',
  `payment_method` enum('ALIPAY','WECHAT','BANK_CARD') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付方式',
  `payment_time` timestamp NULL DEFAULT NULL COMMENT '支付时间',
  `status` enum('PENDING','PAID','CANCELLED','REFUNDED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING' COMMENT '订单状态',
  `refund_reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '退款原因',
  `refund_time` timestamp NULL DEFAULT NULL COMMENT '退款时间',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_orders_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `fk_orders_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'ORD202403001',5,1,399.00,100.00,299.00,'ALIPAY','2024-02-14 08:30:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,'ORD202403002',6,1,399.00,100.00,299.00,'WECHAT','2024-02-09 06:20:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,'ORD202403003',6,4,299.00,100.00,199.00,'ALIPAY','2024-02-18 02:45:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,'ORD202403004',6,5,599.00,200.00,399.00,'BANK_CARD','2024-02-25 11:15:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,'ORD202403005',7,3,698.00,200.00,498.00,'ALIPAY','2024-02-28 07:30:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(6,'ORD202403006',8,1,399.00,100.00,299.00,'WECHAT','2024-02-20 03:20:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(7,'ORD202403007',8,4,299.00,100.00,199.00,'ALIPAY','2024-03-01 06:10:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(8,'ORD202403008',9,5,599.00,200.00,399.00,'ALIPAY','2024-03-03 08:45:00','PAID',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(9,'ORD202403009',5,3,698.00,200.00,498.00,'WECHAT','2024-03-05 05:25:00','PENDING',NULL,NULL,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;

--
-- Table structure for table `study_progress`
--

DROP TABLE IF EXISTS `study_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_progress` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '进度ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `lesson_id` bigint NOT NULL COMMENT '课时ID',
  `progress` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '课时进度(百分比)',
  `study_time` int NOT NULL DEFAULT '0' COMMENT '学习时间(秒)',
  `is_completed` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否完成',
  `last_position` int DEFAULT '0' COMMENT '最后播放位置(秒)',
  `first_study_at` timestamp NULL DEFAULT NULL COMMENT '首次学习时间',
  `last_study_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后学习时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student_lesson` (`student_id`,`lesson_id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_lesson_id` (`lesson_id`),
  KEY `idx_is_completed` (`is_completed`),
  KEY `idx_progress_student_course` (`student_id`,`lesson_id`,`is_completed`),
  CONSTRAINT `fk_progress_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `fk_progress_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_progress_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习进度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_progress`
--

/*!40000 ALTER TABLE `study_progress` DISABLE KEYS */;
INSERT INTO `study_progress` VALUES (1,1,5,1,100.00,1800,1,1800,'2024-02-15 02:30:00','2024-02-15 03:00:00'),(2,1,5,2,100.00,2100,1,2100,'2024-02-16 06:20:00','2024-02-16 06:55:00'),(3,1,5,3,75.50,1434,0,1434,'2024-02-18 08:10:00','2024-03-10 06:30:00'),(4,1,6,1,100.00,1800,1,1800,'2024-02-10 01:15:00','2024-02-10 01:45:00'),(5,1,6,2,100.00,2100,1,2100,'2024-02-12 07:30:00','2024-02-12 08:05:00'),(6,1,6,3,100.00,1900,1,1900,'2024-02-14 12:10:00','2024-02-14 12:42:00'),(7,1,6,4,100.00,2200,1,2200,'2024-02-16 10:45:00','2024-02-16 11:22:00'),(8,1,6,5,85.30,2047,0,2047,'2024-02-20 13:00:00','2024-03-11 11:20:00'),(9,2,7,7,100.00,2400,1,2400,'2024-02-20 06:00:00','2024-02-20 06:40:00'),(10,2,7,8,100.00,2100,1,2100,'2024-02-22 08:30:00','2024-02-22 09:05:00'),(11,2,7,9,100.00,2800,1,2800,'2024-02-25 11:15:00','2024-02-25 12:02:00'),(12,2,7,10,67.20,2016,0,2016,'2024-03-01 12:30:00','2024-03-10 14:45:00');
/*!40000 ALTER TABLE `study_progress` ENABLE KEYS */;

--
-- Table structure for table `study_statistics`
--

DROP TABLE IF EXISTS `study_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `study_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `date` date NOT NULL COMMENT '日期',
  `study_time` int NOT NULL DEFAULT '0' COMMENT '学习时间(分钟)',
  `lesson_count` int NOT NULL DEFAULT '0' COMMENT '学习课时数',
  `homework_count` int NOT NULL DEFAULT '0' COMMENT '完成作业数',
  `exam_count` int NOT NULL DEFAULT '0' COMMENT '参加考试数',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_date` (`user_id`,`date`),
  KEY `idx_date` (`date`),
  CONSTRAINT `fk_statistics_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习统计表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `study_statistics`
--

/*!40000 ALTER TABLE `study_statistics` DISABLE KEYS */;
INSERT INTO `study_statistics` VALUES (1,5,'2024-03-01',45,2,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(2,5,'2024-03-02',62,1,1,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(3,5,'2024-03-03',0,0,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(4,5,'2024-03-04',38,1,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(5,5,'2024-03-05',55,2,0,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(6,6,'2024-03-01',78,3,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(7,6,'2024-03-02',92,2,1,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(8,6,'2024-03-03',45,1,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(9,6,'2024-03-04',67,2,0,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(10,6,'2024-03-05',34,1,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(11,7,'2024-03-01',125,4,1,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(12,7,'2024-03-02',89,2,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(13,7,'2024-03-03',156,3,1,1,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(14,7,'2024-03-04',43,1,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16'),(15,7,'2024-03-05',78,2,0,0,'2025-09-13 03:29:16','2025-09-13 03:29:16');
/*!40000 ALTER TABLE `study_statistics` ENABLE KEYS */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮箱',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码(加密)',
  `nickname` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '昵称',
  `real_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '真实姓名',
  `avatar_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像URL',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `gender` enum('MALE','FEMALE','OTHER') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `school` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学校',
  `role` enum('STUDENT','TEACHER','ADMIN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'STUDENT' COMMENT '角色',
  `status` enum('ACTIVE','INACTIVE','BANNED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE' COMMENT '状态',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_email` (`email`),
  KEY `idx_role` (`role`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin@example.com','debucat907','系统管理员','管理员',NULL,'13800000001','MALE','1980-01-01','系统','ADMIN','ACTIVE','2025-09-13 03:29:16','2025-09-17 06:05:54'),(2,'teacher1@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','张教授','张三','/images/redmage.png','13800000002','MALE','1975-05-15','清华大学','TEACHER','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(3,'teacher2@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','李博士','李梅','/images/redmage.png','13800000003','FEMALE','1980-03-20','北京大学','TEACHER','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(4,'teacher3@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','王老师','王强','/images/redmage.png','13800000004','MALE','1985-08-10','浙江大学','TEACHER','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(5,'student1@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','小明','刘明','/images/redmage.png','13900000001','MALE','2000-06-15','北京理工大学','STUDENT','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(6,'student2@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','小红','张红','/images/redmage.png','13900000002','FEMALE','2001-04-22','华南理工大学','STUDENT','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(7,'student3@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','小李','李华','/images/redmage.png','13900000003','MALE','1999-12-08','西安交通大学','STUDENT','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(8,'student4@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','小王','王丽','/images/redmage.png','13900000004','FEMALE','2002-02-14','上海交通大学','STUDENT','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(9,'student5@example.com','$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iKVjzieMwNbSUWqcwOpRSyPJVMmO','小张','张伟','/images/redmage.png','13900000005','MALE','2000-11-30','天津大学','STUDENT','ACTIVE','2025-09-13 03:29:16','2025-09-14 14:18:16'),(10,'losmilence@example.com','123456','SnowingNeko',NULL,'/images/redmage.png',NULL,NULL,NULL,NULL,'STUDENT','ACTIVE','2025-09-13 05:44:00','2025-09-14 15:43:50');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;

--
-- Temporary view structure for view `v_course_details`
--

DROP TABLE IF EXISTS `v_course_details`;
/*!50001 DROP VIEW IF EXISTS `v_course_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_course_details` AS SELECT 
 1 AS `id`,
 1 AS `title`,
 1 AS `description`,
 1 AS `cover_url`,
 1 AS `category`,
 1 AS `school`,
 1 AS `teacher_id`,
 1 AS `is_free`,
 1 AS `price`,
 1 AS `original_price`,
 1 AS `discount`,
 1 AS `start_date`,
 1 AS `end_date`,
 1 AS `status`,
 1 AS `student_count`,
 1 AS `rating`,
 1 AS `rating_count`,
 1 AS `total_duration`,
 1 AS `created_at`,
 1 AS `updated_at`,
 1 AS `teacher_name`,
 1 AS `teacher_real_name`,
 1 AS `chapter_count`,
 1 AS `lesson_count`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_student_course_progress`
--

DROP TABLE IF EXISTS `v_student_course_progress`;
/*!50001 DROP VIEW IF EXISTS `v_student_course_progress`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_student_course_progress` AS SELECT 
 1 AS `student_id`,
 1 AS `course_id`,
 1 AS `course_title`,
 1 AS `course_progress`,
 1 AS `total_study_time`,
 1 AS `enrollment_status`,
 1 AS `completed_lessons`,
 1 AS `total_lessons`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'course_platform'
--

--
-- Final view structure for view `v_course_details`
--

/*!50001 DROP VIEW IF EXISTS `v_course_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_course_details` AS select `c`.`id` AS `id`,`c`.`title` AS `title`,`c`.`description` AS `description`,`c`.`cover_url` AS `cover_url`,`c`.`category` AS `category`,`c`.`school` AS `school`,`c`.`teacher_id` AS `teacher_id`,`c`.`is_free` AS `is_free`,`c`.`price` AS `price`,`c`.`original_price` AS `original_price`,`c`.`discount` AS `discount`,`c`.`start_date` AS `start_date`,`c`.`end_date` AS `end_date`,`c`.`status` AS `status`,`c`.`student_count` AS `student_count`,`c`.`rating` AS `rating`,`c`.`rating_count` AS `rating_count`,`c`.`total_duration` AS `total_duration`,`c`.`created_at` AS `created_at`,`c`.`updated_at` AS `updated_at`,`u`.`nickname` AS `teacher_name`,`u`.`real_name` AS `teacher_real_name`,(select count(0) from `chapters` where (`chapters`.`course_id` = `c`.`id`)) AS `chapter_count`,(select count(0) from (`lessons` `l` join `chapters` `ch` on((`l`.`chapter_id` = `ch`.`id`))) where (`ch`.`course_id` = `c`.`id`)) AS `lesson_count` from (`courses` `c` join `users` `u` on((`c`.`teacher_id` = `u`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_student_course_progress`
--

/*!50001 DROP VIEW IF EXISTS `v_student_course_progress`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_student_course_progress` AS select `e`.`student_id` AS `student_id`,`e`.`course_id` AS `course_id`,`c`.`title` AS `course_title`,`e`.`progress` AS `course_progress`,`e`.`total_study_time` AS `total_study_time`,`e`.`status` AS `enrollment_status`,count(`sp`.`id`) AS `completed_lessons`,(select count(0) from (`lessons` `l` join `chapters` `ch` on((`l`.`chapter_id` = `ch`.`id`))) where (`ch`.`course_id` = `c`.`id`)) AS `total_lessons` from ((`enrollments` `e` join `courses` `c` on((`e`.`course_id` = `c`.`id`))) left join `study_progress` `sp` on(((`sp`.`student_id` = `e`.`student_id`) and (`sp`.`is_completed` = 1) and `sp`.`lesson_id` in (select `l`.`id` from (`lessons` `l` join `chapters` `ch` on((`l`.`chapter_id` = `ch`.`id`))) where (`ch`.`course_id` = `c`.`id`))))) group by `e`.`student_id`,`e`.`course_id`,`c`.`title`,`e`.`progress`,`e`.`total_study_time`,`e`.`status` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-21 22:44:09
