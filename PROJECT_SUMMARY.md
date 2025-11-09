# 技术练兵场 - 项目总结

## 🎯 项目概览

**技术练兵场（Coder Practice）** 是一个古战场主题的技术学习与挑战平台，采用现代化的前后端分离架构。

### 核心特性

- ⚔️ **古战场主题化**: 沉浸式的古风界面设计，将编程学习包装为征战沙场
- 🤖 **AI 智能出题**: 基于 LangChain4j 集成通义千问大模型
- 💰 **俸禄系统**: 完成挑战获得积分奖励
- 🏆 **排行榜**: 三大榜单（天下豪杰、江湖豪杰、后起之秀）
- 📜 **征战史料**: 记录学习历程与成长轨迹
- 🎯 **多维度挑战**: 支持多技术方向（前端、后端、AI、游戏开发等）

---

## 📊 技术架构

### 技术栈统计

```
Languages:
- Vue:        60.6%
- Java:       22.3%
- CSS:         6.0%
- HTML:        5.8%
- JavaScript:  5.2%
- Dockerfile:  0.1%
```

### 后端技术栈

| 技术 | 版本 | 用途 |
|-----|------|-----|
| JDK | 21 | Java 运行环境 |
| Spring Boot | 3.3.4 | 核心框架 |
| MyBatis Plus | 3.5.6 | ORM 框架 |
| MySQL | 8.0+ | 关系型数据库 |
| LangChain4j | - | AI 集成框架 |
| Lombok | - | 简化 Java 代码 |
| Sentry | 7.17.0 | 错误监控 |

### 前端技术栈

| 技术 | 版本 | 用途 |
|-----|------|-----|
| Vue | 3.4.29 | 前端框架 |
| Vite | 5.4.8 | 构建工具 |
| Vue Router | 4.3.0 | 路由管理 |
| Pinia | 2.1.7 | 状态管理 |
| Axios | 1.7.7 | HTTP 客户端 |
| TypeScript | - | 类型支持 |

---

## 📁 项目结构

```
curosr_h/
├── coder-practice-backend/          # Spring Boot 后端
│   ├── sql/
│   │   └── init.sql                 # 数据库初始化脚本
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/fency/coderpractice/
│   │   │   │   ├── config/          # 配置类（CORS、MyBatis Plus）
│   │   │   │   ├── controller/      # 控制器（Health、Challenge、Leaderboard）
│   │   │   │   ├── service/         # 服务层
│   │   │   │   ├── mapper/          # 数据访问层
│   │   │   │   ├── entity/          # 实体类
│   │   │   │   ├── dto/             # 数据传输对象
│   │   │   │   ├── vo/              # 视图对象
│   │   │   │   └── common/          # 公共类（Result）
│   │   │   └── resources/
│   │   │       ├── application.yml           # 主配置
│   │   │       ├── application-local.yml     # 本地配置
│   │   │       └── application-prod.yml      # 生产配置
│   ├── Dockerfile                   # Docker 部署配置
│   ├── pom.xml                      # Maven 依赖
│   └── README.md                    # 后端文档
│
├── coder-practice-frontend/         # Vue 3 前端
│   ├── src/
│   │   ├── api/                     # API 接口
│   │   │   ├── request.ts           # Axios 配置
│   │   │   ├── challenge.ts         # 挑战接口
│   │   │   └── leaderboard.ts       # 排行榜接口
│   │   ├── components/              # 通用组件
│   │   │   ├── ChallengeCard.vue    # 挑战卡片
│   │   │   └── LeaderboardCard.vue  # 排行榜卡片
│   │   ├── stores/                  # Pinia 状态管理
│   │   │   ├── user.ts              # 用户状态
│   │   │   ├── challenge.ts         # 挑战状态
│   │   │   └── leaderboard.ts       # 排行榜状态
│   │   ├── views/                   # 页面组件
│   │   │   └── Home.vue             # 首页
│   │   ├── router/                  # 路由配置
│   │   ├── App.vue                  # 根组件
│   │   ├── main.ts                  # 入口文件
│   │   └── styles.css               # 全局样式
│   ├── index.html
│   ├── package.json
│   ├── tsconfig.json                # TypeScript 配置
│   ├── vite.config.ts               # Vite 配置
│   ├── vercel.json                  # Vercel 部署配置
│   └── README.md                    # 前端文档
│
├── README.md                        # 主文档
├── DEPLOYMENT.md                    # 部署指南
├── PROJECT_SUMMARY.md               # 项目总结（本文件）
└── .gitignore                       # Git 忽略配置
```

---

## 🗄️ 数据库设计

### 核心表结构

1. **user** - 用户表
   - 用户基本信息
   - 积分（俸禄）
   - 军衔等级
   - 完成的挑战数

2. **challenge** - 挑战题目表
   - 题目信息
   - 难度分级
   - 奖励积分
   - 通过率统计
   - AI 生成标识

3. **user_challenge** - 用户挑战记录表
   - 挑战状态
   - 代码提交
   - 测试结果
   - 尝试次数

