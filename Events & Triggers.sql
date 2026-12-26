-- Events & Triggers

-- Triggers
SELECT *
FROM Parks_and_Recreation.employee_demographics;

SELECT *
FROM Parks_and_Recreation.employee_salary;

DELIMITER //
CREATE TRIGGER Parks_and_Recreation.employee_insert
     AFTER INSERT ON Parks_and_Recreation.employee_salary
     FOR EACH ROW
BEGIN
    INSERT INTO Parks_and_Recreation.employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END 
DELIMITER ;

INSERT INTO Parks_and_Recreation.employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'Rishab', 'Chourasia', 'Data Analyst', 100000, 7);

UPDATE Parks_and_Recreation.employee_demographics 
SET age = 21, 
    gender = 'Male', 
    birth_date = '2005-04-24'
WHERE employee_id = 13;

UPDATE Parks_and_Recreation.employee_salary
SET dept_id = 7
WHERE employee_id = 13;


-- Events
SELECT *
FROM Parks_and_Recreation.employee_demographics;

DELIMITER //
CREATE EVENT Parks_and_Recreation.delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
    DELETE
    FROM Parks_and_Recreation.employee_demographics
    WHERE age >= 60;
END
DELIMITER ;