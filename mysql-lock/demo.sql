-- 表级锁

-- 添加读锁
-- 可以并发读，但是不能并发写，读锁期间，没释放锁之前不能进行写操作。
-- 使用场景：读取结果集的最新版本，同时防止其他事务产生更新该结果集
-- 主要用在需要数据依存关系时确认某行记录是否存在，并确保没有人对这个记录进行 update 或者 delete 操作
lock table user read;

-- 该指令会执行失败，无法成功写入
insert into user values(3, '王五', 50.00);

unlock tables;

-- 读锁关闭后可以进行写操作
insert into user values(3, '王五', 50.00);


-- 添加写锁
-- 只有锁表的用户可以进行读写操作，其他用户不行（并发下对商品库存的操作）
lock table user write;
insert into user values(4, '赵六', 150.00);
unlock tables;
