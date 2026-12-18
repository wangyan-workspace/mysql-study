-- 建数据库
create database class;

-- 查看数据库
show databases;

-- 进入/使用数据库（class）
use class;

-- 创建学生表
create table student (
  id int unsigned not null auto_increment,
  number varchar(20) not null,
  password varchar(255) not null,
  classId int unsigned not null,
  name varchar(50) not null,
  primary key (id),
  unique key uk_student_number (number)
);

-- 创建课程表
create table lesson (
  id int unsigned not null auto_increment,
  name varchar(100) not null,
  primary key (id)
);

-- 创建中间表：选课关系表
create table lesson_student (
  lesson_id int unsigned not null,
  student_id int unsigned not null,

  -- 联合主键：同一个学生不能重复选同一门课
  primary key (lesson_id, student_id),

  -- 两个外键，分别指向课程表和学生表
  constraint fk_ls_lesson foreign key (lesson_id) references lesson (id),
  constraint fk_ls_student foreign key (student_id) references student (id)
);

-- 插入数据(学生表)
insert into student (id, number, password, classId, name) values
  (1, '160101', '202cb962ac59075b964b07152d234b70', 1, '张三'),
  (2, '160201', '202cb962ac59075b964b07152d234b70', 2, '李四'),
  (3, '160102', '202cb962ac59075b964b07152d234b70', 1, '王五'),
  (4, '160103', '202cb962ac59075b964b07152d234b70', 1, '王麻子'),
  (5, '160104', '202cb962ac59075b964b07152d234b70', 1, '赵四'),
  (6, '160202', '202cb962ac59075b964b07152d234b70', 2, '刘能');

-- 插入数据（课程表）
insert into lesson (id, name) values
  (1, '计算机网络'),
  (2, 'Java程序设计'),
  (3, '软件项目管理'),
  (4, '网络安全');

-- 插入数据（中间表）
insert into lesson_student (lesson_id, student_id) values
  (1, 1), (2, 1), (3, 1),
  (1, 2), (4, 2),
  (1, 3), (2, 3),
  (1, 4), (2, 4), (3, 4),
  (1, 5), (2, 5),
  (1, 6), (4, 6);