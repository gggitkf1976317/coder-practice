@echo off
chcp 65001 >nul
echo 🚀 启动技术练兵场开发环境...
echo.

:: 检查 Java
where java >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 未检测到 Java，请先安装 JDK 21+
    pause
    exit /b 1
)

:: 检查 Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 未检测到 Node.js，请先安装 Node.js 18+
    pause
    exit /b 1
)

:: 检查 Maven
where mvn >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 未检测到 Maven，请先安装 Maven 3.6+
    pause
    exit /b 1
)

echo ✅ 环境检查通过
echo.

:: 启动后端
echo 📦 启动后端服务...
start "Coder Practice Backend" cmd /k "cd coder-practice-backend && mvn spring-boot:run"

:: 等待后端启动
echo ⏳ 等待后端服务启动...
timeout /t 15 /nobreak >nul

:: 启动前端
echo 🎨 启动前端服务...
cd coder-practice-frontend

if not exist "node_modules" (
    echo 📥 安装前端依赖...
    call npm install
)

start "Coder Practice Frontend" cmd /k "npm run dev"
cd ..

echo.
echo ✨ 开发环境启动完成！
echo.
echo 📍 前端地址: http://localhost:5173
echo 📍 后端地址: http://localhost:8001
echo 📍 健康检查: http://localhost:8001/api/health
echo.
echo 两个终端窗口已打开，关闭窗口即可停止服务
echo.
pause
