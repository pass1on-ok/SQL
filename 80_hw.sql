# 1. Процедура для получения сотрудников по зарплате и департаменту
DELIMITER //

CREATE PROCEDURE GetEmployeesBySalaryAndDept(
    IN p_salary DECIMAL(10,2),
    IN p_dept CHAR(4)
)
BEGIN
    SELECT 
        e.emp_no,
        e.first_name,
        e.gender
    FROM employees e
    INNER JOIN (
        SELECT emp_no, AVG(salary) as avg_salary
        FROM salaries
        GROUP BY emp_no
        HAVING AVG(salary) > p_salary
    ) s ON e.emp_no = s.emp_no
    INNER JOIN dept_emp de ON e.emp_no = de.emp_no
    WHERE de.dept_no = p_dept
    GROUP BY e.emp_no, e.first_name, e.gender;
END //

DELIMITER ;

CALL GetEmployeesBySalaryAndDept(60000, 'd001');

# 2. Функция для получения максимальной зарплаты по имени
SELECT * FROM employees;
DELIMITER //

CREATE FUNCTION GetMaxSalaryByName(f_name VARCHAR(50))
RETURNS DECIMAL(10,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE max_salary DECIMAL(10,2);
    
    SELECT MAX(s.salary) INTO max_salary
    FROM employees e
    INNER JOIN salaries s ON e.emp_no = s.emp_no
    WHERE e.first_name = f_name;
    
    RETURN IFNULL(max_salary, 0);
END //

DELIMITER ;

SELECT GetMaxSalaryByName('Saniya') as max_salary;

# WORLD DATABASE
# 1. Посчитайте количество городов в каждой стране, где IndepYear = 1991 (Independence Year).
SELECT c.Code AS CountryCode, c.Name AS CountryName, COUNT(ct.ID) AS CityCount
FROM country c
LEFT JOIN city ct ON c.Code = ct.CountryCode
WHERE c.IndepYear = 1991
GROUP BY c.Code, c.Name;

# 2. Узнайте, какая численность населения и средняя продолжительность жизни людей в Аргентине (ARG).
SELECT Name AS CountryName, Population, LifeExpectancy
FROM country
WHERE Code = 'ARG';

# 3. В какой стране самая высокая продолжительность жизни?
SELECT Name AS CountryName, LifeExpectancy
FROM country
WHERE LifeExpectancy IS NOT NULL
ORDER BY LifeExpectancy DESC
LIMIT 1;

# 4. Перечислите все языки, на которых говорят в регионе «Southeast Asia».
SELECT DISTINCT cl.Language, c.Name AS CountryName, cl.IsOfficial, cl.Percentage
FROM country c
INNER JOIN countrylanguage cl ON c.Code = cl.CountryCode
WHERE c.Region = 'Southeast Asia'
ORDER BY c.Name, cl.Percentage DESC;

# 5. Посчитайте сумму SurfaceArea для каждого континента.
SELECT Continent,SUM(SurfaceArea) AS TotalSurfaceArea
FROM country
GROUP BY Continent
ORDER BY TotalSurfaceArea DESC;