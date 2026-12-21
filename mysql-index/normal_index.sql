-- 用 50 万条数据演示：
insert into users (username) select username from users;

-- 创建普通索引
-- 基本语法
-- create index 索引名 on 表名 (列名);
create index username_index on users (username);

-- 查看索引
show index from users;

show index from users\g;

-- 删除索引
drop index username_index on users;

-- 创建唯一索引（主键是一种唯一索引）
create unique index name_index on users(username);


-- 另外的一种创建和删除方式
alter table users add index username_key (username);
alter table users drop index username_key;

alter table users add unique users_index (username);
alter table users drop index users_index;