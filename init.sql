-- 1. 彻底删除所有root用户（清除任何密码残留）
DROP USER IF EXISTS 'root'@'%';
DROP USER IF EXISTS 'root'@'localhost';
DROP USER IF EXISTS 'root'@'127.0.0.1';
DROP USER IF EXISTS 'root'@'gateway';

-- 2. 创建无密码用户（MariaDB 12 免密语法：不写 BY 子句）
CREATE USER 'root'@'%' IDENTIFIED WITH mysql_native_password;
CREATE USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password;
CREATE USER 'root'@'127.0.0.1' IDENTIFIED WITH mysql_native_password;
CREATE USER 'root'@'gateway' IDENTIFIED WITH mysql_native_password;

-- 3. 授予权限（必须执行）
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON *.* TO 'root'@'localhost' WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON *.* TO 'root'@'127.0.0.1' WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON *.* TO 'root'@'gateway' WITH GRANT OPTION;

-- 4. 强制刷新权限（核心步骤）
FLUSH PRIVILEGES;