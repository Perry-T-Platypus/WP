/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 80032
Source Host           : localhost:3306
Source Database       : djangotp57o43m

Target Server Type    : MYSQL
Target Server Version : 80032
File Encoding         : 65001

Date: 2025-02-28 15:28:00
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES ('1', 'Can add log entry', '1', 'add_logentry');
INSERT INTO `auth_permission` VALUES ('2', 'Can change log entry', '1', 'change_logentry');
INSERT INTO `auth_permission` VALUES ('3', 'Can delete log entry', '1', 'delete_logentry');
INSERT INTO `auth_permission` VALUES ('4', 'Can add permission', '2', 'add_permission');
INSERT INTO `auth_permission` VALUES ('5', 'Can change permission', '2', 'change_permission');
INSERT INTO `auth_permission` VALUES ('6', 'Can delete permission', '2', 'delete_permission');
INSERT INTO `auth_permission` VALUES ('7', 'Can add group', '3', 'add_group');
INSERT INTO `auth_permission` VALUES ('8', 'Can change group', '3', 'change_group');
INSERT INTO `auth_permission` VALUES ('9', 'Can delete group', '3', 'delete_group');
INSERT INTO `auth_permission` VALUES ('10', 'Can add user', '4', 'add_user');
INSERT INTO `auth_permission` VALUES ('11', 'Can change user', '4', 'change_user');
INSERT INTO `auth_permission` VALUES ('12', 'Can delete user', '4', 'delete_user');
INSERT INTO `auth_permission` VALUES ('13', 'Can add content type', '5', 'add_contenttype');
INSERT INTO `auth_permission` VALUES ('14', 'Can change content type', '5', 'change_contenttype');
INSERT INTO `auth_permission` VALUES ('15', 'Can delete content type', '5', 'delete_contenttype');
INSERT INTO `auth_permission` VALUES ('16', 'Can add session', '6', 'add_session');
INSERT INTO `auth_permission` VALUES ('17', 'Can change session', '6', 'change_session');
INSERT INTO `auth_permission` VALUES ('18', 'Can delete session', '6', 'delete_session');
INSERT INTO `auth_permission` VALUES ('19', 'Can add 用户', '7', 'add_yonghu');
INSERT INTO `auth_permission` VALUES ('20', 'Can change 用户', '7', 'change_yonghu');
INSERT INTO `auth_permission` VALUES ('21', 'Can delete 用户', '7', 'delete_yonghu');
INSERT INTO `auth_permission` VALUES ('22', 'Can add 城市天气', '8', 'add_weather');
INSERT INTO `auth_permission` VALUES ('23', 'Can change 城市天气', '8', 'change_weather');
INSERT INTO `auth_permission` VALUES ('24', 'Can delete 城市天气', '8', 'delete_weather');
INSERT INTO `auth_permission` VALUES ('25', 'Can add 城市天气预测', '9', 'add_weatherforecast');
INSERT INTO `auth_permission` VALUES ('26', 'Can change 城市天气预测', '9', 'change_weatherforecast');
INSERT INTO `auth_permission` VALUES ('27', 'Can delete 城市天气预测', '9', 'delete_weatherforecast');
INSERT INTO `auth_permission` VALUES ('28', 'Can add 公告信息分类', '10', 'add_newstype');
INSERT INTO `auth_permission` VALUES ('29', 'Can change 公告信息分类', '10', 'change_newstype');
INSERT INTO `auth_permission` VALUES ('30', 'Can delete 公告信息分类', '10', 'delete_newstype');
INSERT INTO `auth_permission` VALUES ('31', 'Can add 公告信息', '11', 'add_news');
INSERT INTO `auth_permission` VALUES ('32', 'Can change 公告信息', '11', 'change_news');
INSERT INTO `auth_permission` VALUES ('33', 'Can delete 公告信息', '11', 'delete_news');
INSERT INTO `auth_permission` VALUES ('34', 'Can add 弹窗提醒', '12', 'add_popupremind');
INSERT INTO `auth_permission` VALUES ('35', 'Can change 弹窗提醒', '12', 'change_popupremind');
INSERT INTO `auth_permission` VALUES ('36', 'Can delete 弹窗提醒', '12', 'delete_popupremind');
INSERT INTO `auth_permission` VALUES ('37', 'Can add 收藏表', '13', 'add_storeup');
INSERT INTO `auth_permission` VALUES ('38', 'Can change 收藏表', '13', 'change_storeup');
INSERT INTO `auth_permission` VALUES ('39', 'Can delete 收藏表', '13', 'delete_storeup');
INSERT INTO `auth_permission` VALUES ('40', 'Can add 系统简介', '14', 'add_systemintro');
INSERT INTO `auth_permission` VALUES ('41', 'Can change 系统简介', '14', 'change_systemintro');
INSERT INTO `auth_permission` VALUES ('42', 'Can delete 系统简介', '14', 'delete_systemintro');
INSERT INTO `auth_permission` VALUES ('43', 'Can add 管理员表', '15', 'add_users');
INSERT INTO `auth_permission` VALUES ('44', 'Can change 管理员表', '15', 'change_users');
INSERT INTO `auth_permission` VALUES ('45', 'Can delete 管理员表', '15', 'delete_users');
INSERT INTO `auth_permission` VALUES ('46', 'Can add 配置表', '16', 'add_config');
INSERT INTO `auth_permission` VALUES ('47', 'Can change 配置表', '16', 'change_config');
INSERT INTO `auth_permission` VALUES ('48', 'Can delete 配置表', '16', 'delete_config');

-- ----------------------------
-- Table structure for auth_user
-- ----------------------------
DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of auth_user
-- ----------------------------

