CREATE USER 'lab6_reader'@'localhost'
IDENTIFIED BY 'Replace_With_Your_Own_Password!';

GRANT SELECT, UPDATE ON ScoreManagement.lab6_scores
TO 'lab6_reader'@'localhost';

SHOW GRANTS FOR 'lab6_reader'@'localhost';
