UPDATE lab6_scores
SET score = 90 WHERE score_id = 101;

SELECT * FROM lab6_scores WHERE score_id = 101;
SELECT * FROM lab6_score_log ORDER BY log_id;
SHOW TRIGGERS FROM ScoreManagement;
DROP TRIGGER IF EXISTS trg_lab6_student_name;
SHOW TRIGGERS FROM ScoreManagement;
