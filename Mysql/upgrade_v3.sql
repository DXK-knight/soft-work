-- EPMSystem v3：绩效周期、考核指标、目标审批流、评分等级
SET NAMES utf8mb4;
USE performance_db;

CREATE TABLE IF NOT EXISTS `t_performance_cycle` (
  `cycle_id` bigint NOT NULL AUTO_INCREMENT,
  `cycle_name` varchar(100) NOT NULL COMMENT '周期名称',
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'NotStarted' COMMENT 'NotStarted/Running/Ended/Archived',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cycle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `t_indicator` (
  `indicator_id` bigint NOT NULL AUTO_INCREMENT,
  `indicator_name` varchar(100) NOT NULL,
  `indicator_type` varchar(20) NOT NULL COMMENT 'Performance/Ability/Attitude',
  `score_standard` varchar(500) NULL,
  `default_weight` int NOT NULL DEFAULT 100,
  `status` tinyint NOT NULL DEFAULT 1,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`indicator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 逐列添加（已存在则跳过，需手动忽略错误）
ALTER TABLE `t_performance_goal` ADD COLUMN `weight` int NOT NULL DEFAULT 100 COMMENT '权重百分比' AFTER `target_value`;
ALTER TABLE `t_performance_goal` ADD COLUMN `reject_comment` varchar(500) NULL AFTER `status`;
ALTER TABLE `t_performance_goal` ADD COLUMN `cycle_id` bigint NULL AFTER `period_month`;

ALTER TABLE `t_performance_review` ADD COLUMN `final_score` decimal(5,2) NULL AFTER `leader_comment`;
ALTER TABLE `t_performance_review` ADD COLUMN `grade` varchar(5) NULL AFTER `final_score`;

INSERT IGNORE INTO `t_performance_cycle` (`cycle_id`, `cycle_name`, `start_date`, `end_date`, `status`) VALUES
(1, '2026年第二季度考核', '2026-04-01', '2026-06-30', 'Running');

INSERT IGNORE INTO `t_indicator` (`indicator_id`, `indicator_name`, `indicator_type`, `score_standard`, `default_weight`) VALUES
(1, '工作业绩完成度', 'Performance', '按目标完成比例评分', 40),
(2, '专业能力', 'Ability', '专业技能与解决问题能力', 30),
(3, '工作态度', 'Attitude', '责任心、协作与主动性', 30);
