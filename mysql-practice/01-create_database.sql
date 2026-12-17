-- 创建一个数据库
create database book;

-- 显示当前存在的数据库
show databases;

-- 选择你所需要操作的数据库(book是数据库名)
use book;

-- 查看当前数据库有哪些表
show tables;

-- 数据库设置中文编码
set names utf8;

-- 在数据库里创建一张表（users表）
create table users (
  username varchar(20),
  sex int(1),
  status int(1)
);

-- 显示表的结构
describe users;

-- 给表插入一条数据
insert into users(username, sex, status) values('itying', 1, 1);

-- 给表插入多条数据
INSERT INTO users (username, sex, status) VALUES
  ('golang', 1, 0),
  ('php', 0, 1),
  ('beego', 0, 1);

-- 查看一张表的所有内容
select * from users;

-- 根据条件筛选指定的数据
select * from users where username = 'itying';

-- 修改指定的数据
update users set status = 10 where username = 'golang';

-- 删除指定的数据
delete from users where username = 'php';

-- 按指定的数据排序
-- 按照 status 倒叙排序
select * from users order by status desc;  

-- 统计数量
select count(1) from users;

-- limit
select username, sex from users limit 2;
select username, sex from users limit 2, 2;

-- 删除指定的表
drop table users;


-- 删除指定的数据库
drop database practice;