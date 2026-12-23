USE ScoreManagement;
DELIMITER //
CREATE TRIGGER trg_lab6_student_name
BEFORE INSERT ON lab6_students
FOR EACH ROW
BEGIN
    SET NEW.sname = TRIM(NEW.sname);
    IF NEW.sname = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Student name cannot be blank';
    END IF;
END//
DELIMITER ;
