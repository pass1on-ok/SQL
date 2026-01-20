create database mini_project;

create table t_tab1 (
id INT AUTO_INCREMENT PRIMARY KEY,
goods_type varchar(100) not null,
quantity int not null,
amount int not null,
seller_name varchar(100) not null
);

select * from t_tab1;

insert into t_tab1 values (1, 'mobile phone', 2, 400000, 'Mike');
insert into t_tab1 values (2, 'keyboard', 1, 10000, 'Mike');
insert into t_tab1 values (3, 'mobile phone', 1, 50000, 'Jane');
insert into t_tab1 values (4, 'monitor', 1, 110000, 'Joe');
insert into t_tab1 values (5, 'monitor', 2, 80000, 'Jane');
insert into t_tab1 values (6, 'mobile phone', 1, 130000, 'Joe');
insert into t_tab1 values (7, 'mobile phone', 1, 60000, 'Anna');
insert into t_tab1 values (8, 'printer', 1, 90000, 'Anna');
insert into t_tab1 values (9, 'keyboard', 2, 10000, 'Anna');
insert into t_tab1 values (10, 'printer', 1, 80000, 'Mike');

create table t_tab2 (
id INT AUTO_INCREMENT PRIMARY KEY,
name varchar(100) not null,
salary int not null,
age int not null
);

select * from t_tab2;

insert into t_tab2 values (1, 'Anna', 110000, 27);
insert into t_tab2 values (2, 'Jane', 80000., 25);
insert into t_tab2 values (3, 'Mike', 120000, 25);
insert into t_tab2 values (4, 'Joe', 70000, 24);
insert into t_tab2 values (5, 'Rita', 120000, 29);


# 1.
select distinct goods_type
from t_tab1;

select count(distinct goods_type)
from t_tab1;  # 4

# 2.
select sum(quantity) as count_goods, sum(quantity * amount) as sum_goods
from t_tab1
where goods_type = 'mobile phone'; # 5 - 1040000

# 3.
select * from t_tab2
where salary > 100000; # 3

# 4. 
select max(salary) as max_salary, min(salary) as min_salary, max(age) as max_age, min(age) as min_age
from t_tab2;

# 5.
select goods_type, avg(quantity) as avg_quantity
from t_tab1
where goods_type in ('keyboard', 'printer')
group by goods_type;

# 6.
SELECT seller_name, SUM(amount) AS total_sales
FROM t_tab1
GROUP BY seller_name
ORDER BY total_sales DESC;

# 7. Напишите запрос, который вернёт имя сотрудника, тип товара, кол-во товара, стоимость товара, заработную плату и возраст сотрудника MIKE.
select t1.seller_name, t1.goods_type, t1.quantity, t1.amount, t2.salary, t2.age
from t_tab1 t1
join t_tab2 t2 on t2.name = t1.seller_name
where t1.seller_name = 'Mike';

# 8. 1 сотрудник
SELECT t2.name, t2.age
FROM t_tab2 t2
LEFT JOIN t_tab1 t1 ON t2.name = t1.seller_name
WHERE t1.seller_name IS NULL;

# 9. 3 сотрудника
select name, salary 
from t_tab2
where age < 26;

# 10. 0 строк
SELECT * FROM t_tab1 t
JOIN t_tab2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';







