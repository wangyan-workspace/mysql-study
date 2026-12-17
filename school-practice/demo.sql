-- 创建一个班级数据库 school，里面包含一张班级表 class，包含编号(id)、姓名(name)、邮件(email)、成绩(score)

-- 创建一个 school 的数据库
create database school;

-- 创建一个 class 表里面有 id、name、email、score 字段
-- primary key (id) 表示 id 为主键，让 id 值唯一，不得重复。
create table class (
  id int(11) not null auto_increment,
  name varchar(255),
  email varchar(255),
  score tinyint(4),
  primary key (id)
);

-- 给这个班级表 class 新增 5-10 条学员记录
insert into class values(1, '张三','itying@qq.com', 89);
insert into class values(2, '李四','test@qq.com', 87);
insert into class values(3, '王五','nodejs@qq.com', 98);
insert into class values(4, '赵四','java@hostmail.com', 59);
insert into class values(5, '小马','888@qq.com', 66);
insert into class values(6, '小李','999@163.com', 88);
insert into class values(7, '小张','golang@qq.com', 55);
insert into class values(8, '小王','js@qq.com', 74);

-- 查看班级所有字段的记录
select * from class;

-- 查看班级 id,name 的记录
select id, name from class;

-- 查找 emial 不为空的数据
select * from class where email is not null;

-- 查找 emial 为空的数据
select * from class where email is null;

-- 查找成绩大于等于 70 小于等于 90 的数据
select * from class where score >= 70 and score <= 99;

-- 等价写法
select * from class where score between 70 and 99;

-- 查找成绩大于等于 70 小于等于 90 以外的数据
select * from class where score not between 70 and 99;

-- 查找 score 为 89 和 98 的数据
select * from class where score in (89, 98);

-- 查找 score 不是 89 和 98 的数据
select * from class where score not in (89, 98);

-- or  
select * from class where score = 87 or score = 88;

-- and
select * from class where score >= 70 and score < 99;

-- 模糊查询
select * from class where email like "%qq%";

select * from class where email like "ja%";

select * from class where email like "%163.com";

select * from class where email not like "%163.com";


-- Mysql 分组函数

-- 统计班级的平均分
select avg(score) from class;

-- 统计班级一共多少人
select count(1) from class;

-- 找出这个班成绩最高的学生
-- 查找最高分
select max(score) from class; 
-- 查找最高分对应的学生
select * from class where score in (select max(score) from class);

-- 找出这个班成绩最低的学生
-- 查找最低分
select min(score) from class;
-- 查找最低分对应的学生
select * from class where score in (select min(score) from class);

-- 统计这个班的总分
select sum(score) from class;

-- Mysql 别名
select max(score) as maxScore from class;

select name as username from class;