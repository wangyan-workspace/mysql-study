-- 进入 MySQL
mysql -u root -p

-- 建数据库
create database if not exists blog character set utf8mb4 collate utf8mb4_0900_ai_ci;

-- 查看数据库
show databases;

-- 进入/使用数据库（blog）
use blog;

-- 建表（先建类别表）
create table article_cate (
  id int unsigned not null auto_increment,
  title varchar(100) not null,
  state tinyint not null default 1,
  primary key (id)
);

-- 建表（再建文章表，通过外键约束与文章类别表建立关联）
create table article (
  id int unsigned not null auto_increment,
  title varchar(255) not null,
  description text,
  cate_id int unsigned not null,
  state tinyint not null default 1,
  primary key (id),
  constraint fk_article_cate foreign key (cate_id) references article_cate (id)
);

-- 查看有哪些表
show tables;

-- 插入数据（类别表）
insert into article_cate (title, state) values 
  ('国内', 1),
  ('国际', 1),
  ('娱乐', 1);

-- 插入数据（文章表）
insert into article (title, cate_id, state) values
  ('8月份CPI同比上涨2.8% 猪肉价格...', 1, 1),
  ('中国联通与中国电信共建共享5G', 1, 1),
  ('林郑月娥斥责暴徒破坏港铁', 2, 1),
  ('这些老师的口头禅，想起那些年', 2, 1),
  ('美国空军一号差点遭雷劈', 3, 1);

-- 查询表所有数据（类别表）
select * from article_cate;

-- 查询表所有数据（文章表）
select * from article;

-- 查找一个文章并显示每个文章的分类
select article.id as id, article.title as title, article_cate.title as cate from article, article_cate where article.cate_id = article_cate.id;
-- 等价描述(内连接)
select article.id as id, article.title as title, article_cate.title as cate from article inner join article_cate on article.cate_id = article_cate.id;

-- 确认列名和当前表结构
desc article;

-- 删除description列
alter table article drop column description;