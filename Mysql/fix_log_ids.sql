-- 将工作日志超长 ID 重映射为 1、2、3… 短序号，并同步审批流关联
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TEMPORARY TABLE IF EXISTS log_id_map;
CREATE TEMPORARY TABLE log_id_map (
  old_id BIGINT PRIMARY KEY,
  new_id BIGINT NOT NULL UNIQUE
);

SET @seq = 0;
INSERT INTO log_id_map (old_id, new_id)
SELECT log_id, (@seq := @seq + 1)
FROM t_work_log
ORDER BY create_time, log_id;

UPDATE t_approval_flow f
INNER JOIN log_id_map m ON f.log_id = m.old_id
SET f.log_id = m.new_id;

UPDATE t_performance_appeal a
INNER JOIN log_id_map m ON a.ref_id = m.old_id
SET a.ref_id = m.new_id
WHERE a.ref_type = 'LOG';

UPDATE t_work_log w
INNER JOIN log_id_map m ON w.log_id = m.old_id
SET w.log_id = -m.new_id;

UPDATE t_work_log SET log_id = ABS(log_id) WHERE log_id < 0;

SET @max_id = (SELECT COALESCE(MAX(log_id), 0) FROM t_work_log);
SET @sql = CONCAT('ALTER TABLE t_work_log AUTO_INCREMENT = ', @max_id + 1);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET FOREIGN_KEY_CHECKS = 1;

SELECT log_id, user_id, LEFT(content, 40) AS content, work_date
FROM t_work_log
ORDER BY log_id;
