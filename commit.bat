@echo off
if "%~1"=="" (
    echo 使用方法: commit.bat "提交信息"
    echo 示例: commit.bat "fix: 修复子应用加载问题"
    pause
    exit /b 1
)

echo === Git 提交 ===
echo.

echo 添加所有更改到暂存区...
git add .

echo 提交更改...
git commit -m "%~1"

echo.
echo === 提交完成 ===
echo 最近的提交记录：
git log --oneline -5
echo.
pause