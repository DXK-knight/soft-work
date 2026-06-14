-- 历史考核记录：按自评30%+领导70%重算最终分与等级
SET NAMES utf8mb4;
USE performance_db;

UPDATE t_performance_review
SET final_score = ROUND(self_score * 0.3 + leader_score * 0.7, 2),
    grade = CASE
        WHEN ROUND(self_score * 0.3 + leader_score * 0.7, 2) >= 90 THEN 'S'
        WHEN ROUND(self_score * 0.3 + leader_score * 0.7, 2) >= 80 THEN 'A'
        WHEN ROUND(self_score * 0.3 + leader_score * 0.7, 2) >= 70 THEN 'B'
        WHEN ROUND(self_score * 0.3 + leader_score * 0.7, 2) >= 60 THEN 'C'
        ELSE 'D'
    END
WHERE status = 'Completed'
  AND self_score IS NOT NULL
  AND leader_score IS NOT NULL;

-- 仅有领导评分、无自评的历史记录：最终分取领导分
UPDATE t_performance_review
SET final_score = leader_score,
    grade = CASE
        WHEN leader_score >= 90 THEN 'S'
        WHEN leader_score >= 80 THEN 'A'
        WHEN leader_score >= 70 THEN 'B'
        WHEN leader_score >= 60 THEN 'C'
        ELSE 'D'
    END
WHERE status = 'Completed'
  AND self_score IS NULL
  AND leader_score IS NOT NULL
  AND (final_score IS NULL OR grade IS NULL);
