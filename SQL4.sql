SELECT * FROM ScoreManagement.lab6_scores;
UPDATE ScoreManagement.lab6_scores
SET score = 85 WHERE score_id = 101;
DROP USER 'lab6_reader'@'localhost';