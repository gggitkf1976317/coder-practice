技术练兵场（Coder Practice）

一个古战场主题的技术练兵平台，前后端分离：
- 前端：Vue 3 + Vite + Pinia
- 后端：Spring Boot 3（JDK 21）

功能特性：
- 古战场主题化学习体验、AI 智能出题、俸禄系统与排行榜、征战史料

目录结构：
```
coder-practice/
├── coder-practice-backend      # 后端（Spring Boot）
│   └── sql                     # 数据库脚本
└── coder-practice-frontend     # 前端（Vue 3 + Vite）
```

快速开始：
1) 后端
```
cd coder-practice-backend
mvn spring-boot:run
```
默认端口：8001。首次运行前请在 `src/main/resources/application-local.yml` 中配置数据库与 AI 密钥；或注释数据源使用内存运行，仅测试接口。

2) 前端
```
cd coder-practice-frontend
npm install
npm run dev
```
默认端口：5173，开发环境通过 `/api` 代理到 `http://localhost:8001`。

构建与预览：
```
npm run build
npm run preview
```

部署：
- 后端：支持 Docker 运行，见 `coder-practice-backend/Dockerfile`。
- 前端：Vercel 部署，已提供 `vercel.json`（在前端目录下）。

注意：
- 生产环境请将 `spring.profiles.active=prod` 并配置 `application-prod.yml`。
- 前端通过环境变量 `VITE_API_BASE` 或 `/api` 路径与后端通信，便于网关/反向代理。

