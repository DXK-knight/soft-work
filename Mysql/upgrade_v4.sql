-- 考核分项得分（自评/领导评按指标库打分）
CREATE TABLE IF NOT EXISTS t_review_indicator_score (
  detail_id BIGINT NOT NULL AUTO_INCREMENT,
  review_id BIGINT NOT NULL,
  indicator_id BIGINT NOT NULL,
  score_type VARCHAR(10) NOT NULL COMMENT 'Self/Leader',
  score DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (detail_id),
  UNIQUE KEY uk_review_indicator_type (review_id, indicator_id, score_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='绩效考核分项得分';
