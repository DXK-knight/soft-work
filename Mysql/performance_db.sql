/*
 Navicat Premium Dump SQL

 Source Server         : work2
 Source Server Type    : MySQL
 Source Server Version : 80041 (8.0.41)
 Source Host           : localhost:3306
 Source Schema         : performance_db

 Target Server Type    : MySQL
 Target Server Version : 80041 (8.0.41)
 File Encoding         : 65001

 Date: 09/06/2026 18:26:25
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_approval_flow
-- ----------------------------
DROP TABLE IF EXISTS `t_approval_flow`;
CREATE TABLE `t_approval_flow`  (
  `flow_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流转实例ID',
  `log_id` bigint NOT NULL COMMENT '关联的日志ID',
  `current_node_id` bigint NOT NULL COMMENT '当前审批人用户ID(指派该部门领导)',
  `is_finished` tinyint NOT NULL DEFAULT 0 COMMENT '流程是否结束(0:流转中, 1:已结束)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '流程启动时间',
  PRIMARY KEY (`flow_id`) USING BTREE,
  UNIQUE INDEX `idx_log_id`(`log_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2064271279581650946 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '审批流转实例表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_approval_flow
-- ----------------------------
INSERT INTO `t_approval_flow` VALUES (2063192137865805825, 1, 2, 1, '2026-06-06 17:31:53');
INSERT INTO `t_approval_flow` VALUES (2063195081642274817, 2, 2, 1, '2026-06-06 17:43:34');
INSERT INTO `t_approval_flow` VALUES (2063195191105220610, 3, 2, 1, '2026-06-06 17:44:01');
INSERT INTO `t_approval_flow` VALUES (2063195283325382658, 4, 2, 1, '2026-06-07 21:42:35');
INSERT INTO `t_approval_flow` VALUES (2063609255465848833, 6, 2, 1, '2026-06-07 21:09:21');
INSERT INTO `t_approval_flow` VALUES (2064267008626745346, 8, 2, 1, '2026-06-09 16:43:02');
INSERT INTO `t_approval_flow` VALUES (2064267369479495682, 11, 2, 1, '2026-06-09 16:44:28');
INSERT INTO `t_approval_flow` VALUES (2064267381097717761, 10, 2, 1, '2026-06-09 16:44:31');
INSERT INTO `t_approval_flow` VALUES (2064271267900514306, 15, 6, 1, '2026-06-09 16:59:57');
INSERT INTO `t_approval_flow` VALUES (2064271279581650945, 14, 6, 1, '2026-06-09 17:00:00');

-- ----------------------------
-- Table structure for t_approval_record
-- ----------------------------
DROP TABLE IF EXISTS `t_approval_record`;
CREATE TABLE `t_approval_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `flow_id` bigint NOT NULL COMMENT '所属流转实例ID',
  `approver_id` bigint NOT NULL COMMENT '具体审批领导的用户ID',
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审批批注/意见',
  `action` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '审批动作(Approved:同意, Rejected:驳回)',
  `action_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '处理时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2064272760393261059 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '审批流水记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_approval_record
-- ----------------------------
INSERT INTO `t_approval_record` VALUES (2063609541622239234, 2063609255465848833, 2, '11111', 'Rejected', '2026-06-07 21:10:29');
INSERT INTO `t_approval_record` VALUES (2063609565110341633, 2063195191105220610, 2, '', 'Approved', '2026-06-07 21:10:35');
INSERT INTO `t_approval_record` VALUES (2063610572611522562, 2063195283325382658, 2, '啊打发发达', 'Rejected', '2026-06-07 21:14:35');
INSERT INTO `t_approval_record` VALUES (2063617765121576962, 2063195081642274817, 2, '', 'Approved', '2026-06-07 21:43:10');
INSERT INTO `t_approval_record` VALUES (2064267426710773761, 2064267369479495682, 2, '', 'Approved', '2026-06-09 16:44:41');
INSERT INTO `t_approval_record` VALUES (2064270010871799810, 2064267381097717761, 2, '', 'Approved', '2026-06-09 16:54:58');
INSERT INTO `t_approval_record` VALUES (2064270022305472514, 2064267008626745346, 2, '', 'Approved', '2026-06-09 16:55:00');
INSERT INTO `t_approval_record` VALUES (2064271581240188930, 2064271279581650945, 6, '', 'Approved', '2026-06-09 17:01:12');
INSERT INTO `t_approval_record` VALUES (2064271590845145089, 2064271267900514306, 6, '', 'Approved', '2026-06-09 17:01:14');
INSERT INTO `t_approval_record` VALUES (2064272748112338945, 2063195283325382658, 2, '', 'Approved', '2026-06-09 17:05:50');
INSERT INTO `t_approval_record` VALUES (2064272760393261058, 2063192137865805825, 2, '', 'Approved', '2026-06-09 17:05:53');

-- ----------------------------
-- Table structure for t_department
-- ----------------------------
DROP TABLE IF EXISTS `t_department`;
CREATE TABLE `t_department`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门ID',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '部门名称',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_department
-- ----------------------------
INSERT INTO `t_department` VALUES (1, '研发部', '2026-06-06 16:13:53');
INSERT INTO `t_department` VALUES (2, '人事部', '2026-06-06 16:13:53');

-- ----------------------------
-- Table structure for t_performance_summary
-- ----------------------------
DROP TABLE IF EXISTS `t_performance_summary`;
CREATE TABLE `t_performance_summary`  (
  `summary_id` bigint NOT NULL AUTO_INCREMENT COMMENT '汇总ID',
  `user_id` bigint NOT NULL COMMENT '员工ID',
  `summary_month` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '统计月份(格式: YYYY-MM)',
  `total_logs` int NOT NULL DEFAULT 0 COMMENT '提交日志总数',
  `approved_logs` int NOT NULL DEFAULT 0 COMMENT '通过总数',
  `performance_score` decimal(5, 2) NOT NULL DEFAULT 0.00 COMMENT '绩效得分',
  `calculate_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '统计时间',
  PRIMARY KEY (`summary_id`) USING BTREE,
  UNIQUE INDEX `idx_user_month`(`user_id` ASC, `summary_month` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2064273678018895875 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '月度绩效汇总表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_performance_summary
-- ----------------------------
INSERT INTO `t_performance_summary` VALUES (2064273495285653505, 1, '2026-06', 7, 4, 57.10, '2026-06-09 17:08:48');
INSERT INTO `t_performance_summary` VALUES (2064273495285653506, 4, '2026-06', 2, 1, 50.00, '2026-06-09 17:08:48');
INSERT INTO `t_performance_summary` VALUES (2064273495285653507, 5, '2026-06', 2, 2, 100.00, '2026-06-09 17:08:48');
INSERT INTO `t_performance_summary` VALUES (2064273616496844801, 4, '2026-05', 3, 1, 33.30, '2026-06-09 17:09:17');
INSERT INTO `t_performance_summary` VALUES (2064273678018895874, 4, '2026-08', 1, 1, 100.00, '2026-06-09 17:09:32');

-- ----------------------------
-- Table structure for t_role
-- ----------------------------
DROP TABLE IF EXISTS `t_role`;
CREATE TABLE `t_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色编码',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_role
-- ----------------------------
INSERT INTO `t_role` VALUES (1, '普通员工', 'EMPLOYEE');
INSERT INTO `t_role` VALUES (2, '部门领导', 'LEADER');
INSERT INTO `t_role` VALUES (3, '系统管理员', 'ADMIN');

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账号',
  `password_hash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '加密或明文密码',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '真实姓名',
  `dept_id` bigint NOT NULL COMMENT '所属部门ID',
  `role_id` bigint NOT NULL COMMENT '所属角色ID',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(1:启用, 0:禁用)',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `idx_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (1, 'user101', '123456', '普通员工张三', 1, 1, 1);
INSERT INTO `t_user` VALUES (2, 'lead1', '123456', '研发经理李四', 1, 2, 1);
INSERT INTO `t_user` VALUES (3, 'admin', '123456', '系统管理员', 2, 3, 1);
INSERT INTO `t_user` VALUES (4, 'user102', '123456', '普通员工李四', 1, 1, 1);
INSERT INTO `t_user` VALUES (5, 'user103', '123456', '普通员工王五', 2, 1, 1);
INSERT INTO `t_user` VALUES (6, 'lead2', '123456', '人事部经理', 2, 2, 1);

-- ----------------------------
-- Table structure for t_work_log
-- ----------------------------
DROP TABLE IF EXISTS `t_work_log`;
CREATE TABLE `t_work_log`  (
  `log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `user_id` bigint NOT NULL COMMENT '提交员工ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作日志详细内容',
  `work_date` date NOT NULL COMMENT '工作日期',
  `hours` decimal(3, 1) NOT NULL COMMENT '耗时(小时)',
  `progress` int NOT NULL COMMENT '进度百分比(0-100)',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Draft' COMMENT '日志状态(Draft:草稿, Pending:待审批, Final:已通过)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '工作日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_work_log
-- ----------------------------
INSERT INTO `t_work_log` VALUES (1, 1, '完成绩效系统需求调研，整理系统功能模块文档。', '2026-06-06', 8.0, 100, 'Final', '2026-06-06 16:13:53', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (2, 1, '数据库模型表设计与关联关系优化。', '2026-06-05', 7.5, 75, 'Final', '2026-06-06 17:38:58', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (3, 1, '编写后端审批流转接口及逻辑代码。', '2026-06-18', 9.0, 35, 'Final', '2026-06-06 17:43:57', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (4, 1, '前端界面开发，调试审批流程交互逻辑。', '2026-06-24', 10.0, 60, 'Final', '2026-06-06 17:44:19', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (5, 1, '性能数据库种子数据初始化与清理。', '2026-06-20', 6.0, 100, 'Draft', '2026-06-06 17:44:34', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (6, 1, '修复审批流中偶现的节点查询异常。', '2026-06-23', 7.5, 75, 'Draft', '2026-06-06 17:44:47', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (7, 1, '部门绩效数据汇总逻辑的单元测试。', '2026-06-08', 8.0, 95, 'Draft', '2026-06-06 18:49:03', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (8, 4, '配合完成系统压力测试，记录系统响应耗时。', '2026-06-09', 8.0, 90, 'Final', '2026-06-09 16:42:54', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (9, 4, '协助处理研发部人员权限映射问题。', '2026-05-13', 8.0, 65, 'Draft', '2026-06-09 16:43:20', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (10, 4, '系统文档归档与备份。', '2026-05-14', 7.5, 100, 'Final', '2026-06-09 16:43:33', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (11, 4, '完善绩效打分模块的计算公式逻辑。', '2026-08-13', 8.0, 0, 'Final', '2026-06-09 16:43:46', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (12, 4, '参与周例会，汇报本周工作进度。', '2026-06-08', 8.0, 0, 'Draft', '2026-06-09 16:43:56', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (13, 4, '整理人事部绩效反馈数据。', '2026-05-12', 8.0, 0, 'Draft', '2026-06-09 16:44:05', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (14, 5, '完成六月份员工绩效初步考核统计。', '2026-06-09', 8.0, 100, 'Final', '2026-06-09 16:58:12', '2026-06-09 18:22:10');
INSERT INTO `t_work_log` VALUES (15, 5, '审核各部门提交的绩效汇总表。', '2026-06-08', 8.0, 100, 'Final', '2026-06-09 16:58:21', '2026-06-09 18:22:10');

-- ----------------------------
-- v2/v3 绩效管理扩展表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `t_performance_goal` (
  `goal_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `creator_id` bigint NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` varchar(500) NULL,
  `target_value` int NOT NULL,
  `current_value` int DEFAULT 0,
  `weight` int NOT NULL DEFAULT 100,
  `period_month` varchar(7) NOT NULL,
  `cycle_id` bigint NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Draft',
  `reject_comment` varchar(500) NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`goal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_performance_review` (
  `review_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `period_month` varchar(7) NOT NULL,
  `self_score` decimal(5,2) NULL,
  `self_comment` varchar(500) NULL,
  `leader_score` decimal(5,2) NULL,
  `leader_comment` varchar(500) NULL,
  `final_score` decimal(5,2) NULL,
  `grade` varchar(5) NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Draft',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `uk_user_month` (`user_id`, `period_month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_performance_appeal` (
  `appeal_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `ref_type` varchar(20) NOT NULL,
  `ref_id` bigint NOT NULL,
  `reason` varchar(500) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `handler_id` bigint NULL,
  `handle_comment` varchar(500) NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `handle_time` datetime NULL,
  PRIMARY KEY (`appeal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_notification` (
  `notification_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `type` varchar(30) NOT NULL,
  `title` varchar(100) NOT NULL,
  `content` varchar(500) NULL,
  `is_read` tinyint DEFAULT 0,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_performance_cycle` (
  `cycle_id` bigint NOT NULL AUTO_INCREMENT,
  `cycle_name` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'NotStarted',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cycle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_indicator` (
  `indicator_id` bigint NOT NULL AUTO_INCREMENT,
  `indicator_name` varchar(100) NOT NULL,
  `indicator_type` varchar(20) NOT NULL,
  `score_standard` varchar(500) NULL,
  `default_weight` int NOT NULL DEFAULT 100,
  `status` tinyint NOT NULL DEFAULT 1,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`indicator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `t_performance_cycle` VALUES (1, '2026年第二季度考核', '2026-04-01', '2026-06-30', 'Running', NOW());
INSERT IGNORE INTO `t_indicator` VALUES (1, '工作业绩完成度', 'Performance', '按目标完成比例评分', 40, 1, NOW());
INSERT IGNORE INTO `t_indicator` VALUES (2, '专业能力', 'Ability', '专业技能与解决问题能力', 30, 1, NOW());
INSERT IGNORE INTO `t_indicator` VALUES (3, '工作态度', 'Attitude', '责任心、协作与主动性', 30, 1, NOW());

SET FOREIGN_KEY_CHECKS = 1;
