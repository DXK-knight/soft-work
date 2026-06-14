-- EPMSystem v2 升级脚本：新增绩效管理 OOP 功能表
SET NAMES utf8mb4;
USE performance_db;

CREATE TABLE IF NOT EXISTS `t_performance_goal` (
  `goal_id` bigint NOT NULL,
  `user_id` bigint NOT NULL COMMENT '目标所属员工',
  `creator_id` bigint NOT NULL COMMENT '创建人（领导/管理员）',
  `title` varchar(200) NOT NULL,
  `description` varchar(500) NULL,
  `target_value` int NOT NULL COMMENT '目标值',
  `current_value` int DEFAULT 0 COMMENT '当前完成值',
  `period_month` varchar(7) NOT NULL COMMENT '考核月份 YYYY-MM',
  `status` varchar(20) NOT NULL DEFAULT 'Active',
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
  `status` varchar(20) NOT NULL DEFAULT 'Draft',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `uk_user_month` (`user_id`, `period_month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_performance_appeal` (
  `appeal_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `ref_type` varchar(20) NOT NULL COMMENT 'LOG/SCORE',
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

-- 示例绩效目标
INSERT IGNORE INTO `t_performance_goal` VALUES
(9001, 1, 2, '完成3个功能模块开发', '本月研发任务', 3, 1, '2026-06', 'Active', NOW(), NOW()),
(9002, 4, 2, '提交8篇工作日志', '日志考核目标', 8, 5, '2026-06', 'Active', NOW(), NOW());
