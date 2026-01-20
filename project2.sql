CREATE DATABASE users_adverts;

create table users (
id INT AUTO_INCREMENT PRIMARY KEY,
date DATE NOT NULL,
user_id VARCHAR(50) NOT NULL,
view_adverts INT NOT NULL
);

select * from users;
select count(*) from users;

drop table users;

# 1. Напишите запрос SQL, выводящий одним числом количество уникальных пользователей в этой таблице в период с 2023-11-07 по 2023-11-15.
select count(distinct user_id) from users
where date >= '2023-11-07' AND date <= '2023-11-15';

# 2. Определите пользователя, который за весь период посмотрел наибольшее количество объявлений. 
select user_id, sum(view_adverts) as total_adverts
from users
group by user_id
order by total_adverts DESC
limit 1;

# 3. Определите день с наибольшим средним количеством просмотренных рекламных объявлений на пользователя, но учитывайте только дни с более чем 500 уникальными пользователями.
select date, count(distinct user_id) as unique_users, sum(view_adverts) as total_views, avg(view_adverts) as avg_views
from users
group by date
having count(distinct user_id) > 500
order by avg_views DESC
limit 1;

# 4. Напишите запрос возвращающий LT (продолжительность присутствия пользователя на сайте) по каждому пользователю. Отсортировать LT по убыванию.
select user_id, DATEDIFF(MAX(date), MIN(date)) as lt_days
from users
group by user_id
order by lt_days DESC;

# 5. Для каждого пользователя подсчитайте среднее количество просмотренной рекламы за день, а затем выясните, у кого самый высокий средний показатель среди тех, кто был активен как минимум в 5 разных дней.
select user_id, sum(view_adverts) / count(distinct date) as avg_views
from users
group by user_id
order by avg_views DESC;

select user_id, avg(daily_views) as avg_views, count(*) as active_days
from (
select user_id, date, sum(view_adverts) as daily_views
from users
group by user_id, date
) as daily
group by user_id
having active_days >= 5
order by avg_views DESC
limit 1;









