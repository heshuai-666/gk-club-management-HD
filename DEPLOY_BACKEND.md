# 后端部署说明

这份后端现在已经整理成可以直接挂到云平台的形态。

## 已补好的内容

1. 支持 Docker 部署
2. 支持 `Procfile`
3. 支持 Render 配置模板
4. 支持 Railway 配置模板
5. 数据库路径支持环境变量
6. CORS 白名单支持环境变量
7. 反向代理场景支持 `TRUST_PROXY`

## 关键文件

- `Dockerfile`
- `.dockerignore`
- `Procfile`
- `.env.production.example`
- `deploy.render.yaml`
- `deploy.railway.json`

## 前端域名白名单

当前默认白名单是：

- `https://gk-club-management.vercel.app`

对应环境变量：

```env
CORS_ORIGINS=https://gk-club-management.vercel.app
```

如果你以后前端域名变了，就改这里。

## 数据库文件

当前后端使用 SQLite。

必须保证部署平台有持久化磁盘或持久化卷，否则数据会丢。

推荐：

- CVM / 云服务器
- Render 挂载磁盘
- Railway 挂载持久卷

不推荐：

- 纯静态托管
- 无持久化文件系统的 Serverless

## 正式部署前至少要改

1. `JWT_SECRET`
2. `APP_SECRET`
3. `SEED_SUPER_ADMIN_PASSWORD`
4. `CORS_ORIGINS`

## 启动检查

部署后检查：

- `/api/health`
- 管理员登录
- 注册
- 忘记密码
- 任务发布和删除
