#!/bin/bash

echo "=== 启动所有 Qiankun 微前端应用 ==="
echo "请确保已安装所有依赖：npm install 或 pnpm install"
echo ""

# 启动 Vue3 主应用
echo "启动 Vue3 主应用 (端口 8080)..."
cd vue3-main && npm run dev &
sleep 2

# 启动 Vue2 主应用
echo "启动 Vue2 主应用 (端口 8083)..."
cd ../vue2-main && npm run serve &
sleep 2

# 启动 Vue2 子应用 1
echo "启动 Vue2 子应用 1 (端口 8081)..."
cd ../vue2-app1 && npm run serve &
sleep 2

# 启动 Vue2 子应用 2
echo "启动 Vue2 子应用 2 (端口 8082)..."
cd ../vue2-app2 && npm run serve &
sleep 2

echo ""
echo "=== 所有应用已启动 ==="
echo "Vue3 主应用: http://localhost:8080"
echo "Vue2 主应用: http://localhost:8083"
echo "Vue2 子应用 1: http://localhost:8081"
echo "Vue2 子应用 2: http://localhost:8082"
echo ""
echo "按 Ctrl+C 停止所有应用"

# 等待用户输入以保持脚本运行
wait