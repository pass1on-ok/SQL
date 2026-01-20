# 1
drop index idx_hire_date on employees;

create index idx_hire_date 
on employees(hire_date);

select * from employees
where hire_date > 2000-01-01;

# до индекса 0.0041 сек
# после индекса 0.0014 сек


# 2
select * from employees
where first_name = 'Georgi' and last_name = 'Facello';

create index idx_name
on employees(first_name, last_name);

drop index idx_name on employees;

# before index 0.156 sec
# after index 0.0029 sec







