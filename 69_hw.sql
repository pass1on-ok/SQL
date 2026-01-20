# 1. Определение наивысшей текущей зарплаты в каждом отделе
select s.emp_no, s.salary, de.dept_no, MAX(salary) OVER (PARTITION BY de.dept_no) AS max_salary_in_dept
from salaries s
join dept_emp de on s.emp_no = de.emp_no
where s.to_date = '9999-01-01' and de.to_date = '9999-01-01';

# 2. Сравнение зарплаты каждого сотрудника с средней зарплатой в их отделе
select s.emp_no, s.salary, de.dept_no, AVG(salary) OVER (PARTITION BY de.dept_no) as avg_salary_in_dept
from salaries s
join dept_emp de on s.emp_no = de.emp_no
where s.to_date = '9999-01-01' and de.to_date = '9999-01-01';

# 3. Ранжирование сотрудников в отделе по стажу работы
#разделить на партиции по департаменту и сортировать по hire_date.
select e.emp_no, e.hire_date, de.dept_no, DENSE_RANK() OVER (PARTITION BY de.dept_no ORDER BY e.hire_date ASC) as experience_rank
from employees e
join dept_emp de on e.emp_no = de.emp_no
where de.to_date = '9999-01-01';

# 4.Нахождение следующей должности каждого сотрудника
select emp_no, title as current_title, LEAD(title) OVER (PARTITION BY emp_no ORDER BY from_date) AS next_title
from titles
order by emp_no;

# 5. Определение начальной и последней зарплаты сотрудника:
SELECT DISTINCT emp_no, salary as current_salary, FIRST_VALUE(salary) OVER (PARTITION BY emp_no ORDER BY from_date) AS first_salary, LAST_VALUE(salary) OVER (PARTITION BY emp_no ORDER BY from_date RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_salary
FROM salaries
ORDER BY emp_no;

# Вычислить скользящее среднее зарплаты для каждого сотрудника, основываясь на его последних трех зарплатах.
SELECT emp_no, from_date,salary, AVG(salary) OVER (PARTITION BY emp_no ORDER BY from_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_salary
FROM salaries
ORDER BY emp_no, from_date;