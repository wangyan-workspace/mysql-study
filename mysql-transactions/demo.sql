-- 创建数据库
create database account;

-- 查询数据库
show databases;

-- 使用数据库
use account;

-- 设置字符集
set names utf8mb4;

-- 临时关闭外键检查
-- 这是当前会话级别的设置，关闭外键约束检查，通常是为了导入数据时不受建表/插入顺序限制
set foreign_key_checks = 0;

-- 删除旧表
-- 如果当前数据库里已经存在 user 表，直接删掉，表里的数据全部丢失(⚠️ 这是破坏性操作)；
-- 如果不存在，也不会报错。
drop table if exists `user`; 

-- 创建 user 表
create table `user` (
  id int(0) not null auto_increment,
  username varchar(255) character set utf8mb4 collate utf8mb4_0900_ai_ci null default null,
  balance decimal(10, 2) null default null,
  primary key (id)
);

-- 插入两条数据
insert into user values(1, '张三', 100.00);
insert into user values(2, '李四', 100.00);

-- 恢复外键检查
set foreign_key_checks = 1;

-- 例子：张三账户转账转出100元到李四的账户
-- 1、张三账户减去100元
-- 2、李四账户增加100元
update user set balance = balance - 100 where id = 1;
update user set balance = balance + 100 where id = 2;
-- 如果我们更新完张三的账户后，准备更新李四账户的时候出现了错误
-- （比如程序错误，或者数据库没法连接、或者异常断电等错误）。
-- 这样的话就导致了数据不一致。为了保证数据的一致性，这个时候我们就可以使用事务。

-- Mysql中用BEGIN, ROLLBACK, COMMIT来实现事务
-- BEGIN 开始一个事务
-- ROLLBACK 事务回滚
-- COMMIT 事务确认

begin;
update user set balance = balance - 100 where id = 1;
rollback;

begin;
update user set balance = balance - 100 where id = 1;
update user set balance = balance + 100 where id = 2;
commit;