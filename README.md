# Tlias-docker

## 简介

一个 Java web demo。CRUD。

- 前端：Vue3 + Element-plus
- 后端：Springboot + Jwt + Logback
- 数据：Mysql
- 云存储：Aliyun OSS
- 部署：Docker compose

## 部署

1. 在 https://jdk.java.net/archive/ 下载适合自己平台的 jdk21.0.2，解压至 `tlias/` 下

1. 更改 `.env` ，填写 tlias 项目的绝对路径（包括 tlias 自身），阿里云 OSS 的 `key_id` 和 `key_secret`，如：
    ``` .env
    APP_PATH=/path/to/tlias
    OSS_ACCESS_KEY_ID='YOUR_KEY_ID'
    OSS_ACCESS_KEY_SECRET='YOUR_KEY_SECRET'
    ```
    这些参数会被 docker compose 读取

1. 启动
    ``` bash
    docker compose up -d
    ```

1. 访问你的 ip，默认端口80，登录账号密码参看 `mysql/inti/tlias.sql` 中的数据。

1. 停止
    ``` bash
    docker compose down -v
    ```