# 1. Условный оператор IF
SELECT emp_no, first_name, last_name, IF(((YEAR(CURDATE()) - YEAR(hire_date)) > 30), 'Veteran Employee', 'New Employee') AS employee_status
FROM employees

# 2. Условный оператор IF
SELECT emp_no, birth_date, first_name, last_name, IF(((YEAR(CURDATE()) - YEAR(birth_date)) > 63), 'Пенсионер', 'Активный сотрудник') AS age_status
FROM employees

#3. CASE WHEN
SELECT first_name, last_name,
    CASE 
        WHEN (YEAR(CURDATE()) - YEAR(birth_date)) < 30 THEN 'молодой'
        WHEN (YEAR(CURDATE()) - YEAR(birth_date)) BETWEEN 30 AND 50 THEN 'средний'
        ELSE 'старший'
    END AS age_range
FROM employees;
 
 SELECT * FROM employees;
 
 # 4. REGEXP
 SELECT * FROM employees
 WHERE first_name REGEXP '^[AB]';
 
 # 5. Условный оператор IFNULL
CREATE DATABASE IF NOT EXISTS TrainingDB;
USE TrainingDB;

CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT,
    performance_rating INT,
    years_of_service INT,
    salary DECIMAL(10, 2)
);


INSERT INTO Employees (first_name, last_name, department_id, performance_rating, years_of_service, salary)
VALUES
('John', 'Doe', 1, NULL, 5, 50000),
('Jane', 'Smith', NULL, 4, 2, NULL),
('Alice', 'Johnson', 2, 3, 8, 75000),
('Bob', 'Brown', NULL, NULL, NULL, 60000),
('Charlie', 'Davis', 3, 2, 10, 40000);

ALTER TABLE Employees ADD COLUMN default_salary DECIMAL(10, 2);
UPDATE Employees SET default_salary = NULL; 
UPDATE Employees SET default_salary = 28000 WHERE employee_id = 1;

SELECT * FROM employees;

SELECT first_name, last_name, department_id, IFNULL(salary, 'Unknown') AS salary
FROM employees;

# 6.COALESCE (используете БД TrainingDB )
SELECT first_name, last_name, department_id, COALESCE(salary, default_salary, 25000) AS new_salary
FROM employees;
