# Discuz X3.5 Docker 部署

这个Docker Compose配置用于部署Discuz X3.5论坛系统，连接到您本地已运行的MySQL数据库，并将所有数据存储到本地。

# 功能特性
- 配合本地 MySQL container使用
- 连接到本地MySQL数据库（将数据库地址配置为host.docker.internal）
- 数据持久化存储到本地目录
```
# 启动Discuz服务
docker-compose up -d

# 查看服务状态
docker-compose ps
```

## 访问应用

- 应用地址：http://localhost:8080
- 管理员账号：admin
- 管理员密码：admin123（请及时修改）

## 数据备份

所有Discuz数据都存储在 `./data/` 目录中，包括：
- 用户上传的文件
- 配置文件
- 数据库数据（通过MySQL）
- 用户头像和附件

可通过Discuz内置的备份恢复功能进行备份。