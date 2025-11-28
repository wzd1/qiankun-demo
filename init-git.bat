@echo off
echo === 初始化 Git 仓库 ===
echo.

echo 初始化 Git 仓库...
git init

echo 添加所有文件到暂存区...
git add .

echo 创建初始提交...
git commit -m "feat: 初始化 Qiankun 微前端项目

- 添加 Vue3 主应用 (Vite)
- 添加 Vue2 主应用 (Vue CLI)
- 添加 Vue2 子应用 1 和 2 (Vue CLI)
- 添加 Vue2 JS 子应用 (Vue CLI)
- 添加 Vue2 TS 子应用 (Vue CLI)
- 添加 Vue2 TS 主应用 (Vue CLI)
- 添加 Vue3 TS Webpack 主应用 (Vue CLI)
- 添加 Vue3 TS Vite Vben 主应用 (Vite + Ant Design Vue)
- 配置所有应用的微前端生命周期
- 修复 ESLint 版本兼容性问题
- 添加批量安装和启动脚本"

echo.
echo === Git 仓库初始化完成 ===
echo 可以使用以下命令查看状态：
echo   git status
echo   git log --oneline
echo.
pause