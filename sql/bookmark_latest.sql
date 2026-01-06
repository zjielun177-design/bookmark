/*
 Navicat Premium Dump SQL

 Source Server         : ruoyi
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : ruoyi

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 19/08/2025 10:23:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bookmark_folder
-- ----------------------------
DROP TABLE IF EXISTS `bookmark_folder`;
CREATE TABLE `bookmark_folder`  (
  `folder_id` bigint NOT NULL AUTO_INCREMENT COMMENT '分组ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分组名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父分组ID',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`folder_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 121 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '收藏夹分组表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bookmark_folder
-- ----------------------------
INSERT INTO `bookmark_folder` VALUES (101, 1, '娱乐', 0, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (102, 1, '视频', 101, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (104, 1, '游戏', 101, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (105, 1, '短视频', 102, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (106, 1, '视频软件', 102, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (114, 1, '学习', 0, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (115, 1, 'Java学习网站', 114, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (116, 1, 'python学习网站', 114, '', NULL, '', NULL, NULL);
INSERT INTO `bookmark_folder` VALUES (117, 1, '其他语言', 114, '', '2025-08-18 10:48:54', '', '2025-08-18 10:48:54', NULL);
INSERT INTO `bookmark_folder` VALUES (120, 1, '聊天', 101, '', NULL, '', NULL, NULL);

-- ----------------------------
-- Table structure for bookmark_item
-- ----------------------------
DROP TABLE IF EXISTS `bookmark_item`;
CREATE TABLE `bookmark_item`  (
  `item_id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏项ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `folder_id` bigint NOT NULL COMMENT '所属分组ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '网址',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '注释',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`item_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_folder_id`(`folder_id` ASC) USING BTREE,
  INDEX `idx_title`(`title` ASC) USING BTREE,
  INDEX `idx_url`(`url`(255) ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 157 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '收藏项表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bookmark_item
-- ----------------------------
INSERT INTO `bookmark_item` VALUES (117, 1, 115, 'Java SE 上', 'https://www.bilibili.com/video/BV17F411T7Ao/?spm_id_from=333.1007.top_right_bar_window_custom_collection.content.click', '黑马阿玮Java上', '', '2025-08-18 10:48:54', '', '2025-08-18 10:48:54');
INSERT INTO `bookmark_item` VALUES (118, 1, 116, 'python学习网站', 'https://4399.com', NULL, '', '2025-08-18 10:48:54', '', '2025-08-18 10:48:54');
INSERT INTO `bookmark_item` VALUES (119, 1, 117, 'c++', 'https://4399.com', NULL, '', '2025-08-18 10:48:54', '', '2025-08-18 10:48:54');
INSERT INTO `bookmark_item` VALUES (120, 1, 117, 'go', 'https://4399.com', NULL, '', '2025-08-18 10:48:54', '', '2025-08-18 10:48:54');
INSERT INTO `bookmark_item` VALUES (121, 1, 104, 'PUBG', 'https://pubg.com', 'PUBG官网', '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (122, 1, 115, 'Java SE 上', 'https://www.bilibili.com/video/BV17F411T7Ao/?spm_id_from=333.1007.top_right_bar_window_custom_collection.content.click', '黑马阿玮Java上', '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (123, 1, 116, 'python学习网站', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (124, 1, 117, 'c++', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (125, 1, 117, 'go', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (126, 1, 104, 'PUBG', 'https://pubg.com', 'PUBG官网', '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (127, 1, 115, 'Java SE 上', 'https://www.bilibili.com/video/BV17F411T7Ao/?spm_id_from=333.1007.top_right_bar_window_custom_collection.content.click', '黑马阿玮Java上', '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (128, 1, 116, 'python学习网站', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (129, 1, 117, 'c++', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (130, 1, 117, 'go', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:49:37');
INSERT INTO `bookmark_item` VALUES (131, 1, 106, '腾讯视频', 'https://v.qq.com/', NULL, '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (132, 1, 105, '抖音', 'https://douyin.com/', NULL, '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (133, 1, 104, 'PUBG2', 'https://pubg.com', 'PUBG官网', '', '2025-08-18 10:49:37', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (134, 1, 115, 'Java SE 上2', 'https://www.bilibili.com/video/BV17F411T7Ao/?spm_id_from=333.1007.top_right_bar_window_custom_collection.content.click', '黑马阿玮Java上', '', '2025-08-18 10:49:37', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (135, 1, 116, 'python学习网站2', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (136, 1, 117, 'c++2', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (137, 1, 117, 'go2', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (138, 1, 106, '腾讯视频2', 'https://v.qq.com/', NULL, '', '2025-08-18 10:56:24', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (139, 1, 105, '抖音2', 'https://douyin.com/', NULL, '', '2025-08-18 10:56:24', '', '2025-08-18 10:56:24');
INSERT INTO `bookmark_item` VALUES (140, 1, 104, 'PUBG3', 'https://pubg.com', 'PUBG官网', '', '2025-08-18 10:49:37', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (141, 1, 115, 'Java SE 上3', 'https://www.bilibili.com/video/BV17F411T7Ao/?spm_id_from=333.1007.top_right_bar_window_custom_collection.content.click', '黑马阿玮Java上', '', '2025-08-18 10:49:37', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (142, 1, 116, 'python学习网站3', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (143, 1, 117, 'c++3', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (144, 1, 117, 'go3', 'https://4399.com', NULL, '', '2025-08-18 10:49:37', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (145, 1, 106, '腾讯视频3', 'https://v.qq.com/', NULL, '', '2025-08-18 17:33:31', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (146, 1, 105, '抖音3', 'https://douyin.com/', NULL, '', '2025-08-18 17:33:31', '', '2025-08-18 17:33:31');
INSERT INTO `bookmark_item` VALUES (147, 1, 105, '抖音', 'https://douyin.com', NULL, '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (150, 1, 106, '爱奇艺', 'https://iqy.com', '', '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (151, 1, 105, '抖音4', 'https://douyin.com', NULL, '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (152, 1, 105, '抖音5', 'https://douyin.com', NULL, '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (153, 1, 105, '抖音7', 'https://douyin.com', '', '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (154, 1, 105, '抖音8', 'https://douyin.com', '', '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (155, 1, 105, '抖音', 'https://456.com', '', '', NULL, '', NULL);
INSERT INTO `bookmark_item` VALUES (156, 1, 117, 'vue3', 'https://douyin.com', NULL, '', NULL, '', NULL);

-- ----------------------------
-- Table structure for bookmark_item_tag
-- ----------------------------
DROP TABLE IF EXISTS `bookmark_item_tag`;
CREATE TABLE `bookmark_item_tag`  (
  `item_id` bigint NOT NULL COMMENT '收藏项ID',
  `tag_id` bigint NOT NULL COMMENT '标签ID',
  PRIMARY KEY (`item_id`, `tag_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '收藏项-标签关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bookmark_item_tag
-- ----------------------------

-- ----------------------------
-- Table structure for bookmark_tag
-- ----------------------------
DROP TABLE IF EXISTS `bookmark_tag`;
CREATE TABLE `bookmark_tag`  (
  `tag_id` bigint NOT NULL AUTO_INCREMENT COMMENT '标签ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标签名称',
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#409EFF' COMMENT '标签颜色',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`tag_id`) USING BTREE,
  UNIQUE INDEX `uk_user_name`(`user_id` ASC, `name` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '标签表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bookmark_tag
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '触发器详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-08-12 16:03:33', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 201 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '网络收藏夹', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-08-12 16:03:33', 'admin', '2025-08-13 09:00:23');
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '用户', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-08-12 16:03:33', 'admin', '2025-08-13 09:01:47');
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-08-12 16:03:33', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '管理员', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-08-12 16:03:33', 'admin', '2025-08-13 09:04:16');
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-08-12 16:03:33', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '普通用户', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-08-12 16:03:33', 'admin', '2025-08-13 09:05:23');
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-08-12 16:03:33', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-08-12 16:03:33', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-08-12 16:03:33', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-08-12 16:03:33', '', NULL);
INSERT INTO `sys_dept` VALUES (200, 100, '0,100', '网络收藏夹', 0, NULL, NULL, NULL, '0', '2', 'admin', '2025-08-13 08:59:50', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '停用状态');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '登录状态列表');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-08-12 16:03:33', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 289 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 16:05:20');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 16:15:04');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 16:15:09');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 16:15:24');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 16:27:04');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 16:43:04');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 16:48:53');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 16:52:03');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码已失效', '2025-08-12 16:56:19');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 16:56:24');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 17:04:31');
INSERT INTO `sys_logininfor` VALUES (111, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-12 17:14:55');
INSERT INTO `sys_logininfor` VALUES (112, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 17:15:03');
INSERT INTO `sys_logininfor` VALUES (113, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 17:15:39');
INSERT INTO `sys_logininfor` VALUES (114, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 17:15:44');
INSERT INTO `sys_logininfor` VALUES (115, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 17:23:12');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 17:23:28');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 17:26:49');
INSERT INTO `sys_logininfor` VALUES (118, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-12 17:27:02');
INSERT INTO `sys_logininfor` VALUES (119, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '您的账号正在审核中，请等待管理员审核通过后再登录', '2025-08-12 17:27:10');
INSERT INTO `sys_logininfor` VALUES (120, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-12 17:27:14');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 17:27:32');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-12 17:28:07');
INSERT INTO `sys_logininfor` VALUES (123, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户已封禁，请联系管理员', '2025-08-12 17:28:15');
INSERT INTO `sys_logininfor` VALUES (124, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户已封禁，请联系管理员', '2025-08-12 17:28:22');
INSERT INTO `sys_logininfor` VALUES (125, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-12 17:29:06');
INSERT INTO `sys_logininfor` VALUES (126, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户已封禁，请联系管理员', '2025-08-12 17:29:14');
INSERT INTO `sys_logininfor` VALUES (127, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '您的账号正在审核中，请等待管理员审核通过后再登录', '2025-08-12 17:29:21');
INSERT INTO `sys_logininfor` VALUES (128, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '您的账号正在审核中，请等待管理员审核通过后再登录', '2025-08-12 17:29:25');
INSERT INTO `sys_logininfor` VALUES (129, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '您的账号正在审核中，请等待管理员审核通过后再登录', '2025-08-12 17:29:28');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-12 17:29:36');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-12 17:29:43');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 08:55:49');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 08:56:06');
INSERT INTO `sys_logininfor` VALUES (134, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-13 08:56:22');
INSERT INTO `sys_logininfor` VALUES (135, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 08:56:31');
INSERT INTO `sys_logininfor` VALUES (136, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 08:57:19');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 08:57:36');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 09:06:15');
INSERT INTO `sys_logininfor` VALUES (139, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 09:06:36');
INSERT INTO `sys_logininfor` VALUES (140, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 09:07:01');
INSERT INTO `sys_logininfor` VALUES (141, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 13:54:15');
INSERT INTO `sys_logininfor` VALUES (142, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:17:49');
INSERT INTO `sys_logininfor` VALUES (143, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:17:54');
INSERT INTO `sys_logininfor` VALUES (144, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:18:56');
INSERT INTO `sys_logininfor` VALUES (145, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:19:00');
INSERT INTO `sys_logininfor` VALUES (146, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:27:27');
INSERT INTO `sys_logininfor` VALUES (147, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:27:41');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:32:02');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:32:07');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:32:31');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:32:36');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:32:54');
INSERT INTO `sys_logininfor` VALUES (153, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-13 14:32:58');
INSERT INTO `sys_logininfor` VALUES (154, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:33:02');
INSERT INTO `sys_logininfor` VALUES (155, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 14:50:00');
INSERT INTO `sys_logininfor` VALUES (156, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 14:50:04');
INSERT INTO `sys_logininfor` VALUES (157, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 15:42:52');
INSERT INTO `sys_logininfor` VALUES (158, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 15:43:17');
INSERT INTO `sys_logininfor` VALUES (159, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 15:43:21');
INSERT INTO `sys_logininfor` VALUES (160, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 15:44:46');
INSERT INTO `sys_logininfor` VALUES (161, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 15:44:50');
INSERT INTO `sys_logininfor` VALUES (162, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 15:45:23');
INSERT INTO `sys_logininfor` VALUES (163, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 15:45:36');
INSERT INTO `sys_logininfor` VALUES (164, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 15:45:53');
INSERT INTO `sys_logininfor` VALUES (165, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 15:45:57');
INSERT INTO `sys_logininfor` VALUES (166, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:03:49');
INSERT INTO `sys_logininfor` VALUES (167, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:03:54');
INSERT INTO `sys_logininfor` VALUES (168, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:35:06');
INSERT INTO `sys_logininfor` VALUES (169, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:37:53');
INSERT INTO `sys_logininfor` VALUES (170, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:37:57');
INSERT INTO `sys_logininfor` VALUES (171, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:39:37');
INSERT INTO `sys_logininfor` VALUES (172, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:39:43');
INSERT INTO `sys_logininfor` VALUES (173, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:40:21');
INSERT INTO `sys_logininfor` VALUES (174, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:40:24');
INSERT INTO `sys_logininfor` VALUES (175, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:41:43');
INSERT INTO `sys_logininfor` VALUES (176, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:41:47');
INSERT INTO `sys_logininfor` VALUES (177, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:46:17');
INSERT INTO `sys_logininfor` VALUES (178, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:46:23');
INSERT INTO `sys_logininfor` VALUES (179, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 16:47:48');
INSERT INTO `sys_logininfor` VALUES (180, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:47:54');
INSERT INTO `sys_logininfor` VALUES (181, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 16:53:23');
INSERT INTO `sys_logininfor` VALUES (182, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 17:04:37');
INSERT INTO `sys_logininfor` VALUES (183, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误', '2025-08-13 17:05:03');
INSERT INTO `sys_logininfor` VALUES (184, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-13 17:05:27');
INSERT INTO `sys_logininfor` VALUES (185, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 17:05:32');
INSERT INTO `sys_logininfor` VALUES (186, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 17:06:02');
INSERT INTO `sys_logininfor` VALUES (187, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 17:06:17');
INSERT INTO `sys_logininfor` VALUES (188, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 17:07:21');
INSERT INTO `sys_logininfor` VALUES (189, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 17:07:26');
INSERT INTO `sys_logininfor` VALUES (190, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 17:08:13');
INSERT INTO `sys_logininfor` VALUES (191, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 17:08:19');
INSERT INTO `sys_logininfor` VALUES (192, 'kkkk', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 17:10:46');
INSERT INTO `sys_logininfor` VALUES (193, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 17:11:02');
INSERT INTO `sys_logininfor` VALUES (194, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 20:07:22');
INSERT INTO `sys_logininfor` VALUES (195, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 20:08:36');
INSERT INTO `sys_logininfor` VALUES (196, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 20:08:45');
INSERT INTO `sys_logininfor` VALUES (197, '老登', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 20:09:00');
INSERT INTO `sys_logininfor` VALUES (198, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误', '2025-08-13 20:09:11');
INSERT INTO `sys_logininfor` VALUES (199, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 20:09:22');
INSERT INTO `sys_logininfor` VALUES (200, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-13 20:44:56');
INSERT INTO `sys_logininfor` VALUES (201, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 20:45:00');
INSERT INTO `sys_logininfor` VALUES (202, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 20:48:52');
INSERT INTO `sys_logininfor` VALUES (203, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 20:50:51');
INSERT INTO `sys_logininfor` VALUES (204, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 21:23:30');
INSERT INTO `sys_logininfor` VALUES (205, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-13 21:25:29');
INSERT INTO `sys_logininfor` VALUES (206, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 21:25:32');
INSERT INTO `sys_logininfor` VALUES (207, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-13 21:31:27');
INSERT INTO `sys_logininfor` VALUES (208, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 09:45:18');
INSERT INTO `sys_logininfor` VALUES (209, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-14 09:46:01');
INSERT INTO `sys_logininfor` VALUES (210, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-14 10:11:57');
INSERT INTO `sys_logininfor` VALUES (211, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 10:12:11');
INSERT INTO `sys_logininfor` VALUES (212, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-14 10:12:21');
INSERT INTO `sys_logininfor` VALUES (213, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 10:12:30');
INSERT INTO `sys_logininfor` VALUES (214, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-14 10:13:05');
INSERT INTO `sys_logininfor` VALUES (215, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 10:13:20');
INSERT INTO `sys_logininfor` VALUES (216, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-14 10:14:17');
INSERT INTO `sys_logininfor` VALUES (217, '久屿2', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-14 16:58:32');
INSERT INTO `sys_logininfor` VALUES (218, '久屿2', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 16:58:49');
INSERT INTO `sys_logininfor` VALUES (219, '久屿2', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-14 16:59:00');
INSERT INTO `sys_logininfor` VALUES (220, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-14 16:59:10');
INSERT INTO `sys_logininfor` VALUES (221, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-14 16:59:14');
INSERT INTO `sys_logininfor` VALUES (222, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-14 16:59:53');
INSERT INTO `sys_logininfor` VALUES (223, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-15 09:35:10');
INSERT INTO `sys_logininfor` VALUES (224, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-15 09:36:36');
INSERT INTO `sys_logininfor` VALUES (225, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误', '2025-08-15 09:36:49');
INSERT INTO `sys_logininfor` VALUES (226, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-15 09:36:56');
INSERT INTO `sys_logininfor` VALUES (227, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-15 15:42:20');
INSERT INTO `sys_logininfor` VALUES (228, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-15 15:43:27');
INSERT INTO `sys_logininfor` VALUES (229, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-15 15:43:40');
INSERT INTO `sys_logininfor` VALUES (230, '久屿', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-15 15:44:08');
INSERT INTO `sys_logininfor` VALUES (231, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-15 15:44:12');
INSERT INTO `sys_logininfor` VALUES (232, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 16:25:19');
INSERT INTO `sys_logininfor` VALUES (233, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-17 16:26:00');
INSERT INTO `sys_logininfor` VALUES (234, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-17 16:26:26');
INSERT INTO `sys_logininfor` VALUES (235, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 16:26:37');
INSERT INTO `sys_logininfor` VALUES (236, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-17 16:26:46');
INSERT INTO `sys_logininfor` VALUES (237, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 16:26:56');
INSERT INTO `sys_logininfor` VALUES (238, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-17 16:27:56');
INSERT INTO `sys_logininfor` VALUES (239, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '用户不存在/密码错误', '2025-08-17 16:28:05');
INSERT INTO `sys_logininfor` VALUES (240, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 16:28:12');
INSERT INTO `sys_logininfor` VALUES (241, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-17 16:31:06');
INSERT INTO `sys_logininfor` VALUES (242, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-17 16:31:09');
INSERT INTO `sys_logininfor` VALUES (243, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-17 16:31:12');
INSERT INTO `sys_logininfor` VALUES (244, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 09:27:10');
INSERT INTO `sys_logininfor` VALUES (245, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 09:27:30');
INSERT INTO `sys_logininfor` VALUES (246, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 09:27:35');
INSERT INTO `sys_logininfor` VALUES (247, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 09:37:00');
INSERT INTO `sys_logininfor` VALUES (248, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 10:00:20');
INSERT INTO `sys_logininfor` VALUES (249, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 10:30:27');
INSERT INTO `sys_logininfor` VALUES (250, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 10:44:43');
INSERT INTO `sys_logininfor` VALUES (251, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 10:54:15');
INSERT INTO `sys_logininfor` VALUES (252, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 14:59:42');
INSERT INTO `sys_logininfor` VALUES (253, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 15:09:57');
INSERT INTO `sys_logininfor` VALUES (254, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 16:15:04');
INSERT INTO `sys_logininfor` VALUES (255, 'admin', '192.168.1.252', '内网IP', 'Mobile Safari', 'Mac OS X (iPhone)', '0', '登录成功', '2025-08-18 16:15:33');
INSERT INTO `sys_logininfor` VALUES (256, 'admin', '192.168.1.252', '内网IP', 'Mobile Safari', 'Mac OS X (iPhone)', '0', '退出成功', '2025-08-18 16:18:03');
INSERT INTO `sys_logininfor` VALUES (257, 'admin', '192.168.1.252', '内网IP', 'Mobile Safari', 'Mac OS X (iPhone)', '0', '登录成功', '2025-08-18 16:18:39');
INSERT INTO `sys_logininfor` VALUES (258, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 17:13:47');
INSERT INTO `sys_logininfor` VALUES (259, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 17:14:35');
INSERT INTO `sys_logininfor` VALUES (260, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '注册成功', '2025-08-18 17:15:24');
INSERT INTO `sys_logininfor` VALUES (261, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码已失效', '2025-08-18 17:29:40');
INSERT INTO `sys_logininfor` VALUES (262, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 17:29:43');
INSERT INTO `sys_logininfor` VALUES (263, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 17:29:52');
INSERT INTO `sys_logininfor` VALUES (264, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 17:29:57');
INSERT INTO `sys_logininfor` VALUES (265, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 17:30:15');
INSERT INTO `sys_logininfor` VALUES (266, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 17:30:29');
INSERT INTO `sys_logininfor` VALUES (267, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 17:30:40');
INSERT INTO `sys_logininfor` VALUES (268, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 17:30:44');
INSERT INTO `sys_logininfor` VALUES (269, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 17:39:14');
INSERT INTO `sys_logininfor` VALUES (270, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-18 17:39:17');
INSERT INTO `sys_logininfor` VALUES (271, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 17:39:20');
INSERT INTO `sys_logininfor` VALUES (272, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 19:29:28');
INSERT INTO `sys_logininfor` VALUES (273, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 19:29:56');
INSERT INTO `sys_logininfor` VALUES (274, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 19:30:12');
INSERT INTO `sys_logininfor` VALUES (275, 'jiuyu', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '退出成功', '2025-08-18 19:32:11');
INSERT INTO `sys_logininfor` VALUES (276, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 19:32:16');
INSERT INTO `sys_logininfor` VALUES (277, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 20:11:09');
INSERT INTO `sys_logininfor` VALUES (278, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 21:19:07');
INSERT INTO `sys_logininfor` VALUES (279, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 21:30:40');
INSERT INTO `sys_logininfor` VALUES (280, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 21:45:48');
INSERT INTO `sys_logininfor` VALUES (281, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-18 22:01:22');
INSERT INTO `sys_logininfor` VALUES (282, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-19 09:06:01');
INSERT INTO `sys_logininfor` VALUES (283, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-19 09:10:46');
INSERT INTO `sys_logininfor` VALUES (284, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-08-19 09:14:04');
INSERT INTO `sys_logininfor` VALUES (285, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-19 09:14:08');
INSERT INTO `sys_logininfor` VALUES (286, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-19 09:20:14');
INSERT INTO `sys_logininfor` VALUES (287, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码已失效', '2025-08-19 09:52:27');
INSERT INTO `sys_logininfor` VALUES (288, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-08-19 09:52:31');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2007 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-08-12 16:03:33', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-08-12 16:03:33', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-08-12 16:03:33', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin', '2025-08-12 16:03:33', '', NULL, '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-08-12 16:03:33', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-08-12 16:03:33', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-08-12 16:03:33', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2025-08-12 16:03:33', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2025-08-12 16:03:33', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-08-12 16:03:33', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-08-12 16:03:33', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-08-12 16:03:33', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-08-12 16:03:33', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-08-12 16:03:33', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-08-12 16:03:33', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-08-12 16:03:33', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-08-12 16:03:33', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-08-12 16:03:33', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-08-12 16:03:33', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-08-12 16:03:33', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-08-12 16:03:33', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-08-12 16:03:33', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-08-12 16:03:33', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-08-12 16:03:33', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '网络收藏夹', 0, 10, 'bookmark', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'star', 'admin', '2025-08-12 16:04:17', '', NULL, '网络收藏夹目录');
INSERT INTO `sys_menu` VALUES (2001, '收藏夹管理', 2000, 1, 'index', 'bookmark/index', NULL, '', 1, 0, 'C', '0', '0', 'bookmark:folder:list,bookmark:item:list', 'list', 'admin', '2025-08-12 16:04:17', '', NULL, '收藏夹管理菜单');
INSERT INTO `sys_menu` VALUES (2002, '收藏夹查询', 2001, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'bookmark:folder:query,bookmark:item:query', '#', 'admin', '2025-08-12 16:04:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '收藏夹新增', 2001, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'bookmark:folder:add,bookmark:item:add', '#', 'admin', '2025-08-12 16:04:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '收藏夹修改', 2001, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'bookmark:folder:edit,bookmark:item:edit', '#', 'admin', '2025-08-12 16:04:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '收藏夹删除', 2001, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'bookmark:folder:remove,bookmark:item:remove', '#', 'admin', '2025-08-12 16:04:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '收藏夹导出', 2001, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'bookmark:folder:export,bookmark:item:export', '#', 'admin', '2025-08-12 16:04:17', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2025-08-12 16:03:33', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2025-08-12 16:03:33', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 257 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":101,\"name\":\"娱乐\",\"params\":{},\"parentId\":0,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:05:50', 29);
INSERT INTO `sys_oper_log` VALUES (101, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":102,\"name\":\"视频\",\"params\":{},\"parentId\":101,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:05:58', 10);
INSERT INTO `sys_oper_log` VALUES (102, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":103,\"name\":\"音乐\",\"params\":{},\"parentId\":101,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:06:06', 12);
INSERT INTO `sys_oper_log` VALUES (103, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"name\":\"游戏\",\"params\":{},\"parentId\":101,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:06:23', 13);
INSERT INTO `sys_oper_log` VALUES (104, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":105,\"name\":\"短视频\",\"params\":{},\"parentId\":102,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:06:29', 21);
INSERT INTO `sys_oper_log` VALUES (105, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":106,\"name\":\"电影\",\"params\":{},\"parentId\":102,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:06:39', 16);
INSERT INTO `sys_oper_log` VALUES (106, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '研发部门', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":102,\"params\":{},\"remark\":\"抖音\",\"title\":\"痘印\",\"url\":\"https://www.douyin.com/\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:07:11', 20);
INSERT INTO `sys_oper_log` VALUES (107, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:21', 5);
INSERT INTO `sys_oper_log` VALUES (108, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:26', 4);
INSERT INTO `sys_oper_log` VALUES (109, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:30', 4);
INSERT INTO `sys_oper_log` VALUES (110, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:33', 4);
INSERT INTO `sys_oper_log` VALUES (111, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:37', 16);
INSERT INTO `sys_oper_log` VALUES (112, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:42', 3);
INSERT INTO `sys_oper_log` VALUES (113, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":101,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:46', 4);
INSERT INTO `sys_oper_log` VALUES (114, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":103}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:28:56', 8);
INSERT INTO `sys_oper_log` VALUES (115, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:29:01', 9);
INSERT INTO `sys_oper_log` VALUES (116, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:29:12', 8);
INSERT INTO `sys_oper_log` VALUES (117, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:29:14', 4);
INSERT INTO `sys_oper_log` VALUES (118, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:29:20', 14);
INSERT INTO `sys_oper_log` VALUES (119, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '研发部门', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:29:24', 14);
INSERT INTO `sys_oper_log` VALUES (120, '角色管理', 1, 'com.bookmark.web.controller.system.SysRoleController.add()', 'POST', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"deptCheckStrictly\":true,\"deptIds\":[],\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[2000,2001,2002,2003,2004,2005,2006],\"params\":{},\"roleId\":100,\"roleKey\":\"bookmark\",\"roleName\":\"网络收藏夹用户\",\"roleSort\":3,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 16:34:00', 27);
INSERT INTO `sys_oper_log` VALUES (121, '角色管理', 2, 'com.bookmark.web.controller.system.SysRoleController.edit()', 'PUT', 1, '老登', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2025-08-12 16:03:33\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"老登\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:15:30', 70);
INSERT INTO `sys_oper_log` VALUES (122, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/100', '127.0.0.1', '内网IP', '[100]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:26:46', 78);
INSERT INTO `sys_oper_log` VALUES (123, '用户管理', 2, 'com.bookmark.web.controller.system.SysUserController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/system/user/changeStatus', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:28:02', 11);
INSERT INTO `sys_oper_log` VALUES (124, '用户管理', 2, 'com.bookmark.web.controller.system.SysUserController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/system/user/changeStatus', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"status\":\"1\",\"updateBy\":\"admin\",\"userId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:28:04', 24);
INSERT INTO `sys_oper_log` VALUES (125, '用户管理', 2, 'com.bookmark.web.controller.system.SysUserController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/system/user/changeStatus', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:30:25', 16);
INSERT INTO `sys_oper_log` VALUES (126, '用户管理', 2, 'com.bookmark.web.controller.system.SysUserController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/system/user/changeStatus', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:30:26', 9);
INSERT INTO `sys_oper_log` VALUES (127, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/101', '127.0.0.1', '内网IP', '101', '{\"msg\":\"存在下级部门,不允许删除\",\"code\":601}', 0, NULL, '2025-08-12 17:31:37', 17);
INSERT INTO `sys_oper_log` VALUES (128, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-08-12 17:31:41', 9);
INSERT INTO `sys_oper_log` VALUES (129, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-08-12 17:31:42', 9);
INSERT INTO `sys_oper_log` VALUES (130, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-08-12 17:31:43', 6);
INSERT INTO `sys_oper_log` VALUES (131, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/107', '127.0.0.1', '内网IP', '107', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:31:47', 28);
INSERT INTO `sys_oper_log` VALUES (132, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/106', '127.0.0.1', '内网IP', '106', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:31:49', 32);
INSERT INTO `sys_oper_log` VALUES (133, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/105', '127.0.0.1', '内网IP', '105', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-08-12 17:31:50', 9);
INSERT INTO `sys_oper_log` VALUES (134, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/108', '127.0.0.1', '内网IP', '108', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:31:53', 17);
INSERT INTO `sys_oper_log` VALUES (135, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/109', '127.0.0.1', '内网IP', '109', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:31:55', 20);
INSERT INTO `sys_oper_log` VALUES (136, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/102', '127.0.0.1', '内网IP', '102', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:31:56', 18);
INSERT INTO `sys_oper_log` VALUES (137, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/105', '127.0.0.1', '内网IP', '105', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-08-12 17:31:58', 9);
INSERT INTO `sys_oper_log` VALUES (138, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/104', '127.0.0.1', '内网IP', '104', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-12 17:32:01', 15);
INSERT INTO `sys_oper_log` VALUES (139, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/102', '127.0.0.1', '内网IP', '[102]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 08:56:00', 57);
INSERT INTO `sys_oper_log` VALUES (140, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/101', '127.0.0.1', '内网IP', '[101]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 08:56:02', 20);
INSERT INTO `sys_oper_log` VALUES (141, '用户管理', 4, 'com.bookmark.web.controller.system.SysUserController.insertAuthRole()', 'PUT', 1, 'admin', '研发部门', '/system/user/authRole', '127.0.0.1', '内网IP', '{\"roleIds\":\"2,100\",\"userId\":\"103\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 08:58:02', 12);
INSERT INTO `sys_oper_log` VALUES (142, '角色管理', 2, 'com.bookmark.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2025-08-12 16:03:33\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通用户\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 08:58:35', 15);
INSERT INTO `sys_oper_log` VALUES (143, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-08-13 08:58:46', 10);
INSERT INTO `sys_oper_log` VALUES (144, '部门管理', 1, 'com.bookmark.web.controller.system.SysDeptController.add()', 'POST', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"网络收藏夹\",\"orderNum\":0,\"params\":{},\"parentId\":100,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 08:59:50', 10);
INSERT INTO `sys_oper_log` VALUES (145, '部门管理', 2, 'com.bookmark.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0\",\"children\":[],\"deptId\":100,\"deptName\":\"网络收藏夹\",\"email\":\"ry@qq.com\",\"leader\":\"若依\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"phone\":\"15888888888\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:00:23', 16);
INSERT INTO `sys_oper_log` VALUES (146, '部门管理', 3, 'com.bookmark.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/200', '127.0.0.1', '内网IP', '200', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:00:27', 21);
INSERT INTO `sys_oper_log` VALUES (147, '部门管理', 2, 'com.bookmark.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100\",\"children\":[],\"deptId\":101,\"deptName\":\"用户\",\"email\":\"ry@qq.com\",\"leader\":\"若依\",\"orderNum\":1,\"params\":{},\"parentId\":100,\"parentName\":\"网络收藏夹\",\"phone\":\"15888888888\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:01:47', 33);
INSERT INTO `sys_oper_log` VALUES (148, '部门管理', 2, 'com.bookmark.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,101\",\"children\":[],\"deptId\":103,\"deptName\":\"管理\",\"email\":\"ry@qq.com\",\"leader\":\"若依\",\"orderNum\":1,\"params\":{},\"parentId\":101,\"parentName\":\"用户\",\"phone\":\"15888888888\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:03:44', 21);
INSERT INTO `sys_oper_log` VALUES (149, '部门管理', 2, 'com.bookmark.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,101\",\"children\":[],\"deptId\":103,\"deptName\":\"管理员\",\"email\":\"ry@qq.com\",\"leader\":\"若依\",\"orderNum\":1,\"params\":{},\"parentId\":101,\"parentName\":\"用户\",\"phone\":\"15888888888\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:04:16', 25);
INSERT INTO `sys_oper_log` VALUES (150, '部门管理', 2, 'com.bookmark.web.controller.system.SysDeptController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/dept', '127.0.0.1', '内网IP', '{\"ancestors\":\"0,100,101\",\"children\":[],\"deptId\":105,\"deptName\":\"普通用户\",\"email\":\"ry@qq.com\",\"leader\":\"若依\",\"orderNum\":3,\"params\":{},\"parentId\":101,\"parentName\":\"用户\",\"phone\":\"15888888888\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:05:23', 29);
INSERT INTO `sys_oper_log` VALUES (151, '用户管理', 2, 'com.bookmark.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"\",\"createTime\":\"2025-08-13 08:56:22\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,101\",\"children\":[],\"deptId\":103,\"deptName\":\"管理员\",\"leader\":\"若依\",\"orderNum\":1,\"params\":{},\"parentId\":101,\"status\":\"0\"},\"deptId\":105,\"email\":\"2094666468@qq.com\",\"loginDate\":\"2025-08-13 08:56:31\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"kkkk\",\"params\":{},\"phonenumber\":\"18731742339\",\"postIds\":[4],\"pwdUpdateDate\":\"2025-08-13 08:56:22\",\"roleIds\":[2,100],\"roles\":[{\"admin\":false,\"dataScope\":\"2\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通用户\",\"roleSort\":2,\"status\":\"0\"},{\"admin\":false,\"dataScope\":\"1\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":100,\"roleKey\":\"bookmark\",\"roleName\":\"网络收藏夹用户\",\"roleSort\":3,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":103,\"userName\":\"kkkk\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:05:56', 24);
INSERT INTO `sys_oper_log` VALUES (152, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'kkkk', '普通用户', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":107,\"name\":\"111\",\"params\":{},\"parentId\":0,\"userId\":103}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:06:46', 12);
INSERT INTO `sys_oper_log` VALUES (153, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'kkkk', '普通用户', '/bookmark/folder/107', '127.0.0.1', '内网IP', '[107]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 09:06:54', 18);
INSERT INTO `sys_oper_log` VALUES (154, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'kkkk', '普通用户', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"kkkk\",\"params\":{},\"phonenumber\":\"18731742339\",\"sex\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 14:17:44', 59);
INSERT INTO `sys_oper_log` VALUES (155, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"修改用户\'admin\'失败，邮箱账号已存在\",\"code\":500}', 0, NULL, '2025-08-13 14:31:39', 8);
INSERT INTO `sys_oper_log` VALUES (156, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"修改用户\'admin\'失败，邮箱账号已存在\",\"code\":500}', 0, NULL, '2025-08-13 14:31:42', 7);
INSERT INTO `sys_oper_log` VALUES (157, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"修改用户\'admin\'失败，邮箱账号已存在\",\"code\":500}', 0, NULL, '2025-08-13 14:31:46', 9);
INSERT INTO `sys_oper_log` VALUES (158, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"修改用户\'admin\'失败，邮箱账号已存在\",\"code\":500}', 0, NULL, '2025-08-13 14:31:55', 4);
INSERT INTO `sys_oper_log` VALUES (159, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'kkkk', '普通用户', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"kkkk\",\"params\":{},\"phonenumber\":\"18731742339\",\"sex\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 15:45:13', 38);
INSERT INTO `sys_oper_log` VALUES (160, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'kkkk', '普通用户', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"20946661468@qq.com\",\"nickName\":\"kkkk\",\"params\":{},\"phonenumber\":\"18731742339\",\"sex\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 15:45:20', 31);
INSERT INTO `sys_oper_log` VALUES (161, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 15:45:50', 25);
INSERT INTO `sys_oper_log` VALUES (162, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 16:37:48', 48);
INSERT INTO `sys_oper_log` VALUES (163, '个人信息', 2, 'com.bookmark.web.controller.system.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '管理员', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"2094666468@qq.com\",\"nickName\":\"若依\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 16:45:40', 56);
INSERT INTO `sys_oper_log` VALUES (164, '用户管理', 4, 'com.bookmark.web.controller.system.SysUserController.insertAuthRole()', 'PUT', 1, 'admin', '管理员', '/system/user/authRole', '127.0.0.1', '内网IP', '{\"roleIds\":\"2,100\",\"userId\":\"104\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 17:06:53', 38);
INSERT INTO `sys_oper_log` VALUES (165, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, '老登', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":108,\"name\":\"1dasd\",\"params\":{},\"parentId\":0,\"userId\":104}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 17:07:37', 21);
INSERT INTO `sys_oper_log` VALUES (166, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, '老登', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":108,\"itemId\":103,\"params\":{},\"remark\":\"sdad\",\"title\":\"ssss\",\"url\":\"http://baidu.com\",\"userId\":104}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 17:08:00', 22);
INSERT INTO `sys_oper_log` VALUES (167, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:10:12', 27);
INSERT INTO `sys_oper_log` VALUES (168, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:10:17', 20);
INSERT INTO `sys_oper_log` VALUES (169, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:10:20', 14);
INSERT INTO `sys_oper_log` VALUES (170, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:10:22', 10);
INSERT INTO `sys_oper_log` VALUES (171, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":100,\"itemId\":104,\"params\":{},\"remark\":\"2123\",\"title\":\"111\",\"url\":\"https://baidu.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:10:45', 30);
INSERT INTO `sys_oper_log` VALUES (172, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/104', '127.0.0.1', '内网IP', '[104]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:11:23', 27);
INSERT INTO `sys_oper_log` VALUES (173, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":103,\"itemId\":105,\"params\":{},\"remark\":\"sdasd\",\"title\":\"qq\",\"url\":\"https://qq.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:11:59', 11);
INSERT INTO `sys_oper_log` VALUES (174, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":106,\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-13 20:49:06', 21);
INSERT INTO `sys_oper_log` VALUES (175, '角色管理', 4, 'com.bookmark.web.controller.system.SysRoleController.selectAuthUserAll()', 'PUT', 1, 'admin', '管理员', '/system/role/authUser/selectAll', '127.0.0.1', '内网IP', '{\"roleId\":\"100\",\"userIds\":\"105\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-14 10:12:54', 11);
INSERT INTO `sys_oper_log` VALUES (176, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, '久屿', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":109,\"name\":\"影视\",\"params\":{},\"parentId\":0,\"userId\":105}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-14 10:13:33', 12);
INSERT INTO `sys_oper_log` VALUES (177, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, '久屿', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":109,\"itemId\":106,\"params\":{},\"remark\":\"抖音记录美好生活\",\"title\":\"抖音\",\"url\":\"https://douyin.com\",\"userId\":105}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-14 10:14:06', 9);
INSERT INTO `sys_oper_log` VALUES (178, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":106,\"params\":{},\"parentId\":105}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-15 15:42:52', 21);
INSERT INTO `sys_oper_log` VALUES (179, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":106,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-15 15:42:55', 10);
INSERT INTO `sys_oper_log` VALUES (180, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":106,\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-15 15:42:57', 10);
INSERT INTO `sys_oper_log` VALUES (181, '用户管理', 4, 'com.bookmark.web.controller.system.SysUserController.insertAuthRole()', 'PUT', 1, 'admin', '管理员', '/system/user/authRole', '127.0.0.1', '内网IP', '{\"roleIds\":\"100\",\"userId\":\"107\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:27:49', 14);
INSERT INTO `sys_oper_log` VALUES (182, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":110,\"name\":\"娱乐\",\"params\":{},\"parentId\":0,\"userId\":107}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:28:23', 11);
INSERT INTO `sys_oper_log` VALUES (183, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":110,\"itemId\":107,\"params\":{},\"remark\":\"抖音官网\",\"title\":\"抖音\",\"url\":\"https://douyin.com\",\"userId\":107}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:28:53', 14);
INSERT INTO `sys_oper_log` VALUES (184, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":111,\"name\":\"游戏\",\"params\":{},\"parentId\":0,\"userId\":107}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:29:42', 4);
INSERT INTO `sys_oper_log` VALUES (185, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":112,\"name\":\"影视\",\"params\":{},\"parentId\":0,\"userId\":107}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:29:49', 10);
INSERT INTO `sys_oper_log` VALUES (186, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":110,\"name\":\"短视频\",\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:29:58', 4);
INSERT INTO `sys_oper_log` VALUES (187, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":113,\"name\":\"pubg\",\"params\":{},\"parentId\":111,\"userId\":107}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:30:16', 17);
INSERT INTO `sys_oper_log` VALUES (188, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":113,\"itemId\":108,\"params\":{},\"remark\":\"吃鸡官网\",\"title\":\"pubg\",\"url\":\"https://pubg.com\",\"userId\":107}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:30:43', 6);
INSERT INTO `sys_oper_log` VALUES (189, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '管理员', '/system/user/106', '127.0.0.1', '内网IP', '[106]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:31:21', 20);
INSERT INTO `sys_oper_log` VALUES (190, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '管理员', '/system/user/105', '127.0.0.1', '内网IP', '[105]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:31:23', 22);
INSERT INTO `sys_oper_log` VALUES (191, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '管理员', '/system/user/104', '127.0.0.1', '内网IP', '[104]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:31:27', 23);
INSERT INTO `sys_oper_log` VALUES (192, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '管理员', '/system/user/103', '127.0.0.1', '内网IP', '[103]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:31:30', 12);
INSERT INTO `sys_oper_log` VALUES (193, '用户管理', 3, 'com.bookmark.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '管理员', '/system/user/107', '127.0.0.1', '内网IP', '[107]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-17 16:31:33', 13);
INSERT INTO `sys_oper_log` VALUES (194, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":103,\"itemId\":109,\"params\":{},\"remark\":\"QQ音乐官网\",\"title\":\"QQ音乐\",\"url\":\"https://qqmusic.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:28:29', 21);
INSERT INTO `sys_oper_log` VALUES (195, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/100', '127.0.0.1', '内网IP', '[100]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:39:13', 24);
INSERT INTO `sys_oper_log` VALUES (196, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":103,\"params\":{},\"parentId\":0}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:39:22', 13);
INSERT INTO `sys_oper_log` VALUES (197, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/105', '127.0.0.1', '内网IP', '[105]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:39:35', 3);
INSERT INTO `sys_oper_log` VALUES (198, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":104,\"itemId\":110,\"params\":{},\"remark\":\"PUBG官网\",\"title\":\"PUBG\",\"url\":\"https://pubg.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:40:09', 14);
INSERT INTO `sys_oper_log` VALUES (199, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":103,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:40:25', 16);
INSERT INTO `sys_oper_log` VALUES (200, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":104,\"params\":{},\"parentId\":101}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:40:27', 16);
INSERT INTO `sys_oper_log` VALUES (201, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":114,\"name\":\"学习\",\"params\":{},\"parentId\":0,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:40:46', 9);
INSERT INTO `sys_oper_log` VALUES (202, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":115,\"name\":\"Java学习资料\",\"params\":{},\"parentId\":114,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:40:56', 5);
INSERT INTO `sys_oper_log` VALUES (203, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":116,\"name\":\"python学习网站\",\"params\":{},\"parentId\":114,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:41:11', 0);
INSERT INTO `sys_oper_log` VALUES (204, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":115,\"name\":\"Java学习网站\",\"params\":{},\"parentId\":114}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:41:17', 5);
INSERT INTO `sys_oper_log` VALUES (205, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":115,\"itemId\":111,\"params\":{},\"remark\":\"黑马阿玮Java上\",\"title\":\"Java SE 上\",\"url\":\"https://www.bilibili.com/video/BV17F411T7Ao/?spm_id_from=333.1007.top_right_bar_window_custom_collection.content.click\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:42:14', 6);
INSERT INTO `sys_oper_log` VALUES (206, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":116,\"itemId\":112,\"params\":{},\"title\":\"python学习网站\",\"url\":\"https://4399.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:42:53', 4);
INSERT INTO `sys_oper_log` VALUES (207, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":116,\"params\":{},\"parentId\":115}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:43:16', 9);
INSERT INTO `sys_oper_log` VALUES (208, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":116,\"params\":{},\"parentId\":114}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:43:19', 6);
INSERT INTO `sys_oper_log` VALUES (209, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":106,\"name\":\"视频软件\",\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 09:50:27', 12);
INSERT INTO `sys_oper_log` VALUES (210, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/100', '127.0.0.1', '内网IP', '[100]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:04:03', 29);
INSERT INTO `sys_oper_log` VALUES (211, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/101', '127.0.0.1', '内网IP', '[101]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:04:07', 16);
INSERT INTO `sys_oper_log` VALUES (212, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/102,114', '127.0.0.1', '内网IP', '[102,114]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:12:47', 96);
INSERT INTO `sys_oper_log` VALUES (213, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/103', '127.0.0.1', '内网IP', '[103]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:13:06', 33);
INSERT INTO `sys_oper_log` VALUES (214, '收藏项', 5, 'com.bookmark.system.controller.BookmarkItemController.export()', 'POST', 1, 'admin', '管理员', '/bookmark/item/export', '127.0.0.1', '内网IP', '{\"params\":{},\"userId\":1}', NULL, 0, NULL, '2025-08-18 10:30:38', 878);
INSERT INTO `sys_oper_log` VALUES (215, '收藏项', 5, 'com.bookmark.system.controller.BookmarkItemController.export()', 'POST', 1, 'admin', '管理员', '/bookmark/item/export', '127.0.0.1', '内网IP', '{\"params\":{},\"userId\":1}', NULL, 0, NULL, '2025-08-18 10:44:54', 879);
INSERT INTO `sys_oper_log` VALUES (216, '收藏项', 6, 'com.bookmark.system.controller.BookmarkItemController.importData()', 'POST', 1, 'admin', '管理员', '/bookmark/item/import', '127.0.0.1', '内网IP', '', '{\"msg\":\"导入完成！成功导入：5条\",\"code\":200}', 0, NULL, '2025-08-18 10:48:54', 136);
INSERT INTO `sys_oper_log` VALUES (217, '收藏项', 5, 'com.bookmark.system.controller.BookmarkItemController.export()', 'POST', 1, 'admin', '管理员', '/bookmark/item/export', '127.0.0.1', '内网IP', '{\"params\":{},\"userId\":1}', NULL, 0, NULL, '2025-08-18 10:49:14', 82);
INSERT INTO `sys_oper_log` VALUES (218, '收藏项', 6, 'com.bookmark.system.controller.BookmarkItemController.importData()', 'POST', 1, 'admin', '管理员', '/bookmark/item/import', '127.0.0.1', '内网IP', '', '{\"msg\":\"导入完成！成功导入：10条\",\"code\":200}', 0, NULL, '2025-08-18 10:49:36', 108);
INSERT INTO `sys_oper_log` VALUES (219, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":106,\"itemId\":131,\"params\":{},\"title\":\"腾讯视频\",\"url\":\"https://v.qq.com/\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:51:30', 7);
INSERT INTO `sys_oper_log` VALUES (220, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":132,\"params\":{},\"title\":\"抖音\",\"url\":\"https://douyin.com/\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:51:55', 4);
INSERT INTO `sys_oper_log` VALUES (221, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/113', '127.0.0.1', '内网IP', '[113]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:54:27', 16);
INSERT INTO `sys_oper_log` VALUES (222, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/115', '127.0.0.1', '内网IP', '[115]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:54:30', 8);
INSERT INTO `sys_oper_log` VALUES (223, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":117,\"params\":{},\"parentId\":114}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:54:40', 13);
INSERT INTO `sys_oper_log` VALUES (224, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":117,\"name\":\"其他语言\",\"params\":{},\"parentId\":114}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 10:54:55', 7);
INSERT INTO `sys_oper_log` VALUES (225, '收藏项', 5, 'com.bookmark.system.controller.BookmarkItemController.export()', 'POST', 1, 'admin', '管理员', '/bookmark/item/export', '127.0.0.1', '内网IP', '{\"params\":{},\"userId\":1}', NULL, 0, NULL, '2025-08-18 10:55:22', 814);
INSERT INTO `sys_oper_log` VALUES (226, '收藏项', 6, 'com.bookmark.system.controller.BookmarkItemController.importData()', 'POST', 1, 'admin', '管理员', '/bookmark/item/import', '127.0.0.1', '内网IP', '', '{\"msg\":\"导入完成！成功导入：7条\",\"code\":200}', 0, NULL, '2025-08-18 10:56:24', 166);
INSERT INTO `sys_oper_log` VALUES (227, '用户管理', 4, 'com.bookmark.web.controller.system.SysUserController.insertAuthRole()', 'PUT', 1, 'admin', '管理员', '/system/user/authRole', '127.0.0.1', '内网IP', '{\"roleIds\":\"2,100\",\"userId\":\"108\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 17:30:10', 16);
INSERT INTO `sys_oper_log` VALUES (228, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/110,111', '127.0.0.1', '内网IP', '[110,111]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 17:33:11', 18);
INSERT INTO `sys_oper_log` VALUES (229, '收藏项', 6, 'com.bookmark.system.controller.BookmarkItemController.importData()', 'POST', 1, 'admin', '管理员', '/bookmark/item/import', '127.0.0.1', '内网IP', '', '{\"msg\":\"导入完成！成功导入：7条\",\"code\":200}', 0, NULL, '2025-08-18 17:33:30', 657);
INSERT INTO `sys_oper_log` VALUES (230, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":105,\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 17:33:51', 5);
INSERT INTO `sys_oper_log` VALUES (231, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":105,\"params\":{},\"parentId\":106}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 17:33:52', 7);
INSERT INTO `sys_oper_log` VALUES (232, '收藏夹分组', 2, 'com.bookmark.system.controller.BookmarkFolderController.edit()', 'PUT', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":105,\"params\":{},\"parentId\":102}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 17:33:53', 5);
INSERT INTO `sys_oper_log` VALUES (233, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":147,\"params\":{},\"title\":\"抖音\",\"url\":\"https://douyin.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 17:35:23', 11);
INSERT INTO `sys_oper_log` VALUES (234, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":118,\"name\":\"娱乐\",\"params\":{},\"parentId\":0,\"userId\":108}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 19:30:29', 20);
INSERT INTO `sys_oper_log` VALUES (235, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":119,\"name\":\"短视频\",\"params\":{},\"parentId\":118,\"userId\":108}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 19:30:54', 7);
INSERT INTO `sys_oper_log` VALUES (236, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":119,\"itemId\":148,\"params\":{},\"title\":\"抖音\",\"url\":\"https://douyin.com\",\"userId\":108}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 19:31:11', 9);
INSERT INTO `sys_oper_log` VALUES (237, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'jiuyu', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":119,\"itemId\":149,\"params\":{},\"title\":\"快手\",\"url\":\"https://kuaishou.com\",\"userId\":108}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 19:31:38', 13);
INSERT INTO `sys_oper_log` VALUES (238, '收藏项', 2, 'com.bookmark.system.controller.BookmarkItemController.edit()', 'PUT', 1, 'jiuyu', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":119,\"itemId\":148,\"params\":{},\"title\":\"抖音jiuyu\",\"url\":\"https://douyin.com\",\"userId\":108}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 19:32:01', 16);
INSERT INTO `sys_oper_log` VALUES (239, '收藏项', 2, 'com.bookmark.system.controller.BookmarkItemController.edit()', 'PUT', 1, 'jiuyu', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":119,\"itemId\":149,\"params\":{},\"title\":\"快手kuaishou\",\"url\":\"https://kuaishou.com\",\"userId\":108}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 19:32:08', 20);
INSERT INTO `sys_oper_log` VALUES (240, '收藏夹分组', 1, 'com.bookmark.system.controller.BookmarkFolderController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/folder', '127.0.0.1', '内网IP', '{\"folderId\":120,\"name\":\"聊天\",\"params\":{},\"parentId\":101,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-18 20:12:48', 30);
INSERT INTO `sys_oper_log` VALUES (241, '收藏项', 5, 'com.bookmark.system.controller.BookmarkItemController.export()', 'POST', 1, 'admin', '管理员', '/bookmark/item/export', '127.0.0.1', '内网IP', '{\"params\":{},\"userId\":1}', NULL, 0, NULL, '2025-08-18 21:19:23', 877);
INSERT INTO `sys_oper_log` VALUES (242, '收藏项', 5, 'com.bookmark.system.controller.BookmarkItemController.export()', 'POST', 1, 'admin', '管理员', '/bookmark/item/export', '127.0.0.1', '内网IP', '{\"params\":{},\"userId\":1}', NULL, 0, NULL, '2025-08-18 21:30:48', 950);
INSERT INTO `sys_oper_log` VALUES (243, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":106,\"itemId\":150,\"params\":{},\"remark\":\"\",\"title\":\"爱奇艺\",\"url\":\"https://iqy.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 09:06:31', 21);
INSERT INTO `sys_oper_log` VALUES (244, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":151,\"params\":{},\"title\":\"抖音4\",\"url\":\"https://douyin.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 09:07:32', 15);
INSERT INTO `sys_oper_log` VALUES (245, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":152,\"params\":{},\"title\":\"抖音5\",\"url\":\"https://douyin.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 09:07:44', 8);
INSERT INTO `sys_oper_log` VALUES (246, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":153,\"params\":{},\"remark\":\"\",\"title\":\"抖音7\",\"url\":\"https://douyin.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 09:11:23', 23);
INSERT INTO `sys_oper_log` VALUES (247, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":154,\"params\":{},\"remark\":\"\",\"title\":\"抖音8\",\"url\":\"https://douyin.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 09:12:36', 7);
INSERT INTO `sys_oper_log` VALUES (248, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":105,\"itemId\":155,\"params\":{},\"remark\":\"\",\"title\":\"抖音\",\"url\":\"https://456.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:05:12', 29);
INSERT INTO `sys_oper_log` VALUES (249, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/108', '127.0.0.1', '内网IP', '[108]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:11:53', 45);
INSERT INTO `sys_oper_log` VALUES (250, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/118', '127.0.0.1', '内网IP', '[118]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:12:07', 21);
INSERT INTO `sys_oper_log` VALUES (251, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/111', '127.0.0.1', '内网IP', '[111]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:12:13', 14);
INSERT INTO `sys_oper_log` VALUES (252, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/109', '127.0.0.1', '内网IP', '[109]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:12:23', 10);
INSERT INTO `sys_oper_log` VALUES (253, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/110', '127.0.0.1', '内网IP', '[110]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:12:28', 12);
INSERT INTO `sys_oper_log` VALUES (254, '收藏夹分组', 3, 'com.bookmark.system.controller.BookmarkFolderController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/folder/112', '127.0.0.1', '内网IP', '[112]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:12:32', 10);
INSERT INTO `sys_oper_log` VALUES (255, '收藏项', 1, 'com.bookmark.system.controller.BookmarkItemController.add()', 'POST', 1, 'admin', '管理员', '/bookmark/item', '127.0.0.1', '内网IP', '{\"folderId\":117,\"itemId\":156,\"params\":{},\"title\":\"vue3\",\"url\":\"https://douyin.com\",\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:13:04', 6);
INSERT INTO `sys_oper_log` VALUES (256, '收藏项', 3, 'com.bookmark.system.controller.BookmarkItemController.remove()', 'DELETE', 1, 'admin', '管理员', '/bookmark/item/112,116', '127.0.0.1', '内网IP', '[112,116]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-08-19 10:15:09', 10);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2025-08-12 16:03:33', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-08-12 16:03:33', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-08-12 16:03:33', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通用户', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-08-12 16:03:33', 'admin', '2025-08-13 08:58:35', '普通角色');
INSERT INTO `sys_role` VALUES (100, '网络收藏夹用户', 'bookmark', 3, '1', 1, 1, '0', '0', 'admin', '2025-08-12 16:33:59', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 2000);
INSERT INTO `sys_role_menu` VALUES (1, 2001);
INSERT INTO `sys_role_menu` VALUES (1, 2002);
INSERT INTO `sys_role_menu` VALUES (1, 2003);
INSERT INTO `sys_role_menu` VALUES (1, 2004);
INSERT INTO `sys_role_menu` VALUES (1, 2005);
INSERT INTO `sys_role_menu` VALUES (1, 2006);
INSERT INTO `sys_role_menu` VALUES (100, 2000);
INSERT INTO `sys_role_menu` VALUES (100, 2001);
INSERT INTO `sys_role_menu` VALUES (100, 2002);
INSERT INTO `sys_role_menu` VALUES (100, 2003);
INSERT INTO `sys_role_menu` VALUES (100, 2004);
INSERT INTO `sys_role_menu` VALUES (100, 2005);
INSERT INTO `sys_role_menu` VALUES (100, 2006);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', '2592663252@qq.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-08-19 09:52:31', '2025-08-12 16:03:33', 'admin', '2025-08-12 16:03:33', '', '2025-08-19 09:52:31', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-08-12 16:03:33', '2025-08-12 16:03:33', 'admin', '2025-08-12 16:03:33', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (100, 103, '老登', '老登', '00', '2094666468@qq.com', '18731742332', '0', '', '$2a$10$My7.cXrN8ZTIBDUHUoQsOOaJWEOpuVvHMhkUV3eczT3guWLia9Z5W', '0', '2', '127.0.0.1', '2025-08-12 17:15:44', '2025-08-12 17:14:55', '', '2025-08-12 17:14:55', '', '2025-08-12 17:15:44', NULL);
INSERT INTO `sys_user` VALUES (101, 103, '老登', '老登', '00', '2094666468@qq.com', '18731742336', '0', '', '$2a$10$2w/1lHlplUTRaahrs9iHiegkiYxYGRYobwTNJHiHuhfoaGk7.jJwS', '0', '2', '', NULL, '2025-08-12 17:27:02', '', '2025-08-12 17:27:02', 'admin', '2025-08-12 17:30:25', NULL);
INSERT INTO `sys_user` VALUES (102, 103, 'kkkk', 'kkkk', '00', '209466468@qq.com', '18731742339', '0', '', '$2a$10$K9V3Cg.F46hBg5oQmLyNPem3Luev8J6zZTcbkdwcHtHHLMTgY7TDm', '0', '2', '', NULL, '2025-08-12 17:29:07', '', '2025-08-12 17:29:06', 'admin', '2025-08-12 17:30:26', NULL);
INSERT INTO `sys_user` VALUES (103, 105, 'kkkk', 'kkkk', '00', '20946661468@qq.com', '18731742339', '0', '', '$2a$10$aDmqXASFVCx7orQL3ydXquzrQqF2gOpk7fHnnwA7yNdcOt6TVHhoK', '0', '2', '127.0.0.1', '2025-08-13 17:08:19', '2025-08-13 08:56:22', '', '2025-08-13 08:56:22', 'admin', '2025-08-13 17:08:19', NULL);
INSERT INTO `sys_user` VALUES (104, 103, '老登', '老登', '00', '2094468@qq.com', '18731742331', '0', '', '$2a$10$qNHgpDufdqLJ5ojBh29guOyl9ZO2kkw8xYUOrQ3T99wnghJuSjHt.', '0', '2', '127.0.0.1', '2025-08-13 20:08:46', '2025-08-13 17:05:28', '', '2025-08-13 17:05:27', '', '2025-08-13 20:08:45', NULL);
INSERT INTO `sys_user` VALUES (105, 103, '久屿', '久屿', '00', 'sunjingyu0803@outlook.com', '19888888888', '0', '', '$2a$10$d5QcE5zO1SPQVNIZN70uKuDV57Sp4q4omPbnGC66yv5NxnkkwcQkO', '0', '2', '127.0.0.1', '2025-08-15 15:43:40', '2025-08-14 10:11:57', '', '2025-08-14 10:11:57', '', '2025-08-15 15:43:40', NULL);
INSERT INTO `sys_user` VALUES (106, 103, '久屿2', '久屿2', '00', 'sunjingyu@outlook.com', '13288888888', '0', '', '$2a$10$mQIAx3IxFaDvW./V3M6AI.r4qeZkCihCcnrwifXbF80wNdf3wGrJq', '0', '2', '127.0.0.1', '2025-08-14 16:58:50', '2025-08-14 16:58:32', '', '2025-08-14 16:58:32', '', '2025-08-14 16:58:49', NULL);
INSERT INTO `sys_user` VALUES (107, 103, 'jiuyu', 'jiuyu', '00', 'sunjingyu@2925.com', '15894561234', '0', '', '$2a$10$Z6Xc5aUhOC75aZ2tZIBlpOjlNr7gJMkY25SvaGoa48Lf6p/tZ27CG', '0', '2', '127.0.0.1', '2025-08-17 16:28:12', '2025-08-17 16:26:26', '', '2025-08-17 16:26:26', '', '2025-08-17 16:28:12', NULL);
INSERT INTO `sys_user` VALUES (108, 103, 'jiuyu', 'jiuyu', '00', 'sunjingyu0803@outlook.com', '16888888888', '0', '', '$2a$10$EzbrJiXAbDTfGt8h8zxdT.m1tuKyfWVCUhDjuN77znKU9pv.IwxOq', '0', '0', '127.0.0.1', '2025-08-18 19:30:12', '2025-08-18 17:15:24', '', '2025-08-18 17:15:23', '', '2025-08-18 19:30:12', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);
INSERT INTO `sys_user_post` VALUES (108, 4);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (108, 2);
INSERT INTO `sys_user_role` VALUES (108, 100);

SET FOREIGN_KEY_CHECKS = 1;
