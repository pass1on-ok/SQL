# 1. Найдите всех сотрудников, которые работали как минимум в 2 департаментах. Вывести их имя и фамилию. Показать записи в порядке возрастания.
# без вложенного запроса
SELECT e.first_name, e.last_name
FROM employees e
JOIN dept_emp de ON de.emp_no = e.emp_no
GROUP BY e.emp_no, e.first_name, e.last_name
HAVING COUNT(DISTINCT de.dept_no) >= 2
ORDER BY e.first_name, e.last_name;

# с вложенным запросом
SELECT e.first_name, e.last_name
FROM employees e
WHERE e.emp_no IN (
    SELECT de.emp_no
    FROM dept_emp de
    GROUP BY de.emp_no
    HAVING COUNT(DISTINCT de.dept_no) >= 2
)
ORDER BY e.first_name, e.last_name;

#2. Вывести имя, фамилию и зарплату самого высокооплачиваемого сотрудника.
# с вложенным запросом
SELECT e.first_name, e.last_name, (SELECT MAX(salary) FROM salaries WHERE emp_no = e.emp_no) AS salary
FROM employees e
ORDER BY (SELECT MAX(salary) FROM salaries WHERE emp_no = e.emp_no) DESC
LIMIT 1;

# 3. Создайте запрос, который выбирает названия всех отделов, в которых работает более 100 сотрудников.
# без вложенного запроса
SELECT d.dept_name, COUNT(de.emp_no) as count
FROM departments d
JOIN dept_emp de ON de.dept_no = d.dept_no
GROUP BY d.dept_no 
HAVING COUNT(de.emp_no) > 100;

# с вложенным запросом
SELECT d.dept_name
FROM departments d
WHERE d.dept_no IN(
	SELECT de.dept_no 
    FROM dept_emp de
    GROUP BY de.dept_no
    HAVING COUNT(de.emp_no) > 100
);


#4. Напишите запрос, который находит имена и фамилии всех сотрудников, которые никогда не были менеджерами.

SELECT e.first_name, e.last_name 
FROM employees e
WHERE e.emp_no NOT IN (SELECT dm.emp_no FROM dept_manager dm);

# 5. Создайте запрос, который для каждого отдела выводит сотрудников, получающих наибольшую зарплату в этом отделе.
SELECT d.dept_no, e.emp_no, e.first_name, e.last_name, s.salary
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN salaries s ON e.emp_no = s.emp_no
JOIN departments d ON d.dept_no = de.dept_no
WHERE s.salary = (
    SELECT MAX(s2.salary)
    FROM dept_emp de2
    JOIN salaries s2 ON de2.emp_no = s2.emp_no
    WHERE de2.dept_no = de.dept_no
)
ORDER BY d.dept_no, e.emp_no;


# 6. Напишите запрос, который выбирает названия отделов, где средняя зарплата выше общей средней зарплаты по компании.

SELECT d.dept_name, AVG(s.salary) AS avg_salary
FROM departments d
JOIN dept_emp de ON d.dept_no = de.dept_no
JOIN salaries s ON de.emp_no = s.emp_no
GROUP BY d.dept_no, d.dept_name
HAVING AVG(s.salary) > (
    SELECT AVG(s2.salary)
    FROM salaries s2
);



