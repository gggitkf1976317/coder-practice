# Coder Practice Backend

技术练兵场后端服务

## 技术栈

- **Java**: 21
- **Spring Boot**: 3.3.4
- **MyBatis Plus**: 3.5.6
- **MySQL**: 8.0+
- **LangChain4j**: AI 集成
- **Sentry**: 错误监控

## 快速开始

### 1. 数据库准备

```bash
# 登录 MySQL
mysql -u root -p

# 执行初始化脚本
source sql/init.sql
```

### 2. 配置文件

编辑 `src/main/resources/application-local.yml`:

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/coder_practice?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
    username: your_username
    password: your_password

langchain4j:
  community:
    dashscope:
      chat-model:
        api-key: your_dashscope_api_key
        model-name: qwen3-coder-plus
```

### 3. 启动服务

```bash
mvn spring-boot:run
```

服务将在 `http://localhost:8001` 启动

## API 接口

### 健康检查
```
GET /api/health
```

### 挑战相关
```
GET /api/challenges          # 获取挑战列表
GET /api/challenges/{id}     # 获取挑战详情
```

### 排行榜
```
GET /api/leaderboard         # 获取排行榜
```

## 部署

### Docker 部署

```bash
# 构建 JAR
mvn clean package -DskipTests

# 构建镜像
docker build -t coder-practice-backend:latest .

# 运行容器
docker run -d \
  -p 8001:8001 \
  -e SPRING_PROFILES_ACTIVE=prod \
  --name coder-practice-backend \
  coder-practice-backend:latest
```

### 推送到 Docker Hub

```bash
# 登录
docker login

# 打标签
docker tag coder-practice-backend your_username/coder-practice-backend:latest

# 推送
docker push your_username/coder-practice-backend:latest
```

## 配置说明

### 环境配置

- `application.yml`: 主配置文件
- `application-local.yml`: 本地开发配置
- `application-prod.yml`: 生产环境配置

### CORS 配置

在 `CorsConfig.java` 中配置允许的域名：

```java
.allowedOriginPatterns(
    "https://coder.fency.asia",
    "http://localhost:*",
    "https://*.vercel.app"
)
```

## 项目结构

```
src/main/java/com/fency/coderpractice/
├── config/              # 配置类
├── controller/          # 控制器
├── service/            # 服务层
├── mapper/             # 数据访问层
├── entity/             # 实体类
├── dto/                # 数据传输对象
├── vo/                 # 视图对象
└── common/             # 公共类
```

## 许可证

MIT
