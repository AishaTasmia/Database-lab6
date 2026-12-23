CREATE TABLE lab6_score_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    score_id INT NOT NULL,
    old_score DECIMAL(5,2) NOT NULL,
    new_score DECIMAL(5,2) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_lab6_score_update
AFTER UPDATE ON lab6_scores
FOR EACH ROW
BEGIN
    IF OLD.score <> NEW.score THEN
        INSERT INTO lab6_score_log
            (score_id, old_score, new_score)
        VALUES (OLD.score_id, OLD.score, NEW.score);
    END IF;
END//
DELIMITER ;
