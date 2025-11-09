#!/bin/bash

# 技术练兵场 - 开发环境启动脚本

echo "🚀 启动技术练兵场开发环境..."
echo ""

# 检查 Java
if ! command -v java &> /dev/null; then
    echo "❌ 未检测到 Java，请先安装 JDK 21+"
    exit 1
fi

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "❌ 未检测到 Node.js，请先安装 Node.js 18+"
    exit 1
fi

# 检查 Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ 未检测到 Maven，请先安装 Maven 3.6+"
    exit 1
fi

echo "✅ 环境检查通过"
echo ""

# 启动后端
echo "📦 启动后端服务..."
cd coder-practice-backend
mvn spring-boot:run &
BACKEND_PID=$!
cd ..

# 等待后端启动
echo "⏳ 等待后端服务启动..."
sleep 10

# 启动前端
echo "🎨 启动前端服务..."
cd coder-practice-frontend

if [ ! -d "node_modules" ]; then
    echo "📥 安装前端依赖..."
    npm install
fi

npm run dev &
FRONTEND_PID=$!
cd ..

echo ""
echo "✨ 开发环境启动完成！"
echo ""
echo "📍 前端地址: http://localhost:5173"
echo "📍 后端地址: http://localhost:8001"
echo "📍 健康检查: http://localhost:8001/api/health"
echo ""
echo "按 Ctrl+C 停止服务"
echo ""

# 等待用户中断
wait $BACKEND_PID $FRONTEND_PID