-- ----------------------------
-- Table structure for auth_user_groups
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of auth_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for auth_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE `auth_user_user_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of auth_user_user_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COMMENT='配置文件';

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES ('1', 'picture1', 'upload/picture1.jpg', null);
INSERT INTO `config` VALUES ('2', 'picture2', 'upload/picture2.jpg', null);
INSERT INTO `config` VALUES ('3', 'picture3', 'upload/picture3.jpg', null);

-- ----------------------------
-- Table structure for django_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES ('1', 'admin', 'logentry');
INSERT INTO `django_content_type` VALUES ('3', 'auth', 'group');
INSERT INTO `django_content_type` VALUES ('2', 'auth', 'permission');
INSERT INTO `django_content_type` VALUES ('4', 'auth', 'user');
INSERT INTO `django_content_type` VALUES ('5', 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES ('16', 'main', 'config');
INSERT INTO `django_content_type` VALUES ('11', 'main', 'news');
INSERT INTO `django_content_type` VALUES ('10', 'main', 'newstype');
INSERT INTO `django_content_type` VALUES ('12', 'main', 'popupremind');
INSERT INTO `django_content_type` VALUES ('13', 'main', 'storeup');
INSERT INTO `django_content_type` VALUES ('14', 'main', 'systemintro');
INSERT INTO `django_content_type` VALUES ('15', 'main', 'users');
INSERT INTO `django_content_type` VALUES ('8', 'main', 'weather');
INSERT INTO `django_content_type` VALUES ('9', 'main', 'weatherforecast');
INSERT INTO `django_content_type` VALUES ('7', 'main', 'yonghu');
INSERT INTO `django_content_type` VALUES ('6', 'sessions', 'session');

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES ('1', 'contenttypes', '0001_initial', '2025-02-28 09:51:03.804362');
INSERT INTO `django_migrations` VALUES ('2', 'auth', '0001_initial', '2025-02-28 09:51:04.697008');
INSERT INTO `django_migrations` VALUES ('3', 'admin', '0001_initial', '2025-02-28 09:51:05.222615');
INSERT INTO `django_migrations` VALUES ('4', 'admin', '0002_logentry_remove_auto_add', '2025-02-28 09:51:05.248962');
INSERT INTO `django_migrations` VALUES ('5', 'contenttypes', '0002_remove_content_type_name', '2025-02-28 09:51:05.341475');
INSERT INTO `django_migrations` VALUES ('6', 'auth', '0002_alter_permission_name_max_length', '2025-02-28 09:51:05.529532');
INSERT INTO `django_migrations` VALUES ('7', 'auth', '0003_alter_user_email_max_length', '2025-02-28 09:51:05.628164');
INSERT INTO `django_migrations` VALUES ('8', 'auth', '0004_alter_user_username_opts', '2025-02-28 09:51:05.659799');
INSERT INTO `django_migrations` VALUES ('9', 'auth', '0005_alter_user_last_login_null', '2025-02-28 09:51:05.750312');
INSERT INTO `django_migrations` VALUES ('10', 'auth', '0006_require_contenttypes_0002', '2025-02-28 09:51:05.757813');
INSERT INTO `django_migrations` VALUES ('11', 'auth', '0007_alter_validators_add_error_messages', '2025-02-28 09:51:05.777835');
INSERT INTO `django_migrations` VALUES ('12', 'auth', '0008_alter_user_username_max_length', '2025-02-28 09:51:05.900068');
INSERT INTO `django_migrations` VALUES ('13', 'auth', '0009_alter_user_last_name_max_length', '2025-02-28 09:51:05.955923');
INSERT INTO `django_migrations` VALUES ('14', 'sessions', '0001_initial', '2025-02-28 09:51:06.006377');

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of django_session
-- ----------------------------

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `typename` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `clicknum` int DEFAULT '0' COMMENT '点击次数',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `thumbsupnum` int DEFAULT '0' COMMENT '赞',
  `crazilynum` int DEFAULT '0' COMMENT '踩',
  `storeupnum` int DEFAULT '0' COMMENT '收藏数',
  `picture` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告信息';

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES ('1', '2025-02-28 13:42:33', '趁着年轻，输得起，看得开，去经历', '我在大学一年级那一年，毫无悬念地把自己吃成了一个胖子。不是那种巨大的胖子，而是介于正规的肥胖和臃肿之间的尴尬体型，比标准体型重了15斤。于是，我的整个大学生活变成了电影《蝴蝶效应》系列，那只蝴蝶重达15斤', '分类名称1', '发布人1', 'upload/news_headportrait1.jpg', '1', '2025-02-28 13:42:33', '1', '1', '1', 'upload/news_picture1.jpg', '<p>我在大学一年级那一年，毫无悬念地把自己吃成了一个胖子。不是那种巨大的胖子，而是介于正规的肥胖和臃肿之间的尴尬体型，比标准体型重了15斤。于是，我的整个大学生活变成了电影《蝴蝶效应》系列，那只蝴蝶重达15斤。</p><p>  首先，我皈依了减肥。我可以整整一天滴水不进，然后第二天中午，一个小时之内连续去三个食堂吃午饭，每次都是两荤一素、一两米饭加一瓶大可乐，像是一个人孢子分裂出了三个暴食症患者。其次，因为要么饿得百爪挠心，要么撑得寝食难安，我变成了一个昼夜颠倒的人，再加上觉得自己邋遢难看，不愿见人，便逃掉了很多课。其三，逃课的空虚让我花了大量时间网购，击败了全国90%以上的电商消费者，和快递员结下了深厚的友谊。我买的大多数是衣服，衣服又穿不进，羞愤难当，继续皈依减肥。总之，那是我非常不快乐的几年。因为难以接受自己，所以蜷缩着，拒绝他人。</p><p>    我很久之后才知道，人用来自憎的大脑边缘系统，在童年时就已经形成。可是，用来开导自己、原谅自己、使自己变得强大的智慧，却往往在我们本该成熟的年纪依然不具备。每一世代的年轻人都是脆弱的、敏感的、容易受他人影响的。而对于正年轻的一代来说，这个挑战异乎寻常的艰难。</p><p> 电影《楚门的世界》中提出了一个假设以及相应的解答:当一个人活在所有人的窥探之下，他应该怎么办?答案是:他逃走，获得自由。然而，如果所有人活在所有人的窥探之下，那又该如何逃避?这不是假设，而是正在悄然发生的现实。我们无时无刻不在朋友圈、微博、贴吧、个人主页上展现自己的生活，同时，也在同样的平台上窥探他人的生活。我们无时无刻不在评估他人，同时，也在接受他人的评估。“个性张扬”只是狐假虎威的外衣，为的是掩饰自卑与自恋此起彼伏、相爱相杀的脆弱。我们羡慕嫉妒他人，也努力把自己的生活修饰得让他人羡慕嫉妒。我们对他人的意见过于敏感，无法忍受不被“点赞”的人生。</p><p>  社交网络的核心在于“社交”，社交的动力，是出于人们无法忍受孤独;人们之所以无法忍受孤独，是因为人们无法拷问自己。可是，总有一天，我们要站在镜子前，发现我们并不是自己创造出来的那个有趣、可爱、有吸引力、有能力的人。那么，你还喜欢镜子里的自己吗?或者，镜子里的你还喜欢自己吗?这个世界是否称赞你、羡慕你、爱你，在某种程度上是个不断膨胀的谎言。关键的问题在于，你是否对自己足够诚实，并且接受诚实之后的不完美。</p><p>   失去的痛苦、被拒绝的痛苦、被伤害的痛苦、分别的痛苦，它们如此显眼地横在前行的路上，让人想逃遁到那个充满着“赞”的虚幻世界里。然而，我们是人，走在一条从摇篮到坟墓的路上，年轻在途中，衰老在途中。必须和真实的世界发生联系，而不是兀自为尚未发生的事情恐惧;必须和真实的人发生各种关系，而不是如一座座只能遥远眺望的孤岛。</p><p>那些杀不死我们的，它们有时并不会让我们更加强大，而只是成为一段诗意或自嘲的记忆。趁着年轻，输得起，看得开，去经历。那些杀不死我们的，它们在混沌而无序的未来里，并不能成为我们手中的武器，却为我们的存活，增加了反抗脆弱与敏感的韧性。</p>');
INSERT INTO `news` VALUES ('2', '2025-02-28 13:42:33', '大学就该抓住青春，用汗水实现梦想', '大学之青春，人生之春，人生之王，人生之华也，宝贵的时光我们理当去珍惜。然而，当我们在青春布满藤墓的围墙上缓慢的攀行时;依旧游离在青春摇摆不定的尾巴上时;奋力想抓却抓不住，用力一扯，却又是散落一地的音符时;我们是否该回头思考了。零零碎碎的记忆，偶尔会闪过寂寞的长空，飘然在无际的苍穹，仅仅留下几颗闪烁的残星让我们自己深思，青春易逝，好比东逝的水—去不复还', '分类名称2', '发布人2', 'upload/news_headportrait2.jpg', '2', '2025-02-28 13:42:33', '2', '2', '2', 'upload/news_picture2.jpg', '<p>  大学之青春，人生之春，人生之王，人生之华也，宝贵的时光我们理当去珍惜。然而，当我们在青春布满藤墓的围墙上缓慢的攀行时;依旧游离在青春摇摆不定的尾巴上时;奋力想抓却抓不住，用力一扯，却又是散落一地的音符时;我们是否该回头思考了。零零碎碎的记忆，偶尔会闪过寂寞的长空，飘然在无际的苍穹，仅仅留下几颗闪烁的残星让我们自己深思，青春易逝，好比东逝的水—去不复还。</p><p>  青春是属于我们的，是人生最最美好的时光。我们应该好好把握住现在象牙塔的点点滴滴。大学对于我们来说很重要，这里充满了好奇、机遇和挑战。当我懵懵懂懂的走过了两年才突然发现原来大学是这样的，每个人有不同的选择，有不同的理想，也有不同的人生。但是无论怎样都是一个博学的过程，学做人，学知识，学生活..…...春是疯狂的，是充满激情的，是奋斗的，最重要的是我们要坚定我们的梦想，为了梦想付出一切，为了梦想坚持到底，这才是真正的青春。青春的梦想就是黑夜里的灯塔在我们迷茫时给予我们方向，就是力量的源泉在我们身陷逆境时给予我们最大的动力，就是爱的港湾在我们屡次失败时给予我们受伤的心灵以安慰。因此无论何时何地，都不能忘却心里坚守的那份沉甸甸的梦想。</p><p>   青春的梦想很简单，可能是梦想成为学习的佼佼者让GPA无限趋于4.0，可能是梦想成为学生工作的杰出者当上主席为自己的从政事业奠定基础，也可能是梦想成为运动场上的超级明星拥有大量的球迷粉丝，也可能是梦想成为职场达人，面试无压力，就业有保障...….或许你觉得这些都算不上梦想，其实梦想并不分大小和轻重，不能说只有中国梦才算是梦想，梦想就是这样每个人有不同的定位，但都是值得去追逐的，去为之奋斗的。()拥有了梦想，就有了坚定的信念，海风再大海浪再大，也无法扼杀我们追逐胜利的信念。信念给我们坚持的勇气，勇气赐我们昂扬的斗志，斗志带我们摆脱厄运;拥有了梦想，就能化压力为动力，梦想会时刻在鞭策我们，鼓励我们，让我们审视自己，发现不足，奋力补救，让自己保持不懈的前进动力;拥有了梦想，我们就不会在迷茫的路上更加迷茫，我们就能在青春之歌复杂的五线谱中听到动人的旋律。</p><p>   我们是大学生，是祖国的未来，是民族复兴的脊梁，面对如此重任，怎么能不胸怀大志，坚定梦想，在青春的道路上奋斗。“恰同学少年，风华正茂，书生意气，挥斥方道。”青春是黄金时段，我们要以梦想为方向，扬帆起航，努力拼搏，给我们即将失去的青春以最好的结局。人因梦想而伟大，让我们一起奏响青春的梦想之歌，为各自的梦想努力进发吧!</p>');
INSERT INTO `news` VALUES ('3', '2025-02-28 13:42:33', '留退路就没有出路', '公元前一世纪，凯撒大帝率领他的军队抵达了英格兰，他决心要赢得这场战争，不管遇到什么情况都不会退却。为了让士兵们明白自己必胜的决心和信心，也为了断绝士兵们逃跑退缩的念头，凯撒命令士兵将运载他们的所有船只都烧毁。这使得军队的士气受到了莫大的鼓舞。后来他们获胜了', '分类名称3', '发布人3', 'upload/news_headportrait3.jpg', '3', '2025-02-28 13:42:33', '3', '3', '3', 'upload/news_picture3.jpg', '<p>  公元前一世纪，凯撒大帝率领他的军队抵达了英格兰，他决心要赢得这场战争，不管遇到什么情况都不会退却。为了让士兵们明白自己必胜的决心和信心，也为了断绝士兵们逃跑退缩的念头，凯撒命令士兵将运载他们的所有船只都烧毁。这使得军队的士气受到了莫大的鼓舞。后来他们获胜了。</p><p>  很多人在处理重要问题的时候，总是喜欢把这些问题暂且搁置在一边，等以后再做。他们没有决定的勇气和魄力，总是在着手做事的时候想给自己留一条后路，以免没有出路。对于他们来说，退路就是出路。但是，事实证明，这样是不会有任何成就的。</p><p>背水一战、破釜沉舟的军队往往能获得胜利。同样，一个做事不留退路、一心向前的人，不管遇到什么困难和障碍，他都不会后退，因为他没有路可以退。而那些人在为自己准备退路的同时就是在后退，他们立志不坚，把精力和时间投入到退缩的准备上，这种人绝不会获得成功。</p><p>  一个人能否成功，关键在于他意志力的强弱。意志坚强的人不管遇到什么困难和障碍，都会百折不挠，想方设法地克服;意志薄弱的人一遇到麻烦，甚至在挫折还没有到来之前，他们就开始庸人自扰，彷徨失措，把精力都放在如何规避问题上，放在为自己铺设后路上。当困难一个接一个来时，他们就一步接一步后退，最后他们终将无路可退。</p><p>现实生活中，到处都充斥着这样的青年，他们富有上进心，希望有一番成就和作为，但是他们意志薄弱，没有必胜的决心，不敢破釜沉舟;他们始终左摇右摆，没有坚定的信念，一遇到挫折和困难，马上就缩回了进取的手和脚。这样的人，这样的心态，最后遭受失败也不足为奇。</p><p>   不给自己留后路，让自己没有回旋的余地，方能竭尽全力，锐意进取，就算遇到千万困难，也不会退缩，因为回头也没有路了，不如不顾一切地前进，还能找到一线希望。有了这样一种“拼命”和“豁出去”了的信念，才能彻彻底底地消除心中的恐惧、犹豫、胆怯。当一个人不给自己任何退路的时候，他就什么都不怕了，勇气、信心、热忱等从心底油然而生，到最后自然能“置之死地而后生”。</p><p>    面对严峻的问题和重要环节，周全而细致地考虑问题的各个方面也是应该的，但是过多地权衡，前怕狼后怕虎，一会儿这样一会儿那样，最终却还是原样，可以肯定地说，你不会有任何进展，甚至还会变得—塌糊涂。</p><p>出路和退路不是同义词，而是反义词，留退路就没有出路，因此，你应该只找出路，不留退路。大学生励志青春文章:培养积极的思维模式。</p>');
INSERT INTO `news` VALUES ('4', '2025-02-28 13:42:33', '在大学给自己定个目标', '最近和几名大一的学生聊天，几名同学认为身边的人普遍都很迷茫，不知道该干什么，业余时间要么是对着电脑、要么是抱着手机刷微博。我问道:“为什么不找点事情做做，制定一个计划，哪怕是锻炼身体也好?4年也可以把身体锻炼得结实些。”当然，我也清楚，我的这些建议对他们来说，未必能有多大用。许多学生因为意志不坚定，没有老师的监督、逼迫，根本就无法做到', '分类名称4', '发布人4', 'upload/news_headportrait4.jpg', '4', '2025-02-28 13:42:33', '4', '4', '4', 'upload/news_picture4.jpg', '<p>  最近和几名大一的学生聊天，几名同学认为身边的人普遍都很迷茫，不知道该干什么，业余时间要么是对着电脑、要么是抱着手机刷微博。我问道:“为什么不找点事情做做，制定一个计划，哪怕是锻炼身体也好?4年也可以把身体锻炼得结实些。”当然，我也清楚，我的这些建议对他们来说，未必能有多大用。许多学生因为意志不坚定，没有老师的监督、逼迫，根本就无法做到。</p><p>   这让我想到前段时间蹿红网络的“悔过励志帖”——《同学，我大四了》，作者回首自己的大学4年，他感叹投入精力“充其量不过40%”︰每天上网时间少则4个小时，多则10个小时;考试永远是画画重点，在高呼“60分万岁”中与奖学金无缘。作者借自己求职受挫，写帖子以警醒后来人，不要等毕业时再后悔，就业难不仅仅是大学、社会的问题，也是自身的问题。</p><p>  也许，这样的大学生不是一个两个，而是一个群体。然而，我总是怀疑这样的励志帖，甚至教师在课堂上苦口婆心地劝说，能对现实中的大学和大学生起到多大的影响和作用，很多时候恐怕只有“三分钟热度”的效应。毕竟，现实的窘境不是一天积累起来的，从小学到高中，学生们的学习都是被动地接受应试，隐藏着功利性的目的，也许从没有为主动学习感到过快乐，而在高中时代，有的教师甚至打出这样的励志宣言:等你考上大学，你就可以想干什么干什么了..…..乎，高中时代的目标是很清晰的，就是为了考上大学，而在一些高中生的眼里，大学甚至就好比是天堂，进了大学的门就可以放轻松了。</p><p> 此前，有很多声音都认为大学越来越像培训机构，功利性学习正在整个大学蔓延，考证热、过早地职业化都是大学功利性学习最好的表现形式。在这种批判的声音中，“培训机构”总有被贬低的意味，难与大学之学术思想殿堂的高雅相媲美。但是，在这种批判的背后，还有一个现实问题被遮蔽，那就是很多大学生对自己的学习、对大学生活没有任何目标。</p><p>暨南大学舆情研究中心曾就“当代广州大学生生活与思想现状”作过详细的问卷调查，其中，接受调查的广州高校在读本科生共有191份有效样本，就“读大学的原因”、“大学第一印象”、“专业选择首要因素”等问题制作问卷调查并进行分析。结果显示，在未来规划方面，73.3%的同学表示只有粗略的想法，并无非常明确的目标。</p><p>  如果说功利化的学习毕竟还有一个前进的目标，至少能体现出一种为了目标而奋斗的精神和奔头，而没有任何目标，漫无目的地混日子则更可怕，它体现的是一种虚无、意义的缺失。说实话，没有引导学生树立明确的奋斗目标、进而指引学生为之努力的大学，学生很难找到努力的方向，也找不到努力的意义，这还不如“培训机构”来得实在、来得有效用，至少，培训机构的目标很清晰，它能够给学生们一个实实在在看得见的效果，而没有任何目标、浑浑噩噩的大学生活，也许只会给很多学生带来悔过。</p><p>无论如何，混日子的大学生活是不可取的。一方面，高校应该在新生入学的时候，作好目标和方向的引导，甚至贯穿大学4年的学习过程;另一方面，还在迷途的大学生，应尽早为自己找个前进的方向，作好自我规划，对自己的未来和前途负责。</p>');
INSERT INTO `news` VALUES ('5', '2025-02-28 13:42:33', '做个真正的学生', '最坚强的人，是以宽容的态度面对自己缺点的人，而懦弱的人，则不敢面对自己的缺点，最终自暴自弃，葬送自己。只要有进取心，我们都能从失败的领域中，发现到达成功的途径;只要有自信心，我们身上的每一个缺陷，也都可以成为与众不同的优点', '分类名称5', '发布人5', 'upload/news_headportrait5.jpg', '5', '2025-02-28 13:42:33', '5', '5', '5', 'upload/news_picture5.jpg', '<p>  最坚强的人，是以宽容的态度面对自己缺点的人，而懦弱的人，则不敢面对自己的缺点，最终自暴自弃，葬送自己。只要有进取心，我们都能从失败的领域中，发现到达成功的途径;只要有自信心，我们身上的每一个缺陷，也都可以成为与众不同的优点。</p><p>曾经有人特地赶赴日本，向三宅一生服装设计大师请教如何设计出独具一格的服装款式。三宅一生大师提出两个很有意思的观点:一是，设计的衣服，其实都是没有全部完成的，其余的创作空间，则是留给穿衣服的人去完成的;二是，选择布料时，会请厂商提供纺织、印染失败的布料，从这些“残次”的作品中寻找泉涌般的创作灵感，设计出最具独创性的作品。</p><p>这样一来，顾客才能穿出自己的风格，并使得同一件衣服，在不同的人身上，能有不同的效果。而且，以这样的概念设计出来的衣服，也不容易失败。正是因为这两个观点，三宅一生所设计的服装总是独一无二地能够引领世界潮流。</p><p>  在艺术家的眼中，任何事物都是创作的最好材料，不管是枯木还是残破的布料，对他们而言，都是最具生命力的事物，在他们手中都能画腐朽为神奇。</p><p>朽木也能精雕，更何况我们自己。那些看起来弯曲、盘旋、似乎毫无用处的木料，往往最终能成为艺术品的原材料，因为这种不同，才特别珍贵。花点心思，身上的缺点也能变成独特的优点，就像艺术家们一般，顺着曲折的木头，创造出与众不同、完美无缺的惊世杰作。</p><p>励志文章3:一生学习，成就一生无知的人并不是没有学问的人，而是不明了自己的人。当一个有学问的人信赖书本、知识和权威，借着它们而了解自己，那么他便是愚蠢的。了解是由自我认识而来，而自我认识乃是一个人明白他自己的整个心理过程。因此，教育的真正意义是自我了解，因为整个生活是汇聚于我们每个人的身心的最高“机密”。</p><p>   目前我们所谓的教育，只是由书本聚集见闻、知识，这是任何懂得阅读的人都办得到的。这种教育提供了一条巧妙的逃避自我之途，如同其他所有的逃避方式一样，它无可避免地制造出有增无减的苦难。冲突和混乱是由于我们和他人、事物、概念之间差错的关系而产生，除非我们了解此项关系而改变它，否则，知识的学习和堆砌，各种技能的获取，都只会将我们导向更深的混乱和毁灭。</p><p> 我们将子女送入学校，学习一些技能，并希望借此来带动整个家庭的长久繁荣，至少在家长们年老的时候有养老保险，有稳定的照顾。我们对孩子最急切的渴望，就是将他塑造成一个能在一个领域中出类拔萃之人，希望给予他一个安全的经济地位。物质的获得有时候并不难，然而，技术的训练能使我们了解自己吗?</p><p>虽然，懂得念书写字、学习土木工程或其他某种职业，是必需的，然而技术能给予我们了解生活的能力吗?技术，无疑是次要的;如果技术是我们惟一奋力以求的东西，那么我们就摒弃了生活中最主要的东西了。</p><p>    生活，是痛苦、喜悦、美、丑、爱等多种感受的综合，一旦我们将它整体地加以了解，那么这项了解在各方面都会创出它应有的技术。不过，相反的说法就不是真的了∶技术永远无法产生创造性的了解。</p><p>如果过分强调技术，我们便毁灭了人。磨练技能和效率，然而对生活却不了解，对思想、欲望的行踪不能领悟，只会使我们变得日益残暴无情，以致于触发战争，危害了我们肉体上的安全。由于我们的教育过重于单单培养技术，已经制造出许多科学家、数学家、造桥工程师、征服太空的人，但这些人了解生活的整体过程吗?一个专家能把生活本身完整地体验感受表达出来吗?或者他真的体验到生活了吗?有时候，当他不是专家时，反而更能直指生活的本质。一颗能够给予人辉煌一生的企图心，首先应当是一颗敏感的善良的热情的心，让我们对周围的一切保持孩童一样旺盛的好奇心。我们应当渴望了解新奇的事物，渴望探索未知的领域。只有在这种理念的支配下，我们才能不断地、孜孜以求地、乐此不疲地提升自己的认知和理解能力，改善自我，从而更接近成功的巅峰。</p>');
INSERT INTO `news` VALUES ('6', '2025-02-28 13:42:33', '远大的目标是成功的磁石', '上天对每个老实人都是公平的，每个人每一天都是二十四个小时，每个人的所有时间都是一生;同时上天对每个老实人又是不公平的，给每一个人的时间不都是二十四个小时，给每一个人的所有时间不都是一生。这之间的区别就在于有无远大目标', '分类名称6', '发布人6', 'upload/news_headportrait6.jpg', '6', '2025-02-28 13:42:33', '6', '6', '6', 'upload/news_picture6.jpg', '<p>  上天对每个老实人都是公平的，每个人每一天都是二十四个小时，每个人的所有时间都是一生;同时上天对每个老实人又是不公平的，给每一个人的时间不都是二十四个小时，给每一个人的所有时间不都是一生。这之间的区别就在于有无远大目标。</p><p>    有大目标的人，生活永远是积极的，他们会朝着自己的目标不断前进;没有大目标的老实人浑浑噩噩，不思进取，最后被生活淘汰。</p><p> 从前有个叫阿巴格的人生活在内蒙古草原上。有一次，年少的阿巴格和爸爸在草原上迷了路，阿巴格又累又怕，到最后快走不动了。爸爸就从兜里掏出五枚硬币，把一枚硬币埋在草地里，把其余四枚放在阿巴格的手上，说:“人生有五枚金币，童年、少年、青年、中年、老年各有一枚，你现在才用了一枚，就是埋在草地里的那一枚，你不能把五枚都扔在草原里，你要一点点地用，每一次都用出不同来，这样才不枉人生一世。今天我们一定要走出草原，你将来也一定要走出草原。世界很大，人活着，就要多走些地方，多看看，不要让你的金币没有用就扔掉。”在父亲的鼓励下，阿巴格走出了草原。长大后，阿巴格离开了家乡，成了一名十分优秀的船长。</p><p>  目标是与一个人的愿望相联系的，是对未来的一种设想，它往往和目前的行动不直接联系。但目标又不能脱离现实的生活，现实生活中的某些现象如果符合了个人的需要，与个人的世界观一致，这些现实的因素就会以个人目标的形式表现出来。目标总是对现实生活的重新加工，舍弃其中某些成分，又对某些因素给予强调的过程，但它必须以对客观规律的认识为基础，符合客观规律。</p><p> 能实现自己目标的老实人，对他个人而言，他是一个成功者，也是个幸福者。目标是成功的必要条件，虽然仅仅拥有目标，你不一定能取得成功;但是如果没有目标，成功对你而言就无从谈起。</p><p>远大的美好目标能吸引人努力为实现它而奋斗不止。</p>');
INSERT INTO `news` VALUES ('7', '2025-02-28 13:42:33', '做一个最好的自己', '自信是成功的前提，你拥有自信，就拥有成功的一半机会。相信自己是最棒的就一定会成就一定的事业。拥有自信的人之所以会心想事成、走向成功，是因为他们都有着巨大无比的潜能等着去开发;消极失败的心态之所以会使人怯弱无能、走向失败，是因为它使人放弃潜能的开发，让潜能在那里沉睡、白白浪费', '分类名称7', '发布人7', 'upload/news_headportrait7.jpg', '7', '2025-02-28 13:42:33', '7', '7', '7', 'upload/news_picture7.jpg', '<p>自信是成功的前提，你拥有自信，就拥有成功的一半机会。相信自己是最棒的就一定会成就一定的事业。拥有自信的人之所以会心想事成、走向成功，是因为他们都有着巨大无比的潜能等着去开发;消极失败的心态之所以会使人怯弱无能、走向失败，是因为它使人放弃潜能的开发，让潜能在那里沉睡、白白浪费。</p><p>我们大家都知道的人大脑拥有140亿个脑细胞，但我们思维意识只利用了脑细胞的很少部分，如能将更多的脑细胞从睡眠中激活出来，人的思维意识将更加强大。如果我们都能充满自信，就能创造人间奇迹，亦能创造一个最好的自己。</p><p> 一个人相信自己是什么，就会是什么。一个人心里怎样想，就会成为怎样的人。这从心里学上讲是有一定的道理的。我们每一个人心里都有一幅心里蓝图，或是一幅自画像，有人称它为运作结果。如果你想象的是做最好的你，那么你就会在你内心的荧光屏上看到一个踌躇满志、不断进取、勇于开拓创新的自我。同时还会经常收到我做的很好，我以后还会做的更好之类的信息，这样你注定会成为一个最好的你。美国哲学家爱默生说:“人的一生正如他一天中所想的那样，你怎么想，怎么期待，就有怎样的人生。”美国有名的钢铁大王安德鲁·卡耐基就是一个充分发挥自己创造机会的楷模。他12岁时由英格兰移居美国，先是在一家纺织厂做工人，当时他的目标是“做全厂最出色的工人。”因为他经常这样想，以这样做，最终他实现了他的目标。后来命运有安排他当邮递员，他想的是怎样成为“全美最杰出的邮递员。”结果他的这一目标也实现了。他的一生总是根据自己所处的环境和地位塑造最佳的自己，他的座右铭就是“相信自己是最棒的。“</p><p>做一个最好的自己，不一定非要当什么“家”，也不一定非要出什么“名”，更不要与别人比高低、比大小。就像人的手指，有大有小，有长有短，他们各有所长，各有所短，你能说拇指比食指好吗?决定最好的你，既不是你拥有的物质财富的多少，也不是你身份的贵贱，关键是看你是否拥有实现自己理想的强烈愿望的程度，看你身上的潜力能否充分发挥。人们熟知的一些英雄模范，就是在平凡的工作岗位上充分发挥人的创新能力，做好自己身边的每一件小事，创造了做好的自己。</p><p>“塑造一个最好的自己”，这个目标人人都可以实现。你只意识到自己是大自然的一分子，坚信自己拥有“无限的能力”与“无限的可能”，这种坚定的信心能帮助你创造和谐的心理、生理韵律，建立起自己理想的自我形象，体现自己人格行为应该具有的魅力。</p>');
INSERT INTO `news` VALUES ('8', '2025-02-28 13:42:33', '有了梦想就不会感到疲惫', '一段时间以前，一位在港的大陆学生，因为学业的压力、前途的渺茫等诸多原因，选择了自杀。在讨论和反思的潮流中，有一位毕业生在校内网匿名发表了自己的故事。他说，自己当年在学校也曾经面临绝境，一文不名。他选择了做“乞丐学生”，坚持着念完了课程。回忆的一些情节让我印象深刻，比如，平时偷偷住电梯间，蓬头垢面如乞丐;实在很饿，学校举办餐会的时候默默进场埋头大吃', '分类名称8', '发布人8', 'upload/news_headportrait8.jpg', '8', '2025-02-28 13:42:33', '8', '8', '8', 'upload/news_picture8.jpg', '<p>  一段时间以前，一位在港的大陆学生，因为学业的压力、前途的渺茫等诸多原因，选择了自杀。在讨论和反思的潮流中，有一位毕业生在校内网匿名发表了自己的故事。他说，自己当年在学校也曾经面临绝境，一文不名。他选择了做“乞丐学生”，坚持着念完了课程。回忆的一些情节让我印象深刻，比如，平时偷偷住电梯间，蓬头垢面如乞丐;实在很饿，学校举办餐会的时候默默进场埋头大吃。</p><p>“峣峣者易折，皎皎者易污。”能够从内地高校到香港读书的学子，都是一些很优秀的年轻人。不知道曾经高居象牙塔的书生，怎样狠下心，咬牙面对那一个天渊般的落差，以及旁人的目光和议论。</p><p>  说到这里，很像一个《读者》式的励志故事。但是这种励志故事从来就不缺乏感动人的力量，因为虽然光明的尾巴不是人人都能够拥有，但是人人都有梦想，面对实现过程中的困难，其奋斗或者说挣扎，却常常和平凡如你我的人们相遇。</p><p>    《当幸福来敲门/The Pursuit of Happyness》就是这样偶然被看到，又感动了我的电影。黑人克里斯是一名普普通通的医疗器械推销员，妻子忍受不了经济上的压力离开了他，留下5岁的儿子克里斯托夫和他相依为命。克里斯银行账户里只剩下21块钱，因为没钱付房租，他和儿子被撵出了公寓。费尽周折，克里斯赢得了在一家着名股票投资公司实习的机会，但是实习期间没有薪水，而且最终只有一人可以成功进入公司。</p><p>    学妹曾经告诉我一个故事，让我每次想到都觉得莫名恐怖。她说，她硕士毕业去广东求职，一个中学要招几个老师，结果南来北往的硕士博士挤了快有一个礼堂。可想而知，竞争有多么残酷。看来，中外求职者都面临着同样的挑战。但是克里斯和许多“80后”的大学毕业生不同，他更加坚韧:为了节省时间，上班时候不喝水，以避免上厕所。以疯狂的速度给客户打电话，打完一个，直接按挂机键就拨下一个电话。白天，克里斯忍受着一次又一次被拒绝的失望，带着微笑在公司和客户之间穿梭。回家，则要带着儿子穿过污秽的街道，忍受房东的咆哮。</p><p>    终于，交不起房租的父子俩流落街头。克里斯和儿子在午夜地铁里相对无言，儿子不能理解为什么不能回家住，爸爸却开始玩游戏:“我们通过时光机，到达古代了!”儿子立刻兴奋地配合起来，环顾左右。父子俩在“恐龙”的追杀下，逃到了一个“山洞”里，“山洞”是什么呢，其实是一间男厕所。克里斯搂着熟睡的儿子，坐靠在厕所的墙面。午夜的灯光很惨白，这个消瘦的、营养不良的父亲，默默地流下了泪水。</p><p>    父子俩依旧为了幸福到来而努力。他们开始住收容所，面对有限的床位，这个奔跑起来像猎豹一样的人，有时候得把草原上的爆发力运用到打架上面来。儿子在简陋的收容所床上睡着了，父亲还在埋头修理推销的医疗器械，或者翻那本厚厚的笔试全书。</p><p>   钱包磨损得厉害，而且，太瘪了，每张钱都很熟悉。老板要借5块钱，犹豫再三，摩挚着纸币，最终还是把钱送了出去。卖血。鲜血在塑料袋里面渗开，那是一个男人所能奉献的最后。拿着卖血的钱，克里斯仍然去买电子元件。一点点的希望，都要去坚持。</p><p>对于父母，最心酸的事儿是什么呢?就是子女的一点可怜的愿望得不到满足。克里斯托夫的惟一的玩偶“美国英雄”，在一次挤车的过程中掉到了地上。5岁的男孩悲伤欲绝，克里斯坚硬的表情下，读出的是面对困难的凶狠和惨痛。但是，无论多么深切的无望，都没有摧毁父子间的亲情与他们的信念，他们相信幸福总会落到自己的身上。“你是个好爸爸”，克里斯托夫跟着爸爸四处流浪，可是孩子的心灵，衡量的砝码和天使是—样的。</p><p>  克里斯最终成为了投资公司的员工，看似冷漠的白人老板们，此时显出他们的些微温情。他忍住了泪水，颤抖着拿起自己的物品，走入了茫茫人海。在熙熙攘攘的人群中间，克里斯举起手，为自己鼓掌，那无声的，一下下重重的掌声，是在为自己喝彩。其实，克里斯托夫的“美国英雄”并没有失落。</p><p>  这是一个非常典型的“美国梦”:一个人通过自己的努力，可以实现自己的梦想，幸福，会来敲门。很多人往往会关注对于梦想的树立，而往往忽略过程的艰辛。特别是，当面对一个看似无望的现实的时候，有多少人会坚持，多少人会放弃呢?生活总是在不断地修正，并且提醒我们，顺应大潮的人总是较有可能抵达成功的彼岸。可是，确实是有些人，愿意逆流而上。我相信，这是导演对于逆行者的一点鼓励。</p><p>那个香港的匿名毕业生后来博士毕业，找到了一份不错的工作，有了漂亮的妻子和可爱的孩子。这个强人在帖子里说，有什么坚持不下来的呢?只要有梦想</p>');

-- ----------------------------
-- Table structure for newstype
-- ----------------------------
DROP TABLE IF EXISTS `newstype`;
CREATE TABLE `newstype` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告信息分类';

-- ----------------------------
-- Records of newstype
-- ----------------------------
INSERT INTO `newstype` VALUES ('1', '2025-02-28 13:42:33', '分类名称1');
INSERT INTO `newstype` VALUES ('2', '2025-02-28 13:42:33', '分类名称2');
INSERT INTO `newstype` VALUES ('3', '2025-02-28 13:42:33', '分类名称3');
INSERT INTO `newstype` VALUES ('4', '2025-02-28 13:42:33', '分类名称4');
INSERT INTO `newstype` VALUES ('5', '2025-02-28 13:42:33', '分类名称5');
INSERT INTO `newstype` VALUES ('6', '2025-02-28 13:42:33', '分类名称6');
INSERT INTO `newstype` VALUES ('7', '2025-02-28 13:42:33', '分类名称7');
INSERT INTO `newstype` VALUES ('8', '2025-02-28 13:42:33', '分类名称8');

-- ----------------------------
-- Table structure for popupremind
-- ----------------------------
DROP TABLE IF EXISTS `popupremind`;
CREATE TABLE `popupremind` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '发布人id',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '个人' COMMENT '类型',
  `brief` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `remindtime` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='弹窗提醒';

-- ----------------------------
-- Records of popupremind
-- ----------------------------
INSERT INTO `popupremind` VALUES ('1', '2025-02-28 13:42:33', '1', '标题1', '个人', '简介1', '内容1', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('2', '2025-02-28 13:42:33', '2', '标题2', '个人', '简介2', '内容2', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('3', '2025-02-28 13:42:33', '3', '标题3', '个人', '简介3', '内容3', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('4', '2025-02-28 13:42:33', '4', '标题4', '个人', '简介4', '内容4', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('5', '2025-02-28 13:42:33', '5', '标题5', '个人', '简介5', '内容5', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('6', '2025-02-28 13:42:33', '6', '标题6', '个人', '简介6', '内容6', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('7', '2025-02-28 13:42:33', '7', '标题7', '个人', '简介7', '内容7', '2025-02-28 13:42:33');
INSERT INTO `popupremind` VALUES ('8', '2025-02-28 13:42:33', '8', '标题8', '个人', '简介8', '内容8', '2025-02-28 13:42:33');

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `refid` bigint DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';

-- ----------------------------
-- Records of storeup
-- ----------------------------

-- ----------------------------
-- Table structure for systemintro
-- ----------------------------
DROP TABLE IF EXISTS `systemintro`;
CREATE TABLE `systemintro` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统简介';

-- ----------------------------
-- Records of systemintro
-- ----------------------------
INSERT INTO `systemintro` VALUES ('1', '2025-02-28 13:42:33', '系统简介', 'SYSTEM INTRODUCTION', '在平静的海平面上，每个人都可以成为领航员。但如果只有阳光而没有阴影，只有欢乐而没有痛苦，那就不是完整的人生。就拿最幸福的人来说吧——他的幸福是一团纠结的纱线。痛苦和幸福轮番而至，让我们悲喜交集，甚至死亡都让人生更加可爱。人在生命的严肃时刻，在悲伤与丧亲的阴影下，才最接近真实的自我。在生活和事业的各个方面，才智的功能远不如性格，头脑的功能远不如心性，天分远不如自制力、毅力与教养。我始终认为内心开始过严肃生活的人，他外在的生活会开始变得更为俭朴。在一个奢侈浪费的年代，但愿我能让世人了解：人类真正的需求是多么的稀少。不重蹈覆辙才是真正的醒悟。比别人优秀并无任何高贵之处，真正的高贵在于超越从前的自我。', 'upload/systemintro_picture1.jpg', 'upload/systemintro_picture2.jpg', 'upload/systemintro_picture3.jpg');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COMMENT='管理员表';

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1', 'admin', 'admin', 'upload/image1.jpg', '管理员', '2025-02-28 13:42:33');

-- ----------------------------
-- Table structure for weather
-- ----------------------------
DROP TABLE IF EXISTS `weather`;
CREATE TABLE `weather` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `datetime` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间日期',
  `weather` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '天气',
  `low` int DEFAULT NULL COMMENT '最低温',
  `height` int DEFAULT NULL COMMENT '最高温',
  `temperature` int DEFAULT NULL COMMENT '温度%',
  `wind` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '风向',
  `ultravioletlight` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '紫外线',
  `airquality` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '空气质量',
  `pm` int DEFAULT NULL COMMENT 'PM',
  `city` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '城市',
  `laiyuan` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '来源',
  `storeupnum` int DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=172 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='城市天气';

-- ----------------------------
-- Records of weather
-- ----------------------------
INSERT INTO `weather` VALUES ('5', '2024-10-25 17:27:50', '2024-10-25', '多云', '23', '30', '42', '北风 5级', '弱', '良', '28', '珠海', 'https://www.tianqi.com/zhuhai/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('6', '2024-10-25 17:27:54', '2024-11-08', '多云', '23', '26', '39', '东北风 4级', '强', '35优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('7', '2024-10-25 17:27:58', '2024-11-07', '阴', '22', '24', '45', '东北风 3级', '最弱', '41优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('8', '2024-10-25 17:28:02', '2024-11-06', '阴', '23', '26', '38', '东北风 3级', '最弱', '33优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('9', '2024-10-25 17:28:07', '2024-11-05', '多云转阴', '22', '26', '38', '东北风 3级', '中等', '42优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('10', '2024-10-25 17:28:10', '2024-11-08', '多云', '22', '28', '24', '北风 4级', '弱', '33优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('11', '2024-10-25 17:28:15', '2024-11-07', '阴', '22', '27', '28', '北风 3级', '最弱', '45优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('12', '2024-10-25 17:28:19', '2024-11-08', '多云', '23', '29', '24', '东北风 3级', '强', '32优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('13', '2024-10-25 17:28:23', '2024-11-07', '阴', '22', '27', '28', '北风 2级', '最弱', '44优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('14', '2024-10-25 17:28:26', '2024-11-08', '多云', '22', '28', '23', '东北风 4级', '弱', '32优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('15', '2024-10-25 17:28:29', '2024-11-07', '阴', '22', '27', '27', '北风 3级', '最弱', '45优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('16', '2024-10-25 17:28:34', '2024-11-08', '多云', '22', '27', '37', '东北风 3级', '中等', '36优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('17', '2024-10-25 17:28:38', '2024-11-08', '多云', '21', '27', '28', '东北风 3级', '中等', '34优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('18', '2024-10-25 17:28:42', '2024-11-07', '阴转多云', '21', '25', '32', '北风 2级', '最弱', '41优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('19', '2024-10-25 17:28:46', '2024-11-06', '阴', '21', '27', '26', '北风 3级', '最弱', '34优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('20', '2024-10-25 17:28:50', '2024-11-05', '阴', '20', '26', '29', '北风 3级', '最弱', '42优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('21', '2024-10-25 17:28:55', '2024-11-04', '阴转多云', '21', '27', '31', '北风 3级', '最弱', '41优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('22', '2024-10-25 17:28:58', '2024-11-03', '多云转阴', '21', '27', '41', '北风 4级', '中等', '40优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('23', '2024-10-25 17:29:03', '2024-11-02', '阴', '20', '28', '45', '北风 4级', '最弱', '36优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('24', '2024-10-25 17:29:07', '2024-11-01', '阴转多云', '17', '27', '37', '北风 4级', '最弱', '41优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('25', '2024-10-25 17:29:10', '2024-10-31', '晴转多云', '17', '27', '42', '北风 3级', '很强', '50优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('26', '2024-10-25 17:29:13', '2024-10-30', '多云', '19', '27', '55', '北风 2级', '很强', '49优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('27', '2024-10-25 17:29:17', '2024-10-29', '多云', '21', '27', '62', '北风 3级', '弱', '55良', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('28', '2024-10-25 17:29:21', '2024-10-28', '阴', '21', '25', '56', '北风 3级', '最弱', '54良', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('29', '2024-10-25 17:29:25', '2024-10-27', '小雨转阴', '22', '29', '39', '北风 3级', '强', '优', '20', '江门', 'https://www.tianqi.com/jiangmen/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('30', '2024-10-25 17:29:29', '2024-10-26', '多云转中雨', '23', '27', '39', '东北风 4级', '强', '优', '20', '江门', 'https://www.tianqi.com/jiangmen/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('31', '2024-10-25 17:29:33', '2024-10-25', '多云', '21', '30', '39', '北风 4级', '弱', '良', '23', '江门', 'https://www.tianqi.com/jiangmen/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('32', '2024-10-25 17:29:37', '2024-11-07', '阴', '21', '24', '40', '东北风 2级', '最弱', '43优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('33', '2024-10-25 17:29:40', '2024-11-06', '阴', '21', '27', '34', '东北风 3级', '最弱', '35优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('34', '2024-10-25 17:29:44', '2024-11-05', '多云转阴', '21', '27', '35', '东北风 3级', '强', '46优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('35', '2024-10-25 17:29:46', '2024-11-04', '阴', '21', '26', '38', '东北风 3级', '最弱', '43优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('36', '2024-10-25 17:29:49', '2024-11-03', '阴', '22', '26', '47', '东北风 4级', '弱', '40优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('37', '2024-10-25 17:29:54', '2024-11-02', '阴', '21', '28', '46', '北风 4级', '最弱', '39优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('38', '2024-10-25 17:29:55', '2024-11-01', '阴', '18', '27', '40', '北风 4级', '最弱', '42优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('39', '2024-10-25 17:29:59', '2024-10-31', '晴', '18', '28', '50', '北风 3级', '强', '46优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('40', '2024-10-25 17:30:03', '2024-10-30', '多云转晴', '20', '28', '58', '东北风 2级', '强', '42优', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('41', '2024-10-25 17:30:07', '2024-10-29', '多云转阴', '21', '28', '60', '东北风 2级', '弱', '52良', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('42', '2024-10-25 17:30:10', '2024-10-28', '多云转阴', '21', '28', '60', '东北风 3级', '弱', '51良', '26', '深圳', 'https://www.tianqi.com/tianqi/shenzhen/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('43', '2024-10-25 17:30:15', '2024-10-27', '小雨转阴', '22', '30', '47', '东北风 2级', '强', '优', '27', '深圳', 'https://www.tianqi.com/shenzhen/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('44', '2024-10-25 17:30:18', '2024-10-26', '多云转小雨', '23', '28', '47', '东北风 3级', '强', '优', '27', '深圳', 'https://www.tianqi.com/shenzhen/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('45', '2024-10-25 17:30:21', '2024-10-25', '多云', '23', '31', '42', '东北风 4级', '很弱', '良', '28', '深圳', 'https://www.tianqi.com/shenzhen/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('46', '2024-10-25 17:30:25', '2024-11-06', '阴', '21', '28', '25', '北风 3级', '最弱', '38优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('47', '2024-10-25 17:30:30', '2024-11-05', '阴', '20', '27', '27', '北风 3级', '最弱', '41优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('48', '2024-10-25 17:30:32', '2024-11-04', '阴转多云', '21', '27', '29', '北风 3级', '最弱', '42优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('49', '2024-10-25 17:30:36', '2024-11-03', '多云转阴', '22', '27', '40', '北风 4级', '强', '41优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('50', '2024-10-25 17:30:39', '2024-11-02', '阴', '20', '29', '47', '北风 3级', '强', '44优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('51', '2024-10-25 17:30:43', '2024-11-01', '多云', '18', '28', '37', '北风 4级', '中等', '41优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('52', '2024-10-25 17:30:47', '2024-10-31', '晴转多云', '18', '27', '40', '北风 3级', '很强', '47优', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('53', '2024-10-25 17:30:51', '2024-10-30', '多云转晴', '19', '28', '53', '北风 3级', '中等', '52良', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('54', '2024-10-25 17:30:55', '2024-10-29', '小雨转多云', '21', '28', '63', '北风 3级', '弱', '60良', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('55', '2024-10-25 17:30:58', '2024-10-28', '阴', '21', '25', '56', '北风 4级', '最弱', '57良', '26', '佛山', 'https://www.tianqi.com/tianqi/foshan/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('56', '2024-10-25 17:31:03', '2024-10-27', '小雨转阴', '22', '30', '35', '北风 3级', '强', '优', '19', '佛山', 'https://www.tianqi.com/foshan/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('57', '2024-10-25 17:31:07', '2024-10-26', '多云', '23', '29', '36', '北风 3级', '强', '优', '16', '佛山', 'https://www.tianqi.com/foshan/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('58', '2024-10-25 17:31:10', '2024-10-25', '晴', '21', '30', '39', '北风 4级', '很弱', '优', '20', '佛山', 'https://www.tianqi.com/foshan/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('59', '2024-10-25 17:31:13', '2024-11-06', '阴', '21', '29', '26', '东北风 3级', '最弱', '37优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('60', '2024-10-25 17:31:15', '2024-11-05', '多云', '20', '28', '29', '北风 2级', '最弱', '45优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('61', '2024-10-25 17:31:19', '2024-11-04', '阴转多云', '21', '27', '31', '东北风 3级', '最弱', '42优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('62', '2024-10-25 17:31:23', '2024-11-03', '多云转阴', '22', '28', '40', '东北风 3级', '强', '44优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('63', '2024-10-25 17:31:27', '2024-11-02', '阴', '19', '30', '44', '北风 4级', '最弱', '39优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('64', '2024-10-25 17:31:31', '2024-11-01', '阴转多云', '18', '28', '37', '北风 4级', '最弱', '44优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('65', '2024-10-25 17:31:35', '2024-10-31', '晴转多云', '18', '28', '43', '北风 2级', '很强', '50优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('66', '2024-10-25 17:31:39', '2024-10-30', '晴', '18', '29', '49', '北风 2级', '很强', '50优', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('67', '2024-10-25 17:31:43', '2024-10-29', '多云', '21', '29', '52', '北风 2级', '强', '56良', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('68', '2024-10-25 17:31:46', '2024-10-28', '阴', '22', '28', '55', '东北风 3级', '弱', '55良', '26', '东莞', 'https://www.tianqi.com/tianqi/dongguan/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('69', '2024-10-25 17:31:49', '2024-10-27', '多云转阴', '22', '31', '46', '东北风 3级', '中等', '优', '25', '东莞', 'https://www.tianqi.com/dongguan/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('70', '2024-10-25 17:31:53', '2024-10-26', '小雨转中雨', '23', '29', '45', '东北风 3级', '强', '优', '21', '东莞', 'https://www.tianqi.com/dongguan/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('71', '2024-10-25 17:31:57', '2024-10-25', '多云', '22', '29', '36', '东北风 4级', '很弱', '优', '20', '东莞', 'https://www.tianqi.com/dongguan/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('72', '2024-10-25 17:32:01', '2024-11-06', '阴', '21', '28', '27', '北风 3级', '最弱', '38优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('73', '2024-10-25 17:32:05', '2024-11-05', '阴', '20', '27', '28', '北风 3级', '最弱', '42优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('74', '2024-10-25 17:32:09', '2024-11-04', '阴', '20', '27', '30', '北风 3级', '最弱', '42优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('75', '2024-10-25 17:32:13', '2024-11-03', '多云转阴', '21', '27', '41', '北风 4级', '强', '43优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('76', '2024-10-25 17:32:17', '2024-11-02', '阴', '20', '29', '42', '北风 4级', '最弱', '38优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('77', '2024-10-25 17:32:22', '2024-11-01', '多云', '18', '27', '39', '北风 4级', '中等', '42优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('78', '2024-10-25 17:32:26', '2024-10-31', '晴转多云', '18', '27', '40', '北风 3级', '很强', '47优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('79', '2024-10-25 17:32:30', '2024-10-30', '多云转晴', '19', '27', '52', '北风 3级', '强', '46优', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('80', '2024-10-25 17:32:34', '2024-10-29', '多云', '21', '27', '62', '北风 3级', '弱', '60良', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('81', '2024-10-25 17:32:38', '2024-10-28', '阴', '21', '25', '57', '北风 3级', '最弱', '53良', '26', '广州', 'https://www.tianqi.com/tianqi/guangzhou/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('82', '2024-10-25 17:32:42', '2024-10-27', '小雨转阴', '22', '30', '38', '北风 3级', '强', '优', '23', '广州', 'https://www.tianqi.com/guangzhou/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('83', '2024-10-25 17:32:45', '2024-10-26', '多云', '22', '28', '38', '北风 3级', '强', '优', '23', '广州', 'https://www.tianqi.com/guangzhou/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('84', '2024-10-25 17:32:48', '2024-10-25', '晴', '21', '31', '33', '北风 4级', '弱', '优', '21', '广州', 'https://www.tianqi.com/guangzhou/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('85', '2024-10-25 17:32:52', '2024-11-04', '阴', '22', '25', '42', '东北风 4级', '最弱', '39优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('86', '2024-10-25 17:32:56', '2024-11-03', '风转阴', '23', '26', '54', '北风 4级', '中等', '37优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('87', '2024-10-25 17:33:00', '2024-11-02', '风', '23', '26', '49', '北风 5级', '最弱', '36优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('88', '2024-10-25 17:33:04', '2024-11-01', '风', '21', '26', '43', '北风 5级', '最弱', '42优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('89', '2024-10-25 17:33:08', '2024-10-31', '晴转多云', '21', '26', '54', '北风 3级', '强', '50优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('90', '2024-10-25 17:33:12', '2024-10-30', '多云转晴', '22', '26', '60', '东北风 2级', '强', '45优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('91', '2024-10-25 17:33:16', '2024-10-29', '阴', '23', '27', '61', '北风 3级', '最弱', '51良', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('92', '2024-10-25 17:33:19', '2024-10-28', '阴', '23', '27', '63', '东北风 4级', '最弱', '43优', '26', '珠海', 'https://www.tianqi.com/tianqi/zhuhai/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('93', '2024-10-25 17:33:24', '2024-10-27', '小雨', '24', '28', '42', '东北风 3级', '弱', '优', '28', '珠海', 'https://www.tianqi.com/zhuhai/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('94', '2024-10-25 17:33:26', '2024-10-26', '多云转小雨', '24', '28', '43', '东北风 4级', '强', '优', '27', '珠海', 'https://www.tianqi.com/zhuhai/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('96', '2024-10-25 17:35:54', '2024-11-08', '多云', '22', '28', '27', '东北风 3级', '强', '35优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('97', '2024-10-25 17:36:32', '2024-11-06', '阴', '22', '28', '27', '东北风 3级', '最弱', '35优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('98', '2024-10-25 17:36:35', '2024-11-05', '多云转阴', '21', '27', '30', '北风 3级', '中等', '43优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('99', '2024-10-25 17:36:39', '2024-11-04', '阴转多云', '21', '27', '33', '东北风 3级', '最弱', '41优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('100', '2024-10-25 17:36:42', '2024-11-03', '多云转阴', '22', '28', '41', '东北风 4级', '强', '40优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('101', '2024-10-25 17:36:45', '2024-11-02', '阴', '20', '28', '42', '北风 4级', '最弱', '36优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('102', '2024-10-25 17:36:49', '2024-11-01', '多云', '17', '27', '36', '北风 4级', '最弱', '43优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('103', '2024-10-25 17:36:52', '2024-10-31', '晴转多云', '17', '27', '44', '北风 3级', '很强', '53良', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('104', '2024-10-25 17:36:56', '2024-10-30', '多云', '19', '27', '52', '北风 2级', '很强', '47优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('105', '2024-10-25 17:36:59', '2024-11-08', '多云', '22', '28', '27', '东北风 3级', '强', '35优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('106', '2024-10-25 17:37:03', '2024-11-07', '阴', '22', '25', '32', '东北风 2级', '最弱', '42优', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('107', '2024-10-25 17:37:07', '2024-10-29', '多云', '21', '28', '56', '北风 3级', '最弱', '53良', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('108', '2024-10-25 17:37:10', '2024-10-28', '阴', '22', '26', '56', '东北风 3级', '最弱', '53良', '26', '中山', 'https://www.tianqi.com/tianqi/zhongshan/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('109', '2024-10-25 17:37:14', '2024-10-27', '小雨转阴', '22', '30', '36', '东北风 3级', '很弱', '优', '26', '中山', 'https://www.tianqi.com/zhongshan/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('110', '2024-10-25 17:37:17', '2024-10-26', '多云转小雨', '22', '29', '36', '东北风 4级', '很弱', '优', '26', '中山', 'https://www.tianqi.com/zhongshan/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('111', '2024-10-25 17:37:21', '2024-10-25', '多云', '22', '31', '36', '北风 4级', '很弱', '优', '26', '中山', 'https://www.tianqi.com/zhongshan/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('112', '2024-10-25 17:38:46', '2024-11-03', '阴', '21', '25', '51', '东北风 4级', '弱', '41优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('113', '2024-10-25 17:38:49', '2024-11-02', '阴', '21', '29', '49', '北风 4级', '最弱', '39优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('114', '2024-10-25 17:38:53', '2024-11-01', '阴转多云', '19', '27', '48', '北风 4级', '最弱', '40优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('115', '2024-10-25 17:38:57', '2024-10-31', '晴转多云', '18', '28', '56', '北风 2级', '很强', '43优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('116', '2024-10-25 17:39:00', '2024-10-30', '多云转晴', '20', '28', '59', '北风 2级', '中等', '44优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('117', '2024-10-25 17:39:03', '2024-11-08', '多云', '18', '27', '35', '东北风 3级', '强', '33优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('118', '2024-10-25 17:39:07', '2024-11-08', '多云', '22', '28', '27', '东北风 3级', '中等', '34优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('119', '2024-10-25 17:39:11', '2024-11-08', '阴', '18', '27', '34', '东北风 3级', '最弱', '33优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('120', '2024-10-25 17:39:16', '2024-11-08', '多云', '22', '24', '54', '东风 4级', '中等', '36优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241108.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('121', '2024-10-25 17:39:19', '2024-11-07', '阴', '22', '24', '54', '东北风 3级', '最弱', '41优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('122', '2024-10-25 17:39:23', '2024-11-06', '阴', '22', '24', '48', '东北风 3级', '最弱', '34优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('123', '2024-10-25 17:39:26', '2024-11-05', '多云转阴', '22', '25', '46', '东北风 3级', '强', '44优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('124', '2024-10-25 17:39:30', '2024-11-04', '阴', '21', '23', '53', '东北风 3级', '最弱', '41优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('125', '2024-10-25 17:39:33', '2024-11-03', '阴', '22', '25', '54', '北风 5级', '最弱', '38优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('126', '2024-10-25 17:39:37', '2024-11-02', '阴转风', '23', '25', '53', '北风 5级', '最弱', '37优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('127', '2024-10-25 17:39:42', '2024-11-01', '多云', '20', '26', '49', '北风 4级', '中等', '41优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('128', '2024-10-25 17:39:46', '2024-10-31', '多云转阴', '20', '27', '62', '北风 3级', '强', '48优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('129', '2024-10-25 17:39:50', '2024-10-30', '多云转晴', '21', '27', '67', '东风 2级', '强', '45优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('130', '2024-10-25 17:39:53', '2024-10-29', '多云转阴', '22', '28', '67', '东北风 2级', '弱', '51良', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('131', '2024-10-25 17:39:57', '2024-10-28', '多云转阴', '22', '28', '68', '东北风 3级', '中等', '48优', '26', '香港', 'https://www.tianqi.com/tianqi/hongkong/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('132', '2024-10-25 17:40:02', '2024-10-27', '小雨', '22', '29', '48', '东风 4级', '很弱', '优', '28', '香港', 'https://www.tianqi.com/hongkong/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('133', '2024-10-25 17:40:06', '2024-10-26', '多云转小雨', '24', '27', '48', '东北风 5级', '很弱', '优', '28', '香港', 'https://www.tianqi.com/hongkong/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('134', '2024-10-25 17:40:10', '2024-10-25', '多云', '21', '28', '51', '北风 5级', '很弱', '良', '28', '香港', 'https://www.tianqi.com/hongkong/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('135', '2024-10-25 17:40:15', '2024-11-07', '多云转阴', '19', '25', '39', '东北风 1级', '最弱', '40优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('136', '2024-10-25 17:40:19', '2024-11-06', '阴', '17', '27', '31', '东北风 2级', '最弱', '33优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('137', '2024-10-25 17:40:23', '2024-11-05', '多云', '16', '26', '33', '东北风 2级', '最弱', '40优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('138', '2024-10-25 17:40:26', '2024-11-04', '阴转多云', '17', '27', '40', '东北风 2级', '最弱', '44优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('139', '2024-10-25 17:40:31', '2024-11-03', '多云转阴', '19', '26', '47', '东北风 2级', '中等', '40优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('140', '2024-10-25 17:40:35', '2024-11-02', '阴转多云', '19', '27', '49', '西北风 3级', '最弱', '34优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('141', '2024-10-25 17:40:38', '2024-11-01', '晴转多云', '17', '26', '44', '西北风 2级', '很强', '40优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('142', '2024-10-25 17:40:42', '2024-10-31', '晴', '17', '26', '53', '北风 1级', '强', '46优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('143', '2024-10-25 17:40:46', '2024-10-30', '多云', '17', '27', '67', '东北风 2级', '弱', '49优', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('144', '2024-10-25 17:40:50', '2024-10-29', '小雨转多云', '20', '27', '81', '西北风 1级', '最弱', '53良', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('145', '2024-10-25 17:40:51', '2024-10-28', '阴', '21', '23', '65', '东北风 2级', '最弱', '52良', '26', '肇庆', 'https://www.tianqi.com/tianqi/zhaoqing/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('146', '2024-10-25 17:40:56', '2024-10-27', '多云转阴', '21', '27', '44', '东北风 2级', '很弱', '优', '13', '肇庆', 'https://www.tianqi.com/zhaoqing/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('147', '2024-10-25 17:40:59', '2024-10-26', '多云', '22', '27', '44', '北风 2级', '很弱', '优', '13', '肇庆', 'https://www.tianqi.com/zhaoqing/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('148', '2024-10-25 17:41:02', '2024-10-25', '晴', '17', '30', '43', '东北风 3级', '中等', '优', '14', '肇庆', 'https://www.tianqi.com/zhaoqing/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('149', '2024-10-25 17:41:04', '2024-11-07', '阴转多云', '21', '25', '31', '北风 2级', '最弱', '40优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('150', '2024-10-25 17:41:09', '2024-11-06', '阴', '21', '27', '26', '北风 3级', '最弱', '34优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('151', '2024-10-25 17:41:12', '2024-11-05', '阴', '20', '26', '29', '北风 3级', '最弱', '40优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('152', '2024-10-25 17:41:17', '2024-11-04', '阴转多云', '21', '27', '31', '北风 3级', '最弱', '39优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('153', '2024-10-25 17:41:19', '2024-11-03', '多云转阴', '21', '27', '41', '北风 4级', '中等', '39优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241103.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('154', '2024-10-25 17:41:27', '2024-11-02', '阴', '20', '28', '45', '北风 4级', '最弱', '35优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241102.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('155', '2024-10-25 17:41:28', '2024-11-01', '阴转多云', '17', '27', '37', '北风 4级', '最弱', '40优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241101.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('156', '2024-10-25 17:41:32', '2024-10-31', '晴转多云', '17', '27', '42', '北风 3级', '很强', '48优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241031.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('157', '2024-10-25 17:41:36', '2024-10-30', '多云', '19', '27', '55', '北风 2级', '很强', '47优', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241030.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('158', '2024-10-25 17:41:40', '2024-10-29', '多云', '21', '27', '62', '北风 3级', '弱', '53良', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('159', '2024-10-25 17:41:44', '2024-10-28', '阴', '21', '25', '56', '北风 3级', '最弱', '51良', '26', '江门', 'https://www.tianqi.com/tianqi/jiangmen/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('160', '2024-10-25 17:41:48', '2024-10-27', '小雨转阴', '22', '29', '39', '北风 3级', '很弱', '优', '28', '江门', 'https://www.tianqi.com/jiangmen/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('161', '2024-10-25 17:41:51', '2024-10-26', '多云转小雨', '23', '27', '39', '东北风 4级', '很弱', '优', '28', '江门', 'https://www.tianqi.com/jiangmen/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('162', '2024-10-25 17:41:56', '2024-10-25', '多云', '22', '29', '39', '北风 4级', '很弱', '良', '28', '江门', 'https://www.tianqi.com/jiangmen/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('163', '2024-10-25 17:41:58', '2024-11-07', '阴', '18', '25', '40', '东北风 2级', '最弱', '39优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241107.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('164', '2024-10-25 17:42:02', '2024-11-06', '多云转阴', '17', '27', '37', '北风 3级', '中等', '33优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241106.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('165', '2024-10-25 17:42:06', '2024-11-05', '多云转阴', '16', '26', '39', '北风 3级', '弱', '40优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241105.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('166', '2024-10-25 17:42:10', '2024-11-04', '阴转多云', '18', '25', '40', '北风 3级', '最弱', '41优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241104.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('167', '2024-10-25 17:42:13', '2024-10-29', '多云', '20', '28', '64', '北风 2级', '中等', '53良', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241029.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('168', '2024-10-25 17:42:16', '2024-10-28', '多云转阴', '22', '29', '68', '北风 3级', '中等', '48优', '26', '惠州', 'https://www.tianqi.com/tianqi/huizhou/20241028.html?qd=tq15', '0');
INSERT INTO `weather` VALUES ('169', '2024-10-25 17:42:19', '2024-10-27', '小雨转阴', '22', '30', '49', '东北风 3级', '很弱', '优', '24', '惠州', 'https://www.tianqi.com/huizhou/houtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('170', '2024-10-25 17:42:21', '2024-10-26', '多云', '23', '28', '49', '东北风 3级', '很弱', '优', '24', '惠州', 'https://www.tianqi.com/huizhou/mingtian/?qd=tq15', '0');
INSERT INTO `weather` VALUES ('171', '2024-10-25 17:42:26', '2024-10-25', '多云', '19', '27', '46', '北风 4级', '很弱', '优', '25', '惠州', 'https://www.tianqi.com/huizhou/?qd=tq15', '0');

-- ----------------------------
-- Table structure for weatherforecast
-- ----------------------------
DROP TABLE IF EXISTS `weatherforecast`;
CREATE TABLE `weatherforecast` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `datetime` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间日期',
  `low` int DEFAULT NULL COMMENT '最低温',
  `height` int DEFAULT NULL COMMENT '最高温',
  `temperature` int DEFAULT NULL COMMENT '温度',
  `pm` int DEFAULT NULL COMMENT 'PM',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='城市天气预测';

-- ----------------------------
-- Records of weatherforecast
-- ----------------------------
INSERT INTO `weatherforecast` VALUES ('1', '2025-02-28 13:42:33', '时间日期1', '1', '1', '1', '1');
INSERT INTO `weatherforecast` VALUES ('2', '2025-02-28 13:42:33', '时间日期2', '2', '2', '2', '2');
INSERT INTO `weatherforecast` VALUES ('3', '2025-02-28 13:42:33', '时间日期3', '3', '3', '3', '3');
INSERT INTO `weatherforecast` VALUES ('4', '2025-02-28 13:42:33', '时间日期4', '4', '4', '4', '4');
INSERT INTO `weatherforecast` VALUES ('5', '2025-02-28 13:42:33', '时间日期5', '5', '5', '5', '5');
INSERT INTO `weatherforecast` VALUES ('6', '2025-02-28 13:42:33', '时间日期6', '6', '6', '6', '6');
INSERT INTO `weatherforecast` VALUES ('7', '2025-02-28 13:42:33', '时间日期7', '7', '7', '7', '7');
INSERT INTO `weatherforecast` VALUES ('8', '2025-02-28 13:42:33', '时间日期8', '8', '8', '8', '8');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户姓名',
  `xingbie` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `youxiang` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `shoujihao` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `touxiang` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES ('11', '2025-02-28 13:42:33', '用户账号1', '123456', '用户姓名1', '男', '年龄1', '773890001@qq.com', '13823888881', 'upload/yonghu_touxiang1.jpg');
INSERT INTO `yonghu` VALUES ('12', '2025-02-28 13:42:33', '用户账号2', '123456', '用户姓名2', '男', '年龄2', '773890002@qq.com', '13823888882', 'upload/yonghu_touxiang2.jpg');
INSERT INTO `yonghu` VALUES ('13', '2025-02-28 13:42:33', '用户账号3', '123456', '用户姓名3', '男', '年龄3', '773890003@qq.com', '13823888883', 'upload/yonghu_touxiang3.jpg');
INSERT INTO `yonghu` VALUES ('14', '2025-02-28 13:42:33', '用户账号4', '123456', '用户姓名4', '男', '年龄4', '773890004@qq.com', '13823888884', 'upload/yonghu_touxiang4.jpg');
INSERT INTO `yonghu` VALUES ('15', '2025-02-28 13:42:33', '用户账号5', '123456', '用户姓名5', '男', '年龄5', '773890005@qq.com', '13823888885', 'upload/yonghu_touxiang5.jpg');
INSERT INTO `yonghu` VALUES ('16', '2025-02-28 13:42:33', '用户账号6', '123456', '用户姓名6', '男', '年龄6', '773890006@qq.com', '13823888886', 'upload/yonghu_touxiang6.jpg');
INSERT INTO `yonghu` VALUES ('17', '2025-02-28 13:42:33', '用户账号7', '123456', '用户姓名7', '男', '年龄7', '773890007@qq.com', '13823888887', 'upload/yonghu_touxiang7.jpg');
INSERT INTO `yonghu` VALUES ('18', '2025-02-28 13:42:33', '用户账号8', '123456', '用户姓名8', '男', '年龄8', '773890008@qq.com', '13823888888', 'upload/yonghu_touxiang8.jpg');
