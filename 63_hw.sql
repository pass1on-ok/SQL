#1. Создание простого View: Напишите SQL-запрос для создания представления (View), которое отображает имена и фамилии всех сотрудников.

CREATE VIEW FirstView AS
SELECT first_name, last_name
FROM employees;

SELECT * FROM FirstView;

# 2. View с JOIN: Создайте представление, которое объединяет таблицы employees и salaries, показывая идентификатор сотрудника, его имя, фамилию и текущую зарплату.
CREATE VIEW SecondView As
SELECT e.emp_no,e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s ON s.emp_no = e.emp_no
WHERE s.to_date = '9999-01-01';

SELECT * FROM SecondView;

# 3. View для агрегированных данных: Создайте представление, которое показывает среднюю зарплату по каждому отделу.

CREATE VIEW ThirdView as
SELECT d.dept_no, d.dept_name, AVG(s.salary) AS avg_salary
from departments d
join dept_emp dm on dm.dept_no = d.dept_no
join salaries s on s.emp_no = dm.emp_no
where s.to_date = '9999-01-01' AND dm.to_date = '9999-01-01'
group by d.dept_no, d.dept_name;

drop view ThirdView;

SELECT * FROM ThirdView;

#4. Комбинированный View с JOIN и WHERE: Создайте представление, которое отображает информацию о сотрудниках, работающих в отделе 'Sales'
select * from departments;

create view FourthView as
select d.dept_no, d.dept_name, e.emp_no, e.first_name , e.last_name, e.birth_date, e.gender, e.hire_date
from departments d 
join dept_emp de on de.dept_no = d.dept_no
join employees e on de.emp_no = e.emp_no
where d.dept_name = 'Sales'
group by d.dept_no, d.dept_name, e.emp_no, e.first_name , e.last_name, e.birth_date, e.gender, e.hire_date;

select * from FourthView;
