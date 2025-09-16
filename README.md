# mariadb 12.0.2 Docker 项目

基于 `mariadb:12.0.2` 镜像的 mariadb 12.0.2 容器化项目。

## 特性

- 使用 mariadb 12.0.2 版本
- root 用户无密码访问
- 支持从 127.0.0.1 连接
- 数据持久化存储
- 自定义配置文件

## 快速开始

### 1. 启动容器

```bash
docker-compose up -d
```

### 2. 连接数据库

从本地连接（无密码）：

```bash
# 使用 mysql 客户端（本地连接）
mysql -h 127.0.0.1 -P 3306 -u root

# 从远程主机连接（替换为实际的 Docker 主机 IP）
mysql -h <Docker主机IP> -P 3306 -u root

# 或者使用 docker exec 进入容器
docker exec -it mysql55 mysql -u root
```

**注意**：root 用户已配置为可以从任何 IP 地址连接（包括远程主机）。

### 3. 停止容器

```bash
docker-compose down
```

## 配置说明

### docker-compose.yml
- 使用 `drupalci/mysql-5.5:production` 镜像
- 映射端口 3306:3306
- 设置 `MYSQL_ALLOW_EMPTY_PASSWORD=yes` 允许 root 无密码
- 挂载数据目录和配置文件

### my.cnf
- 绑定地址设置为 `0.0.0.0`，允许外部连接
- 设置 SQL 模式为严格模式

### init.sql
- 初始化脚本，创建允许远程访问的 root 用户
- 设置 root 用户无密码，可从任何主机连接

## 目录结构

```
.
├── docker-compose.yml    # Docker Compose 配置文件
├── my.cnf               # MySQL 配置文件
├── init.sql             # 数据库初始化脚本
├── data/                # MySQL 数据目录（持久化存储）
└── README.md            # 项目说明文档
```

## 注意事项

1. **安全警告**：此配置仅适用于开发环境，生产环境请设置密码
2. **数据持久化**：数据存储在 `./data` 目录中
3. **端口冲突**：确保本地 3306 端口未被占用
4. **首次启动**：首次启动可能需要较长时间来初始化数据库

## 常用命令

```bash
# 查看容器状态
docker-compose ps

# 查看容器日志
docker-compose logs mysql

# 重启容器
docker-compose restart mysql

# 进入容器
docker exec -it MariaDB-12.0.2 bash

# 备份数据库
docker exec MariaDB-12.0.2 mysqldump -u root --all-databases > backup.sql

# 恢复数据库
docker exec -i MariaDB-12.0.2 mysql -u root < backup.sql

# 运行连接测试
./test-connection.sh

# 运行远程连接测试
./test-remote-connection.sh

# 运行数据库功能测试
./test-database.sh
```

## 故障排除

### 容器启动失败
1. 检查端口是否被占用：`netstat -tlnp | grep 3306`
2. 查看容器日志：`docker-compose logs mysql`
3. 清理数据目录：`rm -rf ./data/*`（注意：会丢失所有数据）

### 无法连接数据库
1. 确认容器正在运行：`docker-compose ps`
2. 检查防火墙设置
3. 验证 MySQL 配置：`docker exec mysql55 cat /etc/mysql/my.cnf`
