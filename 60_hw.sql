# 1. Найдите количество сотрудников мужского пола (M) и женского пола (F) и выведите записи в порядке убывания по количеству сотрудников.

SELECT gender, COUNT(*) AS count
FROM employees
GROUP BY gender
ORDER BY count DESC;

#2. Найдите среднюю зарплату в разрезе должностей сотрудников (title), округлите эти средние зарплаты до 2 знаков после запятой и выведите записи в порядке убывания.
SELECT t.title, ROUND(AVG(s.salary), 2) AS avg_salary
FROM titles t
JOIN salaries s ON t.emp_no = s.emp_no
GROUP BY t.title
ORDER BY avg_salary DESC;

# 3. Вывести месяцы (от 1 до 12), и количество нанятых сотрудников в эти месяцы.

SELECT MONTH(hire_date), COUNT(*) AS count
FROM employees
GROUP BY MONTH(hire_date)
ORDER BY MONTH(hire_date) ASC;

#4.  Сформируйте запрос, который соединяет employees, dept_emp, departments и titles, чтобы показать имена и фамилии сотрудников, названия их отделов и их текущие должности (именно текущие должности, то есть фильтр по таблице titles, столбец to_date).

SELECT * FROM departments;

SELECT employees.first_name, employees.last_name, departments.dept_name, titles.title
FROM employees
JOIN dept_emp ON employees.emp_no = dept_emp.emp_no
JOIN departments ON dept_emp.dept_no = departments.dept_no
JOIN titles ON titles.emp_no = employees.emp_no
WHERE dept_emp.to_date = '9999-01-01' AND titles.to_date = '9999-01-01';

# 5. Используйте Self JOIN в таблице employees, чтобы найти пары сотрудников с одинаковыми фамилиями. Отобразите их имена и фамилии.
SELECT e1.first_name AS employees1_1, e1.last_name AS employees1_2, e2.first_name AS employees2_1, e2.last_name AS employees2_2
FROM employees e1
JOIN employees e2 ON e1.last_name = e2.last_name;






