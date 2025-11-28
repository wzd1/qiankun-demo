@echo off
echo === 启动 Vue2 版 Qiankun 微前端应用 ===
echo Vue2 主应用 + Vue2 子应用
echo.

echo 启动 Vue2 主应用 (端口 8083)...
start "Vue2 Main" cmd /k "cd vue2-main && pnpm serve"

timeout /t 3 /nobreak >nul

echo 启动 Vue2 子应用 1 (端口 8081)...
start "Vue2 App1" cmd /k "cd vue2-app1 && pnpm serve"

timeout /t 3 /nobreak >nul

echo 启动 Vue2 子应用 2 (端口 8082)...
start "Vue2 App2" cmd /k "cd vue2-app2 && pnpm serve"

echo.
echo === 所有应用已启动 ===
echo Vue2 主应用: http://localhost:8083
echo Vue2 子应用 1: http://localhost:8081
echo Vue2 子应用 2: http://localhost:8082
echo.
echo 请等待所有应用启动完成后访问主应用
pause