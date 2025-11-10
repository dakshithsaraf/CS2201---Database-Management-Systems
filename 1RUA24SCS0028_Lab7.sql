
DROP DATABASE IF EXISTS SchoolDB;
CREATE DATABASE SchoolDB;
USE SchoolDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(50),
    Age INT,
    Marks DECIMAL(5,2)
);

CREATE TABLE StudentLogs (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    ActionType VARCHAR(50),
    ActionDate DATETIME,
    Description VARCHAR(200)
);


DELIMITER $$

CREATE TRIGGER before_student_insert BEFORE INSERT ON Students FOR EACH ROW
BEGIN
    IF NEW.Marks > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Marks cannot be greater than 100.';
    END IF;
END$$
DELIMITER ;


INSERT INTO Students (StudentName, Age, Marks) VALUES ('Ravi', 20, 95);  
INSERT INTO Students (StudentName, Age, Marks) VALUES ('Meena', 19, 99); 

DELIMITER $$

CREATE TRIGGER after_student_insert AFTER INSERT ON Students FOR EACH ROW
BEGIN
    INSERT INTO StudentLogs (ActionType, ActionDate, Description)
    VALUES ('INSERT', NOW(), CONCAT('New student added: ', NEW.StudentName, ' with Marks = ', NEW.Marks));
END$$
DELIMITER ;

INSERT INTO Students (StudentName, Age, Marks) VALUES ('Kiran', 21, 88);
SELECT * FROM StudentLogs;

DELIMITER $$

CREATE TRIGGER after_student_update AFTER UPDATE ON Students FOR EACH ROW
BEGIN
    IF NEW.Marks <> OLD.Marks THEN
        INSERT INTO StudentLogs (ActionType, ActionDate, Description)
        VALUES ('UPDATE', NOW(), CONCAT('Marks updated for ', OLD.StudentName, ' from ', OLD.Marks, ' to ', NEW.Marks));
    END IF;
END$$
DELIMITER ;

-- OUTPUT:
UPDATE Students SET Marks = 92 WHERE StudentName = 'Kiran';
SELECT * FROM StudentLogs;

DELIMITER $$

CREATE TRIGGER after_student_delete AFTER DELETE ON Students FOR EACH ROW
BEGIN
    INSERT INTO StudentLogs (ActionType, ActionDate, Description)
    VALUES ('DELETE', NOW(), CONCAT('Student deleted: ', OLD.StudentName));
END$$
DELIMITER ;


DELETE FROM Students WHERE StudentName = 'Ravi';
SELECT * FROM StudentLogs;

