@echo off
echo === 安装所有 Qiankun 微前端应用依赖 ===
echo.

echo 安装 Vue3 主应用依赖...
cd vue3-main
call pnpm install
if %errorlevel% neq 0 (
    echo Vue3 主应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue2 主应用依赖...
cd vue2-main
call pnpm install
if %errorlevel% neq 0 (
    echo Vue2 主应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue2 子应用 1 依赖...
cd vue2-app1
call pnpm install
if %errorlevel% neq 0 (
    echo Vue2 子应用 1 依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue2 子应用 2 依赖...
cd vue2-app2
call pnpm install
if %errorlevel% neq 0 (
    echo Vue2 子应用 2 依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue2 JS 子应用依赖...
cd vue2-js-app1
call pnpm install
if %errorlevel% neq 0 (
    echo Vue2 JS 子应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue2 TS 子应用依赖...
cd vue2-ts-app1
call pnpm install
if %errorlevel% neq 0 (
    echo Vue2 TS 子应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue2 TS 主应用依赖...
cd vue2-ts-main
call pnpm install
if %errorlevel% neq 0 (
    echo Vue2 TS 主应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue3 TS Vite Vben 主应用依赖...
cd vue3-ts-vite-vben-main
call pnpm install
if %errorlevel% neq 0 (
    echo Vue3 TS Vite Vben 主应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo 安装 Vue3 TS Webpack 主应用依赖...
cd vue3-ts-webpack-main
call pnpm install
if %errorlevel% neq 0 (
    echo Vue3 TS Webpack 主应用依赖安装失败
    pause
    exit /b 1
)
cd ..

echo.
echo === 所有应用依赖安装完成 ===
echo 现在可以使用 start-basic.bat 或 start-vue2.bat 启动应用
pause