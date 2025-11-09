# 技术练兵场 - 部署指南

完整的生产环境部署流程

## 📋 部署架构

- **数据库**: 爪子云 MySQL 8.0
- **后端**: run.claw.cloud (Docker)
- **前端**: Vercel
- **域名**: coder.fency.asia

---

## 🗄️ 数据库部署（爪子云）

### 1. 创建数据库

登录爪子云 MySQL 控制台，创建数据库 `coder_practice`

### 2. 执行初始化脚本

```sql
-- 上传并执行 coder-practice-backend/sql/init.sql
source /path/to/init.sql;
```

### 3. 验证数据库

```sql
USE coder_practice;
SHOW TABLES;
SELECT * FROM user LIMIT 5;
SELECT * FROM challenge LIMIT 5;
```

---

## 🔧 后端部署（run.claw.cloud）

### 步骤 1: 配置生产环境

编辑 `coder-practice-backend/src/main/resources/application-prod.yml`:

```yaml
spring:
  datasource:
    url: jdbc:mysql://YOUR_DB_HOST:3306/coder_practice?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
    username: root
    password: YOUR_DB_PASSWORD
    driver-class-name: com.mysql.cj.jdbc.Driver

server:
  port: 8001

logging:
  level:
    root: info

langchain4j:
  community:
    dashscope:
      chat-model:
        api-key: YOUR_DASHSCOPE_API_KEY
        model-name: qwen3-coder-plus
        temperature: 0.7
        max-tokens: 4096
        log-requests: false
        log-responses: false

sentry:
  dsn: YOUR_SENTRY_DSN
  send-default-pii: true
```

### 步骤 2: 更新 CORS 配置

编辑 `CorsConfig.java`，添加生产域名：

```java
.allowedOriginPatterns(
    "https://coder.fency.asia",
    "http://localhost:*",
    "https://*.vercel.app"
)
```

### 步骤 3: 构建 JAR 包

```bash
cd coder-practice-backend
mvn clean package -DskipTests
```

生成文件: `target/coder-practice-backend-0.0.1-SNAPSHOT.jar`

### 步骤 4: 构建 Docker 镜像

```bash
# 构建镜像
docker build -t coder-practice-backend:latest .

# 本地测试
docker run -d \
  -p 8001:8001 \
  -e SPRING_PROFILES_ACTIVE=prod \
  --name coder-backend-test \
  coder-practice-backend:latest

# 验证
curl http://localhost:8001/api/health
```

### 步骤 5: 推送到 Docker Hub

```bash
# 登录 Docker Hub
docker login

# 打标签
docker tag coder-practice-backend:latest fency24/coder-practice-backend:latest

# 推送镜像
docker push fency24/coder-practice-backend:latest
```

### 步骤 6: 部署到 run.claw.cloud