4. **leaderboard** - 排行榜缓存表
   - 用户排名
   - 实时积分
   - 军衔等级

5. **learning_history** - 学习历史表
   - 行为记录
   - 积分变化
   - 学习轨迹

6. **ai_question_log** - AI 出题记录表
   - AI 请求记录
   - 生成的题目
   - Token 消耗

---

## 🎨 UI 设计特色

### 古战场主题元素

- **配色方案**: 
  - 主色: `#7a5230` (古铜色)
  - 金色: `#d4af37` (黄金)
  - 背景: `#f8ecd1` (羊皮纸色)

- **视觉元素**:
  - ⚔️ 武器图标
  - 🏆 排行榜奖杯
  - 💰 俸禄（积分）
  - 📜 史料卷轴

- **军衔系统**:
  - 新兵
  - 后起之秀 (21-30名)
  - 江湖豪杰 (11-20名)
  - 天下豪杰 (1-10名)
  - 状元/榜眼/探花 (前三名)

### 页面布局

1. **英雄区**: 全屏沉浸式欢迎页面
2. **排行榜区**: 展示前 10 名将军
3. **功能营地**: 三大核心功能入口
4. **精选关卡**: 可筛选的挑战列表
5. **征战史料**: 个人学习历史

---

## 🔌 API 接口

### 已实现接口

```
GET  /api/health                    # 健康检查
GET  /api/challenges                # 获取挑战列表（支持筛选、分页）
GET  /api/challenges/{id}           # 获取挑战详情
GET  /api/leaderboard               # 获取排行榜
```

### 待实现接口

```
POST /api/auth/register             # 用户注册
POST /api/auth/login                # 用户登录
GET  /api/user/profile              # 获取用户信息
POST /api/challenges/submit         # 提交挑战答案
GET  /api/history                   # 获取学习历史
POST /api/ai/generate               # AI 生成题目
```

---

## 🚀 部署方案

### 生产环境架构

```
[用户] 
  ↓
[Vercel CDN] (前端)
  ↓ /api/* 代理
[run.claw.cloud] (后端 Docker)
  ↓
[爪子云 MySQL] (数据库)
```

### 部署清单

- ✅ **数据库**: 爪子云 MySQL 8.0
- ✅ **后端**: run.claw.cloud Docker 部署
- ✅ **前端**: Vercel 自动部署
- ✅ **域名**: coder.fency.asia
- ✅ **HTTPS**: Vercel 自动证书
- ✅ **监控**: Sentry 错误追踪

---

## 📝 开发规范

### 后端规范

- **分层架构**: Controller → Service → Mapper
- **统一返回**: `Result<T>` 封装
- **异常处理**: 全局异常处理器
- **代码风格**: Google Java Style
- **注释规范**: JavaDoc

### 前端规范

- **组件化**: 单一职责原则
- **状态管理**: Pinia Store
- **类型安全**: TypeScript
- **代码规范**: ESLint + Prettier
- **命名规范**: kebab-case (文件) + PascalCase (组件)

---

## 🔄 Git 工作流

```bash
# 功能开发
git checkout -b feature/xxx
git commit -m "feat: 添加 xxx 功能"
git push origin feature/xxx

# 提交规范
feat: 新功能
fix: 修复 bug
docs: 文档更新
style: 代码格式
refactor: 重构
test: 测试
chore: 构建/工具
```

---

## 📈 未来规划

### 短期目标 (1-2 个月)

- [ ] 完善用户认证系统（JWT）
- [ ] 实现挑战提交和评测功能
- [ ] 集成 AI 智能出题
- [ ] 添加代码编辑器（Monaco Editor）
- [ ] 实现实时排行榜更新

### 中期目标 (3-6 个月)

- [ ] 社交功能（关注、评论、点赞）
- [ ] 每日签到和任务系统
- [ ] 成就徽章系统
- [ ] 学习数据可视化
- [ ] 移动端适配

### 长期目标 (6-12 个月)

- [ ] 多人协作挑战
- [ ] 技能树系统
- [ ] AI 学习助手
- [ ] 企业培训版本
- [ ] 国际化支持

---

## 💡 核心亮点

1. **创新的主题设计**: 将枯燥的编程学习包装为征战沙场的体验
2. **AI 驱动**: 智能出题系统，个性化学习路径
3. **现代化技术栈**: Spring Boot 3 + Vue 3，拥抱最新技术
4. **完整的工程化**: 从开发到部署的完整流程
5. **可扩展架构**: 易于添加新功能和模块

---

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

### 如何贡献

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'feat: Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 提交 Pull Request

---

## 📄 许可证

MIT License - 详见 LICENSE 文件

---

## 📮 联系方式

- 项目地址: https://github.com/FencyJay/coder-practice
- 线上地址: https://coder.fency.asia
- 邮箱: contact@fency.asia

---

<div align="center">

**⚔️ 技术练兵如沙场点兵，每一段代码都是你的武器 ⚔️**

Made with ❤️ by Fency

*最后更新: 2025-10-06*

</div>
