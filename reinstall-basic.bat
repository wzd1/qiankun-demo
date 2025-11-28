@echo off
echo === 重新安装基础版应用依赖 ===
echo.

echo 清理并重新安装 Vue3 主应用依赖...
cd vue3-main
if exist node_modules rmdir /s /q node_modules
if exist pnpm-lock.yaml del pnpm-lock.yaml
call pnpm install
cd ..

echo 清理并重新安装 Vue2 子应用 1 依赖...
cd vue2-app1
if exist node_modules rmdir /s /q node_modules
if exist pnpm-lock.yaml del pnpm-lock.yaml
call pnpm install
cd ..

echo 清理并重新安装 Vue2 子应用 2 依赖...
cd vue2-app2
if exist node_modules rmdir /s /q node_modules
if exist pnpm-lock.yaml del pnpm-lock.yaml
call pnpm install
cd ..

echo.
echo === 基础版应用依赖重新安装完成 ===
echo 现在可以使用 start-basic.bat 启动应用
pause