1. 登录 [run.claw.cloud](https://run.claw.cloud)
2. 点击 "App Launchpad"
3. 填写部署配置:
   - **镜像名**: `fency24/coder-practice-backend:latest`
   - **端口**: `8001`
   - **环境变量**: `SPRING_PROFILES_ACTIVE=prod`
   - **内存**: 512MB+
   - **CPU**: 0.5 vCPU+
   - **区域**: 选择离用户最近的区域

4. 点击 "Deploy" 部署

### 步骤 7: 获取后端域名

部署成功后，获得后端访问地址:
```
https://your-app-id.ap-southeast-1.clawcloudrun.com
```

### 步骤 8: 验证部署

```bash
# 健康检查
curl https://your-backend-url.com/api/health

# 测试接口
curl https://your-backend-url.com/api/challenges
curl https://your-backend-url.com/api/leaderboard
```

---

## 🎨 前端部署（Vercel）

### 步骤 1: 配置 vercel.json

编辑 `coder-practice-frontend/vercel.json`，替换后端地址:

```json
{
  "rewrites": [
    {
      "source": "/api/(.*)",
      "destination": "https://your-backend-url.clawcloudrun.com/api/$1"
    },
    {
      "source": "/(.*)",
      "destination": "/index.html"
    }
  ]
}
```

### 步骤 2: 构建测试

```bash
cd coder-practice-frontend

# 安装依赖
npm install

# 构建
npm run build

# 本地预览
npm run preview
```

访问 `http://localhost:5173` 测试功能

### 步骤 3: 部署到 Vercel

#### 方式 1: CLI 部署

```bash
# 安装 Vercel CLI
npm i -g vercel

# 登录
vercel login

# 部署
vercel

# 生产部署
vercel --prod
```

#### 方式 2: Git 集成部署

1. 将代码推送到 GitHub
2. 登录 [vercel.com](https://vercel.com)
3. 点击 "New Project"
4. 导入 GitHub 仓库
5. 配置项目:
   - **Framework Preset**: Vite
   - **Root Directory**: `coder-practice-frontend`
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`

6. 点击 "Deploy"

### 步骤 4: 配置自定义域名

1. 在 Vercel 项目设置中，点击 "Domains"
2. 添加域名: `coder.fency.asia`
3. 按照提示配置 DNS:
   - **类型**: CNAME
   - **名称**: `coder`
   - **值**: `cname.vercel-dns.com`

4. 等待 DNS 生效（通常 5-30 分钟）

### 步骤 5: 验证部署

访问 `https://coder.fency.asia`:
- ✅ 首页正常加载
- ✅ 排行榜数据正常显示
- ✅ 挑战列表正常显示
- ✅ 筛选功能正常工作

---

## 🔍 故障排查

### 后端问题

#### 1. 数据库连接失败

```bash
# 检查数据库配置
# 检查数据库是否允许远程连接
# 检查防火墙规则
```

#### 2. Docker 容器启动失败

```bash
# 查看容器日志
docker logs coder-practice-backend

# 检查端口占用
netstat -anp | grep 8001
```

#### 3. API 返回 500 错误

```bash
# 检查后端日志
# 验证数据库连接
# 检查 Sentry 错误报告
```

### 前端问题

#### 1. API 请求失败 (CORS 错误)

- 检查后端 CORS 配置
- 确认 `vercel.json` 代理配置正确
- 检查后端域名是否正确

#### 2. 页面空白

- 打开浏览器开发者工具查看控制台错误
- 检查 API 请求是否成功
- 验证后端服务是否正常运行

#### 3. 路由 404

- 确认 `vercel.json` 包含 SPA 回退配置
- 检查 Vue Router 配置

---

## 📊 监控与维护

### 1. 健康检查

设置定时任务，定期检查服务健康:

```bash
# 后端健康检查
curl https://your-backend-url.com/api/health

# 前端访问检查
curl -I https://coder.fency.asia
```

### 2. 日志监控

- **后端**: 通过 Sentry 监控错误
- **前端**: 通过 Vercel Analytics 监控访问

### 3. 数据库备份

```bash
# 定期备份数据库
mysqldump -h YOUR_DB_HOST -u root -p coder_practice > backup_$(date +%Y%m%d).sql
```

### 4. 更新部署

#### 更新后端:

```bash
# 1. 更新代码
# 2. 重新构建
mvn clean package -DskipTests
docker build -t fency24/coder-practice-backend:latest .
docker push fency24/coder-practice-backend:latest

# 3. 在 run.claw.cloud 重新部署
```

#### 更新前端:

```bash
# Git 集成自动部署
git add .
git commit -m "update frontend"
git push

# 或使用 CLI
vercel --prod
```

---

## 🎯 性能优化

### 后端优化

1. **数据库索引**: 确保关键查询有索引
2. **缓存**: 使用 Redis 缓存热点数据
3. **连接池**: 配置合理的数据库连接池大小

### 前端优化

1. **代码分割**: 路由懒加载
2. **图片优化**: 使用 WebP 格式
3. **CDN**: 使用 Vercel CDN 加速静态资源

---

## 📝 部署检查清单

### 部署前

- [ ] 数据库已创建并初始化
- [ ] 生产环境配置已更新（数据库、API Key）
- [ ] CORS 配置包含生产域名
- [ ] 敏感信息已从代码中移除
- [ ] 本地测试通过

### 部署后

- [ ] 后端健康检查接口正常
- [ ] 前端页面正常访问
- [ ] API 请求成功
- [ ] 排行榜数据正常显示
- [ ] 挑战列表正常显示
- [ ] HTTPS 证书有效
- [ ] 域名解析正确

---

## 🆘 技术支持

遇到问题？

1. 查看日志文件
2. 检查 Sentry 错误报告
3. 参考本文档的故障排查部分
4. 提交 Issue

---

**部署完成！🎉**

现在您的技术练兵场已经成功上线，开始您的技术征战之旅吧！
