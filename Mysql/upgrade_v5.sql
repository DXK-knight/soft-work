-- 工作日志关联绩效目标，审批通过后自动增加目标进度
ALTER TABLE t_work_log
  ADD COLUMN goal_id BIGINT NULL COMMENT '关联绩效目标ID' AFTER user_id,
  ADD COLUMN goal_progress_applied TINYINT NOT NULL DEFAULT 0 COMMENT '是否已计入目标进度' AFTER goal_id;
