# Coder Practice Frontend

技术练兵场前端项目

## 技术栈

- **Vue**: 3.4.29
- **Vite**: 5.4.8  
- **TypeScript**: 类型支持
- **Pinia**: 2.1.7 - 状态管理
- **Vue Router**: 4.3.0 - 路由管理
- **Axios**: 1.7.7 - HTTP 客户端

## 快速开始

### 1. 安装依赖

```bash
npm install
# 或
pnpm install
```

### 2. 开发环境

```bash
npm run dev
```

访问 `http://localhost:5173`

开发环境下，`/api` 请求会自动代理到 `http://localhost:8001`

### 3. 构建生产版本

```bash
npm run build
```

### 4. 预览构建结果

```bash
npm run preview
```

## 环境配置

### 开发环境 `.env.development`

```
VITE_APP_ENV=development
VITE_API_BASE=
VITE_APP_TITLE=技术练兵场
```

### 生产环境 `.env.production`

```
VITE_APP_ENV=production
VITE_API_BASE=
VITE_APP_TITLE=技术练兵场
```

## 项目结构

```
src/
├── api/                # API 接口
│   ├── request.ts      # Axios 实例配置
│   ├── challenge.ts    # 挑战相关接口
│   └── leaderboard.ts  # 排行榜接口
├── components/         # 通用组件
│   ├── ChallengeCard.vue      # 挑战卡片
│   └── LeaderboardCard.vue    # 排行榜卡片
├── stores/            # Pinia 状态管理
│   ├── user.ts        # 用户状态
│   ├── challenge.ts   # 挑战状态
│   └── leaderboard.ts # 排行榜状态
├── views/             # 页面组件
│   └── Home.vue       # 首页
├── router/            # 路由配置
├── App.vue            # 根组件
├── main.ts            # 入口文件
└── styles.css         # 全局样式
```

## Vercel 部署

### 1. 安装 Vercel CLI

```bash
npm i -g vercel
```

### 2. 部署

```bash
vercel
```

### 3. vercel.json 配置

项目已包含 `vercel.json`，配置了:
- API 代理到后端服务
- SPA 路由支持

```json
{
  "rewrites": [
    {
      "source": "/api/(.*)",
      "destination": "https://your-backend-url.com/api/$1"
    },
    {
      "source": "/(.*)",
      "destination": "/index.html"
    }
  ]
}
```

## 开发指南

### 添加新页面

1. 在 `src/views/` 创建页面组件
2. 在 `src/router/index.ts` 添加路由配置

### 添加新 API

1. 在 `src/api/` 创建接口文件
2. 使用 `request` 实例发起请求
3. 在组件或 Store 中调用

### 状态管理

使用 Pinia 管理全局状态，示例：

```ts
import { useChallengeStore } from '@/stores/challenge'

const challengeStore = useChallengeStore()
await challengeStore.loadChallenges()
```

## 许可证

MIT
